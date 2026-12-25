package de.telekom.epub.ui.zlib;

import android.content.Context;
import android.util.Log;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.net.UnknownHostException;

import javax.net.ssl.HttpsURLConnection;

/**
 * Z-Library app API client. Uses the same endpoints and request shape as the
 * KOReader zlibrary.koplugin: rpc.php / eapi login, eapi book search,
 * eapi download link and a direct file download into the Books folder.
 */
final class ZlibClient {
    static final String BOOKS_DIR = "/storage/sdcard1/Books";
    private static final String USER_AGENT =
            "zlibrary.koplugin/1.0 (TolinoLaunchpad; Android 4.4.2)";
    private static final String EAPI_SOURCE = "zlibrary.koplugin";
    private static final int MAX_REDIRECTS = 5;
    private static final int MAX_BODY = 6 * 1024 * 1024;

    private static final String[] SEEDS = {
            "https://z-lib.fo",
            "https://library-oceania.sk",
            "https://library-latin.sk",
            "https://z-lib.fm",
            "https://library-asia.sk",
            "https://lib-africa.sk",
            "https://z-library.do",
            "https://z-lib.gd",
            "https://1lib.sk",
            "https://z-lib.gl",
            "https://z-library.rs",
            "https://z-lib.do",
            "https://z-lib.gs",
            "https://z-library.sk"
    };

    private static final String[] DOMAIN_LISTS = {
            "https://fastly.jsdelivr.net/gh/ZlibraryKO/zlibrary.koplugin@main/assets/domains.json",
            "https://cdn.jsdelivr.net/gh/ZlibraryKO/zlibrary.koplugin@main/assets/domains.json",
            "https://raw.githubusercontent.com/ZlibraryKO/zlibrary.koplugin/main/assets/domains.json"
    };

    static final class Resp {
        int code;
        String body;
        String error;
        String origin;
    }

    static final class LoginResult {
        String userId = "";
        String userKey = "";
        String email = "";
        String base = "";
        String error = "";
    }

    static final class SearchResult {
        JSONArray books;
        String error = "";
    }

    static final class DownloadResult {
        String path = "";
        String filename = "";
        String error = "";
    }

    interface Progress {
        void onProgress(int percent, long bytes);
    }

    private ZlibClient() {
    }

    static String enc(String s) {
        try {
            return URLEncoder.encode(s == null ? "" : s, "UTF-8");
        } catch (Throwable t) {
            return "";
        }
    }

    private static String trimBase(String base) {
        if (base == null) return "";
        String b = base.trim();
        while (b.endsWith("/")) b = b.substring(0, b.length() - 1);
        return b;
    }

    private static String originOf(String url) {
        try {
            URL u = new URL(url);
            String port = u.getPort() > 0 ? ":" + u.getPort() : "";
            return u.getProtocol() + "://" + u.getHost() + port;
        } catch (Throwable t) {
            return "";
        }
    }

    private static void applyTls(HttpURLConnection conn) {
        if (!(conn instanceof HttpsURLConnection)) return;
        try {
            Class<?> c = Class.forName("de.telekom.epub.ui.news.Tls12SocketFactory");
            c.getMethod("apply", HttpsURLConnection.class)
                    .invoke(null, (HttpsURLConnection) conn);
        } catch (Throwable t) {
            Log.w(ZlibUi.TAG, "TLS 1.2 helper unavailable: " + t);
        }
    }

    private static String networkError(Throwable t) {
        if (t instanceof UnknownHostException) {
            return "Could not find the server address.";
        }
        String m = t.getMessage();
        if (m == null) m = t.toString();
        if (m.contains("timeout") || m.contains("timed out")) {
            return "Request timed out. Check the connection and try again.";
        }
        return "Network request failed: " + m;
    }

    /**
     * One HTTP request with manual redirect handling (keeps POST on 307/308,
     * turns it into GET on 301/302/303) and TLS 1.2 on old Android.
     */
    static Resp request(String method, String urlStr, String body, String cookie,
                        String referer, String origin, String contentType,
                        int connectMs, int readMs) {
        Resp out = new Resp();
        String current = urlStr;
        String currentMethod = method;
        String currentBody = body;
        for (int hop = 0; hop <= MAX_REDIRECTS; hop++) {
            HttpURLConnection conn = null;
            try {
                URL url = new URL(current);
                conn = (HttpURLConnection) url.openConnection();
                applyTls(conn);
                conn.setInstanceFollowRedirects(false);
                conn.setConnectTimeout(connectMs);
                conn.setReadTimeout(readMs);
                conn.setUseCaches(false);
                conn.setRequestMethod(currentMethod);
                conn.setRequestProperty("User-Agent", USER_AGENT);
                String path = url.getPath() == null ? "" : url.getPath();
                if (path.startsWith("/eapi/")) {
                    conn.setRequestProperty("source", EAPI_SOURCE);
                }
                if (cookie != null && cookie.length() > 0) {
                    conn.setRequestProperty("Cookie", cookie);
                }
                if (referer != null && referer.length() > 0) {
                    conn.setRequestProperty("Referer", referer);
                }
                if (origin != null && origin.length() > 0) {
                    conn.setRequestProperty("Origin", origin);
                }
                if ("POST".equals(currentMethod)) {
                    conn.setRequestProperty("Content-Type",
                            contentType != null ? contentType
                                    : "application/x-www-form-urlencoded; charset=UTF-8");
                    conn.setRequestProperty("Accept",
                            "application/json, text/javascript, */*; q=0.01");
                    conn.setRequestProperty("X-Requested-With", "XMLHttpRequest");
                    if (currentBody != null) {
                        byte[] data = currentBody.getBytes("UTF-8");
                        conn.setDoOutput(true);
                        conn.setFixedLengthStreamingMode(data.length);
                        OutputStream os = conn.getOutputStream();
                        try {
                            os.write(data);
                            os.flush();
                        } finally {
                            try {
                                os.close();
                            } catch (Throwable ignored) {
                            }
                        }
                    }
                } else {
                    conn.setRequestProperty("Accept", "application/json, */*");
                }
                int code = conn.getResponseCode();
                out.code = code;
                if (code == 301 || code == 302 || code == 303 || code == 307 || code == 308) {
                    String loc = conn.getHeaderField("Location");
                    if (loc == null || loc.length() == 0) {
                        out.error = "Redirect without location";
                        return out;
                    }
                    URL next = new URL(url, loc);
                    // Never downgrade https to plain http.
                    if ("https".equalsIgnoreCase(url.getProtocol())
                            && !"https".equalsIgnoreCase(next.getProtocol())) {
                        out.error = "Server redirected to an unsafe address";
                        return out;
                    }
                    current = next.toString();
                    if (code != 307 && code != 308 && "POST".equals(currentMethod)) {
                        currentMethod = "GET";
                        currentBody = null;
                    }
                    continue;
                }
                InputStream in = code >= 400 ? conn.getErrorStream() : conn.getInputStream();
                out.body = readStream(in);
                out.origin = originOf(current);
                if (code < 200 || code >= 300) {
                    String msg = jsonError(out.body);
                    out.error = msg != null && msg.length() > 0
                            ? msg : ("HTTP error " + code);
                }
                return out;
            } catch (Throwable t) {
                out.error = networkError(t);
                out.body = "";
                return out;
            } finally {
                if (conn != null) {
                    try {
                        conn.disconnect();
                    } catch (Throwable ignored) {
                    }
                }
            }
        }
        out.error = "Too many redirects";
        return out;
    }

    private static String readStream(InputStream in) throws IOException {
        if (in == null) return "";
        ByteArrayOutputStream bos = new ByteArrayOutputStream();
        byte[] buf = new byte[8192];
        int n;
        try {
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

    private static String jsonError(String body) {
        try {
            JSONObject o = new JSONObject(body == null ? "" : body);
            if (o.has("error")) {
                Object e = o.opt("error");
                if (e instanceof JSONObject) {
                    String m = ((JSONObject) e).optString("message", "");
                    if (m.length() > 0) return m;
                }
                String s = o.optString("error", "");
                if (s.length() > 0) return s;
            }
            String message = o.optString("message", "");
            if (message.length() > 0) return message;
            JSONArray errors = o.optJSONArray("errors");
            if (errors != null && errors.length() > 0) {
                Object first = errors.opt(0);
                if (first instanceof JSONObject) {
                    String m = ((JSONObject) first).optString("message", "");
                    if (m.length() > 0) return m;
                } else if (first != null) {
                    return String.valueOf(first);
                }
            }
        } catch (Throwable ignored) {
        }
        return "";
    }

    private static String sessionCookie(Context ctx) {
        return "remix_userid=" + ZlibPrefs.userId(ctx)
                + "; remix_userkey=" + ZlibPrefs.userKey(ctx);
    }

    static boolean healthCheck(String base) {
        String b = trimBase(base);
        if (b.length() == 0) return false;
        Resp r = request("GET", b + "/eapi/info/ok", null, null, null, null,
                null, 5000, 9000);
        if (r.error != null && r.error.length() > 0) return false;
        try {
            JSONObject o = new JSONObject(r.body == null ? "" : r.body);
            return o.optInt("success", 0) == 1;
        } catch (Throwable t) {
            return false;
        }
    }

    /** Finds and saves a working Z-Library server address. */
    static String resolveBase(Context ctx) {
        String saved = trimBase(ZlibPrefs.base(ctx));
        if (saved.length() > 0 && healthCheck(saved)) return saved;
        for (int i = 0; i < SEEDS.length; i++) {
            String seed = SEEDS[i];
            if (seed.equals(saved)) continue;
            if (healthCheck(seed)) {
                ZlibPrefs.setBase(ctx, seed);
                return seed;
            }
        }
        // Fall back to the public mirror list when the seeds do not answer.
        for (int i = 0; i < DOMAIN_LISTS.length; i++) {
            Resp r = request("GET", DOMAIN_LISTS[i], null, null, null, null,
                    null, 5000, 9000);
            if (r.error != null && r.error.length() > 0) continue;
            try {
                JSONObject o = new JSONObject(r.body == null ? "" : r.body);
                JSONArray domains = o.optJSONArray("domains");
                if (domains == null) continue;
                for (int j = 0; j < domains.length(); j++) {
                    JSONObject d = domains.optJSONObject(j);
                    String host = d == null ? "" : d.optString("domain", "");
                    if (host.length() == 0) continue;
                    String base = "https://" + host;
                    if (base.equals(saved)) continue;
                    if (healthCheck(base)) {
                        ZlibPrefs.setBase(ctx, base);
                        return base;
                    }
                }
            } catch (Throwable ignored) {
            }
        }
        return "";
    }

    static LoginResult login(Context ctx, String email, String password) {
        LoginResult res = new LoginResult();
        res.email = email;
        String base = resolveBase(ctx);
        if (base.length() == 0) {
            res.error = "Could not find a working Z-Library server. Check Wi-Fi and try again.";
            return res;
        }
        res.base = base;
        String rpcBody = "isModal=true"
                + "&email=" + enc(email)
                + "&password=" + enc(password)
                + "&site_mode=books"
                + "&action=login"
                + "&gg_json_mode=1"
                + "&redirectUrl=" + enc(base + "/");
        Resp r = request("POST", base + "/rpc.php", rpcBody, null,
                base + "/", base, null, 10000, 15000);
        LoginResult parsed = parseLogin(r.body);
        if (parsed != null && parsed.userId != null && parsed.userId.length() > 0
                && parsed.userKey != null && parsed.userKey.length() > 0) {
            parsed.base = r.origin != null && r.origin.length() > 0 ? r.origin : base;
            parsed.email = email;
            return parsed;
        }
        String firstError = parsed != null && parsed.error != null ? parsed.error : "";
        if (firstError.contains("Too many logins")) {
            res.error = firstError;
            return res;
        }
        if ((firstError.length() == 0) && r.error != null) firstError = r.error;

        // rpc.php declined or could not be used: try the eapi login endpoint.
        String eapiBody = "email=" + enc(email) + "&password=" + enc(password);
        Resp r2 = request("POST", base + "/eapi/user/login", eapiBody, null,
                base + "/", base, null, 10000, 15000);
        LoginResult parsed2 = parseLogin(r2.body);
        if (parsed2 != null && parsed2.userId != null && parsed2.userId.length() > 0
                && parsed2.userKey != null && parsed2.userKey.length() > 0) {
            parsed2.base = r2.origin != null && r2.origin.length() > 0 ? r2.origin : base;
            parsed2.email = email;
            return parsed2;
        }
        if (parsed2 != null && parsed2.error != null && parsed2.error.length() > 0) {
            res.error = parsed2.error;
        } else if (firstError.length() > 0) {
            res.error = firstError;
        } else {
            res.error = "Login failed. Check your email and password.";
        }
        return res;
    }

    private static LoginResult parseLogin(String body) {
        try {
            JSONObject o = new JSONObject(body == null ? "" : body);
            JSONObject session = o.optJSONObject("response");
            if (session == null) session = o.optJSONObject("user");
            if (session == null) {
                LoginResult fail = new LoginResult();
                fail.error = jsonError(body);
                return fail;
            }
            String id = session.optString("user_id", "");
            if (id.length() == 0) id = session.optString("id", "");
            String key = session.optString("user_key", "");
            if (key.length() == 0) key = session.optString("remix_userkey", "");
            LoginResult out = new LoginResult();
            out.userId = id;
            out.userKey = key;
            if (id.length() == 0 || key.length() == 0) {
                String msg = session.optString("message", "");
                out.error = msg.length() > 0 ? msg : jsonError(body);
                if (out.error.length() == 0) {
                    out.error = "Incorrect email or password.";
                }
            }
            return out;
        } catch (Throwable t) {
            LoginResult fail = new LoginResult();
            fail.error = jsonError(body);
            if (fail.error.length() == 0) fail.error = "Unexpected server response.";
            return fail;
        }
    }

    static SearchResult search(Context ctx, String query, int page) {
        SearchResult res = new SearchResult();
        String base = trimBase(ZlibPrefs.base(ctx));
        if (base.length() == 0) base = resolveBase(ctx);
        if (base.length() == 0) {
            res.error = "Could not find a working Z-Library server.";
            return res;
        }
        String body = "message=" + enc(query) + "&page=" + page + "&limit=30";
        Resp r = request("POST", base + "/eapi/book/search", body,
                sessionCookie(ctx), base + "/", base, null, 15000, 20000);
        if (r.origin != null && r.origin.length() > 0
                && !r.origin.equals(base) && r.origin.contains("://")) {
            ZlibPrefs.setBase(ctx, r.origin);
        }
        if (r.code == 429) {
            res.error = "Z-Library is limiting searches right now. Please try again later.";
            return res;
        }
        if (r.error != null && r.error.length() > 0) {
            if (r.body != null && r.body.contains("Access denied")) {
                res.error = "Z-Library refused the search. Sign out and sign in again.";
            } else {
                res.error = r.error;
            }
            return res;
        }
        try {
            JSONObject o = new JSONObject(r.body == null ? "" : r.body);
            JSONArray books = o.optJSONArray("books");
            if (books == null) {
                String msg = jsonError(r.body);
                res.error = msg.length() > 0 ? msg : "No results returned.";
                return res;
            }
            res.books = books;
            return res;
        } catch (Throwable t) {
            res.error = "Could not read search results.";
            return res;
        }
    }

    /** Fetches full details when a search row has no usable format. */
    static JSONObject fetchBookDetails(Context ctx, JSONObject book) {
        String id = book.optString("id", "");
        String hash = book.optString("hash", "");
        String base = trimBase(ZlibPrefs.base(ctx));
        if (base.length() == 0 || id.length() == 0 || hash.length() == 0) return null;
        Resp r = request("GET", base + "/eapi/book/" + enc(id) + "/" + enc(hash),
                null, sessionCookie(ctx), base + "/", null, null, 15000, 15000);
        if (r.error != null && r.error.length() > 0) return null;
        try {
            JSONObject o = new JSONObject(r.body == null ? "" : r.body);
            return o.optJSONObject("book");
        } catch (Throwable t) {
            return null;
        }
    }

    private static String usableFormat(String format) {
        if (format == null) return "";
        String f = format.trim();
        if (f.length() == 0 || f.equalsIgnoreCase("N/A")) return "";
        for (int i = 0; i < f.length(); i++) {
            char c = f.charAt(i);
            if (!Character.isLetterOrDigit(c)) return "";
        }
        if (f.length() > 8) return "";
        return f.toLowerCase();
    }

    private static String safeName(String raw, int maxBytes) {
        if (raw == null) raw = "";
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < raw.length(); i++) {
            char c = raw.charAt(i);
            if (c < 32) continue;
            if ("\\/:*?\"<>|".indexOf(c) >= 0) sb.append('_');
            else sb.append(c);
        }
        String s = sb.toString().trim();
        while (s.endsWith(".") || s.endsWith(" ")) {
            s = s.substring(0, s.length() - 1);
        }
        if (s.length() == 0) s = "Unknown Book";
        // Cap the base name well below the 255-byte file-name limit.
        int limit = Math.min(s.length(), maxBytes);
        while (limit > 1 && s.substring(0, limit).getBytes().length > maxBytes) {
            limit--;
        }
        return s.substring(0, limit).trim();
    }

    private static File uniqueFile(File dir, String filename) {
        File f = new File(dir, filename);
        if (!f.exists()) return f;
        int dot = filename.lastIndexOf('.');
        String base = dot > 0 ? filename.substring(0, dot) : filename;
        String ext = dot > 0 ? filename.substring(dot) : "";
        for (int n = 2; n < 1000; n++) {
            File c = new File(dir, base + " (" + n + ")" + ext);
            if (!c.exists()) return c;
        }
        return new File(dir, base + " (" + System.currentTimeMillis() + ")" + ext);
    }

    static DownloadResult download(Context ctx, JSONObject book, Progress progress) {
        DownloadResult res = new DownloadResult();
        String id = book.optString("id", "");
        String hash = book.optString("hash", "");
        if (id.length() == 0 || hash.length() == 0) {
            res.error = "Book identifiers are missing.";
            return res;
        }
        String base = trimBase(ZlibPrefs.base(ctx));
        if (base.length() == 0) base = resolveBase(ctx);
        if (base.length() == 0) {
            res.error = "Could not find a working Z-Library server.";
            return res;
        }
        String format = usableFormat(book.optString("extension", ""));
        if (format.length() == 0) {
            JSONObject details = fetchBookDetails(ctx, book);
            if (details != null) {
                format = usableFormat(details.optString("extension", ""));
                if (format.length() == 0) format = usableFormat(details.optString("format", ""));
                if (book.optString("title", "").length() == 0) {
                    book = details;
                }
            }
        }
        if (format.length() == 0) {
            res.error = "This book's file type is unknown, so it cannot be downloaded.";
            return res;
        }
        Resp linkResp = request("GET",
                base + "/eapi/book/" + enc(id) + "/" + enc(hash) + "/file",
                null, sessionCookie(ctx), base + "/", null, null, 15000, 15000);
        if (linkResp.error != null && linkResp.error.length() > 0) {
            res.error = linkResp.error;
            return res;
        }
        String downloadLink = "";
        try {
            JSONObject o = new JSONObject(linkResp.body == null ? "" : linkResp.body);
            JSONObject file = o.optJSONObject("file");
            if (file != null) {
                downloadLink = file.optString("downloadLink", "");
                String fileExt = usableFormat(file.optString("extension", ""));
                if (fileExt.length() > 0) format = fileExt;
                if (downloadLink.length() == 0 && file.has("allowDownload")
                        && !file.optBoolean("allowDownload", true)) {
                    res.error = "Download limit reached. Please try again later.";
                    return res;
                }
            }
        } catch (Throwable ignored) {
        }
        if (downloadLink.length() == 0) {
            res.error = "No download link in the server response. The daily limit may be used up.";
            return res;
        }

        String title = book.optString("title", "Unknown Title").trim();
        String author = book.optString("author", "Unknown Author").trim();
        if (title.length() == 0) title = "Unknown Title";
        if (author.length() == 0) author = "Unknown Author";
        String name = safeName(title + " - " + author + "." + format, 200);
        File dir = new File(BOOKS_DIR);
        if (!dir.exists() && !dir.mkdirs()) {
            res.error = "Cannot create the Books folder.";
            return res;
        }
        File target = uniqueFile(dir, name);
        File temp = new File(dir, target.getName() + ".part");
        if (temp.exists()) temp.delete();

        String url = downloadLink;
        String baseHost = hostOf(base);
        String linkHost = hostOf(url);
        boolean sendCookie = linkHost.length() > 0 && baseHost.length() > 0
                && (linkHost.equals(baseHost) || linkHost.endsWith("." + baseHost)
                || baseHost.endsWith("." + linkHost));
        if (progress != null) progress.onProgress(0, 0);
        for (int hop = 0; hop <= MAX_REDIRECTS; hop++) {
            HttpURLConnection conn = null;
            FileOutputStream fos = null;
            try {
                URL u = new URL(url);
                conn = (HttpURLConnection) u.openConnection();
                applyTls(conn);
                conn.setInstanceFollowRedirects(false);
                conn.setConnectTimeout(15000);
                conn.setReadTimeout(30000);
                conn.setRequestProperty("User-Agent", USER_AGENT);
                conn.setRequestProperty("Accept", "*/*");
                String h = hostOf(url);
                if (sendCookie && h.length() > 0 && (h.equals(baseHost)
                        || h.endsWith("." + baseHost))) {
                    conn.setRequestProperty("Cookie", sessionCookie(ctx));
                }
                conn.setRequestProperty("Referer", base + "/");
                int code = conn.getResponseCode();
                if (code == 301 || code == 302 || code == 303 || code == 307 || code == 308) {
                    String loc = conn.getHeaderField("Location");
                    if (loc == null || loc.length() == 0) {
                        res.error = "Redirect without location";
                        return res;
                    }
                    url = new URL(u, loc).toString();
                    continue;
                }
                if (code != 200 && code != 206) {
                    res.error = "Download failed (HTTP " + code + ")";
                    return res;
                }
                String type = conn.getContentType();
                if (type != null && type.toLowerCase().contains("text/html")) {
                    res.error = "Download limit reached or the server sent a web page.";
                    return res;
                }
                long total = conn.getContentLength();
                InputStream in = conn.getInputStream();
                fos = new FileOutputStream(temp);
                byte[] buf = new byte[16384];
                long got = 0;
                int lastPct = -1;
                int n;
                while ((n = in.read(buf)) > 0) {
                    if (got == 0 && n >= 1 && buf[0] == '<') {
                        // HTML page instead of a book file.
                        try {
                            in.close();
                        } catch (Throwable ignored) {
                        }
                        try {
                            fos.close();
                        } catch (Throwable ignored) {
                        }
                        fos = null;
                        temp.delete();
                        res.error = "Download limit reached or the server sent a web page.";
                        return res;
                    }
                    fos.write(buf, 0, n);
                    got += n;
                    if (progress != null) {
                        int pct = total > 0 ? (int) (got * 100 / total) : -1;
                        if (total <= 0) {
                            if ((got / 65536) != lastPct) {
                                lastPct = (int) (got / 65536);
                                progress.onProgress(-1, got);
                            }
                        } else if (pct / 4 != lastPct) {
                            lastPct = pct / 4;
                            progress.onProgress(Math.min(pct, 100), got);
                        }
                    }
                }
                fos.flush();
                in.close();
                try {
                    fos.getFD().sync();
                } catch (Throwable ignored) {
                }
                fos.close();
                fos = null;
                if (got <= 0) {
                    temp.delete();
                    res.error = "The downloaded file is empty.";
                    return res;
                }
                if (!temp.renameTo(target)) {
                    // Rename can fail across mounts; copy then delete.
                    FileOutputStream out2 = new FileOutputStream(target);
                    java.io.FileInputStream in2 = new java.io.FileInputStream(temp);
                    try {
                        byte[] cp = new byte[16384];
                        int r;
                        while ((r = in2.read(cp)) > 0) out2.write(cp, 0, r);
                        out2.flush();
                    } finally {
                        try {
                            in2.close();
                        } catch (Throwable ignored) {
                        }
                        try {
                            out2.close();
                        } catch (Throwable ignored) {
                        }
                    }
                    temp.delete();
                }
                res.path = target.getAbsolutePath();
                res.filename = target.getName();
                if (progress != null) progress.onProgress(100, got);
                return res;
            } catch (Throwable t) {
                temp.delete();
                res.error = networkError(t);
                return res;
            } finally {
                try {
                    if (fos != null) fos.close();
                } catch (Throwable ignored) {
                }
                if (conn != null) {
                    try {
                        conn.disconnect();
                    } catch (Throwable ignored) {
                    }
                }
            }
        }
        res.error = "Too many redirects";
        temp.delete();
        return res;
    }

    private static String hostOf(String url) {
        try {
            String h = new URL(url).getHost();
            return h == null ? "" : h.toLowerCase();
        } catch (Throwable t) {
            return "";
        }
    }
}
