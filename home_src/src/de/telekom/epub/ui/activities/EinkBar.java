package de.telekom.epub.ui.activities;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.view.View;

/** Flat monochrome progress bar: white track, 1px black outline, solid black fill. */
public class EinkBar extends View {
    private int progress;
    private final Paint paint = new Paint();

    public EinkBar(Context context, AttributeSet attrs) {
        super(context, attrs);
    }

    public void setProgress(int value) {
        if (value < 0) value = 0;
        if (value > 100) value = 100;
        if (value != progress) {
            progress = value;
            invalidate();
        }
    }

    @Override
    protected void onDraw(Canvas canvas) {
        int w = getWidth();
        int h = getHeight();
        if (w <= 0 || h <= 0) return;
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(Color.WHITE);
        canvas.drawRect(0, 0, w, h, paint);
        if (progress > 0) {
            int fill = (w - 2) * progress / 100;
            if (fill > 0) {
                paint.setColor(Color.BLACK);
                canvas.drawRect(1, 1, 1 + fill, h - 1, paint);
            }
        }
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(1f);
        paint.setColor(Color.BLACK);
        canvas.drawRect(0.5f, 0.5f, w - 0.5f, h - 0.5f, paint);
    }
}
