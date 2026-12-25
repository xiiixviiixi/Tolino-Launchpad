package de.telekom.epub.ui.manga;

import android.content.Context;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.Matrix;
import android.util.Log;
import android.util.LruCache;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.security.MessageDigest;
import javax.net.ssl.HttpsURLConnection;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

import org.json.JSONObject;

/**
 * Storage, scanning, progress and cover cache for the Manga module.
 * Scans ONLY /storage/sdcard1/manga. Subfolders are series, loose files are
 * single-volume entries. Progress lives in SharedPreferences "tolino_manga".
 */
final class MangaStore {
    static final String TAG = "TOLINO_MANGA";
    static final File ROOT = new File("/storage/sdcard1/manga");
    private static final String PREFS = "tolino_manga";
    private static final String[] EXTS = {".cbz", ".cbr", ".zip", ".epub", ".pdf"};
    private static final String[] IMG_EXTS = {".jpg", ".jpeg", ".png", ".webp", ".gif", ".bmp"};
    private static final ExecutorService POOL = Executors.newCachedThreadPool();
    private static final int COVER_CACHE_BYTES = 4 * 1024 * 1024;
    private static final LruCache<String, Bitmap> COVER_CACHE = new LruCache<String, Bitmap>(COVER_CACHE_BYTES) {
        @Override
        protected int sizeOf(String key, Bitmap value) {
            return value == null ? 0 : value.getByteCount();
        }
    };

    static final int STATUS_UNREAD = 0;
    static final int STATUS_READING = 1;
    static final int STATUS_FINISHED = 2;

    static final class Volume {
        final File file;
        final String name;
        final String format;
        int totalPages;
        int page;

        Volume(File file, String name, String format) {
            this.file = file;
            this.name = name;
            this.format = format;
        }
    }

    static final class Series {
        final String id;
        final String title;
        final boolean folder;
        final ArrayList<Volume> volumes = new ArrayList<Volume>();
        String format = "CBZ";
        int totalPages;
        int readPages;
        int status = STATUS_UNREAD;
        int lastVolumeIndex = 0;
        long lastOpened = 0L;
        boolean library = false;

        int percent() {
            if (totalPages > 0) {
                int pct = (int) ((long) readPages * 100L / totalPages);
                if (pct < 0) pct = 0;
                if (pct > 100) pct = 100;
                return pct;
            }
            if (status == STATUS_FINISHED) return 100;
            return 0;
        }

        Series(String id, String title, boolean folder) {
            this.id = id;
            this.title = title;
            this.folder = folder;
        }

        int volumeNumber() {
            if (status == STATUS_UNREAD) return 1;
            return Math.max(0, Math.min(volumes.size() - 1, lastVolumeIndex)) + 1;
        }
    }

    private MangaStore() {}

    static boolean ensureRoot() {
        try {
            if (!ROOT.isDirectory()) {
                ROOT.mkdirs();
            }
            if (ROOT.isDirectory()) AniListStore.ensureConfigIfNeeded();
            return ROOT.isDirectory();
        } catch (Throwable t) {
            Log.w(TAG, "mkdir failed: " + t);
            return false;
        }
    }

    private static String safeMangaName(String name, String fallback) {
        String s = name == null ? "" : name.trim();
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c < 32 || c == 127 || c == '/' || c == '\\' || c == ':' || c == '*'
                    || c == '?' || c == '"' || c == '<' || c == '>' || c == '|') {
                sb.append('_');
            } else {
                sb.append(c);
            }
        }
        s = sb.toString();
        while (s.length() > 0 && (s.startsWith(".") || s.startsWith(" "))) {
            s = s.substring(1);
        }
        while (s.length() > 0 && (s.endsWith(".") || s.endsWith(" "))) {
            s = s.substring(0, s.length() - 1);
        }
        if (s.length() > 80) s = s.substring(0, 80);
        while (s.length() > 0 && (s.endsWith(".") || s.endsWith(" "))) {
            s = s.substring(0, s.length() - 1);
        }
        return s.length() > 0 ? s : fallback;
    }

    private static String chapterExtension(String sourceName) {
        String n = lower(sourceName);
        int dot = n.lastIndexOf('.');
        if (dot >= 0) {
            String ext = n.substring(dot);
            if (".cbz".equals(ext) || ".epub".equals(ext) || ".zip".equals(ext) || ".pdf".equals(ext)) {
                return ext;
            }
        }
        return ".cbz";
    }

    /** Destination file for an online chapter inside the local manga folder. */
    static File chapterTarget(String mangaTitle, String chapterTitle, String sourceName) {
        String dirName = safeMangaName(mangaTitle, "Manga");
        String fileName = safeMangaName(chapterTitle, "Chapter") + chapterExtension(sourceName);
        return new File(new File(ROOT, dirName), fileName);
    }

    /** Safe file base name for an online chapter title. */
    static String safeChapterName(String chapterTitle) {
        return safeMangaName(chapterTitle, "Chapter");
    }

    private static boolean isReaderChapter(File file) {
        if (!isSupported(file)) return false;
        return !lower(file.getName()).endsWith(".cbr");
    }

    /** Sorted readable chapter files in the same series folder as currentFile. */
    static ArrayList<File> seriesChapterFiles(File currentFile) {
        ArrayList<File> out = new ArrayList<File>();
        if (currentFile == null) return out;
        File dir = currentFile.getParentFile();
        if (dir == null || !dir.isDirectory()) return out;
        File parent = dir.getParentFile();
        if (parent == null || !parent.equals(ROOT)) return out;
        File[] children = dir.listFiles();
        if (children == null) return out;
        for (int i = 0; i < children.length; i++) {
            File c = children[i];
            if (c != null && !c.getName().startsWith(".") && isReaderChapter(c)) out.add(c);
        }
        Collections.sort(out, new Comparator<File>() {
            @Override
            public int compare(File a, File b) {
                return naturalCompare(a.getName(), b.getName());
            }
        });
        return out;
    }

    /** Next readable chapter in the same series folder, in reading order, or null. */
    static File nextChapterFile(File currentFile) {
        if (currentFile == null) return null;
        ArrayList<File> files = seriesChapterFiles(currentFile);
        String path = currentFile.getAbsolutePath();
        for (int i = 0; i < files.size(); i++) {
            if (path.equals(files.get(i).getAbsolutePath())) {
                return i + 1 < files.size() ? files.get(i + 1) : null;
            }
        }
        return null;
    }

    /** Finds a chapter saved in the local manga folder, or null when it is not there. */
    static File findChapter(String mangaTitle, String chapterTitle) {
        String dirName = safeMangaName(mangaTitle, "Manga");
        String base = safeMangaName(chapterTitle, "Chapter");
        File dir = new File(ROOT, dirName);
        String[] exts = {".cbz", ".epub", ".zip", ".pdf"};
        for (int i = 0; i < exts.length; i++) {
            File f = new File(dir, base + exts[i]);
            if (f.isFile() && f.length() > 0) return f;
        }
        return null;
    }

    /** Copies a downloaded chapter into the local manga folder and returns the new file. */
    static File importChapter(File source, String mangaTitle, String chapterTitle) {
        if (source == null || !source.isFile() || source.length() <= 0) return null;
        if (!ensureRoot()) return null;
        File dest = chapterTarget(mangaTitle, chapterTitle, source.getName());
        File dir = dest.getParentFile();
        if (dir == null) return null;
        if (!dir.isDirectory() && !dir.mkdirs() && !dir.isDirectory()) return null;
        try {
            if (dest.isFile() && dest.length() == source.length()) return dest;
            File tmp = new File(dir, "." + dest.getName() + ".tmp");
            FileInputStream in = null;
            FileOutputStream out = null;
            try {
                in = new FileInputStream(source);
                out = new FileOutputStream(tmp);
                byte[] buf = new byte[32768];
                int n;
                while ((n = in.read(buf)) > 0) {
                    out.write(buf, 0, n);
                }
                out.flush();
            } finally {
                try {
                    if (in != null) in.close();
                } catch (Throwable ignored) {
                }
                try {
                    if (out != null) out.close();
                } catch (Throwable ignored) {
                }
            }
            if (tmp.length() <= 0) {
                tmp.delete();
                return null;
            }
            if (dest.exists() && !dest.delete()) {
                tmp.delete();
                return null;
            }
            if (!tmp.renameTo(dest)) {
                tmp.delete();
                return null;
            }
            return dest;
        } catch (Throwable t) {
            Log.w(TAG, "import chapter failed: " + t);
            return null;
        }
    }

    /** Remembers the online file that a local chapter came from, so deleting the
     *  local chapter also removes the online copy. */
    static void linkOnlineChapter(Context context, File localFile, File onlineFile) {
        if (context == null || localFile == null || onlineFile == null) return;
        try {
            prefs(context).edit()
                    .putString("raku:file:" + localFile.getAbsolutePath(),
                            onlineFile.getAbsolutePath())
                    .apply();
        } catch (Throwable t) {
            Log.w(TAG, "link online chapter failed: " + t);
        }
    }

    /** Deletes the online copy linked to a local chapter, when it exists. */
    private static void deleteLinkedOnline(Context context, File localFile) {
        if (context == null || localFile == null) return;
        try {
            SharedPreferences p = prefs(context);
            String key = "raku:file:" + localFile.getAbsolutePath();
            String online = p.getString(key, null);
            if (online == null) return;
            File f = new File(online);
            if (f.isFile()) f.delete();
            p.edit().remove(key).apply();
        } catch (Throwable t) {
            Log.w(TAG, "delete linked online failed: " + t);
        }
    }

    static void runAsync(Runnable task) {
        try {
            POOL.execute(task);
        } catch (Throwable t) {
            Log.w(TAG, "async failed: " + t);
        }
    }

    private static SharedPreferences prefs(Context context) {
        return context.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    private static String lower(String s) {
        return s == null ? "" : s.toLowerCase(Locale.US);
    }

    static boolean isSupported(File file) {
        if (file == null || !file.isFile()) return false;
        String name = file.getName();
        if (name.startsWith(".")) return false;
        String n = lower(name);
        for (String ext : EXTS) {
            if (n.endsWith(ext)) return true;
        }
        return false;
    }

    private static String formatOf(String fileName) {
        String n = lower(fileName);
        if (n.endsWith(".pdf")) return "PDF";
        if (n.endsWith(".epub")) return "EPUB";
        return "CBZ";
    }

    private static boolean isImageEntry(String name) {
        if (name == null) return false;
        String n = lower(name);
        if (n.startsWith("__macosx/") || n.contains("/__macosx/")) return false;
        String base = n.substring(n.lastIndexOf('/') + 1);
        if (base.startsWith(".")) return false;
        for (String ext : IMG_EXTS) {
            if (n.endsWith(ext)) return true;
        }
        return false;
    }

    private static String stripExt(String name) {
        int dot = name.lastIndexOf('.');
        return dot > 0 ? name.substring(0, dot) : name;
    }

    private static String seriesIdFor(File file) {
        String abs = file.getAbsolutePath();
        File parent = file.getParentFile();
        if (parent != null && parent.getAbsolutePath().equals(ROOT.getAbsolutePath())) {
            return abs;
        }
        return parent != null ? parent.getAbsolutePath() : abs;
    }

    static ArrayList<Series> scan(Context context) {
        ensureRoot();
        ArrayList<Series> result = new ArrayList<Series>();
        try {
            File[] children = ROOT.listFiles();
            if (children == null) return result;
            for (File child : children) {
                if (child == null || child.getName().startsWith(".")) continue;
                if (child.isDirectory()) {
                    Series s = buildSeries(context, child);
                    if (s != null && (!s.volumes.isEmpty() || s.library)) result.add(s);
                } else if (isSupported(child)) {
                    Series s = buildSeries(context, child);
                    if (s != null) result.add(s);
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "scan failed: " + t);
        }
        Collections.sort(result, new Comparator<Series>() {
            @Override
            public int compare(Series a, Series b) {
                return naturalCompare(a.title, b.title);
            }
        });
        return result;
    }

    static Series loadSeries(Context context, String id) {
        if (id == null) return null;
        File file = new File(id);
        if (!file.exists()) return null;
        if (file.isDirectory()) {
            Series s = buildSeries(context, file);
            return (s != null && (!s.volumes.isEmpty() || s.library)) ? s : null;
        }
        return isSupported(file) ? buildSeries(context, file) : null;
    }

    private static Series buildSeries(Context context, File f) {
        SharedPreferences p = prefs(context);
        Series s = new Series(f.getAbsolutePath(), f.isDirectory() ? f.getName() : stripExt(f.getName()), f.isDirectory());
        s.library = f.isDirectory() && readLibraryInfo(f) != null;
        ArrayList<File> files = new ArrayList<File>();
        if (f.isDirectory()) {
            File[] children = f.listFiles();
            if (children == null) return null;
            for (File c : children) {
                if (c != null && !c.getName().startsWith(".") && isSupported(c)) files.add(c);
            }
        } else if (isSupported(f)) {
            files.add(f);
        }
        if (files.isEmpty()) {
            if (!s.library) return null;
            s.format = "ONLINE";
            s.status = STATUS_UNREAD;
            return s;
        }
        Collections.sort(files, new Comparator<File>() {
            @Override
            public int compare(File a, File b) {
                return naturalCompare(a.getName(), b.getName());
            }
        });

        String lastPath = p.getString("last:" + s.id, null);
        s.lastOpened = p.getLong("opened:" + s.id, 0L);
        boolean anyProgress = false;
        boolean allDone = true;
        for (int i = 0; i < files.size(); i++) {
            File vf = files.get(i);
            Volume v = new Volume(vf, stripExt(vf.getName()), formatOf(vf.getName()));
            if (i == 0) s.format = v.format;
            String key = vf.getAbsolutePath();
            v.page = p.getInt("page:" + key, 0);
            int storedTotal = p.getInt("total:" + key, 0);
            int total = storedTotal;
            // Page counts are cached by file length + mtime so a scan does not
            // reopen every archive again on each resume.
            String sigKey = "pagesig:" + key;
            String sig = vf.length() + "|" + vf.lastModified();
            boolean cached = storedTotal > 0 && sig.equals(p.getString(sigKey, null));
            if (!cached) {
                if ("CBZ".equals(v.format) || "EPUB".equals(v.format) || "PDF".equals(v.format)) {
                    int actual = countPages(vf, v.format);
                    if (actual > 0) total = actual;
                }
                if (total <= 0) {
                    total = countPages(vf, v.format);
                    if (total > 0) p.edit().putInt("total:" + key, total).apply();
                } else if (total != storedTotal) {
                    // Page list changed (for example the cover page is not counted).
                    if (storedTotal > total && v.page > 0) {
                        v.page -= (storedTotal - total);
                        if (v.page < 0) v.page = 0;
                    }
                    if (v.page > total) v.page = total;
                    p.edit().putInt("total:" + key, total).putInt("page:" + key, v.page).apply();
                }
                if (total > 0) {
                    p.edit().putString(sigKey, sig).apply();
                }
            }
            v.totalPages = total;
            if (v.totalPages > 0 && v.page > v.totalPages) v.page = v.totalPages;
            if (v.page > 0) anyProgress = true;
            boolean done = v.totalPages > 0 && v.page >= v.totalPages;
            if (!done) allDone = false;
            s.totalPages += v.totalPages;
            if (v.totalPages > 0) {
                s.readPages += Math.min(v.page, v.totalPages);
            } else if (v.page > 0) {
                s.readPages += v.page;
            }
            if (lastPath != null && lastPath.equals(key)) s.lastVolumeIndex = i;
            s.volumes.add(v);
        }
        if (!anyProgress) {
            s.status = STATUS_UNREAD;
        } else if (allDone) {
            s.status = STATUS_FINISHED;
        } else {
            s.status = STATUS_READING;
        }
        return s;
    }

    static void markOpened(Context context, File file, int lastPage) {
        if (context == null || file == null) return;
        try {
            SharedPreferences p = prefs(context);
            String key = file.getAbsolutePath();
            int cur = p.getInt("page:" + key, 0);
            int total = p.getInt("total:" + key, 0);
            if (total <= 0) {
                total = countPages(file, formatOf(file.getName()));
                if (total > 0) p.edit().putInt("total:" + key, total).apply();
            }
            int page = lastPage > 0 ? lastPage : (cur > 0 ? cur : 1);
            if (total > 0 && page > total) page = total;
            p.edit()
                    .putInt("page:" + key, page)
                    .putString("last:" + seriesIdFor(file), key)
                    .putLong("opened:" + seriesIdFor(file), System.currentTimeMillis())
                    .apply();
        } catch (Throwable t) {
            Log.w(TAG, "save progress failed: " + t);
        }
    }

    /** Marks a volume as read (page = total) or unread (page = 0). */
    static void setVolumeRead(Context context, File file, int totalPages, boolean read) {
        if (context == null || file == null) return;
        try {
            int total = totalPages;
            if (total <= 0) total = countPages(file, formatOf(file.getName()));
            if (total <= 0) total = 1;
            int page = read ? total : 0;
            SharedPreferences.Editor ed = prefs(context).edit();
            String key = file.getAbsolutePath();
            ed.putInt("page:" + key, page).putInt("total:" + key, total);
            if (!read) {
                String lastKey = "last:" + seriesIdFor(file);
                if (key.equals(prefs(context).getString(lastKey, null))) {
                    ed.remove(lastKey);
                }
            }
            ed.apply();
        } catch (Throwable t) {
            Log.w(TAG, "set volume read failed: " + t);
        }
    }

    /** Deletes one volume file and its progress; removes an empty series folder. */
    static boolean deleteVolume(Context context, File file) {
        if (context == null || file == null || !file.isFile()) return false;
        try {
            File parent = file.getParentFile();
            boolean folder = parent != null && parent.isDirectory()
                    && parent.getParentFile() != null && parent.getParentFile().equals(ROOT);
            String seriesId = seriesIdFor(file);
            if (!file.delete()) return false;
            deleteProgress(context, file);
            deleteLinkedOnline(context, file);
            removeLastIf(context, seriesId, file.getAbsolutePath());
            if (folder) removeEmptySeries(context, parent);
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "delete volume failed: " + t);
            return false;
        }
    }

    /** Deletes a whole series: its folder and files, or one loose file, plus progress and cover cache. */
    static boolean deleteSeries(Context context, Series s) {
        if (context == null || s == null || s.id == null) return false;
        File target = new File(s.id);
        if (!target.exists()) return false;
        File cached = coverFile(context, s);
        try {
            if (target.isDirectory() && isLibrarySeries(s)) {
                for (int i = 0; i < s.volumes.size(); i++) {
                    Volume v = s.volumes.get(i);
                    deleteProgress(context, v.file);
                    deleteLinkedOnline(context, v.file);
                    if (v.file != null && v.file.isFile()) v.file.delete();
                }
                prefs(context).edit().remove("last:" + s.id).apply();
                Log.i(TAG, "deleted downloaded chapters for " + s.title
                        + " left=" + downloadedChapterCount(target));
                return downloadedChapterCount(target) == 0;
            }
            for (int i = 0; i < s.volumes.size(); i++) {
                deleteProgress(context, s.volumes.get(i).file);
                deleteLinkedOnline(context, s.volumes.get(i).file);
            }
            if (cached != null && cached.exists()) cached.delete();
            prefs(context).edit().remove("last:" + s.id).apply();
            if (target.isDirectory()) deleteRecursive(target);
            else target.delete();
            Log.i(TAG, "delete series " + s.title + " ok=" + !target.exists());
            return !target.exists();
        } catch (Throwable t) {
            Log.w(TAG, "delete series failed: " + t);
            return !target.exists();
        }
    }

    /** Lightweight progress update from the reader: page is 1-based. */
    static void savePage(Context context, File file, int page) {
        if (context == null || file == null || page <= 0) return;
        try {
            String key = file.getAbsolutePath();
            prefs(context).edit()
                    .putInt("page:" + key, page)
                    .putString("last:" + seriesIdFor(file), key)
                    .putLong("opened:" + seriesIdFor(file), System.currentTimeMillis())
                    .apply();
        } catch (Throwable t) {
            Log.w(TAG, "save page failed: " + t);
        }
    }

    static int savedPage(Context context, File file) {
        if (context == null || file == null) return 0;
        try {
            return prefs(context).getInt("page:" + file.getAbsolutePath(), 0);
        } catch (Throwable t) {
            return 0;
        }
    }

    /** Total comic pages: reading pages in a CBZ/ZIP/EPUB archive, page count in a PDF. */
    static int countPages(File file, String format) {
        if (file == null || !file.isFile()) return 0;
        try {
            return countArchivePages(file);
        } catch (Throwable t) {
            return 0;
        }
    }

    private static int countArchivePages(File file) {
        MangaPages.Archive archive = null;
        try {
            archive = MangaPages.open(file);
            return archive == null ? 0 : archive.pageCount();
        } catch (Throwable t) {
            return 0;
        } finally {
            if (archive != null) archive.close();
        }
    }

    private static int countPdfPages(File file) {
        byte[] data = null;
        try {
            long len = file.length();
            if (len <= 0) return 0;
            int cap = 1024 * 1024;
            if (len <= cap * 2) {
                data = readFully(file, 0, (int) len);
            } else {
                byte[] head = readFully(file, 0, cap);
                byte[] tail = readFully(file, len - cap, cap);
                data = new byte[head.length + tail.length];
                System.arraycopy(head, 0, data, 0, head.length);
                System.arraycopy(tail, 0, data, head.length, tail.length);
            }
        } catch (Throwable t) {
            return 0;
        }
        if (data == null) return 0;
        int maxCount = 0;
        int pageObjs = 0;
        for (int i = 0; i + 5 < data.length; i++) {
            if (data[i] != '/') continue;
            if (matches(data, i, "/Count")) {
                int j = i + 6;
                while (j < data.length && isWs(data[j])) j++;
                int val = 0;
                int digits = 0;
                while (j < data.length && data[j] >= '0' && data[j] <= '9' && digits < 7) {
                    val = val * 10 + (data[j] - '0');
                    j++;
                    digits++;
                }
                if (digits > 0 && val > maxCount) maxCount = val;
            } else if (matches(data, i, "/Type")) {
                int j = i + 5;
                while (j < data.length && isWs(data[j])) j++;
                if (matches(data, j, "/Page")
                        && (j + 5 >= data.length || !isNameChar(data[j + 5]))) {
                    pageObjs++;
                }
            }
        }
        if (maxCount > 0) return maxCount;
        return pageObjs;
    }

    private static boolean matches(byte[] data, int off, String token) {
        if (off < 0 || off + token.length() > data.length) return false;
        for (int k = 0; k < token.length(); k++) {
            if (data[off + k] != (byte) token.charAt(k)) return false;
        }
        return true;
    }

    private static boolean isWs(byte b) {
        return b == ' ' || b == '\n' || b == '\r' || b == '\t';
    }

    private static boolean isNameChar(byte b) {
        return (b >= 'a' && b <= 'z') || (b >= 'A' && b <= 'Z') || (b >= '0' && b <= '9') || b == '_';
    }

    private static byte[] readFully(File file, long offset, int length) throws Exception {
        FileInputStream in = new FileInputStream(file);
        try {
            long skipped = 0;
            while (skipped < offset) {
                long s = in.skip(offset - skipped);
                if (s <= 0) break;
                skipped += s;
            }
            byte[] buf = new byte[length];
            int total = 0;
            while (total < length) {
                int r = in.read(buf, total, length - total);
                if (r < 0) break;
                total += r;
            }
            if (total == length) return buf;
            byte[] out = new byte[total];
            System.arraycopy(buf, 0, out, 0, total);
            return out;
        } finally {
            try { in.close(); } catch (Throwable ignored) {}
        }
    }

    // ---- cover cache ----

    private static String sha1(String s) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-1");
            byte[] d = md.digest(s.getBytes("UTF-8"));
            StringBuilder sb = new StringBuilder();
            for (byte b : d) sb.append(String.format(Locale.US, "%02x", b));
            return sb.toString();
        } catch (Throwable t) {
            return Integer.toHexString(s.hashCode());
        }
    }

    static File seriesCoverFile(Series s) {
        if (s == null || !s.folder || s.id == null) return null;
        File dir = new File(s.id);
        if (!dir.isDirectory()) return null;
        if (sourceRemoved(dir)) return null;
        File png = new File(dir, COVER_FILE);
        if (png.isFile() && png.length() > 0) return png;
        File jpg = new File(dir, ANILIST_COVER_FILE);
        if (jpg.isFile() && jpg.length() > 0) return jpg;
        return null;
    }

    static File coverFile(Context context, Series s) {
        if (context == null || s == null) return null;
        if (!s.folder && s.volumes.isEmpty()) return null;
        Volume first = s.volumes.isEmpty() ? null : s.volumes.get(0);
        String key = s.id + "|v6|" + (first == null || first.file == null
                ? "n" : first.file.length() + "|" + first.file.lastModified());
        File local = seriesCoverFile(s);
        if (local != null && local.isFile()) {
            key += "|c" + local.getName() + "|" + local.length() + "|" + local.lastModified();
        } else {
            String src = s.folder ? coverSource(new File(s.id)) : "";
            key += src.length() > 0 ? "|r" + src : "|n";
        }
        File dir = new File(context.getCacheDir(), "manga_covers");
        if (!dir.exists()) dir.mkdirs();
        return new File(dir, sha1(key) + ".png");
    }

    static Bitmap decodeCover(Context context, Series s) {
        File f = coverFile(context, s);
        if (f == null || !f.exists()) return null;
        String cacheKey = f.getAbsolutePath() + "|" + f.length() + "|" + f.lastModified();
        Bitmap cached = coverCacheGet(cacheKey);
        if (cached != null && !cached.isRecycled()) return cached;
        try {
            Bitmap bmp = BitmapFactory.decodeFile(f.getAbsolutePath());
            if (bmp != null) coverCachePut(cacheKey, bmp);
            return bmp;
        } catch (Throwable t) {
            return null;
        }
    }

    private static Bitmap coverCacheGet(String key) {
        synchronized (COVER_CACHE) {
            return COVER_CACHE.get(key);
        }
    }

    private static void coverCachePut(String key, Bitmap bmp) {
        synchronized (COVER_CACHE) {
            COVER_CACHE.put(key, bmp);
        }
    }

    /** Decodes an image file with inSampleSize so no side is larger than maxDim. */
    private static Bitmap decodeSampledFile(File file, int maxDim) {
        if (file == null || !file.isFile()) return null;
        String path = file.getAbsolutePath();
        BitmapFactory.Options bounds = new BitmapFactory.Options();
        bounds.inJustDecodeBounds = true;
        BitmapFactory.decodeFile(path, bounds);
        int w = bounds.outWidth;
        int h = bounds.outHeight;
        if (w <= 0 || h <= 0) return null;
        int sample = 1;
        int largest = Math.max(w, h);
        while (largest / sample > maxDim) sample *= 2;
        BitmapFactory.Options opts = new BitmapFactory.Options();
        opts.inSampleSize = sample;
        opts.inPreferredConfig = Bitmap.Config.ARGB_8888;
        return BitmapFactory.decodeFile(path, opts);
    }

    /**
     * Decodes the saved original cover for the sleep screen. Falls back to the
     * generated display cover when the series has no saved cover file.
     */
    static Bitmap sleepCoverBitmap(Context context, String seriesId, int maxW, int maxH) {
        if (context == null || seriesId == null) return null;
        File dir = new File(seriesId);
        File source = null;
        try {
            if (dir.isDirectory()) {
                Series s = new Series(seriesId, dir.getName(), true);
                source = seriesCoverFile(s);
                if (source == null) {
                    Series full = loadSeries(context, seriesId);
                    if (full != null) {
                        ensureCover(context, full);
                        File cache = coverFile(context, full);
                        if (cache != null && cache.isFile() && cache.length() > 0) source = cache;
                    }
                }
            } else if (dir.isFile()) {
                Series full = loadSeries(context, seriesId);
                if (full != null) {
                    File cache = coverFile(context, full);
                    if (cache == null || !cache.isFile() || cache.length() == 0) {
                        ensureCover(context, full);
                        cache = coverFile(context, full);
                    }
                    if (cache != null && cache.isFile() && cache.length() > 0) source = cache;
                }
            }
            if (source == null || !source.isFile() || source.length() == 0) return null;
            return decodeHighResCover(source, Math.max(1, maxW), Math.max(1, maxH));
        } catch (Throwable t) {
            Log.w(TAG, "sleep cover load failed: " + t);
            return null;
        }
    }

    /** Decodes a cover scaled down to fit maxW x maxH without upscaling. */
    private static Bitmap decodeHighResCover(File file, int maxW, int maxH) {
        try {
            String path = file.getAbsolutePath();
            BitmapFactory.Options bounds = new BitmapFactory.Options();
            bounds.inJustDecodeBounds = true;
            BitmapFactory.decodeFile(path, bounds);
            int w = bounds.outWidth;
            int h = bounds.outHeight;
            if (w <= 0 || h <= 0) return null;
            int targetW = w;
            int targetH = h;
            if (w > maxW || h > maxH) {
                float scale = Math.min((float) maxW / (float) w, (float) maxH / (float) h);
                targetW = Math.max(1, Math.round(w * scale));
                targetH = Math.max(1, Math.round(h * scale));
            }
            int sample = 1;
            while (w / (sample * 2) >= targetW && h / (sample * 2) >= targetH) sample *= 2;
            BitmapFactory.Options opts = new BitmapFactory.Options();
            opts.inSampleSize = sample;
            opts.inPreferredConfig = Bitmap.Config.RGB_565;
            Bitmap bmp = BitmapFactory.decodeFile(path, opts);
            if (bmp == null) return null;
            if (bmp.getWidth() == targetW && bmp.getHeight() == targetH) return bmp;
            Bitmap scaled = Bitmap.createScaledBitmap(bmp, targetW, targetH, true);
            if (scaled != null && scaled != bmp) {
                bmp.recycle();
                return scaled;
            }
            return bmp;
        } catch (Throwable t) {
            Log.w(TAG, "sleep cover decode failed: " + t);
            return null;
        }
    }

    /** Extracts the first page of the first volume as a grayscale PNG. Runs off the UI thread. */
    static synchronized boolean ensureCover(Context context, Series s) {
        if (context == null || s == null) return false;
        if (s.volumes.isEmpty()) {
            if (!s.folder) return false;
            File out0 = coverFile(context, s);
            if (out0 != null && out0.exists() && out0.length() > 0) return true;
            File localOnly = seriesCoverFile(s);
            if (localOnly == null) return false;
            Bitmap bmp = null;
            Bitmap gray = null;
            try {
                bmp = decodeSampledFile(localOnly, 960);
                if (bmp != null) {
                    gray = toGrayscale(bmp, 480);
                    if (gray != null && writeCoverPng(out0, gray)) return true;
                }
            } catch (Throwable t) {
                Log.w(TAG, "local cover decode failed: " + t);
            } finally {
                if (bmp != null && !bmp.isRecycled()) bmp.recycle();
                if (gray != null && !gray.isRecycled()) gray.recycle();
            }
            return false;
        }
        File out = coverFile(context, s);
        if (out == null) return false;
        if (out.exists() && out.length() > 0) return true;
        File localCover = seriesCoverFile(s);
        if (localCover != null && localCover.isFile() && localCover.length() > 0) {
            Bitmap bmp = null;
            Bitmap gray = null;
            try {
                bmp = decodeSampledFile(localCover, 960);
                if (bmp != null) {
                    gray = toGrayscale(bmp, 480);
                    if (gray != null && writeCoverPng(out, gray)) return true;
                }
            } catch (Throwable t) {
                Log.w(TAG, "local cover decode failed: " + t);
            } finally {
                if (bmp != null && !bmp.isRecycled()) bmp.recycle();
                if (gray != null && !gray.isRecycled()) gray.recycle();
            }
        }
        Volume first = s.volumes.get(0);
        if ("PDF".equals(first.format)) return ensurePdfCover(first.file, out);
        if (!"CBZ".equals(first.format) && !"EPUB".equals(first.format)) return false;
        MangaPages.Archive archive = null;
        try {
            archive = MangaPages.open(first.file);
            if (archive == null) return false;
            ArrayList<String> images = new ArrayList<String>();
            if (archive.coverEntry != null) images.add(archive.coverEntry);
            for (String name : archive.entries) {
                if (!images.contains(name)) images.add(name);
            }
            ZipFile zip = archive.zip;
            int tried = 0;
            for (int i = 0; i < images.size() && tried < 5; i++) {
                ZipEntry e = zip.getEntry(images.get(i));
                if (e == null) continue;
                if (e.getSize() > 0 && e.getSize() < 1024) continue;
                tried++;
                Bitmap bmp = decodeFirstPage(zip, e);
                if (bmp == null) continue;
                Bitmap gray = toGrayscale(bmp, 480);
                if (!bmp.isRecycled()) bmp.recycle();
                if (gray == null) continue;
                try {
                    if (writeCoverPng(out, gray)) return true;
                } finally {
                    try { gray.recycle(); } catch (Throwable ignored) {}
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "cover extract failed: " + t);
        } finally {
            if (archive != null) archive.close();
        }
        return false;
    }

    private static boolean writeCoverPng(File out, Bitmap gray) {
        if (out == null || gray == null) return false;
        File tmp = null;
        FileOutputStream fos = null;
        try {
            tmp = File.createTempFile("cover", ".tmp", out.getParentFile());
            fos = new FileOutputStream(tmp);
            gray.compress(Bitmap.CompressFormat.PNG, 100, fos);
            fos.flush();
            fos.close();
            fos = null;
            if (!tmp.renameTo(out)) {
                if (out.exists()) out.delete();
                if (!tmp.renameTo(out)) {
                    tmp.delete();
                    return false;
                }
            }
            return out.exists() && out.length() > 0;
        } catch (Throwable t) {
            Log.w(TAG, "cover write failed: " + t);
            if (tmp != null) tmp.delete();
            return false;
        } finally {
            if (fos != null) try { fos.close(); } catch (Throwable ignored) {}
        }
    }

    static final String COVER_FILE = ".cover.png";
    static final String ANILIST_COVER_FILE = "cover.jpg";
    private static final String COVER_URL_FILE = ".coverurl";
    private static final String COVER_SOURCE_FILE = ".coversource";
    static final String COVER_SOURCE_ANILIST = "anilist";
    static final String COVER_SOURCE_MAIN = "source";
    static final String COVER_SOURCE_REMOVED = "removed";
    private static final String COVER_ORIG_MARKER = ".coverorig";
    private static final String COVER_REMOVED_MARKER = ".coverremoved";
    private static final String RAKU_DB = "/storage/sdcard1/koreader/rakuyomi/database.db";
    private static final int MAX_COVER_BYTES = 16 * 1024 * 1024;

    static File seriesDirForTitle(String mangaTitle) {
        return new File(ROOT, safeMangaName(mangaTitle, "Manga"));
    }

    // ---- library entries ----

    private static final String LIBRARY_META_FILE = ".raku.json";

    static final class LibraryInfo {
        final String sourceId;
        final String mangaId;
        final String title;
        final String coverUrl;

        LibraryInfo(String sourceId, String mangaId, String title, String coverUrl) {
            this.sourceId = sourceId;
            this.mangaId = mangaId;
            this.title = title;
            this.coverUrl = coverUrl;
        }
    }

    /** Reads the online link for a manga folder, or null when it is not in the library. */
    static LibraryInfo readLibraryInfo(File dir) {
        if (dir == null || !dir.isDirectory()) return null;
        try {
            File f = new File(dir, LIBRARY_META_FILE);
            if (!f.isFile() || f.length() <= 0) return null;
            byte[] data = readFully(f, 0, (int) Math.min(f.length(), 8192L));
            if (data == null || data.length == 0) return null;
            JSONObject o = new JSONObject(new String(data, "UTF-8"));
            String sid = o.optString("source_id", "").trim();
            String mid = o.optString("manga_id", "").trim();
            if (sid.length() == 0 || mid.length() == 0) return null;
            String title = o.optString("title", "").trim();
            String cover = o.optString("cover_url", "").trim();
            return new LibraryInfo(sid, mid, title, cover);
        } catch (Throwable t) {
            return null;
        }
    }

    private static boolean writeLibraryMeta(File dir, String title, String sourceId,
            String mangaId, String coverUrl) {
        if (dir == null || !dir.isDirectory() || sourceId == null || mangaId == null) return false;
        try {
            LibraryInfo old = readLibraryInfo(dir);
            String cover = coverUrl == null ? "" : coverUrl.trim();
            if (cover.length() == 0 && old != null && old.coverUrl != null) cover = old.coverUrl;
            JSONObject o = new JSONObject();
            o.put("source_id", sourceId);
            o.put("manga_id", mangaId);
            o.put("title", title == null ? "" : title);
            o.put("cover_url", cover);
            File f = new File(dir, LIBRARY_META_FILE);
            File tmp = new File(dir, "." + LIBRARY_META_FILE + ".tmp");
            FileOutputStream out = null;
            try {
                out = new FileOutputStream(tmp);
                out.write(o.toString().getBytes("UTF-8"));
                out.flush();
            } finally {
                if (out != null) try { out.close(); } catch (Throwable ignored) {}
            }
            if (f.exists()) f.delete();
            if (!tmp.renameTo(f)) {
                tmp.delete();
                return false;
            }
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "write library meta failed: " + t);
            return false;
        }
    }

    static LibraryInfo libraryInfoForSeries(Series s) {
        if (s == null || !s.folder) return null;
        return readLibraryInfo(new File(s.id));
    }

    static boolean isLibrarySeries(Series s) {
        return s != null && s.folder && readLibraryInfo(new File(s.id)) != null;
    }

    private static boolean isLibraryDir(File dir) {
        return dir != null && readLibraryInfo(dir) != null;
    }

    /** Finds the local manga folder linked to an online source and manga id. */
    static File findLibraryDir(Context context, String sourceId, String mangaId) {
        if (sourceId == null || mangaId == null) return null;
        try {
            ensureRoot();
            File[] children = ROOT.listFiles();
            if (children == null) return null;
            for (File c : children) {
                if (c == null || !c.isDirectory()) continue;
                LibraryInfo info = readLibraryInfo(c);
                if (info != null && sourceId.equals(info.sourceId) && mangaId.equals(info.mangaId)) {
                    return c;
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "find library dir failed: " + t);
        }
        return null;
    }

    /** Adds a manga to the library without downloading chapters. */
    static boolean saveLibraryEntry(Context context, String title, String sourceId,
            String mangaId, String coverUrl) {
        if (sourceId == null || sourceId.trim().length() == 0
                || mangaId == null || mangaId.trim().length() == 0) return false;
        String name = title == null ? "" : title.trim();
        if (name.length() == 0) name = "Manga";
        if (!ensureRoot()) return false;
        File dir = seriesDirForTitle(name);
        if (!dir.isDirectory() && !dir.mkdirs() && !dir.isDirectory()) return false;
        boolean ok = writeLibraryMeta(dir, name, sourceId.trim(), mangaId.trim(), coverUrl);
        if (ok && coverUrl != null && coverUrl.trim().length() > 0) {
            rememberCoverUrlInDir(dir, coverUrl.trim());
        }
        return ok;
    }

    /** Number of downloaded chapter files in a manga folder. */
    static int downloadedChapterCount(File dir) {
        if (dir == null || !dir.isDirectory()) return 0;
        try {
            File[] children = dir.listFiles();
            if (children == null) return 0;
            int n = 0;
            for (File c : children) {
                if (c != null && !c.getName().startsWith(".") && isSupported(c)) n++;
            }
            return n;
        } catch (Throwable t) {
            return 0;
        }
    }

    static boolean hasDownloadedChapters(File dir) {
        return downloadedChapterCount(dir) > 0;
    }

    /** Removes the library entry when no chapters are downloaded. */
    static boolean removeLibraryEntry(Context context, Series s) {
        if (s == null || !s.folder) return false;
        File dir = new File(s.id);
        if (!dir.isDirectory()) return false;
        if ((s.volumes != null && !s.volumes.isEmpty()) || hasDownloadedChapters(dir)) return false;
        return removeLibraryEntryByDir(context, dir);
    }

    static boolean removeLibraryEntryByDir(Context context, File dir) {
        if (dir == null || !dir.isDirectory()) return false;
        if (hasDownloadedChapters(dir)) return false;
        try {
            if (context != null) prefs(context).edit().remove("last:" + dir.getAbsolutePath()).apply();
            deleteRecursive(dir);
            Log.i(TAG, "removed library entry " + dir.getName());
            return !dir.exists();
        } catch (Throwable t) {
            Log.w(TAG, "remove library entry failed: " + t);
            return false;
        }
    }

    /** Saves the online cover URL next to the series folder. */
    static void rememberCoverUrl(String mangaTitle, String coverUrl) {
        if (mangaTitle == null || coverUrl == null) return;
        String url = coverUrl.trim();
        if (url.length() == 0) return;
        try {
            File dir = seriesDirForTitle(mangaTitle);
            if (dir.isDirectory()) rememberCoverUrlInDir(dir, url);
        } catch (Throwable t) {
            Log.w(TAG, "remember cover url failed: " + t);
        }
    }

    private static void rememberCoverUrlInDir(File dir, String url) {
        if (dir == null || !dir.isDirectory() || url == null) return;
        try {
            File f = new File(dir, COVER_URL_FILE);
            if (f.isFile() && f.length() > 0) {
                byte[] old = readFully(f, 0, (int) Math.min(f.length(), 4096L));
                String prev = old == null ? "" : new String(old, "UTF-8").trim();
                if (url.equals(prev)) return;
            }
            File tmp = new File(dir, "." + COVER_URL_FILE + ".tmp");
            FileOutputStream out = null;
            try {
                out = new FileOutputStream(tmp);
                out.write(url.getBytes("UTF-8"));
                out.flush();
            } finally {
                if (out != null) try { out.close(); } catch (Throwable ignored) {}
            }
            if (f.exists()) f.delete();
            if (!tmp.renameTo(f)) tmp.delete();
        } catch (Throwable t) {
            Log.w(TAG, "remember cover url failed: " + t);
        }
    }

    private static String readCoverUrlFromDir(File dir) {
        if (dir == null) return null;
        try {
            File f = new File(dir, COVER_URL_FILE);
            if (!f.isFile() || f.length() <= 0) return null;
            byte[] data = readFully(f, 0, (int) Math.min(f.length(), 4096L));
            if (data == null) return null;
            String s = new String(data, "UTF-8").trim();
            return s.length() > 0 ? s : null;
        } catch (Throwable t) {
            return null;
        }
    }

    /** Reads a copy of the rakuyomi database with newer STRICT words removed,
     *  so the old SQLite in Android 4.4 can open it. */
    private static boolean copyDatabaseForLookup(Context context, File dest) {
        FileInputStream in = null;
        FileOutputStream out = null;
        try {
            File src = new File(RAKU_DB);
            if (!src.isFile()) return false;
            byte[] data = readFully(src, 0, (int) src.length());
            if (data == null || data.length == 0) return false;
            for (int i = 0; i + 6 <= data.length; i++) {
                if (data[i] == 'S' && data[i + 1] == 'T' && data[i + 2] == 'R'
                        && data[i + 3] == 'I' && data[i + 4] == 'C' && data[i + 5] == 'T') {
                    for (int k = 0; k < 6; k++) data[i + k] = ' ';
                    i += 5;
                }
            }
            out = new FileOutputStream(dest);
            out.write(data);
            out.flush();
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "database copy failed: " + t);
            return false;
        } finally {
            if (in != null) try { in.close(); } catch (Throwable ignored) {}
            if (out != null) try { out.close(); } catch (Throwable ignored) {}
        }
    }

    private static String lookupCoverUrlFromDb(Context context, String title) {
        if (context == null || title == null || title.trim().length() == 0) return null;
        File tmp = new File(context.getCacheDir(), "raku_cover_lookup.db");
        SQLiteDatabase db = null;
        Cursor c = null;
        try {
            if (!copyDatabaseForLookup(context, tmp)) return null;
            db = SQLiteDatabase.openDatabase(tmp.getAbsolutePath(), null,
                    SQLiteDatabase.OPEN_READONLY);
            String t = title.trim();
            c = db.rawQuery("SELECT cover_url FROM manga_informations WHERE lower(title) = lower(?)"
                    + " AND cover_url IS NOT NULL AND cover_url != '' LIMIT 1", new String[]{t});
            if (c.moveToFirst()) {
                String u = c.getString(0);
                if (u != null && u.trim().length() > 0) return u.trim();
            }
            c.close();
            c = db.rawQuery("SELECT cover_url FROM manga_details WHERE lower(title) = lower(?)"
                    + " AND cover_url IS NOT NULL AND cover_url != '' LIMIT 1", new String[]{t});
            if (c.moveToFirst()) {
                String u = c.getString(0);
                if (u != null && u.trim().length() > 0) return u.trim();
            }
        } catch (Throwable t) {
            Log.w(TAG, "cover url lookup failed: " + t);
        } finally {
            if (c != null) try { c.close(); } catch (Throwable ignored) {}
            if (db != null) try { db.close(); } catch (Throwable ignored) {}
            try { tmp.delete(); } catch (Throwable ignored) {}
        }
        return null;
    }

    /** Cover URL saved for this series, or the online database copy as a fallback. */
    static String coverUrlForSeries(Context context, Series s) {
        if (s == null) return null;
        File dir = s.folder ? new File(s.id) : null;
        String url = readCoverUrlFromDir(dir);
        if (url == null && dir != null) {
            LibraryInfo info = readLibraryInfo(dir);
            if (info != null && info.coverUrl != null && info.coverUrl.trim().length() > 0) {
                url = info.coverUrl.trim();
            }
        }
        if (url == null) url = lookupCoverUrlFromDb(context, s.title);
        if (url != null && dir != null && dir.isDirectory()) rememberCoverUrlInDir(dir, url);
        return url;
    }

    /** Remembers which cover source the user picked: anilist, source or removed. */
    static String coverSource(File dir) {
        if (dir == null) return "";
        try {
            File f = new File(dir, COVER_SOURCE_FILE);
            if (f.isFile() && f.length() > 0) {
                byte[] data = readFully(f, 0, (int) Math.min(f.length(), 64L));
                if (data != null) {
                    String s = new String(data, "UTF-8").trim();
                    if (s.length() > 0) return s;
                }
            }
            if (new File(dir, COVER_REMOVED_MARKER).isFile()) return COVER_SOURCE_REMOVED;
            if (new File(dir, COVER_ORIG_MARKER).isFile()) return COVER_SOURCE_MAIN;
        } catch (Throwable ignored) {
        }
        return "";
    }

    private static boolean sourceRemoved(File dir) {
        return COVER_SOURCE_REMOVED.equals(coverSource(dir));
    }

    private static void setCoverSource(File dir, String source) {
        if (dir == null || !dir.isDirectory()) return;
        try {
            AniListStore.writeBytes(new File(dir, COVER_SOURCE_FILE),
                    (source == null ? "" : source).getBytes("UTF-8"));
            File legacyRemoved = new File(dir, COVER_REMOVED_MARKER);
            if (legacyRemoved.isFile()) legacyRemoved.delete();
            File legacyOrig = new File(dir, COVER_ORIG_MARKER);
            if (legacyOrig.isFile()) legacyOrig.delete();
        } catch (Throwable t) {
            Log.w(TAG, "cover source marker failed: " + t);
        }
    }

    /** Saves the AniList cover image as cover.jpg and makes it the active cover. */
    static synchronized boolean saveAniListCover(File dir, String mangaTitle, String coverUrl) {
        if (dir == null || !dir.isDirectory() || coverUrl == null) return false;
        String url = coverUrl.trim();
        if (url.length() == 0) return false;
        try {
            byte[] data = fetchCoverBytes(url);
            if (data == null || data.length == 0) {
                Log.w(TAG, "AniList cover download failed for " + mangaTitle + " url=" + url);
                return false;
            }
            BitmapFactory.Options bounds = new BitmapFactory.Options();
            bounds.inJustDecodeBounds = true;
            BitmapFactory.decodeByteArray(data, 0, data.length, bounds);
            if (bounds.outWidth <= 0 || bounds.outHeight <= 0) {
                Log.w(TAG, "AniList cover decode failed for " + mangaTitle
                        + " bytes=" + data.length);
                return false;
            }
            if (!AniListStore.writeBytes(new File(dir, ANILIST_COVER_FILE), data)) {
                return false;
            }
            File legacyPng = new File(dir, COVER_FILE);
            if (legacyPng.isFile()) legacyPng.delete();
            setCoverSource(dir, COVER_SOURCE_ANILIST);
            Log.i(TAG, "AniList cover saved for " + mangaTitle);
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "AniList cover save failed for " + mangaTitle + ": " + t);
            return false;
        }
    }

    /** Fetches and saves the main source cover art again, replacing the old cover. */
    static boolean downloadOriginalCover(Context context, Series s, String coverUrl) {
        if (context == null || s == null) return false;
        String url = coverUrl;
        if (url == null || url.trim().length() == 0) url = coverUrlForSeries(context, s);
        if (url == null || url.trim().length() == 0) return false;
        File dir = s.folder ? new File(s.id) : null;
        if (dir == null || !dir.isDirectory()) return false;
        rememberCoverUrlInDir(dir, url.trim());
        File cached = coverFile(context, s);
        if (cached != null && cached.isFile()) cached.delete();
        return saveCoverToDir(dir, s.title, url.trim(), true);
    }

    /** Deletes the saved cover art. The next cover build uses page 1 of the manga. */
    static boolean removeOriginalCover(Context context, Series s) {
        if (context == null || s == null) return false;
        boolean removed = false;
        try {
            File dir = s.folder ? new File(s.id) : null;
            File cached = coverFile(context, s);
            if (cached != null && cached.isFile() && cached.delete()) removed = true;
            if (dir != null) {
                File local = new File(dir, COVER_FILE);
                if (local.isFile() && local.delete()) removed = true;
                File jpg = new File(dir, ANILIST_COVER_FILE);
                if (jpg.isFile() && jpg.delete()) removed = true;
                setCoverSource(dir, COVER_SOURCE_REMOVED);
            }
            Log.i(TAG, "remove cover art " + s.title + " removed=" + removed);
        } catch (Throwable t) {
            Log.w(TAG, "remove cover art failed: " + t);
        }
        return removed;
    }

    private static synchronized boolean saveCoverToDir(File dir, String mangaTitle,
            String coverUrl, boolean force) {
        if (dir == null || !dir.isDirectory()) return false;
        Bitmap bmp = null;
        Bitmap gray = null;
        try {
            File dest = new File(dir, COVER_FILE);
            if (!force && sourceRemoved(dir)) return false;
            if (!force && dest.isFile() && dest.length() > 0
                    && COVER_SOURCE_MAIN.equals(coverSource(dir))) return true;
            byte[] data = fetchCoverBytes(coverUrl);
            if (data == null || data.length == 0) {
                Log.w(TAG, "cover download failed for " + mangaTitle + " url=" + coverUrl);
                return false;
            }
            BitmapFactory.Options bounds = new BitmapFactory.Options();
            bounds.inJustDecodeBounds = true;
            BitmapFactory.decodeByteArray(data, 0, data.length, bounds);
            int bw = bounds.outWidth;
            int bh = bounds.outHeight;
            if (bw <= 0 || bh <= 0) {
                Log.w(TAG, "cover decode failed for " + mangaTitle
                        + " (not an image, bytes=" + data.length + ")");
                return false;
            }
            int sample = 1;
            int largest = Math.max(bw, bh);
            while (largest / sample > 960) sample *= 2;
            BitmapFactory.Options opts = new BitmapFactory.Options();
            opts.inSampleSize = sample;
            opts.inPreferredConfig = Bitmap.Config.ARGB_8888;
            bmp = BitmapFactory.decodeByteArray(data, 0, data.length, opts);
            if (bmp == null) {
                opts.inSampleSize = 1;
                bmp = BitmapFactory.decodeByteArray(data, 0, data.length, opts);
            }
            if (bmp == null) {
                Log.w(TAG, "cover decode failed for " + mangaTitle + " bytes=" + data.length);
                return false;
            }
            gray = toGrayscale(bmp, 480);
            if (gray == null) return false;
            boolean ok = writeCoverPng(dest, gray);
            if (ok) {
                File jpg = new File(dir, ANILIST_COVER_FILE);
                if (jpg.isFile()) jpg.delete();
                setCoverSource(dir, COVER_SOURCE_MAIN);
                Log.i(TAG, "saved main source cover image for " + mangaTitle);
            } else {
                Log.w(TAG, "main source cover image write failed for " + mangaTitle);
            }
            return ok;
        } catch (Throwable t) {
            Log.w(TAG, "main source cover image save failed for " + mangaTitle + ": " + t);
            return false;
        } finally {
            if (bmp != null && !bmp.isRecycled()) bmp.recycle();
            if (gray != null && !gray.isRecycled()) gray.recycle();
        }
    }

    static byte[] fetchCoverBytes(String urlStr) {
        HttpURLConnection conn = null;
        try {
            URL u = new URL(urlStr);
            URLConnection raw = u.openConnection();
            if (!(raw instanceof HttpURLConnection)) return null;
            conn = (HttpURLConnection) raw;
            if (conn instanceof HttpsURLConnection) {
                try {
                    Class<?> cls = Class.forName("de.telekom.epub.ui.news.Tls12SocketFactory");
                    cls.getMethod("apply", HttpsURLConnection.class).invoke(null, conn);
                } catch (Throwable ignored) {}
            }
            conn.setConnectTimeout(12000);
            conn.setReadTimeout(30000);
            conn.setInstanceFollowRedirects(true);
            conn.setRequestProperty("User-Agent",
                    "Mozilla/5.0 (Linux; Android 4.4.2) TolinoLaunchpadManga/1.0");
            conn.setRequestProperty("Accept", "image/*,*/*");
            int code = conn.getResponseCode();
            if (code < 200 || code >= 300) {
                Log.w(TAG, "cover HTTP " + code + " " + urlStr);
                return null;
            }
            InputStream in = conn.getInputStream();
            try {
                java.io.ByteArrayOutputStream bos = new java.io.ByteArrayOutputStream();
                byte[] buf = new byte[8192];
                int n;
                int total = 0;
                int max = MAX_COVER_BYTES;
                while ((n = in.read(buf)) > 0) {
                    total += n;
                    if (total > max) {
                        Log.w(TAG, "cover too large: " + urlStr);
                        return null;
                    }
                    bos.write(buf, 0, n);
                }
                return bos.toByteArray();
            } finally {
                try { in.close(); } catch (Throwable ignored) {}
            }
        } catch (Throwable t) {
            Log.w(TAG, "cover fetch failed: " + t);
            return null;
        } finally {
            if (conn != null) try { conn.disconnect(); } catch (Throwable ignored) {}
        }
    }

    /** Applies the auto-delete setting after a manga file is read to the end. */
    static void handleAutoDelete(Context context, File file) {
        if (context == null || file == null) return;
        int mode = MangaSettings.autoDelete(context);
        if (mode == MangaSettings.AUTO_DELETE_OFF) return;
        try {
            File parent = file.getParentFile();
            boolean folder = parent != null && parent.isDirectory()
                    && parent.getParentFile() != null && parent.getParentFile().equals(ROOT);
            if (!folder) {
                String seriesId = file.getAbsolutePath();
                deleteProgress(context, file);
                file.delete();
                deleteLinkedOnline(context, file);
                removeLastIf(context, seriesId, file.getAbsolutePath());
                return;
            }
            if (mode == MangaSettings.AUTO_DELETE_EP) {
                deleteProgress(context, file);
                file.delete();
                deleteLinkedOnline(context, file);
                removeLastIf(context, parent.getAbsolutePath(), file.getAbsolutePath());
                removeEmptySeries(context, parent);
                Log.i(TAG, "auto delete episode " + file.getName());
                return;
            }
            MangaStore.Series s = buildSeries(context, parent);
            if (s == null || s.volumes.isEmpty()) return;
            if (mode == MangaSettings.AUTO_DELETE_CHAPTER) {
                int deleted = 0;
                boolean allDone = true;
                for (int i = 0; i < s.volumes.size(); i++) {
                    Volume v = s.volumes.get(i);
                    boolean done = v.totalPages > 0 && v.page >= v.totalPages;
                    if (!done) {
                        allDone = false;
                        continue;
                    }
                    deleteProgress(context, v.file);
                    if (v.file.delete()) {
                        deleted++;
                        deleteLinkedOnline(context, v.file);
                        removeLastIf(context, s.id, v.file.getAbsolutePath());
                    }
                }
                Log.i(TAG, "auto delete chapter files=" + deleted);
                if (allDone) removeSeriesFolderAndCache(context, s, parent);
                return;
            }
            if (mode == MangaSettings.AUTO_DELETE_WHOLE_MANGA) {
                boolean allDone = true;
                for (int i = 0; i < s.volumes.size(); i++) {
                    Volume v = s.volumes.get(i);
                    if (!(v.totalPages > 0 && v.page >= v.totalPages)) {
                        allDone = false;
                        break;
                    }
                }
                if (allDone) removeSeriesFolderAndCache(context, s, parent);
            }
        } catch (Throwable t) {
            Log.w(TAG, "auto delete failed: " + t);
        }
    }

    private static void deleteProgress(Context context, File file) {
        if (context == null || file == null) return;
        try {
            prefs(context).edit()
                    .remove("page:" + file.getAbsolutePath())
                    .remove("total:" + file.getAbsolutePath())
                    .apply();
        } catch (Throwable ignored) {}
    }

    private static void removeLastIf(Context context, String seriesId, String deletedPath) {
        if (context == null || seriesId == null || deletedPath == null) return;
        try {
            SharedPreferences p = prefs(context);
            String key = "last:" + seriesId;
            if (deletedPath.equals(p.getString(key, null))) {
                p.edit().remove(key).apply();
            }
        } catch (Throwable ignored) {}
    }

    private static void removeEmptySeries(Context context, File dir) {
        if (context == null || dir == null || !dir.isDirectory()) return;
        try {
            File[] children = dir.listFiles();
            boolean hasManga = false;
            if (children != null) {
                for (int i = 0; i < children.length; i++) {
                    File c = children[i];
                    if (c != null && !c.getName().startsWith(".") && isSupported(c)) {
                        hasManga = true;
                        break;
                    }
                }
            }
            if (hasManga) return;
            if (isLibraryDir(dir)) {
                prefs(context).edit().remove("last:" + dir.getAbsolutePath()).apply();
                return;
            }
            File cover = new File(dir, ".cover.png");
            if (cover.exists()) cover.delete();
            prefs(context).edit().remove("last:" + dir.getAbsolutePath()).apply();
            if (children != null) {
                for (int i = 0; i < children.length; i++) {
                    if (children[i] != null) children[i].delete();
                }
            }
            dir.delete();
        } catch (Throwable ignored) {}
    }

    private static void removeSeriesFolderAndCache(Context context, Series s, File dir) {
        try {
            if (dir != null && dir.isDirectory() && isLibraryDir(dir)) {
                if (s != null) {
                    for (int i = 0; i < s.volumes.size(); i++) {
                        Volume v = s.volumes.get(i);
                        deleteProgress(context, v.file);
                        deleteLinkedOnline(context, v.file);
                        if (v.file != null && v.file.isFile()) v.file.delete();
                    }
                    prefs(context).edit().remove("last:" + s.id).apply();
                }
                Log.i(TAG, "auto delete chapters kept library entry " + dir.getName());
                return;
            }
            if (s != null) {
                File cached = coverFile(context, s);
                if (cached != null && cached.exists()) cached.delete();
                for (int i = 0; i < s.volumes.size(); i++) {
                    Volume v = s.volumes.get(i);
                    deleteProgress(context, v.file);
                    deleteLinkedOnline(context, v.file);
                }
                prefs(context).edit().remove("last:" + s.id).apply();
            }
            deleteRecursive(dir);
            Log.i(TAG, "auto delete whole manga " + (dir == null ? "" : dir.getName()));
        } catch (Throwable t) {
            Log.w(TAG, "auto delete folder failed: " + t);
        }
    }

    private static void deleteRecursive(File f) {
        if (f == null || !f.exists()) return;
        if (f.isDirectory()) {
            File[] children = f.listFiles();
            if (children != null) {
                for (int i = 0; i < children.length; i++) deleteRecursive(children[i]);
            }
        }
        f.delete();
    }

    private static boolean ensurePdfCover(File file, File out) {
        MangaPages.Archive archive = null;
        Bitmap bmp = null;
        Bitmap gray = null;
        FileOutputStream fos = null;
        try {
            archive = MangaPages.open(file);
            if (archive == null) return false;
            bmp = MangaPages.loadCover(archive, 480);
            if (bmp == null) return false;
            gray = toGrayscale(bmp, 480);
            if (gray == null) return false;
            return writeCoverPng(out, gray);
        } catch (Throwable t) {
            Log.w(TAG, "pdf cover extract failed: " + t);
            return false;
        } finally {
            if (fos != null) try { fos.close(); } catch (Throwable ignored) {}
            if (archive != null) archive.close();
            if (bmp != null && !bmp.isRecycled()) bmp.recycle();
            if (gray != null && !gray.isRecycled()) gray.recycle();
        }
    }

    private static Bitmap decodeFirstPage(ZipFile zip, ZipEntry entry) {
        InputStream in = null;
        try {
            BitmapFactory.Options bounds = new BitmapFactory.Options();
            bounds.inJustDecodeBounds = true;
            in = zip.getInputStream(entry);
            BitmapFactory.decodeStream(in, null, bounds);
            try { in.close(); } catch (Throwable ignored) {}
            in = null;
            int w = bounds.outWidth;
            int h = bounds.outHeight;
            if (w <= 0 || h <= 0) return null;
            int sample = 1;
            int maxDim = Math.max(w, h);
            while (maxDim / sample > 720) sample *= 2;
            BitmapFactory.Options opts = new BitmapFactory.Options();
            opts.inSampleSize = sample;
            opts.inPreferredConfig = Bitmap.Config.RGB_565;
            in = zip.getInputStream(entry);
            Bitmap bmp = BitmapFactory.decodeStream(in, null, opts);
            if (bmp != null && MangaPages.isKccRotated(entry.getName())) {
                try {
                    Matrix m = new Matrix();
                    m.postRotate(90f);
                    Bitmap rot = Bitmap.createBitmap(bmp, 0, 0, bmp.getWidth(), bmp.getHeight(), m, true);
                    if (rot != null && rot != bmp) {
                        bmp.recycle();
                        bmp = rot;
                    }
                } catch (Throwable ignored) {}
            }
            return bmp;
        } catch (Throwable t) {
            return null;
        } finally {
            if (in != null) try { in.close(); } catch (Throwable ignored) {}
        }
    }

    private static Bitmap toGrayscale(Bitmap src, int maxDim) {
        if (src == null) return null;
        int w = src.getWidth();
        int h = src.getHeight();
        if (w <= 0 || h <= 0) return null;
        // Manga covers are 2:3 (width:height). Tall webtoon pages are cropped
        // from the top and wide pages from the centre to fill that ratio.
        int cropW = w;
        int cropH = h;
        int cropX = 0;
        long targetH = Math.round(w * 1.5d);
        if (h > targetH) {
            cropH = (int) targetH;
        } else {
            int targetW = (int) Math.round(h * (2.0d / 3.0d));
            if (targetW > 0 && w > targetW) {
                cropW = targetW;
                cropX = (w - cropW) / 2;
            }
        }
        float scale = 1f;
        int largest = Math.max(cropW, cropH);
        if (largest > maxDim) scale = (float) maxDim / (float) largest;
        int nw = Math.max(1, Math.round(cropW * scale));
        int nh = Math.max(1, Math.round(cropH * scale));
        // Crop and scale in one step, so no intermediate crop bitmap is made.
        Bitmap scaled = null;
        try {
            if (cropW == w && cropH == h && nw == w && nh == h) {
                scaled = src;
            } else {
                Matrix m = new Matrix();
                m.postScale(nw / (float) cropW, nh / (float) cropH);
                scaled = Bitmap.createBitmap(src, cropX, 0, cropW, cropH, m, true);
            }
        } catch (Throwable ignored) {
            scaled = null;
        }
        if (scaled == null) return null;
        int sw = scaled.getWidth();
        int sh = scaled.getHeight();
        if (sw <= 0 || sh <= 0) {
            if (scaled != src && !scaled.isRecycled()) scaled.recycle();
            return null;
        }
        int[] px = new int[sw * sh];
        scaled.getPixels(px, 0, sw, 0, 0, sw, sh);
        if (scaled != src && !scaled.isRecycled()) scaled.recycle();
        for (int i = 0; i < px.length; i++) {
            int c = px[i];
            int r = (c >> 16) & 0xFF;
            int g = (c >> 8) & 0xFF;
            int b = c & 0xFF;
            int lum = (r * 77 + g * 150 + b * 29) >> 8;
            // 18% contrast boost around mid gray
            int v = ((lum - 128) * 118) / 100 + 128;
            if (v < 0) v = 0;
            if (v > 255) v = 255;
            px[i] = Color.rgb(v, v, v);
        }
        return Bitmap.createBitmap(px, sw, sh, Bitmap.Config.ARGB_8888);
    }

    /** Case-insensitive natural compare so "Vol 2" sorts before "Vol 10". */
    static int naturalCompare(String a, String b) {
        String sa = lower(a);
        String sb = lower(b);
        int i = 0, j = 0;
        while (i < sa.length() && j < sb.length()) {
            char ca = sa.charAt(i);
            char cb = sb.charAt(j);
            if (ca >= '0' && ca <= '9' && cb >= '0' && cb <= '9') {
                int si = i;
                while (i < sa.length() && sa.charAt(i) >= '0' && sa.charAt(i) <= '9') i++;
                int sj = j;
                while (j < sb.length() && sb.charAt(j) >= '0' && sb.charAt(j) <= '9') j++;
                String na = sa.substring(si, i).replaceFirst("^0+(?!$)", "");
                String nb = sb.substring(sj, j).replaceFirst("^0+(?!$)", "");
                if (na.length() != nb.length()) return na.length() - nb.length();
                int cmp = na.compareTo(nb);
                if (cmp != 0) return cmp;
            } else {
                if (ca != cb) return ca - cb;
                i++;
                j++;
            }
        }
        return sa.length() - sb.length();
    }
}
