package de.telekom.epub.ui.game2048;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.DashPathEffect;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.util.AttributeSet;
import android.view.View;

/**
 * Custom E-Ink 2048 board. White rounded frame with a hard offset shadow and
 * separate rounded tiles: dashed empty cells, white shadowed tiles for 2/4/8,
 * white double-border tiles for 16/32/64, solid black tiles for 128+, and an
 * inner white ring for 1024+.
 */
public final class Game2048BoardView extends View {
    private static final int INK = 0xFF000000;
    private static final int PAPER = 0xFFFFFFFF;
    private static final int EMPTY_LINE = 0xFFB0B0B0;

    private final Paint fillPaint = new Paint();
    private final Paint strokePaint = new Paint();
    private final Paint textPaint = new Paint();
    private final Paint dashPaint = new Paint();
    private final RectF tileRect = new RectF();
    private final RectF shadowRect = new RectF();
    private final RectF ringRect = new RectF();
    private final RectF workRect = new RectF();
    private final RectF outerShadowRect = new RectF();
    private final RectF outerRect = new RectF();
    private final RectF outerStrokeRect = new RectF();
    private final Paint.FontMetrics textMetrics = new Paint.FontMetrics();
    private static final String[] POWER_TEXT = new String[32];
    static {
        for (int i = 0; i < POWER_TEXT.length; i++) POWER_TEXT[i] = String.valueOf(1 << i);
    }

    private final int[] board = new int[Game2048Engine.CELLS];
    private float tileRadius;
    private float dashCell = -1f;
    private DashPathEffect dashEffect;

    public Game2048BoardView(Context context) {
        super(context);
        init();
    }

    public Game2048BoardView(Context context, AttributeSet attrs) {
        super(context, attrs);
        init();
    }

    public Game2048BoardView(Context context, AttributeSet attrs, int defStyle) {
        super(context, attrs, defStyle);
        init();
    }

    private void init() {
        // Software layer keeps dashed strokes and rounded clips exact on API 19.
        setLayerType(View.LAYER_TYPE_SOFTWARE, null);

        fillPaint.setStyle(Paint.Style.FILL);
        fillPaint.setAntiAlias(true);

        strokePaint.setStyle(Paint.Style.STROKE);
        strokePaint.setAntiAlias(true);

        textPaint.setAntiAlias(false);
        textPaint.setTextAlign(Paint.Align.CENTER);
        textPaint.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));

        dashPaint.setStyle(Paint.Style.STROKE);
        dashPaint.setColor(EMPTY_LINE);
        dashPaint.setAntiAlias(true);
    }

    public void setBoard(int[] values) {
        if (values == null) {
            for (int i = 0; i < board.length; i++) board[i] = 0;
        } else {
            int n = Math.min(board.length, values.length);
            for (int i = 0; i < n; i++) board[i] = values[i];
        }
        invalidate();
    }

    @Override
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        int w = MeasureSpec.getSize(widthMeasureSpec);
        int h = MeasureSpec.getSize(heightMeasureSpec);
        int modeW = MeasureSpec.getMode(widthMeasureSpec);
        int modeH = MeasureSpec.getMode(heightMeasureSpec);
        int size;
        if (modeW == MeasureSpec.UNSPECIFIED && modeH == MeasureSpec.UNSPECIFIED) {
            size = Game2048Ui.dp(getContext(), 480f);
        } else if (modeW == MeasureSpec.UNSPECIFIED) {
            size = h;
        } else if (modeH == MeasureSpec.UNSPECIFIED) {
            size = w;
        } else {
            size = Math.min(w, h);
        }
        setMeasuredDimension(size, size);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        int width = getWidth();
        int height = getHeight();
        if (width <= 0 || height <= 0) return;
        float size = Math.min(width, height);
        canvas.drawColor(PAPER);

        // Outer rounded frame: white fill, thin top/left border, bold offset
        // shadow on the bottom/right. Stroke and shadow weights match the
        // score/best boxes (2px border, 3px shadow).
        float outerBorder = 2f;
        float outerShadow = 3f;
        float boardSize = size - outerShadow;
        float outerRadius = boardSize * 0.035f;
        fillPaint.setColor(INK);
        outerShadowRect.set(outerShadow, outerShadow,
                boardSize + outerShadow, boardSize + outerShadow);
        canvas.drawRoundRect(outerShadowRect, outerRadius, outerRadius, fillPaint);
        fillPaint.setColor(PAPER);
        outerRect.set(0f, 0f, boardSize, boardSize);
        canvas.drawRoundRect(outerRect, outerRadius, outerRadius, fillPaint);
        strokePaint.setColor(INK);
        strokePaint.setStrokeWidth(outerBorder);
        strokePaint.setPathEffect(null);
        float halfOuter = outerBorder / 2f;
        outerStrokeRect.set(halfOuter, halfOuter,
                boardSize - halfOuter, boardSize - halfOuter);
        canvas.drawRoundRect(outerStrokeRect, outerRadius, outerRadius, strokePaint);

        // 4x4 grid of separate rounded tiles with even gaps.
        float padding = boardSize * 0.022f;
        float gap = boardSize * 0.024f;
        float inner = boardSize - 2f * outerBorder - 2f * padding;
        float cell = (inner - 3f * gap) / 4f;
        tileRadius = cell * 0.105f;
        float start = outerBorder + padding;
        float pitch = cell + gap;

        for (int r = 0; r < Game2048Engine.SIZE; r++) {
            for (int c = 0; c < Game2048Engine.SIZE; c++) {
                float left = start + c * pitch;
                float top = start + r * pitch;
                tileRect.set(left, top, left + cell, top + cell);
                drawTile(canvas, board[r * Game2048Engine.SIZE + c], tileRect, cell);
            }
        }
    }

    private void drawTile(Canvas canvas, int value, RectF rect, float cell) {
        float border = Math.max(2.5f, cell * 0.024f);
        float shadow = Math.max(2.5f, cell * 0.024f);

        if (value <= 0) {
            fillPaint.setColor(PAPER);
            canvas.drawRoundRect(rect, tileRadius, tileRadius, fillPaint);
            dashPaint.setStrokeWidth(Math.max(1.4f, cell * 0.012f));
            if (dashEffect == null || dashCell != cell) {
                float dash = Math.max(5f, cell * 0.045f);
                dashEffect = new DashPathEffect(new float[]{dash, dash * 0.85f}, 0f);
                dashCell = cell;
                dashPaint.setPathEffect(dashEffect);
            }
            float inset = dashPaint.getStrokeWidth() / 2f;
            workRect.set(rect.left + inset, rect.top + inset,
                    rect.right - inset, rect.bottom - inset);
            canvas.drawRoundRect(workRect,
                    Math.max(1f, tileRadius - inset), Math.max(1f, tileRadius - inset), dashPaint);
            return;
        }

        if (value <= 8) {
            // 2, 4, 8: white rounded tile, black border, hard offset shadow.
            drawShadow(canvas, rect, shadow);
            drawWhiteTile(canvas, rect, border);
            drawValue(canvas, rect, cell, value, INK, 0f);
            return;
        }

        if (value <= 64) {
            // 16, 32, 64: pure white tile with a black double border and shadow.
            drawShadow(canvas, rect, shadow);
            drawWhiteTile(canvas, rect, border);
            float innerInset = border * 2.15f;
            float innerWidth = Math.max(1.5f, border * 0.7f);
            float half = innerWidth / 2f;
            float inset = innerInset + half;
            float innerRadius = Math.max(1f, tileRadius - innerInset);
            strokePaint.setColor(INK);
            strokePaint.setStrokeWidth(innerWidth);
            strokePaint.setPathEffect(null);
            workRect.set(rect.left + inset, rect.top + inset,
                    rect.right - inset, rect.bottom - inset);
            canvas.drawRoundRect(workRect, innerRadius, innerRadius, strokePaint);
            drawValue(canvas, rect, cell, value, INK, innerInset);
            return;
        }

        // 128, 256, 512: solid black rounded tile with bold white text.
        fillPaint.setColor(INK);
        canvas.drawRoundRect(rect, tileRadius, tileRadius, fillPaint);

        float textInset = 0f;
        if (value >= 1024) {
            // 1024, 2048+: solid black tile with a thick inner white ring.
            float ringInset = cell * 0.10f;
            float ringWidth = Math.max(3f, cell * 0.04f);
            ringRect.set(rect.left + ringInset, rect.top + ringInset,
                    rect.right - ringInset, rect.bottom - ringInset);
            strokePaint.setColor(PAPER);
            strokePaint.setStrokeWidth(ringWidth);
            strokePaint.setPathEffect(null);
            canvas.drawRoundRect(ringRect, Math.max(1f, tileRadius - ringInset),
                    Math.max(1f, tileRadius - ringInset), strokePaint);
            textInset = ringInset + ringWidth;
        }

        drawValue(canvas, rect, cell, value, PAPER, textInset);
    }

    private void drawShadow(Canvas canvas, RectF rect, float shadow) {
        shadowRect.set(rect.left + shadow, rect.top + shadow,
                rect.right + shadow, rect.bottom + shadow);
        fillPaint.setColor(INK);
        canvas.drawRoundRect(shadowRect, tileRadius, tileRadius, fillPaint);
    }

    private void drawWhiteTile(Canvas canvas, RectF rect, float border) {
        fillPaint.setColor(PAPER);
        canvas.drawRoundRect(rect, tileRadius, tileRadius, fillPaint);
        strokePaint.setColor(INK);
        strokePaint.setStrokeWidth(border);
        strokePaint.setPathEffect(null);
        drawStrokedRounded(canvas, rect, border);
    }

    private void drawStrokedRounded(Canvas canvas, RectF rect, float border) {
        float half = border / 2f;
        float radius = Math.max(1f, tileRadius - half);
        workRect.set(rect.left + half, rect.top + half,
                rect.right - half, rect.bottom - half);
        canvas.drawRoundRect(workRect, radius, radius, strokePaint);
    }

    private void drawValue(Canvas canvas, RectF rect, float cell, int value,
            int color, float extraInset) {
        String text = tileText(value);
        textPaint.setColor(color);

        float maxWidth = Math.max(8f, cell * 0.74f - extraInset * 2f);
        float size = cell * 0.42f;
        textPaint.setTextSize(size);
        float measured = textPaint.measureText(text);
        if (measured > maxWidth && measured > 0f) {
            size = size * maxWidth / measured;
            if (size < 8f) size = 8f;
            textPaint.setTextSize(size);
        }
        textPaint.getFontMetrics(textMetrics);
        float centerX = rect.centerX();
        float centerY = rect.centerY();
        float baseline = centerY - (textMetrics.ascent + textMetrics.descent) / 2f;
        canvas.drawText(text, centerX, baseline, textPaint);
    }

    private static String tileText(int value) {
        if (value > 0 && (value & (value - 1)) == 0) {
            int exp = Integer.numberOfTrailingZeros(value);
            if (exp < POWER_TEXT.length) return POWER_TEXT[exp];
        }
        return String.valueOf(value);
    }
}
