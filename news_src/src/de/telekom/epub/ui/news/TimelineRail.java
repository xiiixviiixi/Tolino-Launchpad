package de.telekom.epub.ui.news;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.view.View;

/**
 * Timeline rail for one event row: a solid round dot aligned with the year,
 * then a short gap and a vertical line down to the bottom of the row.
 */
final class TimelineRail extends View {
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);

    TimelineRail(Context context) {
        super(context);
    }

    @Override
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        int w = resolveSize(getSuggestedMinimumWidth(), widthMeasureSpec);
        int h = resolveSize(0, heightMeasureSpec);
        setMeasuredDimension(w, h);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        int h = getHeight();
        if (h <= 0) return;
        float density = getResources().getDisplayMetrics().density;
        float cx = 12f * density;
        float radius = 5f * density;
        float cy = 12f * density;
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(Color.BLACK);
        canvas.drawCircle(cx, cy, radius, paint);
        float lineHalf = Math.max(1f, 1f * density);
        float top = cy + radius + 3f * density;
        if (top < h) {
            canvas.drawRect(cx - lineHalf, top, cx + lineHalf, h, paint);
        }
    }
}
