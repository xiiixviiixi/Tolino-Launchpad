package de.telekom.epub.ui.hardcover;

import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;

import org.json.JSONObject;

import java.io.File;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.LinkedHashMap;
import java.util.Locale;

/**
 * Syncs the local book library (reading state and progress) with Hardcover.
 * Books are matched by title and author, linked once, then kept up to date.
 */
final class HardcoverSync {
    private static final String TAG = "TOLINO_HARDCOVER";
    private static final long REMATCH_MS = 7L * 24L * 60L * 60L * 1000L;
    private static final Object RUN_LOCK = new Object();
    private static boolean running = false;

    static final class Result {
        int total;
        int updated;
        int errors;
        String error;
        String summary;
    }

    interface Listener {
        void onDone(Result result);
    }

    private static final class Book {
        String deliverableId = "";
        String title = "";
        String authors = "";
        String contentPath = "";
        float progress = 0f;
        int currentPage = -1;
        int pageCount = -1;
        boolean finished = false;
        long lastRead = 0L;
    }

    private HardcoverSync() {
    }

    static boolean isRunning() {
        synchronized (RUN_LOCK) {
            return running;
        }
    }

    static void runAsync(final Context context, final Listener listener) {
        if (context == null) return;
        final Context app = context.getApplicationContext();
        synchronized (RUN_LOCK) {
            if (running) return;
            running = true;
        }
        final Handler main = new Handler(Looper.getMainLooper());
        Thread thread = new Thread(new Runnable() {
            @Override
            public void run() {
                Result res;
                try {
                    res = runBlocking(app);
                } catch (Throwable t) {
                    res = new Result();
                    res.error = t.getMessage() == null ? t.toString() : t.getMessage();
                    res.summary = "Sync failed: " + res.error;
                    Log.w(TAG, "sync crashed: " + t);
                }
                synchronized (RUN_LOCK) {
                    running = false;
                }
                final Result fin = res;
                if (listener != null) {
                    main.post(new Runnable() {
                        @Override
                        public void run() {
                            try {
                                listener.onDone(fin);
                            } catch (Throwable ignored) {
                            }
                        }
                    });
                }
            }
        }, "HardcoverSync");
        thread.setDaemon(true);
        thread.start();
    }

    static Result runBlocking(Context ctx) {
        Result res = new Result();
        String token = HardcoverPrefs.token(ctx);
        String userIdStr = HardcoverPrefs.userId(ctx);
        if (token.length() == 0 || userIdStr.length() == 0) {
            res.error = "Not signed in.";
            res.summary = "Not signed in.";
            return res;
        }
        int userId;
        try {
            userId = Integer.parseInt(userIdStr);
        } catch (Throwable t) {
            userId = 0;
        }
        if (userId <= 0) {
            res.error = "Hardcover account ID is missing. Sign in again.";
            res.summary = res.error;
            return res;
        }
        boolean includeUnread = HardcoverPrefs.syncUnread(ctx);
        int privacy = HardcoverPrefs.privacy(ctx);
        ArrayList<Book> all = loadLocalBooks(ctx);
        ArrayList<Book> target = new ArrayList<Book>();
        for (int i = 0; i < all.size(); i++) {
            Book b = all.get(i);
            boolean activity = b.finished || b.progress > 0.001f || b.currentPage > 0;
            if (activity || includeUnread) target.add(b);
        }
        res.total = target.size();
        JSONObject links = loadLinks(ctx);
        String today = new SimpleDateFormat("yyyy-MM-dd", Locale.US).format(new Date());
        boolean authFailed = false;
        int failures = 0;
        for (int i = 0; i < target.size(); i++) {
            if (authFailed) break;
            Book b = target.get(i);
            try {
                boolean changed = syncBook(ctx, token, userId, privacy, links, b, today);
                if (changed) res.updated++;
            } catch (HardcoverClient.AuthError e) {
                authFailed = true;
                res.error = e.getMessage();
            } catch (HardcoverClient.ApiError e) {
                failures++;
                res.errors++;
                Log.w(TAG, "sync book failed (" + b.title + "): " + e.getMessage());
            } catch (java.io.IOException e) {
                failures++;
                res.errors++;
                Log.w(TAG, "sync network error (" + b.title + "): " + e.getMessage());
            } catch (Throwable t) {
                failures++;
                res.errors++;
                Log.w(TAG, "sync error (" + b.title + "): " + t);
            }
            if (i % 3 == 2) saveLinks(ctx, links);
        }
        saveLinks(ctx, links);
        if (authFailed) {
            res.summary = res.error;
        } else {
            StringBuilder sb = new StringBuilder();
            sb.append("Synced ").append(res.total).append(" book");
            if (res.total != 1) sb.append("s");
            sb.append(", ").append(res.updated).append(" updated");
            if (failures > 0) sb.append(", ").append(failures).append(" failed");
            res.summary = sb.toString();
        }
        HardcoverPrefs.setLastSync(ctx, System.currentTimeMillis());
        HardcoverPrefs.setLastResult(ctx, res.summary);
        Log.i(TAG, "sync done: " + res.summary);
        return res;
    }

    private static String norm(String s) {
        if (s == null) return "";
        return s.toLowerCase(Locale.US).replaceAll("[^a-z0-9]+", " ").trim();
    }

    private static String cleanTitle(String title) {
        if (title == null) return "";
        int colon = title.indexOf(':');
        if (colon > 0) title = title.substring(0, colon);
        return title.replaceAll("\\s+", " ").trim();
    }

    private static ArrayList<Book> loadLocalBooks(Context ctx) {
        ArrayList<Book> out = new ArrayList<Book>();
        LinkedHashMap<String, Book> merged = new LinkedHashMap<String, Book>();
        SQLiteDatabase db = null;
        Cursor c = null;
        try {
            File dbFile = ctx.getDatabasePath("pageplace.db");
            if (dbFile == null || !dbFile.exists()) {
                Log.w(TAG, "library database not found");
                return out;
            }
            db = SQLiteDatabase.openDatabase(dbFile.getPath(), null,
                    SQLiteDatabase.OPEN_READONLY);
            String sql = "SELECT d.deliverableId, IFNULL(d.title, ''), "
                    + "IFNULL(d.progress, 0), IFNULL(d.currentPage, -1), "
                    + "IFNULL(d.pageCount, -1), IFNULL(d.isFinishedReading, 0), "
                    + "IFNULL(d.lastReadingDate, 0), IFNULL(d.contentPath, ''), "
                    + "IFNULL((SELECT group_concat(a.name, ', ') FROM allauthorPublishingRelations r "
                    + "JOIN author a ON a._id = r.fkeyAuthor WHERE r.fkeyPublishing = d.fkeyPublishing), '') "
                    + "FROM deliverables d WHERE d.hidden = 0";
            c = db.rawQuery(sql, null);
            while (c.moveToNext()) {
                Book b = new Book();
                b.deliverableId = c.getString(0);
                b.title = c.getString(1);
                b.progress = c.getFloat(2);
                b.currentPage = c.getInt(3);
                b.pageCount = c.getInt(4);
                b.finished = c.getInt(5) != 0;
                b.lastRead = c.getLong(6);
                b.contentPath = c.getString(7);
                b.authors = c.getString(8);
                if (b.title == null || b.title.trim().length() == 0) continue;
                String titleLower = b.title.trim().toLowerCase(Locale.US);
                if (titleLower.equals("tolino manual")) continue;
                if (b.contentPath != null && b.contentPath.contains("/Preinstalled/")) continue;
                String key = norm(b.title) + "|" + norm(b.authors);
                Book prev = merged.get(key);
                if (prev == null) {
                    merged.put(key, b);
                } else {
                    Book m = prev;
                    if ((m.contentPath == null || m.contentPath.length() == 0)
                            && b.contentPath != null && b.contentPath.length() > 0) {
                        m.deliverableId = b.deliverableId;
                        m.contentPath = b.contentPath;
                    }
                    if (b.finished) m.finished = true;
                    if (b.progress > m.progress) {
                        m.progress = b.progress;
                        m.currentPage = b.currentPage;
                        m.pageCount = b.pageCount;
                    }
                    if (b.lastRead > m.lastRead) m.lastRead = b.lastRead;
                    if (m.authors.length() == 0 && b.authors.length() > 0) m.authors = b.authors;
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "could not read library: " + t);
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
        out.addAll(merged.values());
        return out;
    }

    private static JSONObject loadLinks(Context ctx) {
        try {
            return new JSONObject(HardcoverPrefs.links(ctx));
        } catch (Throwable t) {
            return new JSONObject();
        }
    }

    private static void saveLinks(Context ctx, JSONObject links) {
        try {
            HardcoverPrefs.setLinks(ctx, links.toString());
        } catch (Throwable ignored) {
        }
    }

    private static JSONObject pickBestBook(org.json.JSONArray books, String title, String authors) {
        if (books == null || books.length() == 0) return null;
        String want = norm(cleanTitle(title));
        JSONObject first = null;
        for (int i = 0; i < books.length(); i++) {
            JSONObject b = books.optJSONObject(i);
            if (b == null) continue;
            if (first == null) first = b;
            String got = norm(b.optString("title", ""));
            if (got.length() > 0 && got.equals(want)) return b;
        }
        String wantFull = norm(title);
        for (int i = 0; i < books.length(); i++) {
            JSONObject b = books.optJSONObject(i);
            if (b == null) continue;
            String got = norm(b.optString("title", ""));
            if (got.length() > 0 && (got.equals(wantFull)
                    || got.startsWith(want) || want.startsWith(got))) {
                return b;
            }
        }
        return first;
    }

    private static boolean syncBook(Context ctx, String token, int userId, int privacy,
                                    JSONObject links, Book b, String today)
            throws Exception {
        String key = norm(b.title) + "|" + norm(b.authors);
        JSONObject entry = links.optJSONObject(key);
        if (entry == null) entry = new JSONObject();
        long now = System.currentTimeMillis();
        if (entry.optBoolean("no_match", false)) {
            long ts = entry.optLong("ts", 0L);
            if (now - ts < REMATCH_MS) return false;
        }
        int bookId = entry.optInt("book_id", 0);
        int statusId;
        if (b.finished || b.progress >= 0.995f) statusId = HardcoverClient.STATUS_FINISHED;
        else if (b.progress > 0.001f || b.currentPage > 0) statusId = HardcoverClient.STATUS_READING;
        else statusId = HardcoverClient.STATUS_TO_READ;

        boolean changed = false;
        if (bookId <= 0) {
            org.json.JSONArray found = HardcoverClient.searchBooks(token,
                    cleanTitle(b.title), b.authors);
            JSONObject best = pickBestBook(found, b.title, b.authors);
            if (best == null) {
                entry.put("no_match", true);
                entry.put("ts", now);
                links.put(key, entry);
                return false;
            }
            bookId = best.optInt("id", 0);
            if (bookId <= 0) {
                entry.put("no_match", true);
                entry.put("ts", now);
                links.put(key, entry);
                return false;
            }
            entry.remove("no_match");
            entry.put("book_id", bookId);
            entry.put("title", best.optString("title", b.title));
            entry.put("pages", best.optInt("pages", 0));
            links.put(key, entry);
        }

        int userBookId = entry.optInt("user_book_id", 0);
        int lastStatus = entry.optInt("last_status", 0);
        int readId = entry.optInt("read_id", 0);
        int lastPage = entry.optInt("last_page", -1);
        String startedAt = entry.optString("started_at", "");
        int editionId = entry.optInt("edition_id", 0);
        int remotePages = entry.optInt("pages", 0);
        int storedPrivacy = entry.optInt("privacy", 0);
        if (storedPrivacy != privacy && userBookId > 0) {
            // Force an update so the new privacy setting is sent.
            lastStatus = 0;
        }

        if (userBookId <= 0 || lastStatus != statusId) {
            JSONObject ub = HardcoverClient.upsertUserBook(token, bookId, statusId,
                    privacy, editionId);
            if (ub != null) {
                userBookId = ub.optInt("id", userBookId);
                lastStatus = statusId;
                org.json.JSONArray reads = ub.optJSONArray("user_book_reads");
                if (reads != null && reads.length() > 0) {
                    JSONObject r = reads.optJSONObject(reads.length() - 1);
                    if (r != null) {
                        readId = r.optInt("id", readId);
                        int rp = r.optInt("progress_pages", -1);
                        if (rp >= 0) lastPage = rp;
                        String sa = r.optString("started_at", "");
                        if (sa.length() > 0) startedAt = sa;
                    }
                }
                entry.put("user_book_id", userBookId);
                entry.put("last_status", lastStatus);
                entry.put("read_id", readId);
                entry.put("last_page", lastPage);
                if (startedAt.length() > 0) entry.put("started_at", startedAt);
                entry.put("privacy", privacy);
                links.put(key, entry);
                changed = true;
            }
        }

        if (statusId == HardcoverClient.STATUS_READING
                || statusId == HardcoverClient.STATUS_FINISHED) {
            if (remotePages <= 0 || editionId <= 0) {
                JSONObject ed = HardcoverClient.findDefaultEdition(token, bookId, userId);
                int eid = ed.optInt("edition_id", 0);
                int pages = ed.optInt("pages", 0);
                if (eid > 0) {
                    editionId = eid;
                    entry.put("edition_id", editionId);
                    links.put(key, entry);
                }
                if (pages > 0) {
                    remotePages = pages;
                    entry.put("pages", remotePages);
                    links.put(key, entry);
                }
            }
            if (remotePages > 0) {
                float frac = b.finished ? 1f : b.progress;
                if (b.pageCount > 0 && b.currentPage >= 0) {
                    float pageFrac = (float) b.currentPage / (float) b.pageCount;
                    if (pageFrac > frac) frac = pageFrac;
                }
                if (frac > 1f) frac = 1f;
                if (frac < 0f) frac = 0f;
                int desiredPage = statusId == HardcoverClient.STATUS_FINISHED
                        ? remotePages : Math.round(frac * remotePages);
                if (desiredPage < 0) desiredPage = 0;
                if (desiredPage > remotePages) desiredPage = remotePages;
                if (desiredPage > 0 && (readId <= 0 || desiredPage != lastPage)) {
                    if (userBookId <= 0) {
                        JSONObject ub = HardcoverClient.findUserBook(token, bookId, userId);
                        if (ub != null) {
                            userBookId = ub.optInt("id", 0);
                            entry.put("user_book_id", userBookId);
                            org.json.JSONArray reads = ub.optJSONArray("user_book_reads");
                            if (reads != null && reads.length() > 0) {
                                JSONObject r = reads.optJSONObject(reads.length() - 1);
                                if (r != null) {
                                    readId = r.optInt("id", readId);
                                    String sa = r.optString("started_at", "");
                                    if (sa.length() > 0) startedAt = sa;
                                }
                            }
                        }
                    }
                    if (userBookId > 0) {
                        String useStart = startedAt.length() > 0 ? startedAt : today;
                        JSONObject r;
                        if (readId <= 0) {
                            r = HardcoverClient.createRead(token, userBookId, editionId,
                                    desiredPage, useStart);
                            if (r != null) readId = r.optInt("id", readId);
                        } else {
                            r = HardcoverClient.updateRead(token, readId, editionId,
                                    desiredPage, useStart);
                        }
                        if (r != null) {
                            if (readId <= 0) readId = r.optInt("id", readId);
                            String sa = r.optString("started_at", "");
                            if (sa.length() > 0) startedAt = sa;
                        }
                        lastPage = desiredPage;
                        entry.put("read_id", readId);
                        entry.put("last_page", lastPage);
                        entry.put("started_at", useStart);
                        links.put(key, entry);
                        changed = true;
                    }
                }
            }
        }
        return changed;
    }
}
