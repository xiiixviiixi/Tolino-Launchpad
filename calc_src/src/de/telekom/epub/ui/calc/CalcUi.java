package de.telekom.epub.ui.calc;

import android.content.Context;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import java.util.HashMap;

/** Small UI helpers: dynamic resources, crisp E-Ink text, press inversion, readout fit. */
final class CalcUi {
    private static final HashMap<String, Integer> RES_CACHE = new HashMap<String, Integer>();

    private CalcUi() {}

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
            TextView tv = (TextView) root;
            tv.getPaint().setAntiAlias(false);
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
                    action.run();
                }
            });
        }
        view.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View v, MotionEvent ev) {
                int a = ev.getActionMasked();
                if (a == MotionEvent.ACTION_DOWN) {
                    v.setPressed(true);
                } else if (a == MotionEvent.ACTION_CANCEL) {
                    v.setPressed(false);
                } else if (a == MotionEvent.ACTION_MOVE) {
                    // Keep pressed state in sync while the finger moves in and out.
                    // On ACTION_UP we leave the pressed flag alone so View.onTouchEvent
                    // still performs the click and then restores the normal look itself.
                    v.setPressed(inside(v, ev));
                }
                return false;
            }
        });
    }

    /** Icon button with inverted black square on touch down. */
    static void bindIcon(final ImageView view, final Runnable action) {
        if (view == null) return;
        view.setClickable(true);
        view.setFocusable(true);
        final int pressedBg = res(view.getContext(), "calc_icon_pressed_bg", "drawable");
        if (action != null) {
            view.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    action.run();
                }
            });
        }
        view.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View v, MotionEvent ev) {
                int a = ev.getActionMasked();
                if (a == MotionEvent.ACTION_DOWN) {
                    setIconPressed(view, pressedBg, true);
                    v.setPressed(true);
                } else if (a == MotionEvent.ACTION_UP) {
                    // Restore the icon look at once, but keep the pressed flag so the
                    // click still fires; View.onTouchEvent clears it afterwards.
                    setIconPressed(view, pressedBg, false);
                } else if (a == MotionEvent.ACTION_CANCEL) {
                    setIconPressed(view, pressedBg, false);
                    v.setPressed(false);
                } else if (a == MotionEvent.ACTION_MOVE) {
                    boolean in = inside(v, ev);
                    setIconPressed(view, pressedBg, in);
                    v.setPressed(in);
                }
                return false;
            }
        });
    }

    static void setIconPressed(ImageView view, int pressedBg, boolean pressed) {
        if (view == null) return;
        if (pressed) {
            view.setColorFilter(0xFFFFFFFF, PorterDuff.Mode.SRC_IN);
            if (pressedBg != 0) view.setBackgroundResource(pressedBg);
        } else {
            view.clearColorFilter();
            view.setBackgroundColor(0x00000000);
        }
    }

    static boolean inside(View v, MotionEvent ev) {
        float x = ev.getX();
        float y = ev.getY();
        return x >= 0f && y >= 0f && x <= v.getWidth() && y <= v.getHeight();
    }

    /**
     * Fits the readout text inside the display box: shrinks the text size on a
     * single line so the number never clips and never scrolls.
     */
    static void fitText(TextView tv, View box, float maxDp, float minDp) {
        if (tv == null || box == null) return;
        Context context = tv.getContext();
        int avail = box.getWidth() - box.getPaddingLeft() - box.getPaddingRight();
        if (avail <= 0) {
            int screenW = context.getResources().getDisplayMetrics().widthPixels;
            avail = screenW - dp(context, 16f) - dp(context, 24f);
        }
        if (avail <= 0) return;
        float density = context.getResources().getDisplayMetrics().density;
        float maxPx = maxDp * density;
        float minPx = minDp * density;
        String s = tv.getText() == null ? "" : tv.getText().toString();
        Paint paint = tv.getPaint();
        float px = maxPx;
        tv.setTextSize(TypedValue.COMPLEX_UNIT_PX, px);
        float w = paint.measureText(s);
        if (w > avail && w > 0f) {
            px = maxPx * avail / w;
            if (px < minPx) px = minPx;
            tv.setTextSize(TypedValue.COMPLEX_UNIT_PX, px);
            if (px > minPx && paint.measureText(s) > avail) {
                // Binary search the largest size that fits, between minPx and px.
                float lo = minPx;
                float hi = px;
                for (int i = 0; i < 12 && hi - lo > 0.25f; i++) {
                    float mid = (lo + hi) * 0.5f;
                    tv.setTextSize(TypedValue.COMPLEX_UNIT_PX, mid);
                    if (paint.measureText(s) > avail) {
                        hi = mid;
                    } else {
                        lo = mid;
                    }
                }
                px = lo;
                tv.setTextSize(TypedValue.COMPLEX_UNIT_PX, px);
            }
        }
    }
}
