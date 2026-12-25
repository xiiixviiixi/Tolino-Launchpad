package de.telekom.epub.ui.game2048;

import android.content.Context;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import java.util.HashMap;

/** Small E-Ink UI helpers: dynamic resources, crisp text, instant press inversion. */
final class Game2048Ui {
    private static final HashMap<String, Integer> RES_CACHE = new HashMap<String, Integer>();

    private Game2048Ui() {}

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

    /** Turns off anti-aliasing on all TextViews so E-Ink text stays crisp. */
    static void applyCrispText(View root) {
        if (root == null) return;
        if (root instanceof TextView) {
            ((TextView) root).getPaint().setAntiAlias(false);
        }
        if (root instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) root;
            for (int i = 0; i < group.getChildCount(); i++) {
                applyCrispText(group.getChildAt(i));
            }
        }
    }

    /** Immediate press inversion: pressed state set on touch down, cleared on release. */
    static void bind(View view, final Runnable action) {
        if (view == null) return;
        view.setClickable(true);
        view.setFocusable(true);
        if (action != null) {
            view.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (v.isEnabled()) action.run();
                }
            });
        }
        view.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View v, MotionEvent ev) {
                if (!v.isEnabled()) return false;
                int a = ev.getActionMasked();
                if (a == MotionEvent.ACTION_DOWN) {
                    v.setPressed(true);
                } else if (a == MotionEvent.ACTION_CANCEL) {
                    v.setPressed(false);
                } else if (a == MotionEvent.ACTION_MOVE) {
                    v.setPressed(inside(v, ev));
                }
                return false;
            }
        });
    }

    private static boolean inside(View v, MotionEvent ev) {
        float x = ev.getX();
        float y = ev.getY();
        return x >= 0f && y >= 0f && x <= v.getWidth() && y <= v.getHeight();
    }
}
