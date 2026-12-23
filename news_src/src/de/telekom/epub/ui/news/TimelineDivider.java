package de.telekom.epub.ui.news;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.DashPathEffect;
import android.graphics.Paint;
import android.view.View;

/** Dashed horizontal divider between timeline entries. */
final class TimelineDivider extends View {
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);

    TimelineDivider(Context context) {
        super(context);
        float density = getResources().getDisplayMetrics().density;
        paint.setColor(Color.BLACK);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(Math.max(1f, 1f * density));
        paint.setPathEffect(new DashPathEffect(new float[]{3f * density, 3f * density}, 0f));
        setLayerType(View.LAYER_TYPE_SOFTWARE, null);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        int w = getWidth();
        int h = getHeight();
        if (w <= 0 || h <= 0) return;
        float y = h / 2f;
        canvas.drawLine(0f, y, (float) w, y, paint);
    }
}
