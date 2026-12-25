package de.telekom.epub.ui.hardcover;

import android.util.Log;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;

import javax.net.ssl.HttpsURLConnection;

/** Minimal GraphQL client for Hardcover (api.hardcover.app). */
final class HardcoverClient {
    private static final String API = "https://api.hardcover.app/v1/graphql";
    private static final String USER_AGENT =
            "hardcoverapp.koplugin/1.0 (TolinoLaunchpad; Android 4.4.2)";

    // Hardcover Free plan: burst 10, refill 60 per minute. Reserve some burst
    // headroom and pace locally so long syncs do not hit HTTP 429.
    private static final Object RATE_LOCK = new Object();
    private static final double MAX_TOKENS = 10.0;
    private static final double REFILL_PER_MS = 60.0 / 60000.0;
    private static final int MAX_429_RETRIES = 4;
    private static final long MAX_RETRY_WAIT_MS = 30000L;
    private static double tokens = 8.0;
    private static long lastRefillMs = 0L;

    static final int STATUS_TO_READ = 1;
    static final int STATUS_READING = 2;
    static final int STATUS_FINISHED = 3;

    static final class AuthError extends Exception {
        AuthError(String m) {
            super(m);
        }
    }

    static final class ApiError extends Exception {
        ApiError(String m) {
            super(m);
        }
    }

    private HardcoverClient() {
    }

    private static void pace(int cost) {
        if (cost < 1) cost = 1;
        long waitMs = 0L;
        synchronized (RATE_LOCK) {
            long now = System.currentTimeMillis();
            if (lastRefillMs == 0L) {
                lastRefillMs = now;
            } else if (now > lastRefillMs) {
                tokens = Math.min(MAX_TOKENS, tokens + (now - lastRefillMs) * REFILL_PER_MS);
                lastRefillMs = now;
            }
            tokens -= cost;
            if (tokens < 0) {
                waitMs = (long) Math.ceil((-tokens) / REFILL_PER_MS);
                lastRefillMs = now + waitMs;
                tokens = 0;
            }
        }
        if (waitMs > 0) {
            try {
                Thread.sleep(waitMs);
            } catch (InterruptedException ignored) {
            }
        }
    }

    private static void noteRateLimited(long waitSec) {
        synchronized (RATE_LOCK) {
            tokens = 0;
            lastRefillMs = System.currentTimeMillis() + waitSec * 1000L;
        }
    }

    private static void applyTls(HttpURLConnection conn) {
        if (!(conn instanceof HttpsURLConnection)) return;
        try {
            Class<?> c = Class.forName("de.telekom.epub.ui.news.Tls12SocketFactory");
            c.getMethod("apply", HttpsURLConnection.class)
                    .invoke(null, (HttpsURLConnection) conn);
        } catch (Throwable t) {
            Log.w(HardcoverUi.TAG, "TLS 1.2 helper unavailable: " + t);
        }
    }

    private static JSONObject query(String token, String query, JSONObject variables)
            throws AuthError, ApiError, IOException {
        return query(token, query, variables, 1);
    }

    private static JSONObject query(String token, String query, JSONObject variables, int cost)
            throws AuthError, ApiError, IOException {
        String auth = token == null ? "" : token.trim();
        if (auth.regionMatches(true, 0, "Bearer ", 0, 7)) {
            auth = auth.substring(7).trim();
        }
        if (auth.length() == 0) {
            throw new AuthError("Not signed in.");
        }
        final byte[] data;
        try {
            JSONObject payload = new JSONObject();
            payload.put("query", query);
            if (variables != null) payload.put("variables", variables);
            data = payload.toString().getBytes("UTF-8");
        } catch (Throwable t) {
            throw new IOException("Hardcover request failed: " + t);
        }
        int attempt = 0;
        while (true) {
            pace(cost);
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
                conn.setRequestProperty("Authorization", "Bearer " + auth);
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
                InputStream in = code >= 400 ? conn.getErrorStream() : conn.getInputStream();
                String body = readStream(in);
                if (code == 429) {
                    if (attempt >= MAX_429_RETRIES) {
                        throw new IOException("Hardcover rate limit reached. Try again later.");
                    }
                    long waitSec = 3L;
                    try {
                        String ra = conn.getHeaderField("Retry-After");
                        if (ra != null) {
                            long v = Long.parseLong(ra.trim());
                            if (v > 0) waitSec = v;
                        }
                    } catch (Throwable ignored) {
                    }
                    if (waitSec > MAX_RETRY_WAIT_MS / 1000L) waitSec = MAX_RETRY_WAIT_MS / 1000L;
                    attempt++;
                    Log.w(HardcoverUi.TAG, "rate limited (HTTP 429), waiting " + waitSec
                            + "s and retrying (" + attempt + "/" + MAX_429_RETRIES + ")");
                    noteRateLimited(waitSec);
                    try {
                        Thread.sleep(waitSec * 1000L);
                    } catch (InterruptedException ignored) {
                    }
                    continue;
                }
                if (code == 401 || code == 403) {
                    throw new AuthError("Your Hardcover API key is not valid.");
                }
                JSONObject obj = null;
                try {
                    obj = new JSONObject(body == null ? "" : body);
                } catch (Throwable ignored) {
                }
                if (obj == null) {
                    if (code < 200 || code >= 300) {
                        throw new IOException("Hardcover returned HTTP " + code);
                    }
                    throw new ApiError("Unexpected Hardcover response.");
                }
                JSONArray errors = obj.optJSONArray("errors");
                if (errors != null && errors.length() > 0) {
                    Object first = errors.opt(0);
                    String msg = "Hardcover error";
                    if (first instanceof JSONObject) {
                        JSONObject e = (JSONObject) first;
                        String m = e.optString("message", "");
                        if (m.length() > 0) msg = m;
                        String ext = e.optString("extensions", "");
                        if (m.toLowerCase().contains("jwt")
                                || m.toLowerCase().contains("token")
                                || m.toLowerCase().contains("unauthorized")
                                || ext.toLowerCase().contains("invalid-jwt")) {
                            throw new AuthError("Your Hardcover API key is not valid or has expired.");
                        }
                    } else if (first != null) {
                        msg = String.valueOf(first);
                    }
                    throw new ApiError(msg);
                }
                if (code < 200 || code >= 300) {
                    String err = obj.optString("error_description", obj.optString("error", ""));
                    if (err.toLowerCase().contains("authorization")
                            || err.toLowerCase().contains("token")) {
                        throw new AuthError("Your Hardcover API key is not valid.");
                    }
                    throw new IOException("Hardcover returned HTTP " + code
                            + (err.length() > 0 ? ": " + err : ""));
                }
                JSONObject resultData = obj.optJSONObject("data");
                if (resultData == null) throw new ApiError("Hardcover returned no data.");
                return resultData;
            } catch (AuthError e) {
                throw e;
            } catch (ApiError e) {
                throw e;
            } catch (IOException e) {
                throw e;
            } catch (Throwable t) {
                String m = t.getMessage() == null ? t.toString() : t.getMessage();
                throw new IOException("Hardcover request failed: " + m);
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
                if (bos.size() > 4 * 1024 * 1024) break;
            }
        } finally {
            try {
                in.close();
            } catch (Throwable ignored) {
            }
        }
        return new String(bos.toByteArray(), "UTF-8");
    }

    /** Returns {id, username, account_privacy_setting_id}. */
    static JSONObject me(String token) throws AuthError, ApiError, IOException {
        JSONObject data = query(token,
                "query { me { id username account_privacy_setting_id } }", null);
        JSONArray me = data.optJSONArray("me");
        if (me == null || me.length() == 0 || me.optJSONObject(0) == null) {
            throw new AuthError("Could not read the Hardcover account.");
        }
        return me.optJSONObject(0);
    }

    /** Search Hardcover books by title and author. Returns a hydrated books array. */
    static JSONArray searchBooks(String token, String title, String author)
            throws Exception {
        JSONObject vars = new JSONObject();
        String q = (title == null ? "" : title) + " " + (author == null ? "" : author);
        vars.put("query", q.trim());
        vars.put("page", 1);
        JSONObject data = query(token,
                "query ($query: String!, $page: Int!) { search(query: $query, per_page: 10, page: $page, query_type: \"Book\") { ids } }",
                vars);
        JSONObject search = data.optJSONObject("search");
        JSONArray ids = search == null ? null : search.optJSONArray("ids");
        if (ids == null || ids.length() == 0) return new JSONArray();
        JSONArray intIds = new JSONArray();
        for (int i = 0; i < ids.length() && intIds.length() < 10; i++) {
            try {
                int v = Integer.parseInt(String.valueOf(ids.get(i)).trim());
                intIds.put(v);
            } catch (Throwable ignored) {
            }
        }
        if (intIds.length() == 0) return new JSONArray();
        JSONObject bvars = new JSONObject();
        bvars.put("ids", intIds);
        JSONObject bdata = query(token,
                "query ($ids: [Int!]!) { books(where: { id: { _in: $ids } }) { id title pages release_year } }",
                bvars);
        JSONArray books = bdata.optJSONArray("books");
        return books == null ? new JSONArray() : books;
    }

    static JSONObject findUserBook(String token, int bookId, int userId)
            throws Exception {
        JSONObject vars = new JSONObject();
        vars.put("id", bookId);
        vars.put("userId", userId);
        JSONObject data = query(token,
                "query ($id: Int!, $userId: Int!) { user_books(where: { book_id: { _eq: $id }, user_id: { _eq: $userId } }) { id book_id status_id edition_id privacy_setting_id user_book_reads(order_by: { id: asc }) { id started_at finished_at progress_pages edition_id } } }",
                vars);
        JSONArray list = data.optJSONArray("user_books");
        if (list == null || list.length() == 0) return null;
        return list.optJSONObject(0);
    }

    static JSONObject upsertUserBook(String token, int bookId, int statusId,
                                     int privacyId, int editionId)
            throws Exception {
        JSONObject obj = new JSONObject();
        obj.put("book_id", bookId);
        obj.put("status_id", statusId);
        obj.put("privacy_setting_id", privacyId > 0 ? privacyId : 1);
        if (editionId > 0) obj.put("edition_id", editionId);
        JSONObject vars = new JSONObject();
        vars.put("object", obj);
        JSONObject data = query(token,
                "mutation ($object: UserBookCreateInput!) { insert_user_book(object: $object) { error user_book { id book_id status_id edition_id privacy_setting_id user_book_reads(order_by: { id: asc }) { id started_at finished_at progress_pages edition_id } } } }",
                vars);
        JSONObject res = data.optJSONObject("insert_user_book");
        if (res == null) throw new ApiError("Hardcover did not return the book state.");
        String err = res.optString("error", "");
        if (err.length() > 0 && !err.equals("null")) throw new ApiError(err);
        return res.optJSONObject("user_book");
    }

    static JSONObject createRead(String token, int userBookId, int editionId,
                                 int page, String startedAt)
            throws Exception {
        JSONObject vars = new JSONObject();
        vars.put("id", userBookId);
        vars.put("pages", page);
        if (editionId > 0) vars.put("editionId", editionId);
        if (startedAt != null && startedAt.length() > 0) vars.put("startedAt", startedAt);
        JSONObject data = query(token,
                "mutation ($id: Int!, $pages: Int, $editionId: Int, $startedAt: date) { insert_user_book_read(user_book_id: $id, user_book_read: { progress_pages: $pages, edition_id: $editionId, started_at: $startedAt }) { error user_book_read { id started_at finished_at edition_id progress_pages } } }",
                vars);
        JSONObject res = data.optJSONObject("insert_user_book_read");
        if (res == null) throw new ApiError("Hardcover did not return the reading progress.");
        String err = res.optString("error", "");
        if (err.length() > 0 && !err.equals("null")) throw new ApiError(err);
        return res.optJSONObject("user_book_read");
    }

    static JSONObject updateRead(String token, int readId, int editionId,
                                 int page, String startedAt)
            throws Exception {
        JSONObject vars = new JSONObject();
        vars.put("id", readId);
        vars.put("pages", page);
        if (editionId > 0) vars.put("editionId", editionId);
        if (startedAt != null && startedAt.length() > 0) vars.put("startedAt", startedAt);
        JSONObject data = query(token,
                "mutation ($id: Int!, $pages: Int, $editionId: Int, $startedAt: date) { update_user_book_read(id: $id, object: { progress_pages: $pages, edition_id: $editionId, started_at: $startedAt }) { error user_book_read { id started_at finished_at edition_id progress_pages } } }",
                vars);
        JSONObject res = data.optJSONObject("update_user_book_read");
        if (res == null) throw new ApiError("Hardcover did not return the reading progress.");
        String err = res.optString("error", "");
        if (err.length() > 0 && !err.equals("null")) throw new ApiError(err);
        return res.optJSONObject("user_book_read");
    }

    /**
     * Finds the edition to map pages onto. Returns {edition_id, pages}, or
     * edition_id 0 when no edition has a page count.
     */
    static JSONObject findDefaultEdition(String token, int bookId, int userId)
            throws Exception {
        JSONObject vars = new JSONObject();
        vars.put("bookId", bookId);
        vars.put("userId", userId);
        JSONObject data = query(token,
                "query ($bookId: Int!, $userId: Int!) { user_books(limit: 1, where: { book_id: { _eq: $bookId }, user_id: { _eq: $userId } }) { edition { id pages } user_book_reads(limit: 1, order_by: { id: asc }) { edition { id pages } } } books_by_pk(id: $bookId) { default_ebook_edition { id pages } default_physical_edition { id pages } } editions(limit: 1, where: { book_id: { _eq: $bookId } }, order_by: { users_count: desc_nulls_last }) { id pages } }",
                vars, 3);
        JSONObject out = new JSONObject();
        JSONArray ubs = data.optJSONArray("user_books");
        if (ubs != null && ubs.length() > 0) {
            JSONObject ub = ubs.optJSONObject(0);
            JSONArray reads = ub == null ? null : ub.optJSONArray("user_book_reads");
            JSONObject ed = null;
            if (reads != null && reads.length() > 0) {
                ed = reads.optJSONObject(0).optJSONObject("edition");
            }
            if (ed == null) ed = ub == null ? null : ub.optJSONObject("edition");
            if (ed != null && ed.optInt("pages", 0) > 0) {
                out.put("edition_id", ed.optInt("id", 0));
                out.put("pages", ed.optInt("pages", 0));
                return out;
            }
        }
        JSONObject byPk = data.optJSONObject("books_by_pk");
        if (byPk != null) {
            JSONObject ed = byPk.optJSONObject("default_ebook_edition");
            if (ed == null) ed = byPk.optJSONObject("default_physical_edition");
            if (ed != null && ed.optInt("pages", 0) > 0) {
                out.put("edition_id", ed.optInt("id", 0));
                out.put("pages", ed.optInt("pages", 0));
                return out;
            }
        }
        JSONArray eds = data.optJSONArray("editions");
        if (eds != null && eds.length() > 0) {
            JSONObject ed = eds.optJSONObject(0);
            if (ed != null && ed.optInt("pages", 0) > 0) {
                out.put("edition_id", ed.optInt("id", 0));
                out.put("pages", ed.optInt("pages", 0));
                return out;
            }
        }
        out.put("edition_id", 0);
        out.put("pages", 0);
        return out;
    }
}
