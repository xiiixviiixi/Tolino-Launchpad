package de.telekom.epub.ui.news;

import android.content.Context;
import android.content.SharedPreferences;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONArray;
import org.json.JSONObject;

/**
 * Feed configuration (default Kagi feeds plus custom feeds in SharedPreferences),
 * feed cache, offline fallback and background loading.
 */
public final class FeedRepository {
    public static final String TAG = "TOLINO_NEWS";
    public static final String PREFS = "tolino_news";
    public static final String CATEGORY_ALL = "ALL";
    public static final String CATEGORY_TODAY = "Today in History";
    private static final String KEY_FEEDS = "custom_feeds";
    private static final String KEY_BOOKMARKS = "bookmarks";
    private static final String KEY_FONT = "reader_font";

    private static final String[] DEFAULT_CATEGORY = {
            "World", "Business", "Technology", "Science", "Sport", "Gaming",
            CATEGORY_TODAY
    };
    private static final String[] DEFAULT_TITLE = {
            "Kagi World", "Kagi Business", "Kagi Technology", "Kagi Science",
            "Kagi Sport", "Kagi Gaming", "Kagi Today in History"
    };
    private static final String[] DEFAULT_URL = {
            "https://news.kagi.com/world.xml",
            "https://news.kagi.com/business.xml",
            "https://news.kagi.com/tech.xml",
            "https://news.kagi.com/science.xml",
            "https://news.kagi.com/sports.xml",
            "https://news.kagi.com/gaming.xml",
            "https://news.kagi.com/onthisday.xml"
    };

    private static final ExecutorService EXEC = Executors.newSingleThreadExecutor();
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private FeedRepository() {}

    public interface LoadCallback {
        void onResult(ArrayList<NewsItem> items, String error);
    }

    private static SharedPreferences prefs(Context context) {
        return context.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    public static ArrayList<Feed> defaultFeeds() {
        ArrayList<Feed> out = new ArrayList<Feed>();
        for (int i = 0; i < DEFAULT_URL.length; i++) {
            out.add(new Feed(DEFAULT_CATEGORY[i], DEFAULT_TITLE[i], DEFAULT_URL[i]));
        }
        return out;
    }

    public static ArrayList<Feed> customFeeds(Context context) {
        ArrayList<Feed> out = new ArrayList<Feed>();
        try {
            String json = prefs(context).getString(KEY_FEEDS, null);
            if (json == null || json.length() == 0) return out;
            JSONArray arr = new JSONArray(json);
            for (int i = 0; i < arr.length(); i++) {
                JSONObject o = arr.optJSONObject(i);
                if (o == null) continue;
                String url = o.optString("url", "").trim();
                String category = o.optString("category", "").trim();
                String title = o.optString("title", "").trim();
                if (url.length() == 0 || category.length() == 0) continue;
                if (title.length() == 0) title = category;
                out.add(new Feed(category, title, url));
            }
        } catch (Throwable t) {
            Log.w(TAG, "custom feeds read failed: " + t);
        }
        return out;
    }

    public static ArrayList<Feed> allFeeds(Context context) {
        ArrayList<Feed> out = defaultFeeds();
        out.addAll(customFeeds(context));
        return out;
    }

    public static ArrayList<String> categories(Context context) {
        LinkedHashSet<String> set = new LinkedHashSet<String>();
        for (String c : DEFAULT_CATEGORY) set.add(c);
        for (Feed f : customFeeds(context)) {
            String cat = canonicalCategory(context, f.category);
            if (cat.length() > 0) set.add(cat);
        }
        return new ArrayList<String>(set);
    }

    /** Maps the old "History" name and case variants to "Today in History". */
    public static String normalizeCategory(String input) {
        if (input == null) return "";
        String cat = input.trim();
        if (cat.length() == 0) return "";
        if (cat.equalsIgnoreCase("History") || cat.equalsIgnoreCase(CATEGORY_TODAY)) {
            return CATEGORY_TODAY;
        }
        return cat;
    }

    /** Maps a typed category to an existing category when it matches, ignoring case. */
    public static String canonicalCategory(Context context, String input) {
        String cat = normalizeCategory(input);
        if (cat.length() == 0) return "";
        if (CATEGORY_TODAY.equals(cat)) return CATEGORY_TODAY;
        for (String c : DEFAULT_CATEGORY) {
            if (c.equalsIgnoreCase(cat)) return c;
        }
        for (Feed f : customFeeds(context)) {
            if (normalizeCategory(f.category).equalsIgnoreCase(cat)) return f.category;
        }
        return cat;
    }

    private static void saveCustom(Context context, List<Feed> feeds) {
        try {
            JSONArray arr = new JSONArray();
            for (Feed f : feeds) {
                JSONObject o = new JSONObject();
                o.put("category", f.category);
                o.put("title", f.title);
                o.put("url", f.url);
                arr.put(o);
            }
            prefs(context).edit().putString(KEY_FEEDS, arr.toString()).apply();
        } catch (Throwable t) {
            Log.w(TAG, "custom feeds save failed: " + t);
        }
    }

    public static void addCustom(Context context, Feed feed) {
        ArrayList<Feed> list = customFeeds(context);
        list.add(feed);
        saveCustom(context, list);
    }

    public static void updateCustom(Context context, int index, Feed feed) {
        ArrayList<Feed> list = customFeeds(context);
        if (index < 0 || index >= list.size()) return;
        list.set(index, feed);
        saveCustom(context, list);
    }

    public static void deleteCustom(Context context, int index) {
        ArrayList<Feed> list = customFeeds(context);
        if (index < 0 || index >= list.size()) return;
        list.remove(index);
        saveCustom(context, list);
    }

    public static void resetCustom(Context context) {
        prefs(context).edit().remove(KEY_FEEDS).apply();
    }

    public static boolean isBookmarked(Context context, String link) {
        if (link == null || link.length() == 0) return false;
        try {
            String json = prefs(context).getString(KEY_BOOKMARKS, null);
            if (json == null || json.length() == 0) return false;
            JSONArray arr = new JSONArray(json);
            for (int i = 0; i < arr.length(); i++) {
                if (link.equals(arr.optString(i, ""))) return true;
            }
        } catch (Throwable ignored) {}
        return false;
    }

    public static boolean toggleBookmark(Context context, String link) {
        if (link == null || link.length() == 0) return false;
        ArrayList<String> list = new ArrayList<String>();
        try {
            String json = prefs(context).getString(KEY_BOOKMARKS, null);
            if (json != null && json.length() > 0) {
                JSONArray arr = new JSONArray(json);
                for (int i = 0; i < arr.length(); i++) {
                    String s = arr.optString(i, "");
                    if (s.length() > 0) list.add(s);
                }
            }
        } catch (Throwable ignored) {}
        boolean now;
        if (list.contains(link)) {
            list.remove(link);
            now = false;
        } else {
            list.add(link);
            now = true;
        }
        try {
            JSONArray arr = new JSONArray();
            for (String s : list) arr.put(s);
            prefs(context).edit().putString(KEY_BOOKMARKS, arr.toString()).apply();
        } catch (Throwable ignored) {}
        return now;
    }

    public static int fontIndex(Context context) {
        return prefs(context).getInt(KEY_FONT, 1);
    }

    public static void setFontIndex(Context context, int index) {
        prefs(context).edit().putInt(KEY_FONT, index).apply();
    }

    // ---------------------------------------------------------------- loading

    public static void load(final Context context, final String category,
            final LoadCallback callback) {
        final Context app = context.getApplicationContext();
        EXEC.execute(new Runnable() {
            @Override
            public void run() {
                final ArrayList<NewsItem> items = new ArrayList<NewsItem>();
                int failed = 0;
                int fromCacheCount = 0;
                boolean online = isOnline(app);
                List<Feed> feeds = allFeeds(app);
                for (Feed f : feeds) {
                    String feedCat = normalizeCategory(f.category);
                    if (CATEGORY_ALL.equals(category)) {
                        // Today in History has its own timeline page and is not part of ALL.
                        if (CATEGORY_TODAY.equals(feedCat)) continue;
                    } else if (!feedCat.equalsIgnoreCase(normalizeCategory(category))) {
                        continue;
                    }
                    boolean[] usedCache = new boolean[]{false};
                    try {
                        ArrayList<NewsItem> part = loadFeed(app, f, online, usedCache);
                        if (part != null && part.size() > 0) {
                            items.addAll(part);
                            if (usedCache[0]) fromCacheCount++;
                        } else {
                            failed++;
                        }
                    } catch (Throwable t) {
                        failed++;
                        Log.w(TAG, "feed failed " + f.url + ": " + t);
                    }
                }
                Collections.sort(items, new Comparator<NewsItem>() {
                    @Override
                    public int compare(NewsItem a, NewsItem b) {
                        if (a.pubDate == b.pubDate) return 0;
                        return a.pubDate < b.pubDate ? 1 : -1;
                    }
                });
                final String error;
                if (items.size() == 0) {
                    error = failed > 0
                            ? "Could not load news. Check Wi-Fi and tap the refresh icon."
                            : "No articles found.";
                } else {
                    error = null;
                }
                Log.i(TAG, "load " + category + " items=" + items.size()
                        + " failed=" + failed + " cached=" + fromCacheCount
                        + (error != null ? " error=" + error : ""));
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        callback.onResult(items, error);
                    }
                });
            }
        });
    }

    private static ArrayList<NewsItem> loadFeed(Context app, Feed feed, boolean online,
            boolean[] usedCache) throws Exception {
        byte[] data = null;
        File cacheFile = feedCacheFile(app, feed.url);
        if (online) {
            try {
                data = NewsHttp.fetch(feed.url, 2 * 1024 * 1024);
                writeFile(cacheFile, data);
            } catch (Throwable t) {
                Log.w(TAG, "fetch failed " + feed.url + ": " + t);
                data = null;
            }
        }
        if (data == null && cacheFile.exists()) {
            data = readFile(cacheFile, 2 * 1024 * 1024);
            if (usedCache != null) usedCache[0] = true;
        }
        if (data == null) throw new IOException("No feed data: " + feed.url);
        ArrayList<NewsItem> items = RssParser.parse(new ByteArrayInputStream(data), feed);
        Log.i(TAG, "feed " + feed.category + " items=" + items.size()
                + (usedCache != null && usedCache[0] ? " (cache)" : ""));
        return items;
    }

    private static boolean isOnline(Context context) {
        try {
            ConnectivityManager cm =
                    (ConnectivityManager) context.getSystemService(Context.CONNECTIVITY_SERVICE);
            if (cm == null) return true;
            NetworkInfo ni = cm.getActiveNetworkInfo();
            return ni != null && ni.isConnected();
        } catch (Throwable t) {
            return true;
        }
    }

    static File newsCacheDir(Context context) {
        File dir = new File(context.getCacheDir(), "news");
        if (!dir.exists()) dir.mkdirs();
        return dir;
    }

    private static File feedCacheFile(Context context, String url) {
        String key = Integer.toHexString(url == null ? 0 : url.hashCode());
        return new File(newsCacheDir(context), "feed_" + key + ".xml");
    }

    static void writeFile(File file, byte[] data) {
        FileOutputStream fos = null;
        try {
            File parent = file.getParentFile();
            if (parent != null && !parent.exists()) parent.mkdirs();
            fos = new FileOutputStream(file);
            fos.write(data);
            fos.flush();
        } catch (Throwable t) {
            Log.w(TAG, "cache write failed " + file.getName() + ": " + t);
        } finally {
            if (fos != null) {
                try {
                    fos.close();
                } catch (Throwable ignored) {}
            }
        }
    }

    static byte[] readFile(File file, int maxBytes) {
        FileInputStream in = null;
        try {
            in = new FileInputStream(file);
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            int total = 0;
            while ((n = in.read(buf)) > 0) {
                total += n;
                if (total > maxBytes) break;
                bos.write(buf, 0, n);
            }
            return bos.toByteArray();
        } catch (Throwable t) {
            return null;
        } finally {
            if (in != null) {
                try {
                    in.close();
                } catch (Throwable ignored) {}
            }
        }
    }
}
