package de.telekom.epub.ui.manga;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Paint;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.view.View;

import java.util.ArrayList;

/**
 * Full-screen page view for the in-launcher manga reader.
 * Single mode draws one page at the screen width times the zoom and scrolls
 * it vertically. Continuous mode stacks pages vertically and scrolls across
 * page boundaries without page turns.
 */
public final class MangaReaderView extends View {
    public interface Listener {
        void onVisiblePagesChanged(int topPage0, int bottomPage0);
    }

    private static final class StripPage {
        final int page0;
        final Bitmap bmp;

        StripPage(int page0, Bitmap bmp) {
            this.page0 = page0;
            this.bmp = bmp;
        }
    }

    private Bitmap page;
    private int offsetY = 0;
    private float zoom = 1f;
    private boolean continuous = false;
    private boolean nightMode = false;
    private float contrast = 1f;
    private final ArrayList<StripPage> strip = new ArrayList<StripPage>();
    private Listener listener;
    private int lastTop = -1;
    private int lastBottom = -1;
    private final Paint paint = new Paint(Paint.FILTER_BITMAP_FLAG | Paint.DITHER_FLAG);
    private final RectF dst = new RectF();

    public MangaReaderView(Context context) {
        super(context);
        setBackgroundColor(Color.WHITE);
    }

    public MangaReaderView(Context context, AttributeSet attrs) {
        super(context, attrs);
        setBackgroundColor(Color.WHITE);
    }

    public void setListener(Listener l) {
        listener = l;
    }

    boolean isContinuous() {
        return continuous;
    }

    void setZoom(float z) {
        if (z <= 0f || z == zoom) return;
        float old = zoom;
        zoom = z;
        if (!continuous) {
            offsetY = Math.round(offsetY * (zoom / old));
        }
        offsetY = clamp(offsetY);
        invalidate();
        notifyVisible(true);
    }

    void setPage(Bitmap bitmap) {
        page = bitmap;
        offsetY = 0;
        invalidate();
    }

    /** Applies the page look: dark mode inverts the colors, contrast scales around mid-gray. */
    void setLook(boolean night, float contrastFactor) {
        nightMode = night;
        contrast = contrastFactor <= 0f ? 1f : contrastFactor;
        if (!nightMode && Math.abs(contrast - 1f) < 0.001f) {
            paint.setColorFilter(null);
        } else {
            float scale = nightMode ? -contrast : contrast;
            float translate = nightMode ? 127f + 128f * contrast : 128f * (1f - contrast);
            ColorMatrix cm = new ColorMatrix(new float[]{
                    scale, 0f, 0f, 0f, translate,
                    0f, scale, 0f, 0f, translate,
                    0f, 0f, scale, 0f, translate,
                    0f, 0f, 0f, 1f, 0f});
            paint.setColorFilter(new ColorMatrixColorFilter(cm));
        }
        invalidate();
    }

    void setContinuous(boolean on) {
        continuous = on;
        page = null;
        strip.clear();
        offsetY = 0;
        lastTop = -1;
        lastBottom = -1;
        invalidate();
    }

    void clearStrip() {
        strip.clear();
        offsetY = 0;
        lastTop = -1;
        lastBottom = -1;
        invalidate();
    }

    /** Inserts a page into the continuous strip without moving the visible area. */
    void addStripPage(int page0, Bitmap bmp) {
        if (bmp == null) return;
        removeStripPage(page0, false);
        boolean wasEmpty = strip.isEmpty();
        int pos = 0;
        int y = 0;
        while (pos < strip.size()) {
            StripPage sp = strip.get(pos);
            if (sp.page0 > page0) break;
            y += pageHeight(sp.bmp);
            pos++;
        }
        int hNew = pageHeight(bmp);
        if (wasEmpty) {
            offsetY = 0;
        } else if (y <= offsetY) {
            offsetY += hNew;
        }
        strip.add(pos, new StripPage(page0, bmp));
        offsetY = clamp(offsetY);
        invalidate();
    }

    void removeStripPage(int page0) {
        removeStripPage(page0, true);
    }

    private void removeStripPage(int page0, boolean notify) {
        for (int i = 0; i < strip.size(); i++) {
            StripPage sp = strip.get(i);
            if (sp.page0 != page0) continue;
            int y = 0;
            for (int j = 0; j < i; j++) y += pageHeight(strip.get(j).bmp);
            int h = pageHeight(sp.bmp);
            if (y + h <= offsetY) {
                offsetY -= h;
            } else if (y < offsetY) {
                offsetY = y;
            }
            strip.remove(i);
            offsetY = clamp(offsetY);
            invalidate();
            if (notify) notifyVisible(false);
            return;
        }
    }

    private float scaleFor(Bitmap b) {
        int vw = getWidth();
        if (vw <= 0 || b == null || b.getWidth() <= 0) return 1f;
        float s = (vw * zoom) / b.getWidth();
        return s > 1f ? 1f : s;
    }

    private int pageHeight(Bitmap b) {
        if (b == null || b.getWidth() <= 0) return 0;
        return Math.round(b.getHeight() * scaleFor(b));
    }

    private int totalStripHeight() {
        int total = 0;
        for (int i = 0; i < strip.size(); i++) total += pageHeight(strip.get(i).bmp);
        return total;
    }

    private int maxScroll() {
        if (continuous) return Math.max(0, totalStripHeight() - getHeight());
        if (page == null || page.isRecycled()) return 0;
        return Math.max(0, pageHeight(page) - getHeight());
    }

    private int clamp(int value) {
        int max = maxScroll();
        if (value < 0) return 0;
        if (value > max) return max;
        return value;
    }

    /** True when the view is scrolled to the end of the current content. */
    boolean isAtBottom() {
        return offsetY >= maxScroll();
    }

    /** Moves the content up by dy pixels (positive dy scrolls down). Returns true when it moved. */
    boolean scrollBy(int dy) {
        int max = maxScroll();
        if (max <= 0) return false;
        int next = offsetY + dy;
        if (next < 0) next = 0;
        if (next > max) next = max;
        if (next == offsetY) return false;
        offsetY = next;
        invalidate();
        notifyVisible(false);
        return true;
    }

    private void notifyVisible(boolean force) {
        if (!continuous || listener == null) return;
        int vh = getHeight();
        if (vh <= 0) return;
        int top = -1;
        int bottom = -1;
        int y = 0;
        for (int i = 0; i < strip.size(); i++) {
            StripPage sp = strip.get(i);
            int h = pageHeight(sp.bmp);
            if (h <= 0) continue;
            if (y + h > offsetY && top < 0) top = sp.page0;
            if (y < offsetY + vh) bottom = sp.page0;
            y += h;
        }
        if (top < 0 && !strip.isEmpty()) top = strip.get(strip.size() - 1).page0;
        if (bottom < 0) bottom = top;
        if (top < 0) return;
        if (!force && top == lastTop && bottom == lastBottom) return;
        lastTop = top;
        lastBottom = bottom;
        listener.onVisiblePagesChanged(top, bottom);
    }

    @Override
    protected void onSizeChanged(int w, int h, int oldw, int oldh) {
        super.onSizeChanged(w, h, oldw, oldh);
        offsetY = clamp(offsetY);
        notifyVisible(true);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        canvas.drawColor(nightMode ? Color.BLACK : Color.WHITE);
        int vw = getWidth();
        int vh = getHeight();
        if (vw <= 0 || vh <= 0) return;
        offsetY = clamp(offsetY);

        if (continuous) {
            int y = 0;
            for (int i = 0; i < strip.size(); i++) {
                StripPage sp = strip.get(i);
                Bitmap b = sp.bmp;
                if (b == null || b.isRecycled()) continue;
                int h = pageHeight(b);
                if (h <= 0) continue;
                float top = y - offsetY;
                if (top + h > 0 && top < vh) {
                    float s = scaleFor(b);
                    float dw = b.getWidth() * s;
                    float left = (vw - dw) * 0.5f;
                    dst.set(left, top, left + dw, top + h);
                    canvas.drawBitmap(b, null, dst, paint);
                }
                y += h;
            }
            return;
        }

        Bitmap b = page;
        if (b == null || b.isRecycled()) return;
        int h = pageHeight(b);
        if (h <= 0) return;
        float s = scaleFor(b);
        float dw = b.getWidth() * s;
        float left = (vw - dw) * 0.5f;
        float top = -offsetY;
        dst.set(left, top, left + dw, top + h);
        canvas.drawBitmap(b, null, dst, paint);
    }
}
