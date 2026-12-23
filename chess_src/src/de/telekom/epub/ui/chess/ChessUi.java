package de.telekom.epub.ui.chess;

import android.content.Context;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;

/** Small E-Ink UI helpers: dynamic resources, crisp text, instant press inversion. */
final class ChessUi {
    private ChessUi() {}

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

    /** Icon button with inverted black square on touch down. */
    static void bindIcon(final ImageView view, final Runnable action) {
        if (view == null) return;
        view.setClickable(true);
        view.setFocusable(true);
        final int pressedBg = res(view.getContext(), "chess_icon_pressed_bg", "drawable");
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

    static void setTextSizeSp(TextView tv, float sp) {
        if (tv == null) return;
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
    }
}
