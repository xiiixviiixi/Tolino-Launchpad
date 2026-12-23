package de.telekom.epub.ui.activities;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.view.View;

/** Small monochrome wireframe preview of one home layout mode. */
public class LayoutPreview extends View {
    private final Paint paint = new Paint();
    private int mode;

    public LayoutPreview(Context context, AttributeSet attrs) {
        super(context, attrs);
        paint.setColor(0xFF000000);
        paint.setAntiAlias(false);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(Math.max(1f, context.getResources().getDisplayMetrics().density));
    }

    public void setMode(int mode) {
        this.mode = mode;
        invalidate();
    }

    private void rect(Canvas c, float l, float t, float r, float b) {
        c.drawRect(l, t, r, b, paint);
    }

    private void line(Canvas c, float l, float y, float r) {
        c.drawLine(l, y, r, y, paint);
    }

    @Override
    protected void onDraw(Canvas c) {
        float w = getWidth();
        float h = getHeight();
        float p = w * 0.14f;
        float l = p, t = p, r = w - p, b = h - p;

        // Outer page frame.
        rect(c, p * 0.35f, p * 0.35f, w - p * 0.35f, h - p * 0.35f);

        switch (mode) {
            case 0: { // Classic Grid
                float cw = (r - l - 4) / 3f, ch = (b - t - 4) / 2f;
                for (int row = 0; row < 2; row++)
                    for (int col = 0; col < 3; col++) {
                        float x = l + col * (cw + 2), y = t + row * (ch + 2);
                        rect(c, x, y, x + cw, y + ch);
                    }
                break;
            }
            case 1: { // Editorial Hero
                float heroH = (b - t) * 0.46f;
                rect(c, l, t, r, t + heroH);
                line(c, l, t + heroH + 4, r * 0.72f);
                line(c, l, t + heroH + 9, r * 0.55f);
                float cw = (r - l - 4) / 3f;
                float y = b - 10;
                for (int col = 0; col < 3; col++)
                    rect(c, l + col * (cw + 2), y, l + col * (cw + 2) + cw, b);
                break;
            }
            case 2: { // Typographic List
                float step = (b - t) / 4f;
                for (int i = 0; i < 4; i++) {
                    float y = t + i * step + 2;
                    rect(c, l, y, l + 6, y + 6);
                    line(c, l + 10, y + 1, r - (i % 2 == 0 ? 4 : 14));
                    line(c, l + 10, y + 5, r - 16);
                }
                break;
            }
            case 3: { // Focus + Queue
                float split = l + (r - l) * 0.52f;
                rect(c, l, t, split - 4, b);
                float step = (b - t) / 3f;
                for (int i = 0; i < 3; i++) {
                    float y = t + i * step + 2;
                    rect(c, split, y, r, y + step - 6);
                }
                break;
            }
            case 4: { // Quote + Shelf
                float mid = (l + r) / 2f;
                line(c, l + 8, t + 2, r - 8);
                line(c, l + 14, t + 9, r - 14);
                line(c, mid - 6, t + 16, mid + 6);
                float cw = (r - l - 4) / 3f;
                float y = b - 10;
                for (int col = 0; col < 3; col++)
                    rect(c, l + col * (cw + 2), y, l + col * (cw + 2) + cw, b);
                break;
            }
            case 5: { // Minimal Zen
                float mid = (l + r) / 2f;
                paint.setStrokeWidth(Math.max(1f, getResources().getDisplayMetrics().density * 1.6f));
                line(c, mid - (r - l) * 0.22f, (t + b) / 2f - 3, mid + (r - l) * 0.22f);
                paint.setStrokeWidth(Math.max(1f, getResources().getDisplayMetrics().density));
                line(c, mid - (r - l) * 0.12f, (t + b) / 2f + 4, mid + (r - l) * 0.12f);
                break;
            }
            default: { // Stats Dashboard
                float cw = (r - l - 2) / 2f, ch = (b - t) * 0.34f;
                rect(c, l, t, l + cw, t + ch);
                rect(c, l + cw + 2, t, r, t + ch);
                float y = t + ch + 5;
                rect(c, l, y, l + cw, y + 8);
                rect(c, l + cw + 2, y, r, y + 8);
                line(c, l, b - 3, r * 0.78f);
                break;
            }
        }
    }
}
