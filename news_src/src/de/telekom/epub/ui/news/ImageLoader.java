package de.telekom.epub.ui.news;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.util.LruCache;
import android.widget.ImageView;
import java.io.File;
import java.io.FileOutputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * Downloads feed images off the UI thread, downsamples them for the Tolino Page 2
 * memory limits, converts them to high-contrast grayscale with 16-level ordered
 * dithering, and caches the processed result in memory and on disk.
 */
public final class ImageLoader {
    private static final String TAG = "TOLINO_NEWS";
    private static final int LEVELS = 16;
    private static final float CONTRAST = 1.18f;
    private static final int[] BAYER = {
            0, 8, 2, 10,
            12, 4, 14, 6,
            3, 11, 1, 9,
            15, 7, 13, 5
    };

    private static final int DISK_CACHE_MAX_FILES = 40;
    private static final LruCache<String, Bitmap> MEM =
            new LruCache<String, Bitmap>(2 * 1024 * 1024) {
                @Override
                protected int sizeOf(String key, Bitmap value) {
                    return value == null ? 0 : value.getByteCount();
                }
            };
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ExecutorService EXEC = Executors.newFixedThreadPool(2);
    private static final Object PIXEL_LOCK = new Object();
    private static int[] PIXELS = new int[0];

    private ImageLoader() {}

    public static void load(final Context context, final String url, final int targetWidth,
            final ImageView view) {
        if (view == null) return;
        if (url == null || url.length() == 0) {
            view.setTag("");
            view.setImageDrawable(null);
            return;
        }
        final String key = url + "#" + targetWidth;
        view.setTag(key);
        Bitmap cached = MEM.get(key);
        if (cached != null) {
            view.setImageBitmap(cached);
            return;
        }
        view.setImageDrawable(null);
        final Context app = context.getApplicationContext();
        EXEC.execute(new Runnable() {
            @Override
            public void run() {
                Bitmap bmp = null;
                try {
                    bmp = loadBitmap(app, url, targetWidth);
                } catch (Throwable t) {
                    Log.w(TAG, "image failed " + url + ": " + t);
                }
                if (bmp == null) return;
                MEM.put(key, bmp);
                final Bitmap out = bmp;
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        Object tag = view.getTag();
                        if (key.equals(tag)) view.setImageBitmap(out);
                    }
                });
            }
        });
    }

    private static Bitmap loadBitmap(Context app, String url, int targetWidth) {
        String key = Integer.toHexString(url.hashCode()) + "_" + targetWidth;
        File cacheFile = new File(FeedRepository.newsCacheDir(app), "img_" + key + ".png");
        if (cacheFile.exists()) {
            BitmapFactory.Options cachedOpts = new BitmapFactory.Options();
            cachedOpts.inPreferredConfig = Bitmap.Config.RGB_565;
            Bitmap stored = BitmapFactory.decodeFile(cacheFile.getAbsolutePath(), cachedOpts);
            if (stored != null) return stored;
        }

        byte[] data = null;
        try {
            data = NewsHttp.fetch(url, 4 * 1024 * 1024);
        } catch (Throwable t) {
            Log.w(TAG, "image fetch failed " + url + ": " + t);
            return null;
        }
        if (data == null || data.length == 0) return null;

        BitmapFactory.Options bounds = new BitmapFactory.Options();
        bounds.inJustDecodeBounds = true;
        BitmapFactory.decodeByteArray(data, 0, data.length, bounds);
        if (bounds.outWidth <= 0 || bounds.outHeight <= 0) return null;

        int sample = 1;
        while ((bounds.outWidth / sample) > targetWidth * 2) sample *= 2;
        BitmapFactory.Options opts = new BitmapFactory.Options();
        opts.inSampleSize = sample;
        opts.inPreferredConfig = Bitmap.Config.RGB_565;
        Bitmap src = BitmapFactory.decodeByteArray(data, 0, data.length, opts);
        if (src == null) return null;

        if (src.getWidth() > targetWidth && src.getWidth() > 0) {
            int dh = Math.max(1, Math.round(src.getHeight() * (targetWidth / (float) src.getWidth())));
            try {
                Bitmap scaled = Bitmap.createScaledBitmap(src, targetWidth, dh, true);
                if (scaled != src) {
                    src.recycle();
                    src = scaled;
                }
            } catch (Throwable t) {
                Log.w(TAG, "image scale failed: " + t);
            }
        }

        Bitmap processed = process(src);
        if (processed != src) {
            try {
                src.recycle();
            } catch (Throwable ignored) {}
        }
        savePng(cacheFile, processed);
        return processed;
    }

    /** High-contrast grayscale with 16-level Bayer dithering for 16-level E-Ink. */
    private static Bitmap process(Bitmap src) {
        int w = src.getWidth();
        int h = src.getHeight();
        int count = w * h;
        synchronized (PIXEL_LOCK) {
            int[] px = PIXELS;
            if (px.length < count) {
                px = new int[count];
                PIXELS = px;
            }
            src.getPixels(px, 0, w, 0, 0, w, h);
            int maxLevel = LEVELS - 1;
            for (int y = 0; y < h; y++) {
                int row = y * w;
                int bayerRow = (y & 3) * 4;
                for (int x = 0; x < w; x++) {
                    int idx = row + x;
                    int p = px[idx];
                    int r = (p >> 16) & 0xFF;
                    int g = (p >> 8) & 0xFF;
                    int b = p & 0xFF;
                    float lum = 0.299f * r + 0.587f * g + 0.114f * b;
                    float v = (lum - 128f) * CONTRAST + 128f;
                    if (v < 0f) v = 0f;
                    if (v > 255f) v = 255f;
                    float q = v * maxLevel / 255f;
                    float t = (BAYER[bayerRow + (x & 3)] + 0.5f) / 16f;
                    int level = (int) Math.floor(q + t);
                    if (level < 0) level = 0;
                    if (level > maxLevel) level = maxLevel;
                    int gv = level * 255 / maxLevel;
                    px[idx] = 0xFF000000 | (gv << 16) | (gv << 8) | gv;
                }
            }
            if (src.isMutable()) {
                src.setPixels(px, 0, w, 0, 0, w, h);
                return src;
            }
            Bitmap out = Bitmap.createBitmap(w, h, Bitmap.Config.RGB_565);
            out.setPixels(px, 0, w, 0, 0, w, h);
            return out;
        }
    }

    private static void savePng(File file, Bitmap bitmap) {
        if (file == null || bitmap == null) return;
        FileOutputStream fos = null;
        try {
            File parent = file.getParentFile();
            if (parent != null && !parent.exists()) parent.mkdirs();
            fos = new FileOutputStream(file);
            bitmap.compress(Bitmap.CompressFormat.PNG, 100, fos);
            fos.flush();
        } catch (Throwable t) {
            Log.w(TAG, "image cache write failed: " + t);
        } finally {
            if (fos != null) {
                try {
                    fos.close();
                } catch (Throwable ignored) {}
            }
        }
        pruneCache(file);
    }

    /** Keeps at most DISK_CACHE_MAX_FILES processed images, deleting the oldest first. */
    private static void pruneCache(File keep) {
        try {
            File dir = keep == null ? null : keep.getParentFile();
            if (dir == null) return;
            File[] files = dir.listFiles();
            if (files == null || files.length <= DISK_CACHE_MAX_FILES) return;
            ArrayList<File> imgs = new ArrayList<File>();
            for (File f : files) {
                if (f != null && f.isFile() && f.getName().startsWith("img_")) imgs.add(f);
            }
            if (imgs.size() <= DISK_CACHE_MAX_FILES) return;
            Collections.sort(imgs, new Comparator<File>() {
                @Override
                public int compare(File a, File b) {
                    long ma = a.lastModified();
                    long mb = b.lastModified();
                    if (ma == mb) return 0;
                    return ma < mb ? -1 : 1;
                }
            });
            int remove = imgs.size() - DISK_CACHE_MAX_FILES;
            for (int i = 0; i < remove; i++) {
                File f = imgs.get(i);
                if (f != null && !f.equals(keep)) f.delete();
            }
        } catch (Throwable ignored) {}
    }
}
