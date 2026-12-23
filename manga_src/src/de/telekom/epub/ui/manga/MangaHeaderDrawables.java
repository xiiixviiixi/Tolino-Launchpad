package de.telekom.epub.ui.manga;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;

/**
 * Header drawables copied from the book reader (ReaderChrome):
 * ActiveBorderDrawable draws the white fill and the open-bottom active button
 * border (top, left, right; 10% black), and DividerGapDrawable draws the white
 * gap in the header divider with a vertical line on each side.
 */
final class MangaHeaderDrawables {
    private MangaHeaderDrawables() {}

    static final class ActiveBorderDrawable extends Drawable {
        private final Paint fill = new Paint();
        private final Paint stroke = new Paint();
        private final Path path = new Path();
        private final int thickness;
        private final int topInset;
        private final int radius;

        ActiveBorderDrawable(int thickness, int topInset, int radius) {
            this.thickness = thickness;
            this.topInset = topInset;
            this.radius = radius;
            fill.setColor(0xffffffff);
            fill.setStyle(Paint.Style.FILL);
            stroke.setColor(0xE6000000);
            stroke.setStyle(Paint.Style.STROKE);
            stroke.setStrokeWidth(thickness);
            stroke.setStrokeJoin(Paint.Join.ROUND);
            stroke.setStrokeCap(Paint.Cap.BUTT);
            stroke.setAntiAlias(true);
        }

        @Override
        public void draw(Canvas canvas) {
            Rect r = getBounds();
            canvas.drawRect(r, fill);
            float half = thickness / 2f;
            float left = r.left + half;
            float right = r.right - half;
            float top = r.top + topInset + half;
            float bottom = r.bottom;
            float rad = Math.min(radius,
                    Math.min((right - left) / 2f, Math.max(0f, bottom - top) / 2f));
            path.reset();
            path.moveTo(left, bottom);
            path.lineTo(left, top + rad);
            path.quadTo(left, top, left + rad, top);
            path.lineTo(right - rad, top);
            path.quadTo(right, top, right, top + rad);
            path.lineTo(right, bottom);
            canvas.drawPath(path, stroke);
        }

        @Override
        public void setAlpha(int alpha) {
            fill.setAlpha(alpha);
            stroke.setAlpha(alpha);
        }

        @Override
        public void setColorFilter(ColorFilter cf) {
            fill.setColorFilter(cf);
            stroke.setColorFilter(cf);
        }

        @Override
        public int getOpacity() {
            return PixelFormat.TRANSLUCENT;
        }
    }

    static final class DividerGapDrawable extends Drawable {
        private final Paint fill = new Paint();
        private final Paint line = new Paint();
        private final int side;

        DividerGapDrawable(int side) {
            this.side = side;
            fill.setColor(0xffffffff);
            line.setColor(0xE6000000);
        }

        @Override
        public void draw(Canvas canvas) {
            Rect r = getBounds();
            canvas.drawRect(r, fill);
            canvas.drawRect(r.left, r.top, r.left + side, r.bottom, line);
            canvas.drawRect(r.right - side, r.top, r.right, r.bottom, line);
        }

        @Override
        public void setAlpha(int alpha) {
            fill.setAlpha(alpha);
            line.setAlpha(alpha);
        }

        @Override
        public void setColorFilter(ColorFilter cf) {
            fill.setColorFilter(cf);
            line.setColorFilter(cf);
        }

        @Override
        public int getOpacity() {
            return PixelFormat.TRANSLUCENT;
        }
    }
}
