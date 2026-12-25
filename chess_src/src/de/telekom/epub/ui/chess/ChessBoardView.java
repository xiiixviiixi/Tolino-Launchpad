package de.telekom.epub.ui.chess;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.DashPathEffect;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import java.util.List;

/**
 * E-Ink chessboard: pure white light squares, 45-degree hatched dark squares,
 * monochrome vector pieces, selection and legal move indicators.
 */
public final class ChessBoardView extends View {
    public interface OnSquareTapListener {
        void onSquareTap(int square);
    }

    private static final Path[] PIECE_PATHS = new Path[7];

    private final int[] board = new int[64];
    private final boolean[] targetDot = new boolean[64];
    private final boolean[] targetRing = new boolean[64];
    private OnSquareTapListener listener;
    private int selected = -1;
    private boolean flipped = false;
    private int cellSize = 1;
    private int boardSize = 0;
    private int originX = 0;
    private int originY = 0;
    private Bitmap hatchBitmap;
    private int hatchBitmapSize = 0;

    private final Paint hatchPaint = new Paint();
    private final Paint borderPaint = new Paint();
    private final Paint dotPaint = new Paint();
    private final Paint ringPaint = new Paint();
    private final Paint selectBlackPaint = new Paint();
    private final Paint selectWhitePaint = new Paint();
    private final Paint whiteFillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint whiteStrokePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint pieceHatchPaint = new Paint();
    private final Paint blackPieceFillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);

    public ChessBoardView(Context context) {
        super(context);
        init();
    }

    public ChessBoardView(Context context, AttributeSet attrs) {
        super(context, attrs);
        init();
    }

    private void init() {
        setFocusable(true);
        setClickable(true);
        hatchPaint.setAntiAlias(false);
        hatchPaint.setColor(0xFF000000);
        hatchPaint.setStyle(Paint.Style.STROKE);
        hatchPaint.setStrokeWidth(1f);

        borderPaint.setAntiAlias(false);
        borderPaint.setColor(0xFF000000);
        borderPaint.setStyle(Paint.Style.STROKE);
        borderPaint.setStrokeWidth(2f);

        dotPaint.setAntiAlias(false);
        dotPaint.setColor(0xFF000000);
        dotPaint.setStyle(Paint.Style.FILL);

        ringPaint.setAntiAlias(false);
        ringPaint.setColor(0xFF000000);
        ringPaint.setStyle(Paint.Style.STROKE);
        ringPaint.setStrokeWidth(4f);

        selectBlackPaint.setAntiAlias(false);
        selectBlackPaint.setColor(0xFF000000);
        selectBlackPaint.setStyle(Paint.Style.STROKE);
        selectBlackPaint.setStrokeWidth(5f);

        selectWhitePaint.setAntiAlias(false);
        selectWhitePaint.setColor(0xFFFFFFFF);
        selectWhitePaint.setStyle(Paint.Style.STROKE);
        selectWhitePaint.setStrokeWidth(2f);

        whiteFillPaint.setColor(0xFFFFFFFF);
        whiteFillPaint.setStyle(Paint.Style.FILL);

        whiteStrokePaint.setColor(0xFF000000);
        whiteStrokePaint.setStyle(Paint.Style.STROKE);
        whiteStrokePaint.setStrokeWidth(3.5f);
        whiteStrokePaint.setStrokeJoin(Paint.Join.ROUND);
        whiteStrokePaint.setStrokeCap(Paint.Cap.ROUND);

        pieceHatchPaint.setAntiAlias(false);
        pieceHatchPaint.setColor(0xFF000000);
        pieceHatchPaint.setStyle(Paint.Style.STROKE);
        pieceHatchPaint.setStrokeWidth(1f);

        blackPieceFillPaint.setColor(0xFFBFBFBF);
        blackPieceFillPaint.setStyle(Paint.Style.FILL);
    }

    public void setListener(OnSquareTapListener l) {
        listener = l;
    }

    public void setFlipped(boolean f) {
        flipped = f;
        invalidate();
    }

    /** Updates board state and legal move indicators. */
    public void setState(int[] newBoard, int selectedSquare,
            List<ChessEngine.Move> targets, boolean flippedBoard) {
        if (newBoard != null) {
            System.arraycopy(newBoard, 0, board, 0, 64);
        }
        selected = selectedSquare;
        flipped = flippedBoard;
        for (int i = 0; i < 64; i++) {
            targetDot[i] = false;
            targetRing[i] = false;
        }
        if (targets != null) {
            for (int i = 0; i < targets.size(); i++) {
                ChessEngine.Move m = targets.get(i);
                boolean capture = m.capture || board[m.to] != 0;
                if (capture) targetRing[m.to] = true;
                else targetDot[m.to] = true;
            }
        }
        invalidate();
    }

    @Override
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        int w = MeasureSpec.getSize(widthMeasureSpec);
        int h = MeasureSpec.getSize(heightMeasureSpec);
        int size = Math.min(w, h);
        if (size <= 0) size = 1;
        setMeasuredDimension(size, size);
    }

    @Override
    protected void onSizeChanged(int w, int h, int oldw, int oldh) {
        super.onSizeChanged(w, h, oldw, oldh);
        int size = Math.min(w, h);
        cellSize = size / 8;
        if (cellSize < 1) cellSize = 1;
        boardSize = cellSize * 8;
        originX = (w - boardSize) / 2;
        originY = (h - boardSize) / 2;

        hatchPaint.setStrokeWidth(Math.max(1f, cellSize / 90f));
        ringPaint.setStrokeWidth(Math.max(3f, cellSize * 0.05f));
        float dash = Math.max(5f, cellSize * 0.14f);
        ringPaint.setPathEffect(new DashPathEffect(new float[] {dash, dash * 0.65f}, 0f));
        selectBlackPaint.setStrokeWidth(Math.max(4f, cellSize * 0.055f));
        selectWhitePaint.setStrokeWidth(Math.max(2f, cellSize * 0.025f));
        rebuildHatchBitmap();
    }

    private void rebuildHatchBitmap() {
        if (boardSize <= 0) return;
        if (hatchBitmap != null && hatchBitmapSize == boardSize) return;
        if (hatchBitmap != null) hatchBitmap.recycle();
        try {
            Bitmap bmp = Bitmap.createBitmap(boardSize, boardSize, Bitmap.Config.RGB_565);
            Canvas c = new Canvas(bmp);
            c.drawColor(0xFFFFFFFF);
            for (int drow = 0; drow < 8; drow++) {
                for (int dcol = 0; dcol < 8; dcol++) {
                    int idx = squareAtDisplay(drow, dcol);
                    boolean dark = (((idx / 8) + (idx % 8)) & 1) == 1;
                    if (dark) {
                        drawHatch(c, dcol * cellSize, drow * cellSize, cellSize);
                    }
                }
            }
            hatchBitmap = bmp;
            hatchBitmapSize = boardSize;
        } catch (Throwable t) {
            hatchBitmap = null;
            hatchBitmapSize = 0;
        }
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        canvas.drawColor(0xFFFFFFFF);
        if (boardSize <= 0) return;

        if (hatchBitmap != null && !hatchBitmap.isRecycled()) {
            canvas.drawBitmap(hatchBitmap, originX, originY, null);
        } else {
            for (int drow = 0; drow < 8; drow++) {
                for (int dcol = 0; dcol < 8; dcol++) {
                    int idx = squareAtDisplay(drow, dcol);
                    boolean dark = (((idx / 8) + (idx % 8)) & 1) == 1;
                    if (dark) {
                        int left = originX + dcol * cellSize;
                        int top = originY + drow * cellSize;
                        drawHatch(canvas, left, top, cellSize);
                    }
                }
            }
        }

        for (int sq = 0; sq < 64; sq++) {
            if (!targetDot[sq] && !targetRing[sq]) continue;
            int drow;
            int dcol;
            if (flipped) {
                drow = 7 - sq / 8;
                dcol = 7 - sq % 8;
            } else {
                drow = sq / 8;
                dcol = sq % 8;
            }
            float cx = originX + dcol * cellSize + cellSize * 0.5f;
            float cy = originY + drow * cellSize + cellSize * 0.5f;
            if (targetDot[sq]) {
                canvas.drawCircle(cx, cy, cellSize * 0.16f, dotPaint);
            }
            if (targetRing[sq]) {
                canvas.drawCircle(cx, cy, cellSize * 0.36f, ringPaint);
            }
        }

        for (int sq = 0; sq < 64; sq++) {
            int piece = board[sq];
            if (piece == 0) continue;
            int drow;
            int dcol;
            if (flipped) {
                drow = 7 - sq / 8;
                dcol = 7 - sq % 8;
            } else {
                drow = sq / 8;
                dcol = sq % 8;
            }
            float cx = originX + dcol * cellSize + cellSize * 0.5f;
            float cy = originY + drow * cellSize + cellSize * 0.5f;
            drawPiece(canvas, Math.abs(piece), piece > 0, cx, cy, cellSize * 0.82f);
        }

        if (selected >= 0 && selected < 64) {
            int drow;
            int dcol;
            if (flipped) {
                drow = 7 - selected / 8;
                dcol = 7 - selected % 8;
            } else {
                drow = selected / 8;
                dcol = selected % 8;
            }
            float left = originX + dcol * cellSize;
            float top = originY + drow * cellSize;
            float right = left + cellSize;
            float bottom = top + cellSize;
            canvas.drawRect(left + 3f, top + 3f, right - 3f, bottom - 3f, selectBlackPaint);
            canvas.drawRect(left + 6f, top + 6f, right - 6f, bottom - 6f, selectWhitePaint);
        }

        canvas.drawRect(originX + 1f, originY + 1f,
                originX + boardSize - 1f, originY + boardSize - 1f, borderPaint);
    }

    private int squareAtDisplay(int drow, int dcol) {
        if (flipped) {
            return (7 - drow) * 8 + (7 - dcol);
        }
        return drow * 8 + dcol;
    }

    private void drawHatch(Canvas canvas, int left, int top, int size) {
        canvas.save();
        canvas.clipRect(left, top, left + size, top + size);
        int step = Math.max(5, cellSize / 13);
        for (int d = -size; d < size; d += step) {
            canvas.drawLine(left + d, top, left + d + size, top + size, hatchPaint);
        }
        canvas.restore();
    }

    private void drawPiece(Canvas canvas, int type, boolean white, float cx, float cy, float size) {
        Path path = getPiecePath(type);
        float scale = size / 100f;
        canvas.save();
        canvas.translate(cx - 50f * scale, cy - 50f * scale);
        canvas.scale(scale, scale);
        if (white) {
            canvas.drawPath(path, whiteFillPaint);
        } else {
            canvas.drawPath(path, blackPieceFillPaint);
            canvas.save();
            canvas.clipPath(path);
            float px = Math.max(1f, scale);
            pieceHatchPaint.setStrokeWidth(1f / px);
            float step = Math.max(5f, cellSize / 13f) / px;
            for (float d = -150f; d < 150f; d += step) {
                canvas.drawLine(d, 110f, d + 120f, -10f, pieceHatchPaint);
            }
            canvas.restore();
        }
        canvas.drawPath(path, whiteStrokePaint);
        canvas.restore();
    }

    private static Path getPiecePath(int type) {
        if (type >= 0 && type < PIECE_PATHS.length && PIECE_PATHS[type] != null) {
            return PIECE_PATHS[type];
        }
        Path p = new Path();
        if (type == ChessEngine.PAWN) {
            p.addCircle(50f, 32f, 12f, Path.Direction.CW);
            p.addRoundRect(new RectF(39f, 42f, 61f, 51f), 4f, 4f, Path.Direction.CW);
            p.moveTo(37f, 51f);
            p.lineTo(63f, 51f);
            p.lineTo(72f, 83f);
            p.lineTo(28f, 83f);
            p.close();
            addBase(p);
        } else if (type == ChessEngine.KNIGHT) {
            p.moveTo(26f, 88f);
            p.lineTo(33f, 58f);
            p.lineTo(22f, 53f);
            p.lineTo(14f, 46f);
            p.lineTo(17f, 37f);
            p.lineTo(28f, 27f);
            p.lineTo(40f, 20f);
            p.lineTo(46f, 9f);
            p.lineTo(55f, 21f);
            p.cubicTo(68f, 26f, 76f, 40f, 73f, 58f);
            p.lineTo(68f, 88f);
            p.close();
            addBase(p);
        } else if (type == ChessEngine.ROOK) {
            p.moveTo(26f, 38f);
            p.lineTo(26f, 14f);
            p.lineTo(36f, 14f);
            p.lineTo(36f, 24f);
            p.lineTo(44f, 24f);
            p.lineTo(44f, 14f);
            p.lineTo(56f, 14f);
            p.lineTo(56f, 24f);
            p.lineTo(64f, 24f);
            p.lineTo(64f, 14f);
            p.lineTo(74f, 14f);
            p.lineTo(74f, 38f);
            p.close();
            p.addRoundRect(new RectF(31f, 44f, 69f, 51f), 3f, 3f, Path.Direction.CW);
            p.moveTo(35f, 51f);
            p.lineTo(65f, 51f);
            p.lineTo(72f, 83f);
            p.lineTo(28f, 83f);
            p.close();
            addBase(p);
        } else if (type == ChessEngine.BISHOP) {
            p.moveTo(50f, 11f);
            p.quadTo(67f, 28f, 65f, 48f);
            p.lineTo(64f, 58f);
            p.lineTo(36f, 58f);
            p.lineTo(35f, 48f);
            p.quadTo(33f, 28f, 50f, 11f);
            p.close();
            p.addCircle(50f, 11f, 4f, Path.Direction.CW);
            p.addRoundRect(new RectF(32f, 58f, 68f, 66f), 4f, 4f, Path.Direction.CW);
            p.moveTo(35f, 66f);
            p.lineTo(65f, 66f);
            p.lineTo(73f, 83f);
            p.lineTo(27f, 83f);
            p.close();
            addBase(p);
        } else if (type == ChessEngine.QUEEN) {
            p.moveTo(27f, 46f);
            p.lineTo(19f, 20f);
            p.lineTo(32f, 34f);
            p.lineTo(38f, 14f);
            p.lineTo(46f, 32f);
            p.lineTo(50f, 10f);
            p.lineTo(54f, 32f);
            p.lineTo(62f, 14f);
            p.lineTo(68f, 34f);
            p.lineTo(81f, 20f);
            p.lineTo(73f, 46f);
            p.close();
            p.addCircle(19f, 18f, 4f, Path.Direction.CW);
            p.addCircle(38f, 12f, 4f, Path.Direction.CW);
            p.addCircle(50f, 9f, 4f, Path.Direction.CW);
            p.addCircle(62f, 12f, 4f, Path.Direction.CW);
            p.addCircle(81f, 18f, 4f, Path.Direction.CW);
            p.addRoundRect(new RectF(28f, 46f, 72f, 54f), 4f, 4f, Path.Direction.CW);
            p.moveTo(32f, 54f);
            p.lineTo(68f, 54f);
            p.lineTo(75f, 83f);
            p.lineTo(25f, 83f);
            p.close();
            addBase(p);
        } else if (type == ChessEngine.KING) {
            p.addRoundRect(new RectF(45f, 7f, 55f, 31f), 2f, 2f, Path.Direction.CW);
            p.addRoundRect(new RectF(37f, 14f, 63f, 22f), 2f, 2f, Path.Direction.CW);
            p.moveTo(28f, 52f);
            p.lineTo(24f, 34f);
            p.lineTo(36f, 40f);
            p.lineTo(44f, 28f);
            p.lineTo(50f, 38f);
            p.lineTo(56f, 28f);
            p.lineTo(64f, 40f);
            p.lineTo(76f, 34f);
            p.lineTo(72f, 52f);
            p.close();
            p.moveTo(30f, 52f);
            p.lineTo(70f, 52f);
            p.lineTo(76f, 83f);
            p.lineTo(24f, 83f);
            p.close();
            addBase(p);
        } else {
            p.addRoundRect(new RectF(24f, 24f, 76f, 84f), 8f, 8f, Path.Direction.CW);
        }
        if (type >= 0 && type < PIECE_PATHS.length) {
            PIECE_PATHS[type] = p;
        }
        return p;
    }

    private static void addBase(Path p) {
        p.addRoundRect(new RectF(20f, 83f, 80f, 94f), 5f, 5f, Path.Direction.CW);
    }

    @Override
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        if (hatchBitmap != null) {
            hatchBitmap.recycle();
            hatchBitmap = null;
            hatchBitmapSize = 0;
        }
    }

    @Override
    public boolean onTouchEvent(MotionEvent ev) {
        int action = ev.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) return true;
        if (action == MotionEvent.ACTION_UP) {
            float x = ev.getX();
            float y = ev.getY();
            if (x < originX || y < originY
                    || x >= originX + boardSize || y >= originY + boardSize) {
                return true;
            }
            int dcol = (int) ((x - originX) / cellSize);
            int drow = (int) ((y - originY) / cellSize);
            if (dcol < 0 || dcol > 7 || drow < 0 || drow > 7) return true;
            int sq = squareAtDisplay(drow, dcol);
            if (listener != null) listener.onSquareTap(sq);
            return true;
        }
        return super.onTouchEvent(ev);
    }
}
