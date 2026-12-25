package de.telekom.epub.ui.manga;

import android.content.Context;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.util.Log;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.HashSet;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;

/** AniList metadata, cover, progress queue and Wi-Fi flush for local manga. */
final class AniListSync {
    private static final String TAG = "TOLINO_ANILIST";

    static final int COVER_OK = 0;
    static final int COVER_NO_MATCH = 1;
    static final int COVER_ERROR = 2;

    interface Callback {
        void onDone(boolean changed);
    }

    private static final ExecutorService WORKER = Executors.newSingleThreadExecutor(
            new ThreadFactory() {
                @Override
                public Thread newThread(Runnable r) {
                    Thread t = new Thread(r, "AniListSync");
                    t.setDaemon(true);
                    return t;
                }
            });
    private static final HashSet<String> IN_FLIGHT = new HashSet<String>();
    private static final Object FLUSH_LOCK = new Object();
    private static boolean flushing = false;

    private AniListSync() {
    }

    private static void run(Runnable task) {
        try {
            WORKER.execute(task);
        } catch (Throwable t) {
            Log.w(TAG, "async failed: " + t);
        }
    }

    static boolean isWifiConnected(Context context) {
        if (context == null) return false;
        try {
            WifiManager wm = (WifiManager) context.getApplicationContext()
                    .getSystemService(Context.WIFI_SERVICE);
            if (wm == null || !wm.isWifiEnabled()) return false;
            WifiInfo info = wm.getConnectionInfo();
            return info != null && info.getNetworkId() != -1;
        } catch (Throwable t) {
            return false;
        }
    }

    // ---- metadata and cover ----

    static void fetchMetadataIfMissingAsync(final Context context, final File dir,
                                            final String title) {
        fetchMetadataIfMissingAsync(context, dir, title, null);
    }

    static void fetchMetadataIfMissingAsync(final Context context, final File dir,
                                            final String title, final Callback cb) {
        fetchMetadataAsync(context, dir, title, false, cb);
    }

    /** Manual refresh: queries AniList again even when metadata.json already exists. */
    static void refreshMetadataAsync(final Context context, final File dir,
                                     final String title, final Callback cb) {
        fetchMetadataAsync(context, dir, title, true, cb);
    }

    private static void fetchMetadataAsync(final Context context, final File dir,
                                           final String title, final boolean force,
                                           final Callback cb) {
        if (dir == null || !dir.isDirectory() || title == null || title.trim().length() == 0) {
            if (cb != null) cb.onDone(false);
            return;
        }
        final String key = "meta:" + dir.getAbsolutePath();
        synchronized (IN_FLIGHT) {
            if (IN_FLIGHT.contains(key)) {
                if (cb != null) cb.onDone(false);
                return;
            }
            IN_FLIGHT.add(key);
        }
        final String cleanTitle = title.trim();
        run(new Runnable() {
            @Override
            public void run() {
                boolean changed = false;
                try {
                    changed = fetchMetadataBlocking(context, dir, cleanTitle, force);
                } catch (Throwable t) {
                    Log.w(TAG, "metadata fetch failed: " + t);
                } finally {
                    synchronized (IN_FLIGHT) {
                        IN_FLIGHT.remove(key);
                    }
                }
                final boolean fin = changed;
                if (cb != null) {
                    try {
                        cb.onDone(fin);
                    } catch (Throwable ignored) {
                    }
                }
            }
        });
    }

    private static boolean fetchMetadataBlocking(Context context, File dir, String title,
                                                 boolean force) {
        if (dir == null || !dir.isDirectory()) return false;
        boolean changed = false;
        JSONObject meta = AniListStore.readMetadata(dir);
        if (meta == null || force) {
            JSONObject media;
            try {
                media = AniListClient.searchMeta(title);
            } catch (AniListClient.AniListException e) {
                Log.w(TAG, "metadata query failed for " + title + ": " + e.getMessage());
                return false;
            }
            if (media == null) {
                Log.i(TAG, "no AniList match for " + title);
                return false;
            }
            meta = AniListStore.writeMetadata(dir, media);
            if (meta == null) return false;
            changed = true;
            Log.i(TAG, (force ? "metadata refreshed for " : "metadata saved for ")
                    + title + " id=" + AniListStore.mediaId(meta));
        }
        if (saveAutoAniListCover(dir, title, meta)) changed = true;
        return changed;
    }

    /**
     * Automatic AniList cover: allowed only when the folder has no saved cover
     * and the user has not picked another cover source or removed the cover.
     */
    private static boolean saveAutoAniListCover(File dir, String title, JSONObject meta) {
        if (dir == null || !dir.isDirectory() || meta == null) return false;
        if (MangaStore.coverSource(dir).length() > 0) return false;
        File cj = AniListStore.coverJpgFile(dir);
        File cp = new File(dir, MangaStore.COVER_FILE);
        boolean hasJpg = cj != null && cj.isFile() && cj.length() > 0;
        boolean hasPng = cp.isFile() && cp.length() > 0;
        if (hasJpg || hasPng) return false;
        String url = AniListStore.coverUrl(meta);
        if (url.length() == 0) return false;
        return MangaStore.saveAniListCover(dir, title, url);
    }

    /** Manual cover menu action: get metadata if needed and always save the AniList cover. */
    static int downloadAniListCoverBlocking(Context context, File dir, String title) {
        if (dir == null || !dir.isDirectory() || title == null || title.trim().length() == 0) {
            return COVER_ERROR;
        }
        String cleanTitle = title.trim();
        JSONObject meta = AniListStore.readMetadata(dir);
        String url = AniListStore.coverUrl(meta);
        if (meta == null || url.length() == 0) {
            JSONObject media;
            try {
                media = AniListClient.searchMeta(cleanTitle);
            } catch (AniListClient.AniListException e) {
                Log.w(TAG, "AniList cover lookup failed for " + cleanTitle + ": "
                        + e.getMessage());
                return COVER_ERROR;
            }
            if (media == null) {
                Log.i(TAG, "no AniList match for cover " + cleanTitle);
                return COVER_NO_MATCH;
            }
            meta = AniListStore.writeMetadata(dir, media);
            if (meta == null) return COVER_ERROR;
            url = AniListStore.coverUrl(meta);
        }
        if (url.length() == 0) return COVER_NO_MATCH;
        boolean ok = MangaStore.saveAniListCover(dir, cleanTitle, url);
        if (!ok) return COVER_ERROR;
        Log.i(TAG, "AniList cover menu saved for " + cleanTitle);
        return COVER_OK;
    }

    // ---- chapter progress and queue ----

    /** Reads a chapter number from the import map, the file name, or the chapter position. */
    private static int chapterProgressFor(File completedFile, File dir) {
        if (completedFile == null) return 0;
        String name = completedFile.getName();
        try {
            File nums = AniListStore.chapterNumsFile(dir);
            if (nums != null && nums.isFile() && nums.length() > 0) {
                String text = AniListStore.readText(nums);
                if (text != null) {
                    JSONObject map = new JSONObject(text);
                    int v = map.optInt(name, 0);
                    if (v > 0) return v;
                }
            }
        } catch (Throwable ignored) {
        }
        String base = name;
        int dot = base.lastIndexOf('.');
        if (dot > 0) base = base.substring(0, dot);
        double parsed = parseFirstNumber(base);
        if (!Double.isNaN(parsed) && parsed >= 1d) {
            return Math.max(1, (int) Math.floor(parsed));
        }
        try {
            File[] files = dir == null ? null : dir.listFiles();
            if (files != null) {
                ArrayList<File> chapters = new ArrayList<File>();
                for (int i = 0; i < files.length; i++) {
                    File f = files[i];
                    if (f != null && !f.getName().startsWith(".") && MangaStore.isSupported(f)) {
                        chapters.add(f);
                    }
                }
                File[] sorted = chapters.toArray(new File[0]);
                Arrays.sort(sorted, new Comparator<File>() {
                    @Override
                    public int compare(File a, File b) {
                        return MangaStore.naturalCompare(a.getName(), b.getName());
                    }
                });
                for (int i = 0; i < sorted.length; i++) {
                    if (name.equals(sorted[i].getName())) return i + 1;
                }
            }
        } catch (Throwable ignored) {
        }
        return 1;
    }

    static double parseFirstNumber(String s) {
        if (s == null) return Double.NaN;
        int n = s.length();
        int i = 0;
        while (i < n) {
            char c = s.charAt(i);
            if (c >= '0' && c <= '9') {
                int start = i;
                boolean dot = false;
                while (i < n) {
                    char d = s.charAt(i);
                    if (d >= '0' && d <= '9') {
                        i++;
                    } else if (d == '.' && !dot && i + 1 < n
                            && s.charAt(i + 1) >= '0' && s.charAt(i + 1) <= '9') {
                        dot = true;
                        i++;
                    } else {
                        break;
                    }
                }
                try {
                    return Double.parseDouble(s.substring(start, i));
                } catch (Throwable t) {
                    return Double.NaN;
                }
            }
            i++;
        }
        return Double.NaN;
    }

    /** Saves the rakuyomi chapter number next to the series, keyed by local file name. */
    static void rememberChapterNumber(File localFile, double chapterNum) {
        if (localFile == null || Double.isNaN(chapterNum) || chapterNum < 1d) return;
        File dir = localFile.getParentFile();
        if (dir == null || !dir.isDirectory()) return;
        int v = Math.max(1, (int) Math.floor(chapterNum));
        try {
            File f = AniListStore.chapterNumsFile(dir);
            JSONObject map = null;
            if (f != null && f.isFile() && f.length() > 0) {
                String text = AniListStore.readText(f);
                if (text != null) {
                    try {
                        map = new JSONObject(text);
                    } catch (Throwable ignored) {
                    }
                }
            }
            if (map == null) map = new JSONObject();
            map.put(localFile.getName(), v);
            AniListStore.writeJson(f, map);
        } catch (Throwable t) {
            Log.w(TAG, "remember chapter number failed: " + t);
        }
    }

    private static String statusFor(JSONObject meta, int progress) {
        int chapters = AniListStore.chapters(meta);
        if (chapters > 0 && progress >= chapters) return "COMPLETED";
        return "CURRENT";
    }

    private static String sameKey(JSONObject entry) {
        String series = entry.isNull("series") ? "" : entry.optString("series", "");
        if (series.length() > 0) return series;
        String title = entry.isNull("title") ? "" : entry.optString("title", "");
        return AniListStore.normTitle(title);
    }

    /** Adds or merges one progress update, keeping only the highest progress per manga. */
    private static void enqueue(JSONObject entry) {
        if (entry == null) return;
        JSONArray queue = AniListStore.readQueue();
        int newId = entry.optInt("mediaId", 0);
        int newProgress = entry.optInt("progress", 0);
        String newKey = sameKey(entry);
        for (int i = 0; i < queue.length(); i++) {
            JSONObject ex = queue.optJSONObject(i);
            if (ex == null) continue;
            int exId = ex.optInt("mediaId", 0);
            boolean same = false;
            if (newId > 0 && exId == newId) {
                same = true;
            } else if (newKey.length() > 0 && newKey.equals(sameKey(ex))
                    && (newId == 0 || exId == 0)) {
                same = true;
            }
            if (!same) continue;
            int exProgress = ex.optInt("progress", 0);
            if (newProgress > exProgress) {
                JSONObject merged = copy(entry);
                try {
                    if (merged.optInt("mediaId", 0) <= 0 && exId > 0) {
                        merged.put("mediaId", exId);
                    }
                    if (merged.optString("title", "").length() == 0) {
                        merged.put("title", ex.optString("title", ""));
                    }
                    if (merged.optString("series", "").length() == 0) {
                        merged.put("series", ex.optString("series", ""));
                    }
                } catch (Throwable ignored) {
                }
                try {
                    queue.put(i, merged);
                } catch (Throwable ignored) {
                }
            } else {
                try {
                    long exTs = ex.optLong("timestamp", 0L);
                    if (entry.optLong("timestamp", 0L) > exTs) ex.put("timestamp",
                            entry.optLong("timestamp", 0L));
                    if (exId <= 0 && newId > 0) ex.put("mediaId", newId);
                    queue.put(i, ex);
                } catch (Throwable ignored) {
                }
            }
            AniListStore.writeQueue(queue);
            return;
        }
        try {
            queue.put(entry);
        } catch (Throwable ignored) {
        }
        AniListStore.writeQueue(queue);
    }

    private static JSONObject copy(JSONObject src) {
        try {
            return new JSONObject(src.toString());
        } catch (Throwable t) {
            return src;
        }
    }

    /** Called from MangaReaderActivity after a chapter is read to the last page. */
    static void onChapterCompleted(final Context context, final File completedFile) {
        if (context == null || completedFile == null) return;
        File parent = completedFile.getParentFile();
        boolean folder = parent != null && parent.isDirectory()
                && parent.getParentFile() != null
                && parent.getParentFile().equals(MangaStore.ROOT);
        if (!folder) {
            Log.i(TAG, "progress sync skipped for loose file " + completedFile.getName());
            return;
        }
        final String title;
        MangaStore.LibraryInfo lib = MangaStore.readLibraryInfo(parent);
        if (lib != null && lib.title != null && lib.title.trim().length() > 0) {
            title = lib.title.trim();
        } else {
            title = parent.getName();
        }
        final int progress = chapterProgressFor(completedFile, parent);
        if (progress <= 0) return;
        final JSONObject meta = AniListStore.readMetadata(parent);
        int mediaId = AniListStore.mediaId(meta);
        String status = statusFor(meta, progress);
        JSONObject entry = new JSONObject();
        try {
            entry.put("mediaId", mediaId);
            entry.put("progress", progress);
            entry.put("status", status);
            entry.put("timestamp", System.currentTimeMillis());
            entry.put("series", parent.getAbsolutePath());
            entry.put("title", title);
        } catch (Throwable ignored) {
        }
        enqueue(entry);
        Log.i(TAG, "queued progress " + title + " ch=" + progress + " mediaId=" + mediaId);
        flushQueueAsync(context);
    }

    /** Flushes sync_queue.json when Wi-Fi is connected. */
    static void flushQueueAsync(final Context context) {
        if (context == null) return;
        if (!isWifiConnected(context)) return;
        final Context app = context.getApplicationContext();
        run(new Runnable() {
            @Override
            public void run() {
                flushQueueBlocking(app);
            }
        });
    }

    private static void flushQueueBlocking(Context context) {
        synchronized (FLUSH_LOCK) {
            if (flushing) return;
            flushing = true;
        }
        try {
            AniListStore.init(context);
            JSONArray queue = AniListStore.readQueue();
            if (queue.length() == 0) return;
            String token = AniListStore.readToken();
            if (token.length() == 0) {
                Log.i(TAG, "progress queue waiting for AniList token");
                return;
            }
            int i = 0;
            while (i < queue.length()) {
                JSONObject entry = queue.optJSONObject(i);
                if (entry == null) {
                    queue = removeAt(queue, i);
                    AniListStore.writeQueue(queue);
                    continue;
                }
                int mediaId = entry.optInt("mediaId", 0);
                int progress = Math.max(0, entry.optInt("progress", 0));
                if (progress <= 0) {
                    queue = removeAt(queue, i);
                    AniListStore.writeQueue(queue);
                    continue;
                }
                File dir = null;
                String series = entry.isNull("series") ? "" : entry.optString("series", "");
                if (series.length() > 0) dir = new File(series);
                String title = entry.isNull("title") ? "" : entry.optString("title", "");
                JSONObject meta = dir != null ? AniListStore.readMetadata(dir) : null;
                if (meta != null) {
                    if (mediaId <= 0) mediaId = AniListStore.mediaId(meta);
                    if (title.length() == 0) title = AniListStore.displayTitle(meta);
                }
                if (mediaId <= 0) {
                    if (title.length() == 0) {
                        i++;
                        continue;
                    }
                    JSONObject media;
                    try {
                        media = AniListClient.searchMeta(title);
                    } catch (AniListClient.AniListException e) {
                        if (e.kind == AniListClient.KIND_NETWORK
                                || e.kind == AniListClient.KIND_RATE
                                || e.kind == AniListClient.KIND_AUTH) {
                            Log.w(TAG, "queue paused: " + e.getMessage());
                            break;
                        }
                        Log.w(TAG, "queue metadata error for " + title + ": " + e.getMessage());
                        break;
                    }
                    if (media == null) {
                        Log.i(TAG, "dropping queue entry, no AniList match for " + title);
                        queue = removeAt(queue, i);
                        AniListStore.writeQueue(queue);
                        continue;
                    }
                    mediaId = media.optInt("id", 0);
                    if (mediaId <= 0) {
                        queue = removeAt(queue, i);
                        AniListStore.writeQueue(queue);
                        continue;
                    }
                    if (dir != null && dir.isDirectory()) {
                        meta = AniListStore.writeMetadata(dir, media);
                        saveAutoAniListCover(dir, title, meta);
                    }
                    try {
                        entry.put("mediaId", mediaId);
                    } catch (Throwable ignored) {
                    }
                }
                String status = statusFor(meta, progress);
                try {
                    entry.put("status", status);
                    entry.put("mediaId", mediaId);
                } catch (Throwable ignored) {
                }
                if (meta != null && meta.optInt("syncedProgress", 0) >= progress) {
                    queue = removeAt(queue, i);
                    AniListStore.writeQueue(queue);
                    continue;
                }
                int remoteProgress = -1;
                try {
                    remoteProgress = AniListClient.mediaListProgress(token, mediaId);
                } catch (AniListClient.AniListException e) {
                    if (e.kind == AniListClient.KIND_AUTH) {
                        Log.w(TAG, "AniList token rejected; clearing token for reconnect");
                        AniListStore.clearToken();
                        AniListStore.writeQueue(queue);
                        break;
                    }
                    if (e.kind == AniListClient.KIND_NETWORK
                            || e.kind == AniListClient.KIND_RATE) {
                        Log.w(TAG, "progress check paused: " + e.getMessage());
                        AniListStore.writeQueue(queue);
                        break;
                    }
                    Log.w(TAG, "progress check error for " + title + ": " + e.getMessage());
                }
                if (remoteProgress >= progress) {
                    if (dir != null && remoteProgress > 0) {
                        AniListStore.updateSyncedProgress(dir, mediaId, remoteProgress);
                    }
                    queue = removeAt(queue, i);
                    AniListStore.writeQueue(queue);
                    Log.i(TAG, "progress skipped; AniList is already at " + remoteProgress
                            + " for " + title);
                    continue;
                }
                try {
                    boolean ok = AniListClient.saveProgress(token, mediaId, progress, status);
                    if (ok) {
                        if (dir != null) {
                            AniListStore.updateSyncedProgress(dir, mediaId, progress);
                        }
                        queue = removeAt(queue, i);
                        AniListStore.writeQueue(queue);
                        Log.i(TAG, "progress synced " + title + " mediaId=" + mediaId
                                + " progress=" + progress + " status=" + status);
                    } else {
                        Log.w(TAG, "progress sync returned no entry for " + title);
                        AniListStore.writeQueue(queue);
                        break;
                    }
                } catch (AniListClient.AniListException e) {
                    if (e.kind == AniListClient.KIND_AUTH) {
                        Log.w(TAG, "AniList token rejected; clearing token for reconnect");
                        AniListStore.clearToken();
                    }
                    Log.w(TAG, "progress sync paused (" + title + "): " + e.getMessage());
                    AniListStore.writeQueue(queue);
                    break;
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "queue flush failed: " + t);
        } finally {
            synchronized (FLUSH_LOCK) {
                flushing = false;
            }
        }
    }

    private static JSONArray removeAt(JSONArray arr, int index) {
        JSONArray out = new JSONArray();
        for (int i = 0; i < arr.length(); i++) {
            if (i == index) continue;
            out.put(arr.opt(i));
        }
        return out;
    }
}
