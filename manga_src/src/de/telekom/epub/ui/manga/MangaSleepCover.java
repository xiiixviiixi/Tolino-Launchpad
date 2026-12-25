package de.telekom.epub.ui.manga;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Matrix;
import android.util.Log;
import java.io.File;

/**
 * Adds the last read manga cover to the stock Last read book sleep screen.
 * The stock LastReadBookSleepScreen calls this helper before its own logic.
 */
public final class MangaSleepCover {
    private static final String TAG = "TOLINO_MANGA_SLEEP";
    private static final String PREFS = "tolino_manga";
    private static final String PREFIX = "manga:";
    private static final int MAX_W = 768;
    private static final int MAX_H = 1024;

    private static final class LastManga {
        final String seriesId;
        final long time;
        final String marker;

        LastManga(String seriesId, long time, String marker) {
            this.seriesId = seriesId;
            this.time = time;
            this.marker = marker;
        }
    }

    private MangaSleepCover() {}

    /** Returns a bitmap when the manga screen saver option is on and manga was read last. */
    public static Bitmap loadSleepCover(Context context, int mode) {
        if (context == null || !MangaSettings.sleepCover(context)) return null;
        try {
            LastManga last = lastManga(context);
            if (last == null || last.time <= bookLastReadDate()) return null;
            Bitmap bmp = MangaStore.sleepCoverBitmap(context, last.seriesId, MAX_W, MAX_H);
            if (bmp == null) return null;
            if (mode == 9) {
                Bitmap rot = null;
                try {
                    Matrix m = new Matrix();
                    m.postRotate(180f);
                    rot = Bitmap.createBitmap(bmp, 0, 0, bmp.getWidth(), bmp.getHeight(), m, true);
                } catch (Throwable ignored) {}
                if (rot != null && rot != bmp) {
                    bmp.recycle();
                    bmp = rot;
                }
            }
            setStoredKey(last.marker);
            return bmp;
        } catch (Throwable t) {
            Log.w(TAG, "manga sleep cover failed: " + t);
            return null;
        }
    }

    /**
     * Returns 1 to regenerate the sleep screen, 0 to keep it, or -1 to let the
     * stock LastReadBookSleepScreen logic decide.
     */
    public static int needRegenerate(Context context) {
        if (context == null) return -1;
        try {
            String stored = storedKey();
            boolean mangaStored = stored != null && stored.startsWith(PREFIX);
            if (!MangaSettings.sleepCover(context)) return mangaStored ? 1 : -1;
            LastManga last = lastManga(context);
            if (last != null && last.time > bookLastReadDate()) {
                return last.marker.equals(stored) ? 0 : 1;
            }
            if (mangaStored) return 1;
            return -1;
        } catch (Throwable t) {
            Log.w(TAG, "manga sleep check failed: " + t);
            return -1;
        }
    }

    /** Called while a manga is read so the sleep image is ready before sleep. */
    public static void onMangaRead(Context context) {
        if (context == null) return;
        if (!lastReadMode()) return;
        if (!MangaSettings.sleepCover(context)) return;
        triggerRegenerate(context);
    }

    /** Called when the settings toggle changes. */
    public static void onSettingChanged(Context context) {
        if (context == null || !lastReadMode()) return;
        triggerRegenerate(context);
    }

    private static void triggerRegenerate(Context context) {
        try {
            Class<?> su = Class.forName("de.telekom.epub.ui.utils.SleepscreenUtil");
            su.getMethod("onSleepScreenChanged", Context.class)
                    .invoke(null, context.getApplicationContext());
        } catch (Throwable t) {
            Log.w(TAG, "sleep screen refresh failed: " + t);
        }
    }

    private static LastManga lastManga(Context context) {
        SharedPreferences p = context.getApplicationContext()
                .getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        String bestId = null;
        long bestTime = 0L;
        for (String key : p.getAll().keySet()) {
            if (key == null || !key.startsWith("opened:")) continue;
            long t;
            try {
                t = p.getLong(key, 0L);
            } catch (Throwable ignored) {
                continue;
            }
            if (t > bestTime) {
                bestTime = t;
                bestId = key.substring("opened:".length());
            }
        }
        if (bestId == null || bestTime <= 0) return null;
        String marker = coverMarker(context, bestId);
        if (marker == null) return null;
        return new LastManga(bestId, bestTime, marker);
    }

    private static String coverMarker(Context context, String seriesId) {
        if (seriesId == null) return null;
        File dir = new File(seriesId);
        if (dir.isDirectory()) {
            MangaStore.Series s = new MangaStore.Series(seriesId, dir.getName(), true);
            File local = MangaStore.seriesCoverFile(s);
            if (local != null) {
                return PREFIX + seriesId + "|l|" + local.length() + "|" + local.lastModified();
            }
            File cache = MangaStore.coverFile(context, s);
            if (cache != null && cache.isFile() && cache.length() > 0) {
                return PREFIX + seriesId + "|c|" + cache.length() + "|" + cache.lastModified();
            }
            if (MangaStore.loadSeries(context, seriesId) == null) return null;
            return PREFIX + seriesId + "|x";
        }
        if (dir.isFile()) {
            if (MangaStore.loadSeries(context, seriesId) == null) return null;
            return PREFIX + seriesId + "|f";
        }
        return null;
    }

    private static long bookLastReadDate() {
        try {
            Class<?> db = Class.forName("de.telekom.epub.persistence.db.DbHelper");
            Object helper = db.getMethod("getInstance").invoke(null);
            Object del = db.getMethod("getDeliverableOfLastReading",
                    boolean.class, boolean.class).invoke(helper, Boolean.TRUE, Boolean.TRUE);
            if (del == null) return 0L;
            Object v = del.getClass().getMethod("getLastReadDate").invoke(del);
            return v instanceof Long ? ((Long) v).longValue() : 0L;
        } catch (Throwable t) {
            return 0L;
        }
    }

    private static Object prefsManager() {
        try {
            Class<?> cls = Class.forName(
                    "de.telekom.epub.application.ApplicationPreferencesManager");
            return cls.getMethod("getInstance").invoke(null);
        } catch (Throwable t) {
            return null;
        }
    }

    private static boolean lastReadMode() {
        Object m = prefsManager();
        if (m == null) return false;
        try {
            Object v = m.getClass().getMethod("getPrefSleepScreenSetting").invoke(m);
            return v instanceof Integer && ((Integer) v).intValue() == 1;
        } catch (Throwable t) {
            return false;
        }
    }

    private static String storedKey() {
        Object m = prefsManager();
        if (m == null) return null;
        try {
            Object v = m.getClass()
                    .getMethod("getPrefSleepScreenSettingLastLastReadBook").invoke(m);
            return v instanceof String ? (String) v : null;
        } catch (Throwable t) {
            return null;
        }
    }

    private static void setStoredKey(String key) {
        Object m = prefsManager();
        if (m == null) return;
        try {
            m.getClass().getMethod("setPrefSleepScreenSettingLastLastReadBook", String.class)
                    .invoke(m, key == null ? "" : key);
        } catch (Throwable t) {
            Log.w(TAG, "store sleep key failed: " + t);
        }
    }
}
