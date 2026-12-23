package de.telekom.epub.ui.activities;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.os.BatteryManager;
import android.view.View;

import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;

/** Draws one rendered CREngine page bitmap, with the reader top-bar status. */
final class NativeReaderView extends View {
    private Bitmap page;
    private final Paint paint = new Paint(Paint.FILTER_BITMAP_FLAG | Paint.DITHER_FLAG);
    private final Paint textPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint clearPaint = new Paint();
    private final Paint dotPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint selPaint = new Paint();
    private final Paint handlePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final List<int[]> selectionBoxes = new ArrayList<int[]>();
    private boolean selectionVisible;
    private float fitScale = 1f;
    private float fitLeft;
    private float fitTop;
    private int pageW;
    private int pageH;
    private final Rect src = new Rect();
    private final RectF dst = new RectF();
    private final SimpleDateFormat clockFormat = new SimpleDateFormat("HH:mm", Locale.US);
    private final Date now = new Date();

    private boolean showHeader;
    private int pageNumber;
    private int totalPages;
    private String batteryName = "";
    private Bitmap batteryIcon;

    private final BroadcastReceiver statusReceiver = new BroadcastReceiver() {
        @Override
        public void onReceive(Context context, Intent intent) {
            if (intent == null) return;
            if (Intent.ACTION_BATTERY_CHANGED.equals(intent.getAction())) {
                setBatteryIntent(intent);
            }
            invalidate();
        }
    };

    NativeReaderView(Context context) {
        super(context);
        setBackgroundColor(Color.WHITE);
        paint.setColor(Color.WHITE);
        clearPaint.setColor(Color.WHITE);
        clearPaint.setStyle(Paint.Style.FILL);
        dotPaint.setColor(Color.BLACK);
        dotPaint.setStyle(Paint.Style.FILL);
        selPaint.setColor(0x40000000);
        selPaint.setStyle(Paint.Style.FILL);
        handlePaint.setColor(Color.BLACK);
        handlePaint.setStyle(Paint.Style.FILL);
        textPaint.setColor(Color.BLACK);
        textPaint.setTypeface(Typeface.create("serif", Typeface.NORMAL));
        textPaint.setTextSize(22f);
    }

    void setPage(Bitmap bitmap, boolean cover, int pageNumber, int totalPages) {
        page = bitmap;
        showHeader = !cover;
        this.pageNumber = pageNumber;
        this.totalPages = totalPages;
        invalidate();
    }

    Bitmap getPageBitmap() {
        return page;
    }

    void setSelection(List<int[]> boxes) {
        selectionBoxes.clear();
        if (boxes != null) selectionBoxes.addAll(boxes);
        selectionVisible = !selectionBoxes.isEmpty();
        invalidate();
    }

    void clearSelection() {
        if (!selectionVisible && selectionBoxes.isEmpty()) return;
        selectionBoxes.clear();
        selectionVisible = false;
        invalidate();
    }

    float pageToViewX(float px) {
        return fitLeft + px * fitScale;
    }

    float pageToViewY(float py) {
        return fitTop + py * fitScale;
    }

    float viewToPageX(float vx) {
        return fitScale > 0f ? (vx - fitLeft) / fitScale : vx;
    }

    float viewToPageY(float vy) {
        return fitScale > 0f ? (vy - fitTop) / fitScale : vy;
    }

    int getPageHeightPx() {
        return pageH;
    }

    private void drawSelection(Canvas canvas) {
        if (!selectionVisible || selectionBoxes.isEmpty()) return;
        for (int i = 0; i < selectionBoxes.size(); i++) {
            int[] b = selectionBoxes.get(i);
            canvas.drawRect(b[0], b[1], b[2], b[3], selPaint);
        }
        int[] first = selectionBoxes.get(0);
        int[] last = selectionBoxes.get(selectionBoxes.size() - 1);
        int maxY = (pageH > 0 ? pageH : 1024) - 16;
        float sy = Math.min(first[3] + 2f, maxY);
        float ey = Math.min(last[3] + 2f, maxY);
        canvas.drawCircle(first[0], sy, 10f, handlePaint);
        canvas.drawCircle(last[2], ey, 10f, handlePaint);
    }

    private void setBatteryIntent(Intent intent) {
        int status = intent.getIntExtra(BatteryManager.EXTRA_STATUS, 0);
        int level = intent.getIntExtra(BatteryManager.EXTRA_LEVEL, 0);
        int scale = intent.getIntExtra(BatteryManager.EXTRA_SCALE, 100);
        if (scale <= 0) scale = 100;
        int pct = level * 100 / scale;
        String name;
        if (status == BatteryManager.BATTERY_STATUS_CHARGING) {
            name = "head_battery_charging";
        } else if (pct <= 5) {
            name = "head_battery_empty";
        } else if (pct <= 20) {
            name = "head_battery_low";
        } else if (pct <= 50) {
            name = "head_battery_medium1";
        } else if (pct <= 90) {
            name = "head_battery_medium2";
        } else {
            name = "head_battery_full";
        }
        if (name.equals(batteryName) && batteryIcon != null) return;
        batteryName = name;
        try {
            int id = getResources().getIdentifier(name, "drawable", getContext().getPackageName());
            batteryIcon = id != 0 ? BitmapFactory.decodeResource(getResources(), id) : null;
        } catch (Throwable ignored) {
            batteryIcon = null;
        }
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        try {
            IntentFilter filter = new IntentFilter();
            filter.addAction(Intent.ACTION_TIME_TICK);
            filter.addAction(Intent.ACTION_TIME_CHANGED);
            filter.addAction(Intent.ACTION_BATTERY_CHANGED);
            Intent sticky = getContext().registerReceiver(statusReceiver, filter);
            if (sticky != null) setBatteryIntent(sticky);
        } catch (Throwable ignored) {}
    }

    @Override
    protected void onDetachedFromWindow() {
        try {
            getContext().unregisterReceiver(statusReceiver);
        } catch (Throwable ignored) {}
        super.onDetachedFromWindow();
    }

    private void drawHeaderStatus(Canvas canvas, int pageW, int pageH) {
        if (!showHeader || pageNumber <= 0 || totalPages <= 0) return;
        int right = pageW - 5;
        int iconSize = 32;
        int iconLeft = right - iconSize;
        int iconTop = 0;
        String time = clockFormat.format(now);
        String pages = pageNumber + " / " + totalPages;
        float timeW = textPaint.measureText(time);
        float pagesW = textPaint.measureText(pages);
        float timeRight = iconLeft - 6;
        float timeLeft = timeRight - timeW;
        float dotX = timeLeft - 10f;
        float pagesRight = dotX - 10f;
        float pagesLeft = pagesRight - pagesW;
        // Clear only the text rows so the progress line and chapter marks stay visible.
        canvas.drawRect(pagesLeft - 10, 0, pageW, 26, clearPaint);
        canvas.drawText(pages, pagesLeft, 24f, textPaint);
        canvas.drawCircle(dotX, 16f, 2f, dotPaint);
        canvas.drawText(time, timeLeft, 24f, textPaint);
        if (batteryIcon != null && !batteryIcon.isRecycled()) {
            src.set(0, 0, batteryIcon.getWidth(), batteryIcon.getHeight());
            dst.set(iconLeft, iconTop, iconLeft + iconSize, iconTop + iconSize);
            canvas.drawBitmap(batteryIcon, src, dst, paint);
        }
    }

    @Override
    protected void onDraw(Canvas canvas) {
        canvas.drawColor(Color.WHITE);
        Bitmap b = page;
        if (b == null || b.isRecycled()) return;
        int vw = getWidth();
        int vh = getHeight();
        if (vw <= 0 || vh <= 0) return;
        int bw = b.getWidth();
        int bh = b.getHeight();
        if (bw <= 0 || bh <= 0) return;
        pageW = bw;
        pageH = bh;
        if (Math.abs(vw - bw) <= 2 && Math.abs(vh - bh) <= 2) {
            fitScale = 1f;
            fitLeft = 0f;
            fitTop = 0f;
            canvas.drawBitmap(b, 0, 0, paint);
            drawSelection(canvas);
            drawHeaderStatus(canvas, bw, bh);
            return;
        }
        float scale = Math.min((float) vw / bw, (float) vh / bh);
        float dw = bw * scale;
        float dh = bh * scale;
        float left = (vw - dw) * 0.5f;
        float top = (vh - dh) * 0.5f;
        fitScale = scale;
        fitLeft = left;
        fitTop = top;
        src.set(0, 0, bw, bh);
        dst.set(left, top, left + dw, top + dh);
        canvas.drawBitmap(b, src, dst, paint);
        canvas.save();
        canvas.translate(left, top);
        canvas.scale(scale, scale);
        drawSelection(canvas);
        drawHeaderStatus(canvas, bw, bh);
        canvas.restore();
    }
}
