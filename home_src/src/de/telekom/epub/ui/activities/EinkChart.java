package de.telekom.epub.ui.activities;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.view.View;

/** Lightweight 7-bar monochrome chart (Mon-Sun) with a bold, underlined today label. */
public class EinkChart extends View {
    private static final String[] DAYS = {"M", "T", "W", "T", "F", "S", "S"};
    private int[] values = new int[7];
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);

    public EinkChart(Context context, AttributeSet attrs) {
        super(context, attrs);
    }

    public void setValues(int[] v) {
        if (v != null && v.length == 7) {
            values = v;
        } else {
            values = new int[7];
        }
        invalidate();
    }

    @Override
    protected void onDraw(Canvas canvas) {
        int w = getWidth();
        int h = getHeight();
        if (w <= 0 || h <= 0) return;
        canvas.drawColor(Color.WHITE);
        float density = getResources().getDisplayMetrics().density;
        int labelH = (int) (12f * density);
        int top = 3;
        int baseline = h - labelH - 2;
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(Color.BLACK);
        canvas.drawRect(0, baseline, w, baseline + 1, paint);

        int max = 1;
        for (int i = 0; i < 7; i++) {
            if (values[i] > max) max = values[i];
        }
        int gap = Math.max(2, w / 40);
        int colW = (w - gap * 8) / 7;
        if (colW < 1) colW = 1;
        paint.setTextSize(labelH * 0.85f);
        paint.setTextAlign(Paint.Align.CENTER);

        for (int i = 0; i < 7; i++) {
            int x = gap + i * (colW + gap);
            int bh = 0;
            if (values[i] > 0) {
                bh = (int) ((baseline - top) * (values[i] / (float) max));
                if (bh < 2) bh = 2;
            }
            if (bh > 0) {
                canvas.drawRect(x, baseline - bh, x + colW, baseline, paint);
            }
            boolean bold = (i == 6);
            paint.setFakeBoldText(bold);
            float tx = x + colW / 2f;
            float ty = h - 2;
            canvas.drawText(DAYS[i], tx, ty, paint);
            if (bold) {
                canvas.drawRect(tx - 5, ty + 1, tx + 5, ty + 2, paint);
            }
        }
        paint.setFakeBoldText(false);
    }
}
