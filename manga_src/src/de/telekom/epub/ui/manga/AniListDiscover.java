package de.telekom.epub.ui.manga;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.util.Log;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;

/** AniList metadata, suggestions and cover cache for the Discover pages. */
final class AniListDiscover {
    private static final String TAG = "TOLINO_ANILIST";

    interface SuggestCallback {
        void onResult(ArrayList<String> titles);
    }

    interface EnrichCallback {
        void onResult(HashMap<String, JSONObject> entries);
    }

    interface OneCallback {
        void onResult(JSONObject entry);
    }

    interface CoverCallback {
        void onBitmap(Bitmap bmp);
    }

    private static final ExecutorService QUERY_POOL = Executors.newSingleThreadExecutor(
            new ThreadFactory() {
                @Override
                public Thread newThread(Runnable r) {
                    Thread t = new Thread(r, "AniListDiscover");
                    t.setDaemon(true);
                    return t;
                }
            });

    private static final ExecutorService IMAGE_POOL = Executors.newFixedThreadPool(2,
            new ThreadFactory() {
                @Override
                public Thread newThread(Runnable r) {
                    Thread t = new Thread(r, "AniListImages");
                    t.setDaemon(true);
                    return t;
                }
            });

    private static final HashMap<String, ArrayList<String>> SUGGEST_CACHE =
            new HashMap<String, ArrayList<String>>();

    private AniListDiscover() {
    }

    static JSONObject getCached(String title) {
        return AniListStore.getDiscover(title);
    }

    static boolean needsFetch(String title) {
        return AniListStore.needsFetch(title);
    }

    static void suggestAsync(final String query, final SuggestCallback cb) {
        final String q = query == null ? "" : query.trim();
        if (q.length() < 2) {
            final ArrayList<String> empty = new ArrayList<String>();
            QUERY_POOL.execute(new Runnable() {
                @Override
                public void run() {
                    if (cb != null) cb.onResult(empty);
                }
            });
            return;
        }
        final String key = q.toLowerCase(java.util.Locale.US);
        QUERY_POOL.execute(new Runnable() {
            @Override
            public void run() {
                ArrayList<String> out = null;
                synchronized (SUGGEST_CACHE) {
                    out = SUGGEST_CACHE.get(key);
                    if (out != null) out = new ArrayList<String>(out);
                }
                if (out == null) {
                    boolean cacheable = false;
                    try {
                        out = AniListClient.suggest(q, 10);
                        cacheable = true;
                    } catch (AniListClient.AniListException e) {
                        Log.w(TAG, "suggest failed: " + e.getMessage());
                        out = new ArrayList<String>();
                    }
                    if (cacheable) {
                        synchronized (SUGGEST_CACHE) {
                            if (SUGGEST_CACHE.size() > 100) SUGGEST_CACHE.clear();
                            SUGGEST_CACHE.put(key, new ArrayList<String>(out));
                        }
                    }
                }
                if (cb != null) cb.onResult(out);
            }
        });
    }

    /** Fetches missing/stale AniList entries for visible Discover rows, in batches of 5. */
    static void enrichAsync(final List<String> titles, final EnrichCallback cb) {
        if (titles == null || titles.isEmpty()) return;
        final ArrayList<String> need = new ArrayList<String>();
        final ArrayList<String> seen = new ArrayList<String>();
        for (int i = 0; i < titles.size(); i++) {
            String t = titles.get(i);
            if (t == null) continue;
            t = t.trim();
            if (t.length() == 0) continue;
            String key = AniListStore.normTitle(t);
            if (key.length() == 0 || seen.contains(key)) continue;
            seen.add(key);
            if (AniListStore.needsFetch(t)) need.add(t);
        }
        if (need.isEmpty()) return;
        QUERY_POOL.execute(new Runnable() {
            @Override
            public void run() {
                HashMap<String, JSONObject> out = new HashMap<String, JSONObject>();
                int start = 0;
                while (start < need.size()) {
                    int end = Math.min(need.size(), start + 5);
                    String[] chunk = new String[end - start];
                    for (int i = start; i < end; i++) chunk[i - start] = need.get(i);
                    try {
                        JSONArray arr = AniListClient.searchMetaBatch(chunk);
                        for (int i = 0; i < arr.length() && i < chunk.length; i++) {
                            if (arr.isNull(i)) {
                                AniListStore.putDiscover(chunk[i], null);
                                continue;
                            }
                            JSONObject media = arr.optJSONObject(i);
                            if (media == null) {
                                AniListStore.putDiscover(chunk[i], null);
                                continue;
                            }
                            JSONObject entry = AniListStore.putDiscover(chunk[i], media);
                            if (entry != null) {
                                out.put(AniListStore.normTitle(chunk[i]), entry);
                            }
                        }
                    } catch (AniListClient.AniListException e) {
                        Log.w(TAG, "discover enrich failed: " + e.getMessage());
                        break;
                    }
                    start = end;
                }
                if (cb != null && !out.isEmpty()) cb.onResult(out);
            }
        });
    }

    static void fetchOneAsync(final String title, final OneCallback cb) {
        final String t = title == null ? "" : title.trim();
        if (t.length() == 0) {
            if (cb != null) cb.onResult(null);
            return;
        }
        QUERY_POOL.execute(new Runnable() {
            @Override
            public void run() {
                JSONObject entry = AniListStore.getDiscover(t);
                if (entry == null || AniListStore.needsFetch(t)) {
                    try {
                        JSONObject media = AniListClient.searchMeta(t);
                        JSONObject fresh = AniListStore.putDiscover(t, media);
                        if (fresh != null) entry = fresh;
                    } catch (AniListClient.AniListException e) {
                        Log.w(TAG, "discover detail fetch failed: " + e.getMessage());
                    }
                }
                if (cb != null) cb.onResult(entry);
            }
        });
    }

    /** Loads an AniList cover (or the source cover fallback) into a small cached bitmap. */
    static void loadCoverAsync(final String title, final String fallbackUrl,
                               final int maxDim, final CoverCallback cb) {
        final JSONObject entry = AniListStore.getDiscover(title);
        IMAGE_POOL.execute(new Runnable() {
            @Override
            public void run() {
                Bitmap bmp = null;
                if (entry != null) {
                    String cover = entry.isNull("cover") ? "" : entry.optString("cover", "");
                    if (cover != null && cover.length() > 0) {
                        File f = AniListStore.coverCacheFile(entry);
                        bmp = decodeCached(f, cover, maxDim);
                    }
                }
                if (bmp == null && fallbackUrl != null && fallbackUrl.trim().length() > 0) {
                    String url = fallbackUrl.trim();
                    File f = AniListStore.sourceCoverCacheFile(url);
                    bmp = decodeCached(f, url, maxDim);
                }
                if (cb != null) cb.onBitmap(bmp);
            }
        });
    }

    private static Bitmap decodeCached(File file, String url, int maxDim) {
        try {
            if (file == null) return null;
            if (!file.isFile() || file.length() == 0) {
                byte[] data = MangaStore.fetchCoverBytes(url);
                if (data == null || data.length == 0) return null;
                AniListStore.writeBytes(file, data);
            }
            return decodeFile(file, maxDim);
        } catch (Throwable t) {
            return null;
        }
    }

    private static Bitmap decodeFile(File file, int maxDim) {
        if (file == null || !file.isFile() || file.length() == 0) return null;
        try {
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
            opts.inPreferredConfig = Bitmap.Config.RGB_565;
            return BitmapFactory.decodeFile(path, opts);
        } catch (Throwable t) {
            return null;
        }
    }
}
