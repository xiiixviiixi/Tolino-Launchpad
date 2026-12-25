package de.telekom.epub.ui.manga;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.security.MessageDigest;

/** HTTP/JSON client for the RakuYomi Bridge server on 127.0.0.1:8787. */
final class RakuClient {
    static final String BRIDGE_PKG = "git.shin.rakuyomi_bridge.headless";
    static final String START_URI = "rakuyomi_bridge://start";
    static final String STOP_URI = "rakuyomi_bridge://stop";
    static final String DEFAULT_DOWNLOAD_DIR = "/storage/sdcard1/koreader/rakuyomi/downloads";
    private static final String BASE = "http://127.0.0.1:8787";
    private static final int MAX_BODY = 3 * 1024 * 1024;

    static final class Resp {
        final int code;
        final String body;
        final String error;

        Resp(int code, String body, String error) {
            this.code = code;
            this.body = body;
            this.error = error;
        }

        boolean ok() {
            return code >= 200 && code < 300;
        }

        JSONObject obj() {
            try {
                return new JSONObject(body == null ? "" : body);
            } catch (Throwable t) {
                return null;
            }
        }

        JSONArray arr() {
            try {
                return new JSONArray(body == null ? "" : body);
            } catch (Throwable t) {
                return null;
            }
        }

        String message() {
            if (error != null && error.length() > 0) return error;
            try {
                JSONObject o = new JSONObject(body == null ? "" : body);
                String m = o.optString("message", "");
                if (m != null && m.length() > 0) return m;
                String e = o.optString("error", "");
                if (e != null && e.length() > 0) return e;
            } catch (Throwable ignored) {
            }
            String b = body == null ? "" : body.trim();
            if (b.length() > 160) b = b.substring(0, 160);
            return b.length() > 0 ? b : ("HTTP " + code);
        }
    }

    private RakuClient() {
    }

    static String str(JSONObject o, String key, String fallback) {
        if (o == null || o.isNull(key)) return fallback;
        String v = o.optString(key, fallback);
        return v == null ? fallback : v;
    }

    static String enc(String s) {
        try {
            return URLEncoder.encode(s == null ? "" : s, "UTF-8").replace("+", "%20");
        } catch (Throwable t) {
            return "";
        }
    }

    static Resp request(String method, String path, String body, int readTimeout) {
        HttpURLConnection conn = null;
        try {
            URL url = new URL(BASE + path);
            conn = (HttpURLConnection) url.openConnection();
            conn.setConnectTimeout(2500);
            conn.setReadTimeout(readTimeout);
            conn.setRequestMethod(method);
            conn.setUseCaches(false);
            conn.setRequestProperty("Accept", "application/json");
            if (body != null) {
                byte[] data = body.getBytes("UTF-8");
                conn.setDoOutput(true);
                conn.setRequestProperty("Content-Type", "application/json");
                conn.setFixedLengthStreamingMode(data.length);
                OutputStream out = conn.getOutputStream();
                try {
                    out.write(data);
                    out.flush();
                } finally {
                    try {
                        out.close();
                    } catch (Throwable ignored) {
                    }
                }
            }
            int code = conn.getResponseCode();
            InputStream in = code >= 400 ? conn.getErrorStream() : conn.getInputStream();
            String text = readStream(in);
            return new Resp(code, text, null);
        } catch (Throwable t) {
            String msg = t.getMessage() == null ? t.toString() : t.getMessage();
            return new Resp(-1, "", msg);
        } finally {
            if (conn != null) {
                try {
                    conn.disconnect();
                } catch (Throwable ignored) {
                }
            }
        }
    }

    private static String readStream(InputStream in) throws Exception {
        if (in == null) return "";
        ByteArrayOutputStream bos = new ByteArrayOutputStream();
        try {
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0) {
                bos.write(buf, 0, n);
                if (bos.size() > MAX_BODY) break;
            }
        } finally {
            try {
                in.close();
            } catch (Throwable ignored) {
            }
        }
        return new String(bos.toByteArray(), "UTF-8");
    }

    static Resp get(String path, int timeout) {
        return request("GET", path, null, timeout);
    }

    static Resp post(String path, String body, int timeout) {
        return request("POST", path, body, timeout);
    }

    static Resp put(String path, String body, int timeout) {
        return request("PUT", path, body, timeout);
    }

    static Resp delete(String path, int timeout) {
        return request("DELETE", path, null, timeout);
    }

    static boolean ping() {
        return get("/health-check", 1500).ok();
    }

    static Resp installedSources() {
        return get("/installed-sources", 15000);
    }

    static Resp availableSources() {
        return get("/available-sources", 90000);
    }

    static Resp search(String q, int page) {
        return get("/mangas?q=" + enc(q) + "&page=" + page, 90000);
    }

    static Resp settings() {
        return get("/settings", 10000);
    }

    static Resp details(String source, String manga) {
        return get("/mangas/" + enc(source) + "/" + enc(manga) + "/details", 90000);
    }

    static Resp chapters(String source, String manga) {
        return get("/mangas/" + enc(source) + "/" + enc(manga) + "/chapters", 25000);
    }

    static Resp refreshChapters(String source, String manga) {
        return post("/mangas/" + enc(source) + "/" + enc(manga) + "/refresh-chapters", "0", 90000);
    }

    static Resp refreshDetails(String source, String manga) {
        return post("/mangas/" + enc(source) + "/" + enc(manga) + "/refresh-details", "0", 90000);
    }

    static Resp addToLibrary(String source, String manga) {
        return post("/mangas/" + enc(source) + "/" + enc(manga) + "/add-to-library", null, 25000);
    }

    static Resp removeFromLibrary(String source, String manga) {
        return post("/mangas/" + enc(source) + "/" + enc(manga) + "/remove-from-library", null, 25000);
    }

    static Resp updateLastRead(String source, String manga, String chapter) {
        return post("/mangas/" + enc(source) + "/" + enc(manga) + "/chapters/" + enc(chapter)
                + "/update-last-read", null, 20000);
    }

    static Resp markChapterRead(String source, String manga, String chapter, boolean read) {
        JSONObject body = new JSONObject();
        try {
            body.put("state", read);
        } catch (Throwable ignored) {
        }
        return post("/mangas/" + enc(source) + "/" + enc(manga) + "/chapters/" + enc(chapter)
                + "/mark-as-read", body.toString(), 20000);
    }

    static Resp createDownloadJob(String source, String manga, String chapter) {
        JSONObject body = new JSONObject();
        try {
            body.put("source_id", source);
            body.put("manga_id", manga);
            body.put("chapter_id", chapter);
            body.put("current_chapter_id", chapter);
        } catch (Throwable ignored) {
        }
        return post("/jobs/download-chapter", body.toString(), 20000);
    }

    static Resp job(String id) {
        return get("/jobs/" + enc(id), 20000);
    }

    static Resp cancelJob(String id) {
        return delete("/jobs/" + enc(id), 15000);
    }

    static Resp installSource(String id, String sourceOfSource, JSONArray languages) {
        JSONObject body = new JSONObject();
        try {
            if (sourceOfSource != null && sourceOfSource.length() > 0) {
                body.put("source_of_source", sourceOfSource);
            }
            if (languages != null && languages.length() > 0) {
                body.put("languages", languages);
            }
        } catch (Throwable ignored) {
        }
        return post("/available-sources/" + enc(id) + "/install", body.toString(), 180000);
    }

    static Resp uninstallSource(String id) {
        return delete("/installed-sources/" + enc(id), 30000);
    }

    static JSONArray settingsLanguages() {
        Resp r = settings();
        if (r.ok()) {
            JSONObject o = r.obj();
            if (o != null) {
                JSONArray langs = o.optJSONArray("languages");
                if (langs != null && langs.length() > 0) return langs;
            }
        }
        JSONArray fallback = new JSONArray();
        fallback.put("en");
        return fallback;
    }

    static String downloadDir() {
        Resp r = settings();
        if (r.ok()) {
            JSONObject o = r.obj();
            if (o != null && !o.isNull("storage_path")) {
                String p = o.optString("storage_path", "").trim();
                if (p.length() > 0 && !"null".equalsIgnoreCase(p)) return p;
            }
        }
        return DEFAULT_DOWNLOAD_DIR;
    }

    /** Path of a downloaded chapter file, or null when it is not on disk. */
    static String chapterPath(String dir, String source, String manga, String chapter) {
        if (dir == null || dir.length() == 0) dir = DEFAULT_DOWNLOAD_DIR;
        if (source == null || manga == null || chapter == null) return null;
        String hash = chapterHash(source, manga, chapter);
        if (hash == null) return null;
        String base = dir + "/" + hash;
        File cbz = new File(base + ".cbz");
        if (cbz.isFile() && cbz.length() > 0) return cbz.getAbsolutePath();
        File epub = new File(base + ".epub");
        if (epub.isFile() && epub.length() > 0) return epub.getAbsolutePath();
        return null;
    }

    static String chapterHash(String source, String manga, String chapter) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            md.update((source == null ? "" : source).getBytes("UTF-8"));
            md.update((manga == null ? "" : manga).getBytes("UTF-8"));
            md.update((chapter == null ? "" : chapter).getBytes("UTF-8"));
            return base64UrlNoPad(md.digest());
        } catch (Throwable t) {
            return null;
        }
    }

    private static String base64UrlNoPad(byte[] data) {
        String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_";
        StringBuilder sb = new StringBuilder();
        int i = 0;
        while (i < data.length) {
            int b0 = data[i++] & 0xff;
            int b1 = i < data.length ? data[i++] & 0xff : -1;
            int b2 = i < data.length ? data[i++] & 0xff : -1;
            sb.append(chars.charAt(b0 >> 2));
            sb.append(chars.charAt(((b0 & 3) << 4) | (b1 < 0 ? 0 : (b1 >> 4))));
            if (b1 >= 0) {
                sb.append(chars.charAt(((b1 & 15) << 2) | (b2 < 0 ? 0 : (b2 >> 6))));
            }
            if (b2 >= 0) {
                sb.append(chars.charAt(b2 & 63));
            }
        }
        return sb.toString();
    }
}
