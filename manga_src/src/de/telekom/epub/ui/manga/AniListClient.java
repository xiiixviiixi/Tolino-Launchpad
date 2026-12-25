package de.telekom.epub.ui.manga;

import android.util.Log;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;

import javax.net.ssl.HttpsURLConnection;

/** Minimal GraphQL client for AniList (graphql.anilist.co). */
final class AniListClient {
    private static final String TAG = "TOLINO_ANILIST";
    private static final String API = "https://graphql.anilist.co";
    private static final String USER_AGENT =
            "TolinoLaunchpadManga/1.0 (Android 4.4.2)";

    private static final long MIN_GAP_MS = 1500L;
    private static final int MAX_429_RETRIES = 2;
    private static final long DEFAULT_429_WAIT_MS = 60000L;
    private static final long MAX_RETRY_WAIT_MS = 180000L;

    private static final Object RATE_LOCK = new Object();
    private static long nextAllowedMs = 0L;
    private static long blockedUntilMs = 0L;

    static final int KIND_NETWORK = 1;
    static final int KIND_AUTH = 2;
    static final int KIND_RATE = 3;
    static final int KIND_API = 4;

    static final class AniListException extends Exception {
        final int kind;

        AniListException(int kind, String message) {
            super(message);
            this.kind = kind;
        }
    }

    private AniListClient() {
    }

    private static void sleepQuiet(long ms) {
        if (ms <= 0) return;
        try {
            Thread.sleep(ms);
        } catch (InterruptedException ignored) {
            Thread.currentThread().interrupt();
        }
    }

    /** Keeps at least 1.5 s between request starts and respects 429 waits. */
    private static void waitForSlot() {
        long wait;
        synchronized (RATE_LOCK) {
            long now = System.currentTimeMillis();
            long start = Math.max(now, Math.max(nextAllowedMs, blockedUntilMs));
            nextAllowedMs = start + MIN_GAP_MS;
            wait = start - now;
        }
        if (wait > 0) sleepQuiet(wait);
    }

    private static void noteRateLimit(long waitMs) {
        synchronized (RATE_LOCK) {
            long until = System.currentTimeMillis() + waitMs;
            if (until > blockedUntilMs) blockedUntilMs = until;
            if (until > nextAllowedMs) nextAllowedMs = until;
        }
    }

    private static void noteRemaining(String remaining) {
        if (remaining == null) return;
        try {
            long v = Long.parseLong(remaining.trim());
            if (v <= 0) {
                Log.w(TAG, "X-RateLimit-Remaining=0, pausing 60s");
                noteRateLimit(DEFAULT_429_WAIT_MS);
            } else if (v <= 5) {
                Log.i(TAG, "X-RateLimit-Remaining=" + v);
            }
        } catch (Throwable ignored) {
        }
    }

    private static void applyTls(HttpURLConnection conn) {
        if (!(conn instanceof HttpsURLConnection)) return;
        try {
            Class<?> c = Class.forName("de.telekom.epub.ui.news.Tls12SocketFactory");
            c.getMethod("apply", HttpsURLConnection.class)
                    .invoke(null, (HttpsURLConnection) conn);
        } catch (Throwable t) {
            Log.w(TAG, "TLS 1.2 helper unavailable: " + t);
        }
    }

    private static JSONObject query(String token, String query, JSONObject variables)
            throws AniListException {
        return query(token, query, variables, MAX_429_RETRIES);
    }

    private static JSONObject query(String token, String query, JSONObject variables,
                                    int maxRetries) throws AniListException {
        final byte[] data;
        try {
            JSONObject payload = new JSONObject();
            payload.put("query", query);
            if (variables != null) payload.put("variables", variables);
            data = payload.toString().getBytes("UTF-8");
        } catch (Throwable t) {
            throw new AniListException(KIND_API, "AniList request failed: " + t);
        }
        String auth = token == null ? "" : token.trim();
        if (auth.regionMatches(true, 0, "Bearer ", 0, 7)) {
            auth = auth.substring(7).trim();
        }
        int attempt = 0;
        while (true) {
            waitForSlot();
            HttpURLConnection conn = null;
            try {
                URL url = new URL(API);
                conn = (HttpURLConnection) url.openConnection();
                applyTls(conn);
                conn.setInstanceFollowRedirects(false);
                conn.setConnectTimeout(12000);
                conn.setReadTimeout(25000);
                conn.setRequestMethod("POST");
                conn.setDoOutput(true);
                conn.setRequestProperty("Content-Type", "application/json");
                conn.setRequestProperty("Accept", "application/json");
                conn.setRequestProperty("User-Agent", USER_AGENT);
                if (auth.length() > 0) {
                    conn.setRequestProperty("Authorization", "Bearer " + auth);
                }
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
                int code = conn.getResponseCode();
                String remaining = conn.getHeaderField("X-RateLimit-Remaining");
                noteRemaining(remaining);
                InputStream in = code >= 400 ? conn.getErrorStream() : conn.getInputStream();
                String body = readStream(in);
                if (code == 429) {
                    if (attempt >= maxRetries) {
                        throw new AniListException(KIND_RATE,
                                "AniList rate limit reached. Try again later.");
                    }
                    long waitMs = DEFAULT_429_WAIT_MS;
                    try {
                        String ra = conn.getHeaderField("Retry-After");
                        if (ra != null) {
                            long v = Long.parseLong(ra.trim()) * 1000L;
                            if (v > 0) waitMs = v;
                        }
                    } catch (Throwable ignored) {
                    }
                    if (waitMs > MAX_RETRY_WAIT_MS) waitMs = MAX_RETRY_WAIT_MS;
                    attempt++;
                    Log.w(TAG, "rate limited (HTTP 429), waiting " + (waitMs / 1000L)
                            + "s and retrying (" + attempt + "/" + maxRetries + ")");
                    noteRateLimit(waitMs);
                    sleepQuiet(waitMs);
                    continue;
                }
                if (code == 401 || code == 403) {
                    throw new AniListException(KIND_AUTH,
                            "Your AniList token is missing or not valid.");
                }
                JSONObject obj = null;
                try {
                    obj = new JSONObject(body == null ? "" : body);
                } catch (Throwable ignored) {
                }
                if (obj == null) {
                    if (code < 200 || code >= 300) {
                        throw new AniListException(KIND_NETWORK, "AniList returned HTTP " + code);
                    }
                    throw new AniListException(KIND_API, "Unexpected AniList response.");
                }
                JSONArray errors = obj.optJSONArray("errors");
                if (errors != null && errors.length() > 0) {
                    Object first = errors.opt(0);
                    String msg = "AniList error";
                    if (first instanceof JSONObject) {
                        String m = ((JSONObject) first).optString("message", "");
                        if (m.length() > 0) msg = m;
                    } else if (first != null) {
                        msg = String.valueOf(first);
                    }
                    String low = msg.toLowerCase();
                    if (low.contains("invalid token") || low.contains("unauthorized")
                            || low.contains("jwt") || low.contains("authenticated")) {
                        throw new AniListException(KIND_AUTH, msg);
                    }
                    if (low.contains("rate limit") || low.contains("too many")) {
                        throw new AniListException(KIND_RATE, msg);
                    }
                    throw new AniListException(KIND_API, msg);
                }
                if (code < 200 || code >= 300) {
                    throw new AniListException(KIND_NETWORK, "AniList returned HTTP " + code);
                }
                JSONObject resultData = obj.optJSONObject("data");
                if (resultData == null) {
                    throw new AniListException(KIND_API, "AniList returned no data.");
                }
                return resultData;
            } catch (AniListException e) {
                throw e;
            } catch (IOException e) {
                String m = e.getMessage() == null ? e.toString() : e.getMessage();
                throw new AniListException(KIND_NETWORK, "AniList network error: " + m);
            } catch (Throwable t) {
                String m = t.getMessage() == null ? t.toString() : t.getMessage();
                throw new AniListException(KIND_NETWORK, "AniList request failed: " + m);
            } finally {
                if (conn != null) {
                    try {
                        conn.disconnect();
                    } catch (Throwable ignored) {
                    }
                }
            }
        }
    }

    private static String readStream(InputStream in) throws IOException {
        if (in == null) return "";
        ByteArrayOutputStream bos = new ByteArrayOutputStream();
        byte[] buf = new byte[8192];
        int n;
        try {
            while ((n = in.read(buf)) > 0) {
                bos.write(buf, 0, n);
                if (bos.size() > 512 * 1024) break;
            }
        } finally {
            try {
                in.close();
            } catch (Throwable ignored) {
            }
        }
        return new String(bos.toByteArray(), "UTF-8");
    }

    private static final String MEDIA_FIELDS =
            "id averageScore chapters startDate { year month day } "
                    + "coverImage { large } title { romaji english }";

    private static boolean isNotFound(AniListException e) {
        if (e == null || e.kind != KIND_API || e.getMessage() == null) return false;
        String m = e.getMessage().trim().toLowerCase();
        return m.startsWith("not found");
    }

    /** Public metadata lookup for one title. Returns the Media object or null. */
    static JSONObject searchMeta(String search) throws AniListException {
        String q = search == null ? "" : search.trim();
        if (q.length() == 0) return null;
        JSONObject vars = new JSONObject();
        try {
            vars.put("search", q);
        } catch (Throwable ignored) {
        }
        JSONObject data;
        try {
            data = query(null,
                    "query ($search: String) { Media(search: $search, type: MANGA) { "
                            + MEDIA_FIELDS + " } }", vars);
        } catch (AniListException e) {
            if (isNotFound(e)) return null;
            throw e;
        }
        return data.optJSONObject("Media");
    }

    /** Public metadata lookup for up to 5 titles in one request. */
    static JSONArray searchMetaBatch(String[] titles) throws AniListException {
        if (titles == null || titles.length == 0) return new JSONArray();
        int count = Math.min(5, titles.length);
        StringBuilder qb = new StringBuilder("query (");
        for (int i = 0; i < count; i++) {
            if (i > 0) qb.append(", ");
            qb.append("$q").append(i).append(": String");
        }
        qb.append(") { ");
        for (int i = 0; i < count; i++) {
            qb.append("m").append(i).append(": Media(search: $q").append(i)
                    .append(", type: MANGA) { ").append(MEDIA_FIELDS).append(" } ");
        }
        qb.append("}");
        JSONObject vars = new JSONObject();
        try {
            for (int i = 0; i < count; i++) {
                vars.put("q" + i, titles[i] == null ? "" : titles[i].trim());
            }
        } catch (Throwable ignored) {
        }
        JSONArray out = new JSONArray();
        JSONObject data = null;
        try {
            data = query(null, qb.toString(), vars);
        } catch (AniListException e) {
            // AniList returns 404 and nulls every alias when one alias has no match.
            // Fall back to single lookups so matched titles still get metadata.
            if (!isNotFound(e)) throw e;
        }
        if (data != null) {
            for (int i = 0; i < count; i++) {
                JSONObject m = data.optJSONObject("m" + i);
                out.put(m == null ? JSONObject.NULL : m);
            }
            return out;
        }
        for (int i = 0; i < count; i++) {
            JSONObject m = searchMeta(titles[i]);
            out.put(m == null ? JSONObject.NULL : m);
        }
        return out;
    }

    /** Public search suggestions for the Discover search bar. */
    static ArrayList<String> suggest(String search, int limit) throws AniListException {
        ArrayList<String> out = new ArrayList<String>();
        String q = search == null ? "" : search.trim();
        if (q.length() < 2) return out;
        if (limit <= 0) limit = 10;
        if (limit > 15) limit = 15;
        JSONObject vars = new JSONObject();
        try {
            vars.put("search", q);
            vars.put("perPage", limit);
        } catch (Throwable ignored) {
        }
        JSONObject data = query(null,
                "query ($search: String, $perPage: Int) { Page(perPage: $perPage) { "
                        + "media(search: $search, type: MANGA, sort: SEARCH_MATCH) { "
                        + "id title { romaji english } } } }", vars);
        JSONObject page = data.optJSONObject("Page");
        JSONArray media = page == null ? null : page.optJSONArray("media");
        if (media == null) return out;
        for (int i = 0; i < media.length(); i++) {
            JSONObject m = media.optJSONObject(i);
            if (m == null) continue;
            String title = AniListStore.displayTitle(m);
            if (title.length() > 0 && !out.contains(title)) out.add(title);
        }
        return out;
    }

    /** Returns the signed-in user's Viewer fields (id, name), or null. */
    static JSONObject viewer(String token) throws AniListException {
        JSONObject data = query(token, "query { Viewer { id name } }", null, 0);
        return data.optJSONObject("Viewer");
    }

    /** Current saved AniList progress for a media id; 0 when it is not on the list. */
    static int mediaListProgress(String token, int mediaId) throws AniListException {
        String auth = token == null ? "" : token.trim();
        if (auth.length() == 0) {
            throw new AniListException(KIND_AUTH, "AniList token missing.");
        }
        JSONObject vars = new JSONObject();
        try {
            vars.put("mediaId", mediaId);
        } catch (Throwable ignored) {
        }
        JSONObject data = query(auth,
                "query ($mediaId: Int) { Media(id: $mediaId) { mediaListEntry { progress } } }",
                vars);
        JSONObject media = data.optJSONObject("Media");
        JSONObject entry = media == null ? null : media.optJSONObject("mediaListEntry");
        if (entry == null) return 0;
        return Math.max(0, entry.optInt("progress", 0));
    }

    /** Saves reading progress to the user's AniList list. */
    static boolean saveProgress(String token, int mediaId, int progress, String status)
            throws AniListException {
        String auth = token == null ? "" : token.trim();
        if (auth.length() == 0) {
            throw new AniListException(KIND_AUTH, "AniList token missing.");
        }
        JSONObject vars = new JSONObject();
        try {
            vars.put("mediaId", mediaId);
            vars.put("progress", progress);
            vars.put("status", status == null || status.length() == 0 ? "CURRENT" : status);
        } catch (Throwable ignored) {
        }
        JSONObject data = query(auth,
                "mutation ($mediaId: Int, $progress: Int, $status: MediaListStatus) { "
                        + "SaveMediaListEntry(mediaId: $mediaId, progress: $progress, "
                        + "status: $status) { id progress status } }", vars);
        return data.optJSONObject("SaveMediaListEntry") != null;
    }
}
