package de.telekom.epub.ui.news;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Path;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.view.View;
import android.widget.ImageView;

/**
 * ImageView with slightly rounded corners (8dp).
 * Uses a software layer so the rounded clip works on Android 4.4.
 */
public class RoundedImageView extends ImageView {
    private static final float RADIUS_DP = 8f;

    private final Path clipPath = new Path();
    private final RectF rect = new RectF();
    private float radiusPx;
    private float aspectWidth;
    private float aspectHeight;

    public RoundedImageView(Context context) {
        super(context);
        init();
    }

    public RoundedImageView(Context context, AttributeSet attrs) {
        super(context, attrs);
        init();
    }

    public RoundedImageView(Context context, AttributeSet attrs, int defStyle) {
        super(context, attrs, defStyle);
        init();
    }

    private void init() {
        radiusPx = RADIUS_DP * getResources().getDisplayMetrics().density;
        setLayerType(View.LAYER_TYPE_SOFTWARE, null);
    }

    /** Fixes the view height from its measured width (for example 16:9). */
    public void setAspectRatio(float width, float height) {
        if (width <= 0f || height <= 0f) return;
        aspectWidth = width;
        aspectHeight = height;
        requestLayout();
    }

    @Override
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        if (aspectWidth > 0f && aspectHeight > 0f) {
            int mode = MeasureSpec.getMode(widthMeasureSpec);
            int width = MeasureSpec.getSize(widthMeasureSpec);
            if (mode != MeasureSpec.UNSPECIFIED && width > 0) {
                int height = Math.round(width * aspectHeight / aspectWidth);
                super.onMeasure(widthMeasureSpec,
                        MeasureSpec.makeMeasureSpec(height, MeasureSpec.EXACTLY));
                return;
            }
        }
        super.onMeasure(widthMeasureSpec, heightMeasureSpec);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        if (getDrawable() == null) {
            super.onDraw(canvas);
            return;
        }
        int w = getWidth();
        int h = getHeight();
        if (w <= 0 || h <= 0) {
            super.onDraw(canvas);
            return;
        }
        clipPath.reset();
        rect.set(0f, 0f, (float) w, (float) h);
        float r = Math.min(radiusPx, Math.min(w, h) / 2f);
        clipPath.addRoundRect(rect, r, r, Path.Direction.CW);
        canvas.save();
        canvas.clipPath(clipPath);
        super.onDraw(canvas);
        canvas.restore();
    }
}
