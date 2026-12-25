package de.telekom.epub.ui.activities;

import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.List;

/** Inverts the tapped item (black background, white text) for 150 ms, then runs the action. */
public final class TapFlash implements View.OnClickListener, Runnable {
    private static final long DELAY_MS = 150L;
    private static final Handler HANDLER = new Handler(Looper.getMainLooper());
    private final View row;
    private final Runnable action;
    private final List<TextView> texts = new ArrayList<TextView>();
    private int[] colors = new int[0];
    private Drawable oldBg;
    private boolean pending;

    public TapFlash(View row, Runnable action) {
        this.row = row;
        this.action = action;
    }

    public static void attach(View row, Runnable action) {
        if (row != null) row.setOnClickListener(new TapFlash(row, action));
    }

    @Override
    public void onClick(View v) {
        if (pending || row == null) return;
        pending = true;
        oldBg = row.getBackground();
        texts.clear();
        collect(row);
        if (colors.length < texts.size()) colors = new int[texts.size()];
        for (int i = 0; i < texts.size(); i++) colors[i] = texts.get(i).getCurrentTextColor();
        row.setBackgroundColor(Color.BLACK);
        for (int i = 0; i < texts.size(); i++) texts.get(i).setTextColor(Color.WHITE);
        row.invalidate();
        HANDLER.postDelayed(this, DELAY_MS);
    }

    private void collect(View v) {
        if (v instanceof TextView) {
            texts.add((TextView) v);
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) collect(g.getChildAt(i));
        }
    }

    @Override
    public void run() {
        if (row != null) {
            if (oldBg != null) {
                row.setBackgroundDrawable(oldBg);
            } else {
                row.setBackgroundColor(Color.WHITE);
            }
            for (int i = 0; i < texts.size(); i++) {
                texts.get(i).setTextColor(colors[i]);
            }
            row.invalidate();
        }
        if (action != null) action.run();
    }
}
