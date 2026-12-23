package de.telekom.epub.ui.manga;

import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.util.TypedValue;
import android.view.View;
import android.widget.TextView;

/** Shared UI helpers for the Manga module. */
final class MangaUi {
    private MangaUi() {}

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
}
