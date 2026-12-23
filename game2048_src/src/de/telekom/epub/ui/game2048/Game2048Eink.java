package de.telekom.epub.ui.game2048;

import android.util.Log;
import android.view.View;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/** Triggers a clean full-screen GC16 E-Ink refresh through the stock ScreenHelper. */
final class Game2048Eink {
    private static final String TAG = "TOLINO_2048";

    private Game2048Eink() {}

    static void fullRefresh(View view, boolean flash) {
        if (view == null) return;
        String name = flash ? "FULL_REFRESH" : "GLR16_FULL";
        int fallback = flash ? 0x22 : 0x27;
        try {
            int mode = modeValue(name, fallback);
            Class<?> sh = Class.forName("de.telekom.epub.utils.ScreenHelper");
            Method m = sh.getMethod("refreshPartial", View.class, boolean.class, int.class);
            m.invoke(null, view, Boolean.valueOf(true), Integer.valueOf(mode));
            Log.i(TAG, "eink refresh mode=" + name);
        } catch (Throwable t) {
            Log.w(TAG, "eink refresh failed: " + t);
        }
    }

    private static int modeValue(String name, int fallback) {
        try {
            Class<?> c = Class.forName("de.telekom.epub.utils.ScreenHelper$RefreshMode");
            @SuppressWarnings("unchecked")
            Object e = Enum.valueOf((Class) c, name);
            Field f = c.getDeclaredField("intValue");
            f.setAccessible(true);
            return f.getInt(e);
        } catch (Throwable t) {
            return fallback;
        }
    }
}
