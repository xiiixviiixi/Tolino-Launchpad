package de.telekom.epub.ui.news;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.Locale;

/** Small UI helpers: dynamic resource lookup, dp conversion, relative time. */
final class NewsUi {
    private static final HashMap<String, Integer> RES_CACHE = new HashMap<String, Integer>();
    private static final ThreadLocal<SimpleDateFormat> SHORT_DATE =
            new ThreadLocal<SimpleDateFormat>() {
                @Override
                protected SimpleDateFormat initialValue() {
                    return new SimpleDateFormat("MMM d", Locale.US);
                }
            };
    private static final ThreadLocal<SimpleDateFormat> LONG_DATE =
            new ThreadLocal<SimpleDateFormat>() {
                @Override
                protected SimpleDateFormat initialValue() {
                    return new SimpleDateFormat("MMM d, yyyy", Locale.US);
                }
            };

    private NewsUi() {}

    static int res(Context context, String name, String type) {
        String key = type + "/" + name;
        synchronized (RES_CACHE) {
            Integer cached = RES_CACHE.get(key);
            if (cached != null) return cached.intValue();
        }
        int id = 0;
        try {
            id = context.getResources().getIdentifier(name, type, context.getPackageName());
        } catch (Throwable t) {
            id = 0;
        }
        synchronized (RES_CACHE) {
            RES_CACHE.put(key, Integer.valueOf(id));
        }
        return id;
    }

    static int id(Context context, String name) {
        return res(context, name, "id");
    }

    static int dp(Context context, float value) {
        float density = context.getResources().getDisplayMetrics().density;
        return Math.round(value * density);
    }

    /** Forces all TextViews in the tree to opaque black without anti-aliased gray edges. */
    static void applyPureBlackText(View root) {
        if (root == null) return;
        if (root instanceof TextView) {
            TextView tv = (TextView) root;
            tv.setTextColor(0xFF000000);
            tv.getPaint().setAntiAlias(false);
        }
        if (root instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) root;
            for (int i = 0; i < group.getChildCount(); i++) {
                applyPureBlackText(group.getChildAt(i));
            }
        }
    }

    /** True when the provider name is the default Kagi News source (do not show it). */
    static boolean isKagiSource(String source) {
        if (source == null) return false;
        String s = source.trim().toLowerCase(Locale.US);
        return s.equals("kagi news") || s.equals("kagi") || s.startsWith("kagi news ");
    }

    static String relativeTime(long time) {
        if (time <= 0L) return "";
        long diff = System.currentTimeMillis() - time;
        if (diff < 0L) diff = 0L;
        long min = diff / 60000L;
        if (min < 1L) return "just now";
        if (min < 60L) return min + "m ago";
        long hr = min / 60L;
        if (hr < 24L) return hr + "h ago";
        long d = hr / 24L;
        if (d < 7L) return d + "d ago";
        try {
            return SHORT_DATE.get().format(new Date(time));
        } catch (Throwable t) {
            return d + "d ago";
        }
    }

    static String absoluteDate(long time) {
        if (time <= 0L) return "";
        try {
            return LONG_DATE.get().format(new Date(time));
        } catch (Throwable t) {
            return "";
        }
    }
}
