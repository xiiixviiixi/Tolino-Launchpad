package de.telekom.epub.ui.manga;

import android.content.Context;
import android.util.Log;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.security.MessageDigest;
import java.util.Locale;

/** Files and caches for AniList metadata, covers, config and the offline queue. */
final class AniListStore {
    private static final String TAG = "TOLINO_ANILIST";

    static final File CONFIG_FILE = new File(MangaStore.ROOT, "anilist_config.json");
    static final File QUEUE_FILE = new File(MangaStore.ROOT, "sync_queue.json");
    static final File CACHE_DIR = new File(MangaStore.ROOT, ".anilist_cache");
    static final File DISCOVER_FILE = new File(CACHE_DIR, "discover.json");
    static final File COVERS_DIR = new File(CACHE_DIR, "covers");

    private static final String TOKEN_PLACEHOLDER = "PASTE_ANILIST_TOKEN_HERE";
    private static final long DISCOVER_TTL_MS = 30L * 24L * 60L * 60L * 1000L;
    private static final long MAX_COVER_CACHE_BYTES = 20L * 1024L * 1024L;

    private static final String SESSION_FILE = "anilist_session.json";

    private static boolean configChecked = false;
    private static JSONObject discoverCache = null;
    private static Context appContext = null;

    private AniListStore() {
    }

    static synchronized void ensureConfigIfNeeded() {
        if (configChecked) return;
        configChecked = true;
        try {
            if (!MangaStore.ROOT.isDirectory()) MangaStore.ROOT.mkdirs();
            if (CONFIG_FILE.isFile()) return;
            JSONObject o = new JSONObject();
            o.put("client_id", "");
            o.put("token", "");
            o.put("viewer", "");
            o.put("_note", "Use Connect AniList in Manga settings. The AniList app Redirect "
                    + "URL must be https://anilist.co/api/v2/oauth/pin. For USB import, put a token "
                    + "in token once and tap CHECK AGAIN; it moves to private app storage.");
            writeJson(CONFIG_FILE, o);
            Log.i(TAG, "created AniList config placeholder");
        } catch (Throwable t) {
            Log.w(TAG, "could not create AniList config: " + t);
        }
    }

    /** Sets the application context used for private token storage. */
    static void init(Context context) {
        if (context == null) return;
        synchronized (AniListStore.class) {
            if (appContext != null) return;
            try {
                appContext = context.getApplicationContext();
            } catch (Throwable ignored) {
            }
            if (appContext == null) appContext = context;
        }
    }

    private static File sessionFile() {
        Context context = appContext;
        if (context == null) return null;
        try {
            return new File(context.getFilesDir(), SESSION_FILE);
        } catch (Throwable t) {
            return null;
        }
    }

    private static final class TokenInfo {
        final String token;
        final String viewer;

        TokenInfo(String token, String viewer) {
            this.token = token == null ? "" : token;
            this.viewer = viewer == null ? "" : viewer;
        }
    }

    private static TokenInfo readSession() {
        File f = sessionFile();
        if (f == null || !f.isFile() || f.length() <= 0) return new TokenInfo("", "");
        try {
            String text = readText(f);
            if (text == null || text.trim().length() == 0) return new TokenInfo("", "");
            JSONObject o = new JSONObject(text);
            return new TokenInfo(cleanStoredToken(o.optString("token", "")),
                    o.optString("viewer", "").trim());
        } catch (Throwable t) {
            Log.w(TAG, "read AniList session failed: " + t);
            return new TokenInfo("", "");
        }
    }

    private static boolean writeSession(String token, String viewer) {
        File f = sessionFile();
        if (f == null) return false;
        try {
            JSONObject o = new JSONObject();
            o.put("token", token);
            o.put("viewer", viewer == null ? "" : viewer.trim());
            if (!writeJson(f, o)) return false;
            try {
                f.setReadable(false, false);
                f.setReadable(true, true);
                f.setWritable(false, false);
                f.setWritable(true, true);
            } catch (Throwable ignored) {
            }
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "write AniList session failed: " + t);
            return false;
        }
    }

    private static String cleanStoredToken(String raw) {
        String token = raw == null ? "" : raw.trim();
        if (token.regionMatches(true, 0, "Bearer ", 0, 7)) {
            token = token.substring(7).trim();
        }
        if (token.length() == 0 || token.equals(TOKEN_PLACEHOLDER)
                || token.toUpperCase(Locale.US).contains("PASTE")) {
            return "";
        }
        return token;
    }

    private static String readExternalTokenRaw() {
        try {
            if (!CONFIG_FILE.isFile()) return "";
            String text = readText(CONFIG_FILE);
            if (text == null || text.trim().length() == 0) return "";
            String token;
            try {
                JSONObject o = new JSONObject(text);
                token = o.optString("token", "");
            } catch (Throwable t) {
                token = text;
            }
            return cleanStoredToken(token);
        } catch (Throwable t) {
            return "";
        }
    }

    private static String readExternalViewerRaw() {
        JSONObject o = readConfigJson();
        if (o == null) return "";
        String s = o.optString("viewer", "");
        return s == null ? "" : s.trim();
    }

    private static boolean clearExternalToken() {
        try {
            JSONObject o = readConfigJson();
            if (o == null) o = new JSONObject();
            o.put("token", "");
            o.put("viewer", "");
            if (!o.has("client_id")) o.put("client_id", "");
            if (!o.has("_note")) {
                o.put("_note", "Use Connect AniList in Manga settings. The AniList app Redirect "
                        + "URL must be https://anilist.co/api/v2/oauth/pin.");
            }
            return writeJson(CONFIG_FILE, o);
        } catch (Throwable t) {
            Log.w(TAG, "clear external AniList token failed: " + t);
            return false;
        }
    }

    private static JSONObject readConfigJson() {
        try {
            if (!CONFIG_FILE.isFile() || CONFIG_FILE.length() <= 0) return null;
            String text = readText(CONFIG_FILE);
            if (text == null || text.trim().length() == 0) return null;
            String t = text.trim();
            if (!t.startsWith("{")) return null;
            return new JSONObject(t);
        } catch (Throwable t) {
            return null;
        }
    }

    /** Optional Client ID override in anilist_config.json (for development). */
    static String readClientId() {
        JSONObject o = readConfigJson();
        if (o == null) return "";
        String s = o.optString("client_id", "");
        return s == null ? "" : s.trim();
    }

    /**
     * Reads the Bearer token from private app storage. Older builds and the USB
     * import put it in anilist_config.json; that token is moved to private
     * storage once and removed from the external file.
     */
    static synchronized String readToken() {
        TokenInfo session = readSession();
        if (session.token.length() > 0) return session.token;
        String token = readExternalTokenRaw();
        if (token.length() == 0) return "";
        String viewer = readExternalViewerRaw();
        if (sessionFile() != null && writeSession(token, viewer)) {
            clearExternalToken();
            Log.i(TAG, "moved AniList token to private storage");
        } else {
            Log.w(TAG, "could not move AniList token to private storage yet");
        }
        return token;
    }

    /** Last confirmed AniList user name, or empty. */
    static synchronized String readViewerName() {
        TokenInfo session = readSession();
        if (session.token.length() > 0 || session.viewer.length() > 0) return session.viewer;
        return readExternalViewerRaw();
    }

    /** Saves the token and confirmed user name in private app storage. */
    static synchronized boolean saveToken(String token, String viewerName) {
        String clean = cleanStoredToken(token);
        if (clean.length() == 0) return false;
        String viewer = viewerName == null ? "" : viewerName.trim();
        if (!writeSession(clean, viewer)) {
            Log.w(TAG, "save AniList token failed: private storage unavailable");
            return false;
        }
        clearExternalToken();
        return true;
    }

    /** Clears the saved token and user name from private and external storage. */
    static synchronized boolean clearToken() {
        boolean ok = true;
        File f = sessionFile();
        if (f != null && f.exists() && !f.delete()) ok = false;
        if (!clearExternalToken()) ok = false;
        return ok;
    }

    // ---- per-series metadata ----

    static File metadataFile(File dir) {
        return dir == null ? null : new File(dir, "metadata.json");
    }

    static File coverJpgFile(File dir) {
        return dir == null ? null : new File(dir, "cover.jpg");
    }

    static File chapterNumsFile(File dir) {
        return dir == null ? null : new File(dir, ".chapter_nums.json");
    }

    static JSONObject readMetadata(File dir) {
        if (dir == null) return null;
        try {
            File f = metadataFile(dir);
            if (f == null || !f.isFile() || f.length() <= 0) return null;
            String text = readText(f);
            if (text == null || text.trim().length() == 0) return null;
            return new JSONObject(text);
        } catch (Throwable t) {
            Log.w(TAG, "read metadata failed: " + t);
            return null;
        }
    }

    /** Copies the Media fields into metadata.json and adds fetchedAt/syncedProgress. */
    static JSONObject writeMetadata(File dir, JSONObject media) {
        if (dir == null || !dir.isDirectory() || media == null) return null;
        try {
            JSONObject old = readMetadata(dir);
            int newId = media.optInt("id", 0);
            int synced = 0;
            if (old != null && old.optInt("id", 0) == newId) {
                synced = old.optInt("syncedProgress", 0);
            }
            JSONObject out = new JSONObject();
            out.put("id", newId);
            if (media.has("title") && !media.isNull("title")) {
                out.put("title", media.optJSONObject("title"));
            }
            if (media.has("averageScore") && !media.isNull("averageScore")) {
                out.put("averageScore", media.optInt("averageScore", 0));
            } else {
                out.put("averageScore", JSONObject.NULL);
            }
            if (media.has("chapters") && !media.isNull("chapters")) {
                out.put("chapters", media.optInt("chapters", 0));
            } else {
                out.put("chapters", JSONObject.NULL);
            }
            if (media.has("startDate") && !media.isNull("startDate")) {
                JSONObject sd = media.optJSONObject("startDate");
                JSONObject nsd = new JSONObject();
                if (sd != null) {
                    nsd.put("year", sd.isNull("year") ? JSONObject.NULL : sd.opt("year"));
                    nsd.put("month", sd.isNull("month") ? JSONObject.NULL : sd.opt("month"));
                    nsd.put("day", sd.isNull("day") ? JSONObject.NULL : sd.opt("day"));
                }
                out.put("startDate", nsd);
            } else {
                out.put("startDate", JSONObject.NULL);
            }
            if (media.has("coverImage") && !media.isNull("coverImage")) {
                out.put("coverImage", media.optJSONObject("coverImage"));
            } else {
                out.put("coverImage", JSONObject.NULL);
            }
            out.put("fetchedAt", System.currentTimeMillis());
            out.put("syncedProgress", synced);
            if (!writeJson(metadataFile(dir), out)) return null;
            return out;
        } catch (Throwable t) {
            Log.w(TAG, "write metadata failed: " + t);
            return null;
        }
    }

    static void updateSyncedProgress(File dir, int mediaId, int progress) {
        if (dir == null || !dir.isDirectory()) return;
        try {
            JSONObject meta = readMetadata(dir);
            if (meta == null) return;
            if (mediaId > 0 && meta.optInt("id", 0) != mediaId) return;
            if (progress > meta.optInt("syncedProgress", 0)) {
                meta.put("syncedProgress", progress);
                writeJson(metadataFile(dir), meta);
            }
        } catch (Throwable t) {
            Log.w(TAG, "update syncedProgress failed: " + t);
        }
    }

    static int mediaId(JSONObject meta) {
        return meta == null ? 0 : meta.optInt("id", 0);
    }

    static String displayTitle(JSONObject meta) {
        if (meta == null) return "";
        JSONObject t = meta.optJSONObject("title");
        if (t == null) return "";
        String s = t.isNull("english") ? "" : t.optString("english", "");
        if (s == null) s = "";
        s = s.trim();
        if (s.length() == 0) {
            s = t.isNull("romaji") ? "" : t.optString("romaji", "");
            if (s == null) s = "";
            s = s.trim();
        }
        return s;
    }

    static String romajiTitle(JSONObject meta) {
        if (meta == null) return "";
        JSONObject t = meta.optJSONObject("title");
        if (t == null) return "";
        String s = t.isNull("romaji") ? "" : t.optString("romaji", "");
        return s == null ? "" : s.trim();
    }

    static String coverUrl(JSONObject meta) {
        if (meta == null) return "";
        JSONObject c = meta.optJSONObject("coverImage");
        if (c == null) return "";
        String s = c.isNull("large") ? "" : c.optString("large", "");
        return s == null ? "" : s.trim();
    }

    static int averageScore(JSONObject meta) {
        if (meta == null || meta.isNull("averageScore")) return -1;
        return meta.optInt("averageScore", -1);
    }

    static int year(JSONObject meta) {
        if (meta == null) return -1;
        JSONObject sd = meta.optJSONObject("startDate");
        if (sd == null || sd.isNull("year")) return -1;
        return sd.optInt("year", -1);
    }

    /** AniList chapters, or -1 when null / unknown. */
    static int chapters(JSONObject meta) {
        if (meta == null || meta.isNull("chapters")) return -1;
        return meta.optInt("chapters", -1);
    }

    // ---- offline queue ----

    static synchronized JSONArray readQueue() {
        try {
            if (!QUEUE_FILE.isFile() || QUEUE_FILE.length() <= 0) return new JSONArray();
            String text = readText(QUEUE_FILE);
            if (text == null || text.trim().length() == 0) return new JSONArray();
            return new JSONArray(text);
        } catch (Throwable t) {
            Log.w(TAG, "read queue failed: " + t);
            preserveCorruptQueue();
            return new JSONArray();
        }
    }

    private static void preserveCorruptQueue() {
        try {
            if (!QUEUE_FILE.isFile()) return;
            File backup = new File(MangaStore.ROOT, "sync_queue.corrupt.json");
            if (backup.exists()) backup.delete();
            if (QUEUE_FILE.renameTo(backup)) {
                Log.w(TAG, "moved corrupt sync queue to " + backup.getName());
            }
        } catch (Throwable t) {
            Log.w(TAG, "could not preserve corrupt sync queue: " + t);
        }
    }

    static synchronized boolean writeQueue(JSONArray queue) {
        try {
            if (queue == null) queue = new JSONArray();
            return writeJson(QUEUE_FILE, queue);
        } catch (Throwable t) {
            Log.w(TAG, "write queue failed: " + t);
            return false;
        }
    }

    // ---- Discover cache ----

    static synchronized JSONObject getDiscover(String title) {
        String key = normTitle(title);
        if (key.length() == 0) return null;
        JSONObject cache = loadDiscoverCache();
        JSONObject entry = cache.optJSONObject(key);
        return entry == null ? null : copy(entry);
    }

    static boolean needsFetch(String title) {
        JSONObject e = getDiscover(title);
        if (e == null) return true;
        long ts = e.optLong("fetchedAt", 0L);
        return System.currentTimeMillis() - ts > DISCOVER_TTL_MS;
    }

    static synchronized JSONObject putDiscover(String title, JSONObject media) {
        String key = normTitle(title);
        if (key.length() == 0) return null;
        JSONObject entry = new JSONObject();
        try {
            entry.put("id", media == null ? 0 : media.optInt("id", 0));
            int avg = averageScore(media);
            entry.put("averageScore", avg);
            entry.put("year", year(media));
            entry.put("cover", coverUrl(media));
            String disp = displayTitle(media);
            entry.put("title", disp);
            entry.put("fetchedAt", System.currentTimeMillis());
        } catch (Throwable ignored) {
        }
        JSONObject cache = loadDiscoverCache();
        try {
            cache.put(key, entry);
        } catch (Throwable ignored) {
        }
        saveDiscoverCache(cache);
        return copy(entry);
    }

    static int discoverMediaId(JSONObject entry) {
        return entry == null ? 0 : entry.optInt("id", 0);
    }

    private static JSONObject loadDiscoverCache() {
        if (discoverCache != null) return discoverCache;
        try {
            if (DISCOVER_FILE.isFile() && DISCOVER_FILE.length() > 0) {
                String text = readText(DISCOVER_FILE);
                if (text != null && text.trim().length() > 0) {
                    discoverCache = new JSONObject(text);
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "discover cache read failed: " + t);
        }
        if (discoverCache == null) discoverCache = new JSONObject();
        return discoverCache;
    }

    private static void saveDiscoverCache(JSONObject cache) {
        try {
            if (!CACHE_DIR.isDirectory()) CACHE_DIR.mkdirs();
            writeJson(DISCOVER_FILE, cache);
        } catch (Throwable t) {
            Log.w(TAG, "discover cache write failed: " + t);
        }
    }

    private static JSONObject copy(JSONObject src) {
        try {
            return new JSONObject(src.toString());
        } catch (Throwable t) {
            return src;
        }
    }

    static String normTitle(String s) {
        if (s == null) return "";
        String low = s.toLowerCase(Locale.US).trim();
        StringBuilder sb = new StringBuilder();
        boolean space = false;
        for (int i = 0; i < low.length(); i++) {
            char c = low.charAt(i);
            if ((c >= 'a' && c <= 'z') || (c >= '0' && c <= '9')) {
                if (space && sb.length() > 0) sb.append(' ');
                space = false;
                sb.append(c);
            } else {
                space = true;
            }
        }
        return sb.toString();
    }

    static File coverCacheFile(JSONObject entry) {
        if (entry == null) return null;
        if (!COVERS_DIR.isDirectory()) COVERS_DIR.mkdirs();
        int id = entry.optInt("id", 0);
        if (id > 0) return new File(COVERS_DIR, "a" + id + ".jpg");
        String url = entry.isNull("cover") ? "" : entry.optString("cover", "");
        if (url == null || url.length() == 0) return null;
        return new File(COVERS_DIR, "u" + sha1(url) + ".jpg");
    }

    static File sourceCoverCacheFile(String url) {
        if (url == null || url.trim().length() == 0) return null;
        if (!COVERS_DIR.isDirectory()) COVERS_DIR.mkdirs();
        return new File(COVERS_DIR, "u" + sha1(url.trim()) + ".jpg");
    }

    /** Keeps the Discover cover cache below about 20 MB by deleting old files. */
    static void pruneDiscoverCache() {
        try {
            if (!COVERS_DIR.isDirectory()) return;
            File[] files = COVERS_DIR.listFiles();
            if (files == null || files.length == 0) return;
            long total = 0L;
            for (int i = 0; i < files.length; i++) {
                if (files[i] != null && files[i].isFile()) total += files[i].length();
            }
            if (total <= MAX_COVER_CACHE_BYTES) return;
            java.util.Arrays.sort(files, new java.util.Comparator<File>() {
                @Override
                public int compare(File a, File b) {
                    return Long.compare(a.lastModified(), b.lastModified());
                }
            });
            for (int i = 0; i < files.length && total > MAX_COVER_CACHE_BYTES; i++) {
                File f = files[i];
                if (f == null || !f.isFile()) continue;
                long len = f.length();
                if (f.delete()) total -= len;
            }
        } catch (Throwable t) {
            Log.w(TAG, "cover cache prune failed: " + t);
        }
    }

    // ---- file helpers ----

    static String readText(File f) {
        if (f == null || !f.isFile()) return null;
        FileInputStream in = null;
        try {
            in = new FileInputStream(f);
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0) {
                bos.write(buf, 0, n);
                if (bos.size() > 1024 * 1024) break;
            }
            return new String(bos.toByteArray(), "UTF-8");
        } catch (Throwable t) {
            return null;
        } finally {
            if (in != null) try {
                in.close();
            } catch (Throwable ignored) {
            }
        }
    }

    static boolean writeJson(File f, Object value) {
        if (f == null) return false;
        try {
            return writeBytes(f, String.valueOf(value).getBytes("UTF-8"));
        } catch (Throwable t) {
            Log.w(TAG, "write json failed: " + t);
            return false;
        }
    }

    static boolean writeBytes(File f, byte[] data) {
        if (f == null || data == null) return false;
        File parent = f.getParentFile();
        if (parent != null && !parent.isDirectory() && !parent.mkdirs() && !parent.isDirectory()) {
            return false;
        }
        File tmp = new File(parent == null ? new File(".") : parent, "." + f.getName() + ".tmp");
        FileOutputStream out = null;
        try {
            out = new FileOutputStream(tmp);
            out.write(data);
            out.flush();
        } catch (Throwable t) {
            Log.w(TAG, "write file failed: " + f.getName() + " " + t);
            if (out != null) try {
                out.close();
            } catch (Throwable ignored) {
            }
            tmp.delete();
            return false;
        } finally {
            if (out != null) try {
                out.close();
            } catch (Throwable ignored) {
            }
        }
        if (tmp.renameTo(f)) return true;
        if (f.exists() && !f.delete()) {
            tmp.delete();
            return false;
        }
        if (!tmp.renameTo(f)) {
            tmp.delete();
            return false;
        }
        return true;
    }

    private static String sha1(String s) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-1");
            byte[] d = md.digest(s.getBytes("UTF-8"));
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < d.length; i++) sb.append(String.format(Locale.US, "%02x", d[i]));
            return sb.toString();
        } catch (Throwable t) {
            return Integer.toHexString(s.hashCode());
        }
    }
}
