package de.telekom.epub.ui.zlib;

import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.util.Log;
import android.util.TypedValue;
import android.view.View;
import android.widget.TextView;

import java.lang.reflect.Field;
import java.lang.reflect.Method;

/** Shared UI and E-Ink helpers for the Z-Library module. */
final class ZlibUi {
    static final String TAG = "TOLINO_ZLIB";

    private ZlibUi() {
    }

    static int res(Context context, String name, String type) {
        try {
            return context.getResources().getIdentifier(name, type, context.getPackageName());
        } catch (Throwable t) {
            return 0;
        }
    }

    static int id(Context context, String name) {
        return res(context, name, "id");
    }

    static int px(Context context, float value) {
        return Math.round(value * context.getResources().getDisplayMetrics().density);
    }

    static void prepare(TextView tv, float sizePx, boolean bold, int color) {
        if (tv == null) return;
        tv.setTextSize(TypedValue.COMPLEX_UNIT_PX, sizePx);
        tv.setTypeface(bold ? Typeface.DEFAULT_BOLD : Typeface.DEFAULT);
        tv.setTextColor(color);
        tv.getPaint().setAntiAlias(false);
    }

    static void setEnabledLook(View v, boolean enabled) {
        if (v == null) return;
        v.setEnabled(enabled);
        v.setClickable(enabled);
        if (v instanceof TextView) {
            ((TextView) v).setTextColor(enabled ? Color.BLACK : 0xFF444444);
        }
    }

    static void fullRefresh(View view, boolean flash) {
        if (view == null) return;
        String name = flash ? "FULL_REFRESH" : "GLR16_FULL";
        int fallback = flash ? 0x22 : 0x27;
        try {
            int mode = modeValue(name, fallback);
            Class<?> sh = Class.forName("de.telekom.epub.utils.ScreenHelper");
            Method m = sh.getMethod("refreshPartial", View.class, boolean.class, int.class);
            m.invoke(null, view, Boolean.valueOf(true), Integer.valueOf(mode));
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
