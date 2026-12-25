package de.telekom.epub.keeper;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.os.Bundle;
import android.os.Environment;
import android.util.Log;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * Keeps launcher data (setup state, login, library database, notes, module settings)
 * mirrored on the SD card, similar to how KOReader keeps its data outside app storage.
 *
 * On a fresh install (private data wiped) the mirror is restored before the app
 * initializes its preferences or databases. While the app runs, changed files are
 * copied to /sdcard/.tolino_launcher/backup.
 *
 * It also removes orphaned stock cover caches in /sdcard/.tolino so repeated imports
 * do not grow the storage use forever.
 */
public final class AppDataKeeper {
    private static final String TAG = "TOLINO_KEEPER";
    private static final String PREFS_NAME = "ePub";
    private static final String KEY_FIRST_TIME_USAGE = "de.telekom.epub.PREFS_FIRST_TIME_USAGE";
    private static final String SD_FOLDER = ".tolino_launcher";
    private static final String BACKUP_FOLDER = "backup";
    private static final String INFO_FILE = "keeper.info";
    private static final String STATE_FILE = "keeper.state";

    private static final long WORKER_INTERVAL_MS = 15000L;
    private static final long CLEANUP_IDLE_MS = 20000L;
    private static final long CLEANUP_GRACE_MS = 3L * 60L * 1000L;

    private static final Object LOCK = new Object();
    private static boolean sStarted = false;
    private static boolean sBackupRequested = false;
    private static volatile boolean sCleanupDone = false;
    private static volatile long sStartAt = 0L;
    private static long sNextCleanupAt = 0L;

    private AppDataKeeper() {
    }

    /** Called from KeeperInitProvider.onCreate(), before Application.onCreate(). */
    public static void start(Context context) {
        Context ctx = context.getApplicationContext();
        if (ctx == null) {
            ctx = context;
        }
        synchronized (LOCK) {
            if (sStarted) {
                return;
            }
            sStarted = true;
            sStartAt = System.currentTimeMillis();
        }
        try {
            restoreIfNeeded(ctx);
        } catch (Throwable t) {
            Log.w(TAG, "restore failed: " + t);
        }
        try {
            if (ctx instanceof Application) {
                ((Application) ctx).registerActivityLifecycleCallbacks(new Lifecycle());
            }
            final Context workerCtx = ctx;
            Thread thread = new Thread(new Runnable() {
                @Override
                public void run() {
                    workerLoop(workerCtx);
                }
            }, "AppDataKeeper");
            thread.setDaemon(true);
            requestBackup();
            thread.start();
            Log.i(TAG, "keeper started");
        } catch (Throwable t) {
            Log.w(TAG, "worker start failed: " + t);
        }
    }

    private static final class Lifecycle implements Application.ActivityLifecycleCallbacks {
        @Override
        public void onActivityCreated(Activity activity, Bundle savedInstanceState) {
        }

        @Override
        public void onActivityStarted(Activity activity) {
        }

        @Override
        public void onActivityResumed(Activity activity) {
        }

        @Override
        public void onActivityPaused(Activity activity) {
            requestBackup();
        }

        @Override
        public void onActivityStopped(Activity activity) {
            requestBackup();
        }

        @Override
        public void onActivitySaveInstanceState(Activity activity, Bundle outState) {
        }

        @Override
        public void onActivityDestroyed(Activity activity) {
        }
    }

    /** Copies changed app data to the SD backup immediately, if setup is complete. */
    public static void flush(Context context) {
        if (context == null) {
            return;
        }
        try {
            Context ctx = context.getApplicationContext();
            if (ctx == null) {
                ctx = context;
            }
            if (isSetupComplete(ctx)) {
                backupNow(ctx);
            }
        } catch (Throwable t) {
            Log.w(TAG, "flush failed: " + t);
        }
    }

    private static void requestBackup() {
        synchronized (LOCK) {
            sBackupRequested = true;
            LOCK.notifyAll();
        }
    }

    private static void workerLoop(Context ctx) {
        while (true) {
            boolean doBackup = false;
            boolean doCleanup = false;
            synchronized (LOCK) {
                while (true) {
                    if (sBackupRequested) {
                        sBackupRequested = false;
                        doBackup = true;
                        break;
                    }
                    long waitMs = 0L;
                    if (!sCleanupDone && sStartAt > 0L) {
                        long due = sNextCleanupAt > 0L ? sNextCleanupAt : sStartAt + CLEANUP_IDLE_MS;
                        long remaining = due - System.currentTimeMillis();
                        if (remaining <= 0L) {
                            doCleanup = true;
                            break;
                        }
                        waitMs = remaining;
                    }
                    try {
                        if (waitMs > 0L) {
                            LOCK.wait(waitMs);
                        } else {
                            LOCK.wait();
                        }
                    } catch (InterruptedException e) {
                        return;
                    }
                }
            }
            try {
                if (doBackup && isSetupComplete(ctx)) {
                    backupNow(ctx);
                }
                if (doCleanup) {
                    boolean done = false;
                    if (isSetupComplete(ctx)) {
                        done = cleanupCaches(ctx);
                    }
                    if (done) {
                        sCleanupDone = true;
                    } else {
                        synchronized (LOCK) {
                            sNextCleanupAt = System.currentTimeMillis() + WORKER_INTERVAL_MS;
                        }
                    }
                }
            } catch (Throwable t) {
                Log.w(TAG, "worker error: " + t);
            }
        }
    }

    private static boolean isSetupComplete(Context ctx) {
        try {
            SharedPreferences sp = ctx.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
            return !sp.getBoolean(KEY_FIRST_TIME_USAGE, true);
        } catch (Throwable t) {
            return false;
        }
    }

    private static File backupDir() {
        return new File(new File(Environment.getExternalStorageDirectory(), SD_FOLDER), BACKUP_FOLDER);
    }

    // ---------------------------------------------------------------------
    // Restore
    // ---------------------------------------------------------------------

    private static void restoreIfNeeded(Context ctx) {
        File dataDir = new File(ctx.getApplicationInfo().dataDir);
        File backup = backupDir();
        File info = new File(backup, INFO_FILE);
        if (!info.isFile() || !backup.isDirectory()) {
            return;
        }
        boolean hasPrefs = new File(dataDir, "shared_prefs/ePub.xml").isFile();
        boolean hasDb = new File(dataDir, "databases/pageplace.db").isFile();
        if (hasPrefs && hasDb) {
            return;
        }
        if (!new File(backup, "shared_prefs/ePub.xml").isFile()) {
            Log.i(TAG, "backup exists but has no setup state; restore skipped");
            return;
        }
        if (!isSqliteFile(new File(backup, "databases/pageplace.db"))) {
            Log.w(TAG, "backup database is missing or invalid; restore skipped");
            return;
        }
        int files = 0;
        long bytes = 0L;
        File[] children = backup.listFiles();
        if (children == null) {
            return;
        }
        List<File> dirs = new ArrayList<File>();
        for (File child : children) {
            if (child.isDirectory()) {
                dirs.add(child);
            }
        }
        for (File dir : dirs) {
            if ("files".equals(dir.getName())) {
                File stale = new File(new File(dataDir, "files"), "epub.properties");
                if (stale.exists()) {
                    stale.delete();
                }
            }
            long[] result = restoreTree(dir, new File(dataDir, dir.getName()));
            files += (int) result[0];
            bytes += result[1];
        }
        Log.i(TAG, "restored " + files + " files (" + (bytes / 1024L) + " KB) from SD backup");
    }

    private static long[] restoreTree(File srcDir, File dstDir) {
        int files = 0;
        long bytes = 0L;
        if (!dstDir.exists() && !dstDir.mkdirs()) {
            return new long[]{0L, 0L};
        }
        File[] items = srcDir.listFiles();
        if (items == null) {
            return new long[]{0L, 0L};
        }
        for (File src : items) {
            String name = src.getName();
            if (name.endsWith(".tmp")) {
                continue;
            }
            if ("files".equals(srcDir.getName()) && "epub.properties".equals(name)) {
                // Encrypted with the old install's UID; let the app create a new one.
                continue;
            }
            File dst = new File(dstDir, name);
            if (src.isDirectory()) {
                long[] sub = restoreTree(src, dst);
                files += (int) sub[0];
                bytes += sub[1];
            } else if (src.isFile()) {
                if (src.length() <= 0L) {
                    continue;
                }
                if (name.endsWith(".db") && !isSqliteFile(src)) {
                    continue;
                }
                if (copyRaw(src, dst)) {
                    files++;
                    bytes += src.length();
                }
            }
        }
        return new long[]{files, bytes};
    }

    private static boolean copyRaw(File src, File dst) {
        File parent = dst.getParentFile();
        if (parent != null && !parent.exists()) {
            parent.mkdirs();
        }
        File tmp = new File(dst.getAbsolutePath() + ".tmp");
        long lenBefore = src.length();
        long mtimeBefore = src.lastModified();
        FileInputStream in = null;
        FileOutputStream out = null;
        try {
            in = new FileInputStream(src);
            out = new FileOutputStream(tmp);
            byte[] buf = new byte[32768];
            int n;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
            }
            out.flush();
            out.close();
            out = null;
            in.close();
            in = null;
            // Skip files that changed while they were copied; retry next pass.
            if (src.length() != lenBefore || src.lastModified() != mtimeBefore) {
                tmp.delete();
                return false;
            }
            if (dst.exists()) {
                dst.delete();
            }
            if (!tmp.renameTo(dst)) {
                tmp.delete();
                return false;
            }
            dst.setLastModified(mtimeBefore);
            return true;
        } catch (IOException e) {
            Log.w(TAG, "copy failed " + src.getName() + ": " + e);
            if (out != null) {
                try {
                    out.close();
                } catch (IOException ignored) {
                }
            }
            if (in != null) {
                try {
                    in.close();
                } catch (IOException ignored) {
                }
            }
            tmp.delete();
            return false;
        }
    }

    // ---------------------------------------------------------------------
    // Backup
    // ---------------------------------------------------------------------

    private static void backupNow(Context ctx) {
        File dataDir = new File(ctx.getApplicationInfo().dataDir);
        File backup = backupDir();
        if (!backup.exists() && !backup.mkdirs()) {
            return;
        }
        List<String> dirNames = new ArrayList<String>();
        dirNames.add("shared_prefs");
        dirNames.add("databases");
        dirNames.add("files");
        File[] children = dataDir.listFiles();
        if (children != null) {
            for (File child : children) {
                if (child.isDirectory() && child.getName().startsWith("app_")) {
                    dirNames.add(child.getName());
                }
            }
        }
        Map<String, String> oldState = readState(backup);
        Map<String, String> newState = new HashMap<String, String>();
        int copied = 0;
        for (String name : dirNames) {
            File src = new File(dataDir, name);
            if (src.isDirectory()) {
                File dst = new File(backup, name);
                Set<String> seen = new HashSet<String>();
                copied += mirrorTree(src, dst, "", name, seen, oldState, newState, true);
                pruneTree(dst, "", seen);
            }
        }
        if (!newState.equals(oldState)) {
            writeState(backup, newState);
        }
        if (copied > 0 || !new File(backup, INFO_FILE).isFile()) {
            writeInfo(backup, ctx);
        }
        if (copied > 0) {
            Log.i(TAG, "backup updated: " + copied + " files");
        }
    }

    private static int mirrorTree(File srcDir, File dstDir, String rel, String rootName,
                                  Set<String> seen, Map<String, String> oldState,
                                  Map<String, String> newState, boolean top) {
        int copied = 0;
        if (!dstDir.exists() && !dstDir.mkdirs()) {
            return 0;
        }
        File[] items = srcDir.listFiles();
        if (items == null) {
            return 0;
        }
        for (File src : items) {
            String name = src.getName();
            if (name.endsWith(".tmp")) {
                continue;
            }
            // Keep the AniList token out of the readable SD backup.
            if ("anilist_session.json".equals(name)) {
                continue;
            }
            String childRel = rel.length() == 0 ? name : rel + "/" + name;
            File dst = new File(dstDir, name);
            if (src.isDirectory()) {
                copied += mirrorTree(src, dst, childRel, rootName, seen, oldState, newState, false);
            } else if (src.isFile()) {
                if (src.length() <= 0L) {
                    continue;
                }
                if (top && "databases".equals(srcDir.getName())) {
                    // Never back up SQLite journal/WAL sidecar files; copy only a
                    // clean, standalone database file.
                    if (name.endsWith("-journal") || name.endsWith("-wal") || name.endsWith("-shm")) {
                        continue;
                    }
                    if (!isSqliteFile(src)) {
                        continue;
                    }
                    if (hasActiveDbSidecar(srcDir, name)) {
                        // A write is in progress. Keep the previous backup copy
                        // and retry on the next pass.
                        seen.add(childRel);
                        continue;
                    }
                }
                seen.add(childRel);
                String key = rootName + "/" + childRel;
                String signature = src.length() + ":" + src.lastModified();
                newState.put(key, signature);
                if (signature.equals(oldState.get(key)) && dst.isFile() && dst.length() == src.length()) {
                    continue;
                }
                if (copyRaw(src, dst)) {
                    copied++;
                } else {
                    // Keep the old signature so the file is retried next pass.
                    String old = oldState.get(key);
                    if (old != null) {
                        newState.put(key, old);
                    } else {
                        newState.remove(key);
                    }
                }
            }
        }
        return copied;
    }

    private static Map<String, String> readState(File backup) {
        Map<String, String> state = new HashMap<String, String>();
        File file = new File(backup, STATE_FILE);
        if (!file.isFile()) {
            return state;
        }
        BufferedReader reader = null;
        try {
            reader = new BufferedReader(new InputStreamReader(new FileInputStream(file), "UTF-8"));
            String line;
            while ((line = reader.readLine()) != null) {
                int tab = line.indexOf('\t');
                if (tab > 0 && tab + 2 < line.length()) {
                    state.put(line.substring(0, tab), line.substring(tab + 1));
                }
            }
        } catch (IOException ignored) {
        } finally {
            if (reader != null) {
                try {
                    reader.close();
                } catch (IOException ignored) {
                }
            }
        }
        return state;
    }

    private static void writeState(File backup, Map<String, String> state) {
        File tmp = new File(backup, STATE_FILE + ".tmp");
        File file = new File(backup, STATE_FILE);
        BufferedWriter writer = null;
        try {
            writer = new BufferedWriter(new OutputStreamWriter(new FileOutputStream(tmp), "UTF-8"));
            for (Map.Entry<String, String> entry : state.entrySet()) {
                writer.write(entry.getKey());
                writer.write('\t');
                writer.write(entry.getValue());
                writer.write('\n');
            }
            writer.flush();
            writer.close();
            writer = null;
            if (file.exists()) {
                file.delete();
            }
            tmp.renameTo(file);
        } catch (IOException ignored) {
            if (writer != null) {
                try {
                    writer.close();
                } catch (IOException ignored2) {
                }
            }
            tmp.delete();
        }
    }

    private static void pruneTree(File dstDir, String rel, Set<String> seen) {
        File[] items = dstDir.listFiles();
        if (items == null) {
            return;
        }
        for (File item : items) {
            String name = item.getName();
            String childRel = rel.length() == 0 ? name : rel + "/" + name;
            if (name.endsWith(".tmp")) {
                item.delete();
            } else if (item.isDirectory()) {
                pruneTree(item, childRel, seen);
                File[] left = item.listFiles();
                if (left != null && left.length == 0) {
                    item.delete();
                }
            } else if (!seen.contains(childRel)) {
                item.delete();
            }
        }
    }

    private static boolean hasActiveDbSidecar(File dir, String dbName) {
        File journal = new File(dir, dbName + "-journal");
        if (journal.isFile() && journal.length() > 0L && hasHotJournalHeader(journal)) {
            return true;
        }
        File wal = new File(dir, dbName + "-wal");
        return wal.isFile() && wal.length() > 0L;
    }

    private static boolean hasHotJournalHeader(File journal) {
        FileInputStream in = null;
        try {
            in = new FileInputStream(journal);
            byte[] head = new byte[28];
            int read = 0;
            while (read < 28) {
                int n = in.read(head, read, 28 - read);
                if (n < 0) {
                    break;
                }
                read += n;
            }
            if (read < 28) {
                return false;
            }
            for (int i = 0; i < 28; i++) {
                if (head[i] != 0) {
                    return true;
                }
            }
            // Persistent-journal mode leaves a zeroed header after commit.
            return false;
        } catch (IOException e) {
            return true;
        } finally {
            if (in != null) {
                try {
                    in.close();
                } catch (IOException ignored) {
                }
            }
        }
    }

    private static boolean isSqliteFile(File file) {
        if (file.length() < 16L) {
            return false;
        }
        FileInputStream in = null;
        try {
            in = new FileInputStream(file);
            byte[] head = new byte[16];
            int read = 0;
            while (read < 16) {
                int n = in.read(head, read, 16 - read);
                if (n < 0) {
                    break;
                }
                read += n;
            }
            if (read < 16) {
                return false;
            }
            String text = new String(head, "US-ASCII");
            return "SQLite format 3".equals(text.substring(0, 15)) && head[15] == 0;
        } catch (IOException e) {
            return false;
        } finally {
            if (in != null) {
                try {
                    in.close();
                } catch (IOException ignored) {
                }
            }
        }
    }

    private static void writeInfo(File backup, Context ctx) {
        int versionCode = 0;
        String versionName = "";
        try {
            PackageInfo pi = ctx.getPackageManager().getPackageInfo(ctx.getPackageName(), 0);
            versionCode = pi.versionCode;
            versionName = pi.versionName;
        } catch (Throwable ignored) {
        }
        File tmp = new File(backup, INFO_FILE + ".tmp");
        File info = new File(backup, INFO_FILE);
        FileOutputStream out = null;
        try {
            out = new FileOutputStream(tmp);
            String text = "time=" + System.currentTimeMillis()
                    + "\nversionCode=" + versionCode
                    + "\nversionName=" + versionName + "\n";
            out.write(text.getBytes("UTF-8"));
            out.flush();
            out.close();
            out = null;
            if (info.exists()) {
                info.delete();
            }
            tmp.renameTo(info);
        } catch (IOException e) {
            if (out != null) {
                try {
                    out.close();
                } catch (IOException ignored) {
                }
            }
            tmp.delete();
        }
    }

    // ---------------------------------------------------------------------
    // Orphan cover cache cleanup
    // ---------------------------------------------------------------------

    private static boolean cleanupCaches(Context ctx) {
        File dbFile = ctx.getDatabasePath("pageplace.db");
        if (dbFile == null || !dbFile.isFile() || dbFile.length() <= 0L) {
            return false;
        }
        Set<String> keepOriginal = new HashSet<String>();
        Set<String> keepBitmap = new HashSet<String>();
        Set<String> keepContent = new HashSet<String>();
        SQLiteDatabase db = null;
        Cursor c = null;
        try {
            db = SQLiteDatabase.openDatabase(dbFile.getAbsolutePath(), null, SQLiteDatabase.OPEN_READONLY);
            c = db.rawQuery("SELECT deliverableId, frontCoverUrl, scaledCoverUrl, contentPath FROM deliverables", null);
            while (c.moveToNext()) {
                String id = c.isNull(0) ? null : c.getString(0);
                String front = c.isNull(1) ? null : c.getString(1);
                String scaled = c.isNull(2) ? null : c.getString(2);
                String content = c.isNull(3) ? null : c.getString(3);
                addId(id, keepOriginal, keepBitmap);
                addCoverUrl(front, keepBitmap);
                addCoverUrl(scaled, keepBitmap);
                addContentPath(content, keepContent);
            }
        } catch (Throwable t) {
            Log.w(TAG, "cleanup skipped (db busy or missing): " + t);
            return false;
        } finally {
            if (c != null) {
                try {
                    c.close();
                } catch (Throwable ignored) {
                }
            }
            if (db != null) {
                try {
                    db.close();
                } catch (Throwable ignored) {
                }
            }
        }

        File tolino = new File(Environment.getExternalStorageDirectory(), ".tolino");
        long now = System.currentTimeMillis();

        long[] covers = cleanNamedDir(new File(tolino, "cover_images_original"), keepOriginal, now, false);
        long[] bitmaps = cleanNamedDir(new File(tolino, "cover_images"), keepBitmap, now, true);
        long[] copies = cleanContentDir(new File(tolino, "epub"), keepContent, now);

        long freed = covers[2] + bitmaps[2] + copies[2];
        Log.i(TAG, "cleanup done: original=" + covers[1] + ", covers=" + bitmaps[1]
                + ", epub=" + copies[1] + ", freed=" + (freed / 1024L) + " KB");
        return true;
    }

    private static void addId(String id, Set<String> keepOriginal, Set<String> keepBitmap) {
        if (id == null || id.length() == 0) {
            return;
        }
        keepOriginal.add(id);
        String sanitized = id.replaceAll("[^\\w-]", "_");
        keepOriginal.add(sanitized);
        keepBitmap.add(String.valueOf(id.hashCode()));
        keepBitmap.add(String.valueOf(sanitized.hashCode()));
    }

    private static void addCoverUrl(String url, Set<String> keepBitmap) {
        if (url == null || url.length() == 0) {
            return;
        }
        if (url.startsWith("/") || url.startsWith("file:")) {
            int slash = url.lastIndexOf('/');
            if (slash >= 0 && slash + 1 < url.length()) {
                keepBitmap.add(url.substring(slash + 1));
            }
            keepBitmap.add(String.valueOf(url.hashCode()));
            String plain = url.startsWith("file://") ? url.substring(7) : url;
            keepBitmap.add(String.valueOf(plain.hashCode()));
        } else {
            keepBitmap.add(String.valueOf(url.hashCode()));
            if (!url.contains("?size=")) {
                keepBitmap.add(String.valueOf((url + "?size=WS-B04").hashCode()));
                keepBitmap.add(String.valueOf((url + "?size=WS-M04").hashCode()));
                keepBitmap.add(String.valueOf((url + "?size=WS-P04").hashCode()));
            }
        }
    }

    private static void addContentPath(String path, Set<String> keepContent) {
        if (path == null || path.length() == 0) {
            return;
        }
        String p = path;
        if (p.startsWith("file://")) {
            p = p.substring(7);
        }
        try {
            p = new File(p).getCanonicalPath();
        } catch (IOException ignored) {
        }
        keepContent.add(p);
    }

    /**
     * Clean one cache folder. Returns {seen, deleted, bytes}.
     * If numericOnly is true only files whose name looks like a number are removed.
     */
    private static long[] cleanNamedDir(File dir, Set<String> keep, long now, boolean numericOnly) {
        long deleted = 0;
        long bytes = 0L;
        File[] items = dir.listFiles();
        if (items == null) {
            return new long[]{0L, 0L, 0L};
        }
        for (File f : items) {
            if (!f.isFile()) {
                continue;
            }
            String name = f.getName();
            if (keep.contains(name)) {
                continue;
            }
            if (numericOnly && !isNumericName(name)) {
                continue;
            }
            if (now - f.lastModified() <= CLEANUP_GRACE_MS) {
                continue;
            }
            long len = f.length();
            if (f.delete()) {
                deleted++;
                bytes += len;
            }
        }
        return new long[]{items.length, deleted, bytes};
    }

    private static long[] cleanContentDir(File dir, Set<String> keepContent, long now) {
        long deleted = 0;
        long bytes = 0L;
        File[] items = dir.listFiles();
        if (items == null) {
            return new long[]{0L, 0L, 0L};
        }
        for (File f : items) {
            if (!f.isFile()) {
                continue;
            }
            if (now - f.lastModified() <= CLEANUP_GRACE_MS) {
                continue;
            }
            String path;
            try {
                path = f.getCanonicalPath();
            } catch (IOException e) {
                path = f.getAbsolutePath();
            }
            if (keepContent.contains(path)) {
                continue;
            }
            long len = f.length();
            if (f.delete()) {
                deleted++;
                bytes += len;
            }
        }
        return new long[]{items.length, deleted, bytes};
    }

    private static boolean isNumericName(String name) {
        if (name.length() == 0) {
            return false;
        }
        int start = name.charAt(0) == '-' ? 1 : 0;
        if (start >= name.length()) {
            return false;
        }
        for (int i = start; i < name.length(); i++) {
            char c = name.charAt(i);
            if (c < '0' || c > '9') {
                return false;
            }
        }
        return true;
    }
}
