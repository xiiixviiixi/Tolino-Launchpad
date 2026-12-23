.class public final Lde/telekom/epub/ui/chess/ChessBoardView;
.super Landroid/view/View;
.source "ChessBoardView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/chess/ChessBoardView$OnSquareTapListener;
    }
.end annotation


# static fields
.field private static final PIECE_PATHS:[Landroid/graphics/Path;


# instance fields
.field private final blackPieceFillPaint:Landroid/graphics/Paint;

.field private final board:[I

.field private boardSize:I

.field private final borderPaint:Landroid/graphics/Paint;

.field private cellSize:I

.field private final dotPaint:Landroid/graphics/Paint;

.field private flipped:Z

.field private final hatchPaint:Landroid/graphics/Paint;

.field private listener:Lde/telekom/epub/ui/chess/ChessBoardView$OnSquareTapListener;

.field private originX:I

.field private originY:I

.field private final pieceHatchPaint:Landroid/graphics/Paint;

.field private final ringPaint:Landroid/graphics/Paint;

.field private final selectBlackPaint:Landroid/graphics/Paint;

.field private final selectWhitePaint:Landroid/graphics/Paint;

.field private selected:I

.field private final targetDot:[Z

.field private final targetRing:[Z

.field private final whiteFillPaint:Landroid/graphics/Paint;

.field private final whiteStrokePaint:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 23
    const/4 v0, 0x7

    new-array v0, v0, [Landroid/graphics/Path;

    sput-object v0, Lde/telekom/epub/ui/chess/ChessBoardView;->PIECE_PATHS:[Landroid/graphics/Path;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 48
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 25
    const/16 p1, 0x40

    new-array v0, p1, [I

    iput-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->board:[I

    .line 26
    new-array v0, p1, [Z

    iput-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->targetDot:[Z

    .line 27
    new-array p1, p1, [Z

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->targetRing:[Z

    .line 29
    const/4 p1, -0x1

    iput p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selected:I

    .line 30
    const/4 p1, 0x0

    iput-boolean p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->flipped:Z

    .line 31
    const/4 v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    .line 32
    iput p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->boardSize:I

    .line 33
    iput p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->originX:I

    .line 34
    iput p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->originY:I

    .line 36
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchPaint:Landroid/graphics/Paint;

    .line 37
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->borderPaint:Landroid/graphics/Paint;

    .line 38
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->dotPaint:Landroid/graphics/Paint;

    .line 39
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->ringPaint:Landroid/graphics/Paint;

    .line 40
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectBlackPaint:Landroid/graphics/Paint;

    .line 41
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectWhitePaint:Landroid/graphics/Paint;

    .line 42
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteFillPaint:Landroid/graphics/Paint;

    .line 43
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteStrokePaint:Landroid/graphics/Paint;

    .line 44
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->pieceHatchPaint:Landroid/graphics/Paint;

    .line 45
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->blackPieceFillPaint:Landroid/graphics/Paint;

    .line 49
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessBoardView;->init()V

    .line 50
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 53
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 25
    const/16 p1, 0x40

    new-array p2, p1, [I

    iput-object p2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->board:[I

    .line 26
    new-array p2, p1, [Z

    iput-object p2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->targetDot:[Z

    .line 27
    new-array p1, p1, [Z

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->targetRing:[Z

    .line 29
    const/4 p1, -0x1

    iput p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selected:I

    .line 30
    const/4 p1, 0x0

    iput-boolean p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->flipped:Z

    .line 31
    const/4 p2, 0x1

    iput p2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    .line 32
    iput p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->boardSize:I

    .line 33
    iput p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->originX:I

    .line 34
    iput p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->originY:I

    .line 36
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchPaint:Landroid/graphics/Paint;

    .line 37
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->borderPaint:Landroid/graphics/Paint;

    .line 38
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->dotPaint:Landroid/graphics/Paint;

    .line 39
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->ringPaint:Landroid/graphics/Paint;

    .line 40
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectBlackPaint:Landroid/graphics/Paint;

    .line 41
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectWhitePaint:Landroid/graphics/Paint;

    .line 42
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteFillPaint:Landroid/graphics/Paint;

    .line 43
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteStrokePaint:Landroid/graphics/Paint;

    .line 44
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->pieceHatchPaint:Landroid/graphics/Paint;

    .line 45
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->blackPieceFillPaint:Landroid/graphics/Paint;

    .line 54
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessBoardView;->init()V

    .line 55
    return-void
.end method

.method private static addBase(Landroid/graphics/Path;)V
    .registers 6

    .line 404
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x42a00000    # 80.0f

    const/high16 v2, 0x42bc0000    # 94.0f

    const/high16 v3, 0x41a00000    # 20.0f

    const/high16 v4, 0x42a60000    # 83.0f

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v1, 0x40a00000    # 5.0f

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {p0, v0, v1, v1, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 405
    return-void
.end method

.method private drawHatch(Landroid/graphics/Canvas;III)V
    .registers 15

    .line 252
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 253
    add-int v0, p2, p4

    add-int v1, p3, p4

    invoke-virtual {p1, p2, p3, v0, v1}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 254
    iget v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    div-int/lit8 v0, v0, 0xd

    const/4 v2, 0x5

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 255
    neg-int v2, p4

    :goto_14
    if-ge v2, p4, :cond_25

    .line 256
    add-int v3, p2, v2

    int-to-float v5, v3

    int-to-float v6, p3

    add-int/2addr v3, p4

    int-to-float v7, v3

    int-to-float v8, v1

    iget-object v9, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchPaint:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 255
    add-int/2addr v2, v0

    goto :goto_14

    .line 258
    :cond_25
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 259
    return-void
.end method

.method private drawPiece(Landroid/graphics/Canvas;IZFFF)V
    .registers 13

    .line 262
    invoke-static {p2}, Lde/telekom/epub/ui/chess/ChessBoardView;->getPiecePath(I)Landroid/graphics/Path;

    move-result-object p2

    .line 263
    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p6, v0

    .line 264
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 265
    const/high16 v0, 0x42480000    # 50.0f

    mul-float v0, v0, p6

    sub-float/2addr p4, v0

    sub-float/2addr p5, v0

    invoke-virtual {p1, p4, p5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 266
    invoke-virtual {p1, p6, p6}, Landroid/graphics/Canvas;->scale(FF)V

    .line 267
    if-eqz p3, :cond_1e

    .line 268
    iget-object p3, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteFillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_5e

    .line 270
    :cond_1e
    iget-object p3, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->blackPieceFillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 271
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 272
    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 273
    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {p3, p6}, Ljava/lang/Math;->max(FF)F

    move-result p4

    .line 274
    iget-object p5, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->pieceHatchPaint:Landroid/graphics/Paint;

    div-float/2addr p3, p4

    invoke-virtual {p5, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 275
    iget p3, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    int-to-float p3, p3

    const/high16 p5, 0x41500000    # 13.0f

    div-float/2addr p3, p5

    const/high16 p5, 0x40a00000    # 5.0f

    invoke-static {p5, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    div-float/2addr p3, p4

    .line 276
    const/high16 p4, -0x3cea0000    # -150.0f

    :goto_44
    const/high16 p5, 0x43160000    # 150.0f

    cmpg-float p5, p4, p5

    if-gez p5, :cond_5b

    .line 277
    const/high16 v2, 0x42dc0000    # 110.0f

    const/high16 p5, 0x42f00000    # 120.0f

    add-float v3, p4, p5

    const/high16 v4, -0x3ee00000    # -10.0f

    iget-object v5, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->pieceHatchPaint:Landroid/graphics/Paint;

    move-object v0, p1

    move v1, p4

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 276
    add-float/2addr p4, p3

    goto :goto_44

    .line 279
    :cond_5b
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 281
    :goto_5e
    iget-object p3, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 282
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 283
    return-void
.end method

.method private static getPiecePath(I)Landroid/graphics/Path;
    .registers 17

    .line 286
    move/from16 v0, p0

    if-ltz v0, :cond_e

    sget-object v1, Lde/telekom/epub/ui/chess/ChessBoardView;->PIECE_PATHS:[Landroid/graphics/Path;

    array-length v2, v1

    if-ge v0, v2, :cond_e

    aget-object v1, v1, v0

    if-eqz v1, :cond_e

    .line 287
    return-object v1

    .line 289
    :cond_e
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 290
    const/4 v2, 0x1

    const/high16 v3, 0x42140000    # 37.0f

    const/high16 v4, 0x41400000    # 12.0f

    const/high16 v5, 0x42900000    # 72.0f

    const/high16 v6, 0x424c0000    # 51.0f

    const/high16 v7, 0x42000000    # 32.0f

    const/high16 v8, 0x42480000    # 50.0f

    const/high16 v9, 0x41e00000    # 28.0f

    const/high16 v10, 0x42a60000    # 83.0f

    const/high16 v11, 0x40800000    # 4.0f

    if-ne v0, v2, :cond_53

    .line 291
    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v8, v7, v4, v2}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 292
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v4, 0x42280000    # 42.0f

    const/high16 v7, 0x42740000    # 61.0f

    const/high16 v8, 0x421c0000    # 39.0f

    invoke-direct {v2, v8, v4, v7, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v11, v11, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 293
    invoke-virtual {v1, v3, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 294
    const/high16 v2, 0x427c0000    # 63.0f

    invoke-virtual {v1, v2, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 295
    invoke-virtual {v1, v5, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 296
    invoke-virtual {v1, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 297
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 298
    invoke-static {v1}, Lde/telekom/epub/ui/chess/ChessBoardView;->addBase(Landroid/graphics/Path;)V

    goto/16 :goto_27d

    .line 299
    :cond_53
    const/4 v2, 0x2

    const/high16 v12, 0x42880000    # 68.0f

    const/high16 v13, 0x42680000    # 58.0f

    const/high16 v14, 0x42380000    # 46.0f

    const/high16 v15, 0x41600000    # 14.0f

    if-ne v0, v2, :cond_ae

    .line 300
    const/high16 v2, 0x41d00000    # 26.0f

    const/high16 v4, 0x42b00000    # 88.0f

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 301
    const/high16 v2, 0x42040000    # 33.0f

    invoke-virtual {v1, v2, v13}, Landroid/graphics/Path;->lineTo(FF)V

    .line 302
    const/high16 v2, 0x41b00000    # 22.0f

    const/high16 v4, 0x42540000    # 53.0f

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 303
    invoke-virtual {v1, v15, v14}, Landroid/graphics/Path;->lineTo(FF)V

    .line 304
    const/high16 v2, 0x41880000    # 17.0f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 305
    const/high16 v2, 0x41d80000    # 27.0f

    invoke-virtual {v1, v9, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 306
    const/high16 v2, 0x42200000    # 40.0f

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 307
    const/high16 v2, 0x41100000    # 9.0f

    invoke-virtual {v1, v14, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 308
    const/high16 v2, 0x425c0000    # 55.0f

    const/high16 v3, 0x41a80000    # 21.0f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 309
    const/high16 v3, 0x42880000    # 68.0f

    const/high16 v4, 0x41d00000    # 26.0f

    const/high16 v5, 0x42980000    # 76.0f

    const/high16 v6, 0x42200000    # 40.0f

    const/high16 v7, 0x42920000    # 73.0f

    const/high16 v8, 0x42680000    # 58.0f

    move-object v2, v1

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 310
    const/high16 v2, 0x42b00000    # 88.0f

    invoke-virtual {v1, v12, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 311
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 312
    invoke-static {v1}, Lde/telekom/epub/ui/chess/ChessBoardView;->addBase(Landroid/graphics/Path;)V

    goto/16 :goto_27d

    .line 313
    :cond_ae
    const/4 v2, 0x4

    const/high16 v3, 0x42800000    # 64.0f

    const/high16 v4, 0x42300000    # 44.0f

    const/high16 v14, 0x42100000    # 36.0f

    const/high16 v7, 0x42180000    # 38.0f

    const/high16 v12, 0x41c00000    # 24.0f

    if-ne v0, v2, :cond_112

    .line 314
    const/high16 v2, 0x41d00000    # 26.0f

    invoke-virtual {v1, v2, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 315
    invoke-virtual {v1, v2, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 316
    invoke-virtual {v1, v14, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 317
    invoke-virtual {v1, v14, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 318
    invoke-virtual {v1, v4, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 319
    invoke-virtual {v1, v4, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 320
    const/high16 v2, 0x42600000    # 56.0f

    invoke-virtual {v1, v2, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 321
    invoke-virtual {v1, v2, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 322
    invoke-virtual {v1, v3, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 323
    invoke-virtual {v1, v3, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 324
    const/high16 v2, 0x42940000    # 74.0f

    invoke-virtual {v1, v2, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 325
    invoke-virtual {v1, v2, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 326
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 327
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v3, 0x41f80000    # 31.0f

    const/high16 v7, 0x428a0000    # 69.0f

    invoke-direct {v2, v3, v4, v7, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v3, 0x40400000    # 3.0f

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/high16 v7, 0x40400000    # 3.0f

    invoke-virtual {v1, v2, v7, v3, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 328
    const/high16 v2, 0x420c0000    # 35.0f

    invoke-virtual {v1, v2, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 329
    const/high16 v2, 0x42820000    # 65.0f

    invoke-virtual {v1, v2, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 330
    invoke-virtual {v1, v5, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 331
    invoke-virtual {v1, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 332
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 333
    invoke-static {v1}, Lde/telekom/epub/ui/chess/ChessBoardView;->addBase(Landroid/graphics/Path;)V

    goto/16 :goto_27d

    .line 334
    :cond_112
    const/4 v2, 0x3

    if-ne v0, v2, :cond_16f

    .line 335
    const/high16 v2, 0x41300000    # 11.0f

    invoke-virtual {v1, v8, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 336
    const/high16 v2, 0x42820000    # 65.0f

    const/high16 v4, 0x42400000    # 48.0f

    const/high16 v5, 0x42860000    # 67.0f

    invoke-virtual {v1, v5, v9, v2, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 337
    invoke-virtual {v1, v3, v13}, Landroid/graphics/Path;->lineTo(FF)V

    .line 338
    invoke-virtual {v1, v14, v13}, Landroid/graphics/Path;->lineTo(FF)V

    .line 339
    const/high16 v2, 0x420c0000    # 35.0f

    const/high16 v3, 0x42400000    # 48.0f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 340
    const/high16 v2, 0x42040000    # 33.0f

    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {v1, v2, v9, v8, v3}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 341
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 342
    const/high16 v2, 0x41300000    # 11.0f

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v8, v2, v11, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 343
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v3, 0x42840000    # 66.0f

    const/high16 v4, 0x42880000    # 68.0f

    const/high16 v5, 0x42000000    # 32.0f

    invoke-direct {v2, v5, v13, v4, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v11, v11, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 344
    const/high16 v2, 0x420c0000    # 35.0f

    const/high16 v3, 0x42840000    # 66.0f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 345
    const/high16 v2, 0x42820000    # 65.0f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 346
    const/high16 v2, 0x42920000    # 73.0f

    invoke-virtual {v1, v2, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 347
    const/high16 v2, 0x41d80000    # 27.0f

    invoke-virtual {v1, v2, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 348
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 349
    invoke-static {v1}, Lde/telekom/epub/ui/chess/ChessBoardView;->addBase(Landroid/graphics/Path;)V

    goto/16 :goto_27d

    .line 350
    :cond_16f
    const/4 v2, 0x5

    const/high16 v6, 0x42080000    # 34.0f

    if-ne v0, v2, :cond_1ff

    .line 351
    const/high16 v2, 0x41d80000    # 27.0f

    const/high16 v3, 0x42380000    # 46.0f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 352
    const/high16 v2, 0x41980000    # 19.0f

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 353
    const/high16 v2, 0x42000000    # 32.0f

    invoke-virtual {v1, v2, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 354
    invoke-virtual {v1, v7, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 355
    invoke-virtual {v1, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 356
    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v1, v8, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 357
    const/high16 v3, 0x42580000    # 54.0f

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 358
    const/high16 v2, 0x42780000    # 62.0f

    invoke-virtual {v1, v2, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 359
    const/high16 v2, 0x42880000    # 68.0f

    invoke-virtual {v1, v2, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 360
    const/high16 v2, 0x42a20000    # 81.0f

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 361
    const/high16 v2, 0x42920000    # 73.0f

    const/high16 v4, 0x42380000    # 46.0f

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 362
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 363
    const/high16 v2, 0x41900000    # 18.0f

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/high16 v6, 0x41980000    # 19.0f

    invoke-virtual {v1, v6, v2, v11, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 364
    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v1, v7, v4, v11, v2}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 365
    const/high16 v2, 0x41100000    # 9.0f

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v8, v2, v11, v6}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 366
    const/high16 v2, 0x42780000    # 62.0f

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v4, v11, v6}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 367
    const/high16 v2, 0x41900000    # 18.0f

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/high16 v6, 0x42a20000    # 81.0f

    invoke-virtual {v1, v6, v2, v11, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 368
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v4, 0x42380000    # 46.0f

    invoke-direct {v2, v9, v4, v5, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v11, v11, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 369
    const/high16 v2, 0x42000000    # 32.0f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 370
    const/high16 v2, 0x42880000    # 68.0f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 371
    const/high16 v2, 0x42960000    # 75.0f

    invoke-virtual {v1, v2, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 372
    const/high16 v2, 0x41c80000    # 25.0f

    invoke-virtual {v1, v2, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 373
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 374
    invoke-static {v1}, Lde/telekom/epub/ui/chess/ChessBoardView;->addBase(Landroid/graphics/Path;)V

    goto/16 :goto_27d

    .line 375
    :cond_1ff
    const/4 v2, 0x6

    if-ne v0, v2, :cond_26b

    .line 376
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v11, 0x425c0000    # 55.0f

    const/high16 v13, 0x41f80000    # 31.0f

    const/high16 v10, 0x42340000    # 45.0f

    const/high16 v5, 0x40e00000    # 7.0f

    invoke-direct {v2, v10, v5, v11, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/high16 v10, 0x40000000    # 2.0f

    invoke-virtual {v1, v2, v10, v10, v5}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 377
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v5, 0x427c0000    # 63.0f

    const/high16 v11, 0x41b00000    # 22.0f

    const/high16 v13, 0x42140000    # 37.0f

    invoke-direct {v2, v13, v15, v5, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v10, v10, v5}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 378
    const/high16 v2, 0x42500000    # 52.0f

    invoke-virtual {v1, v9, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 379
    invoke-virtual {v1, v12, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 380
    const/high16 v5, 0x42200000    # 40.0f

    invoke-virtual {v1, v14, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 381
    invoke-virtual {v1, v4, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 382
    invoke-virtual {v1, v8, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 383
    const/high16 v4, 0x42600000    # 56.0f

    invoke-virtual {v1, v4, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 384
    const/high16 v4, 0x42200000    # 40.0f

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 385
    const/high16 v3, 0x42980000    # 76.0f

    invoke-virtual {v1, v3, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 386
    const/high16 v3, 0x42900000    # 72.0f

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 387
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 388
    const/high16 v3, 0x41f00000    # 30.0f

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 389
    const/high16 v3, 0x428c0000    # 70.0f

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 390
    const/high16 v2, 0x42980000    # 76.0f

    const/high16 v3, 0x42a60000    # 83.0f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 391
    invoke-virtual {v1, v12, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 392
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 393
    invoke-static {v1}, Lde/telekom/epub/ui/chess/ChessBoardView;->addBase(Landroid/graphics/Path;)V

    goto :goto_27d

    .line 395
    :cond_26b
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v3, 0x42980000    # 76.0f

    const/high16 v4, 0x42a80000    # 84.0f

    invoke-direct {v2, v12, v12, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v3, 0x41000000    # 8.0f

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 397
    :goto_27d
    if-ltz v0, :cond_286

    sget-object v2, Lde/telekom/epub/ui/chess/ChessBoardView;->PIECE_PATHS:[Landroid/graphics/Path;

    array-length v3, v2

    if-ge v0, v3, :cond_286

    .line 398
    aput-object v1, v2, v0

    .line 400
    :cond_286
    return-object v1
.end method

.method private init()V
    .registers 8

    .line 58
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/chess/ChessBoardView;->setFocusable(Z)V

    .line 59
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/chess/ChessBoardView;->setClickable(Z)V

    .line 60
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 61
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchPaint:Landroid/graphics/Paint;

    const/high16 v2, -0x1000000

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 62
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 63
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchPaint:Landroid/graphics/Paint;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 65
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 66
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 67
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->borderPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 68
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->borderPaint:Landroid/graphics/Paint;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 70
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->dotPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 71
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->dotPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 72
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->dotPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 74
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 75
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 76
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->ringPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 77
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->ringPaint:Landroid/graphics/Paint;

    const/high16 v5, 0x40800000    # 4.0f

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 79
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectBlackPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 80
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectBlackPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 81
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectBlackPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 82
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectBlackPaint:Landroid/graphics/Paint;

    const/high16 v5, 0x40a00000    # 5.0f

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 84
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectWhitePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 85
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectWhitePaint:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 86
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectWhitePaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 87
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectWhitePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 89
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 90
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteFillPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 92
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 93
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteStrokePaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 94
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteStrokePaint:Landroid/graphics/Paint;

    const/high16 v4, 0x40600000    # 3.5f

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 95
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteStrokePaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 96
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteStrokePaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 98
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->pieceHatchPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 99
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->pieceHatchPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 100
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->pieceHatchPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 101
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->pieceHatchPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 103
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->blackPieceFillPaint:Landroid/graphics/Paint;

    const v1, -0x404041

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 104
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->blackPieceFillPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 105
    return-void
.end method

.method private squareAtDisplay(II)I
    .registers 4

    .line 245
    iget-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->flipped:Z

    if-eqz v0, :cond_c

    .line 246
    rsub-int/lit8 p1, p1, 0x7

    mul-int/lit8 p1, p1, 0x8

    rsub-int/lit8 p2, p2, 0x7

    add-int/2addr p1, p2

    return p1

    .line 248
    :cond_c
    mul-int/lit8 p1, p1, 0x8

    add-int/2addr p1, p2

    return p1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 18

    .line 168
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 169
    const/4 v0, -0x1

    invoke-virtual {v8, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 170
    iget v0, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->boardSize:I

    if-gtz v0, :cond_10

    return-void

    .line 172
    :cond_10
    const/4 v9, 0x0

    const/4 v0, 0x0

    :goto_12
    const/4 v10, 0x1

    const/16 v11, 0x8

    if-ge v0, v11, :cond_40

    .line 173
    const/4 v1, 0x0

    :goto_18
    if-ge v1, v11, :cond_3d

    .line 174
    invoke-direct {v7, v0, v1}, Lde/telekom/epub/ui/chess/ChessBoardView;->squareAtDisplay(II)I

    move-result v2

    .line 175
    div-int/lit8 v3, v2, 0x8

    rem-int/2addr v2, v11

    add-int/2addr v3, v2

    and-int/lit8 v2, v3, 0x1

    if-ne v2, v10, :cond_28

    const/4 v2, 0x1

    goto :goto_29

    :cond_28
    const/4 v2, 0x0

    .line 176
    :goto_29
    if-eqz v2, :cond_3a

    .line 177
    iget v2, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->originX:I

    iget v3, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    mul-int v4, v1, v3

    add-int/2addr v2, v4

    .line 178
    iget v4, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->originY:I

    mul-int v5, v0, v3

    add-int/2addr v4, v5

    .line 179
    invoke-direct {v7, v8, v2, v4, v3}, Lde/telekom/epub/ui/chess/ChessBoardView;->drawHatch(Landroid/graphics/Canvas;III)V

    .line 173
    :cond_3a
    add-int/lit8 v1, v1, 0x1

    goto :goto_18

    .line 172
    :cond_3d
    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    .line 184
    :cond_40
    const/4 v0, 0x0

    :goto_41
    const/16 v12, 0x40

    const/high16 v13, 0x3f000000    # 0.5f

    if-ge v0, v12, :cond_9e

    .line 185
    iget-object v1, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->targetDot:[Z

    aget-boolean v1, v1, v0

    if-nez v1, :cond_54

    iget-object v2, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->targetRing:[Z

    aget-boolean v2, v2, v0

    if-nez v2, :cond_54

    goto :goto_9b

    .line 188
    :cond_54
    iget-boolean v2, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->flipped:Z

    if-eqz v2, :cond_61

    .line 189
    div-int/lit8 v2, v0, 0x8

    rsub-int/lit8 v2, v2, 0x7

    .line 190
    rem-int/lit8 v3, v0, 0x8

    rsub-int/lit8 v3, v3, 0x7

    goto :goto_65

    .line 192
    :cond_61
    div-int/lit8 v2, v0, 0x8

    .line 193
    rem-int/lit8 v3, v0, 0x8

    .line 195
    :goto_65
    iget v4, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->originX:I

    iget v5, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    mul-int v3, v3, v5

    add-int/2addr v4, v3

    int-to-float v3, v4

    int-to-float v4, v5

    mul-float v4, v4, v13

    add-float/2addr v3, v4

    .line 196
    iget v4, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->originY:I

    mul-int v2, v2, v5

    add-int/2addr v4, v2

    int-to-float v2, v4

    int-to-float v4, v5

    mul-float v4, v4, v13

    add-float/2addr v2, v4

    .line 197
    if-eqz v1, :cond_88

    .line 198
    int-to-float v1, v5

    const v4, 0x3e23d70a    # 0.16f

    mul-float v1, v1, v4

    iget-object v4, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->dotPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v3, v2, v1, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 200
    :cond_88
    iget-object v1, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->targetRing:[Z

    aget-boolean v1, v1, v0

    if-eqz v1, :cond_9b

    .line 201
    iget v1, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    int-to-float v1, v1

    const v4, 0x3eb851ec    # 0.36f

    mul-float v1, v1, v4

    iget-object v4, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v3, v2, v1, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 184
    :cond_9b
    :goto_9b
    add-int/lit8 v0, v0, 0x1

    goto :goto_41

    .line 205
    :cond_9e
    const/4 v14, 0x0

    :goto_9f
    if-ge v14, v12, :cond_ef

    .line 206
    iget-object v0, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->board:[I

    aget v0, v0, v14

    .line 207
    if-nez v0, :cond_a8

    goto :goto_ec

    .line 210
    :cond_a8
    iget-boolean v1, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->flipped:Z

    if-eqz v1, :cond_b5

    .line 211
    div-int/lit8 v1, v14, 0x8

    rsub-int/lit8 v1, v1, 0x7

    .line 212
    rem-int/lit8 v2, v14, 0x8

    rsub-int/lit8 v2, v2, 0x7

    goto :goto_b9

    .line 214
    :cond_b5
    div-int/lit8 v1, v14, 0x8

    .line 215
    rem-int/lit8 v2, v14, 0x8

    .line 217
    :goto_b9
    iget v3, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->originX:I

    iget v4, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    mul-int v2, v2, v4

    add-int/2addr v3, v2

    int-to-float v2, v3

    int-to-float v3, v4

    mul-float v3, v3, v13

    add-float v5, v2, v3

    .line 218
    iget v2, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->originY:I

    mul-int v1, v1, v4

    add-int/2addr v2, v1

    int-to-float v1, v2

    int-to-float v2, v4

    mul-float v2, v2, v13

    add-float v6, v1, v2

    .line 219
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-lez v0, :cond_d9

    const/4 v3, 0x1

    goto :goto_da

    :cond_d9
    const/4 v3, 0x0

    :goto_da
    iget v0, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    int-to-float v0, v0

    const v1, 0x3f51eb85    # 0.82f

    mul-float v15, v0, v1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v5

    move v5, v6

    move v6, v15

    invoke-direct/range {v0 .. v6}, Lde/telekom/epub/ui/chess/ChessBoardView;->drawPiece(Landroid/graphics/Canvas;IZFFF)V

    .line 205
    :goto_ec
    add-int/lit8 v14, v14, 0x1

    goto :goto_9f

    .line 222
    :cond_ef
    iget v0, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->selected:I

    if-ltz v0, :cond_13a

    if-ge v0, v12, :cond_13a

    .line 225
    iget-boolean v1, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->flipped:Z

    if-eqz v1, :cond_101

    .line 226
    div-int/lit8 v1, v0, 0x8

    rsub-int/lit8 v1, v1, 0x7

    .line 227
    rem-int/2addr v0, v11

    rsub-int/lit8 v0, v0, 0x7

    goto :goto_104

    .line 229
    :cond_101
    div-int/lit8 v1, v0, 0x8

    .line 230
    rem-int/2addr v0, v11

    .line 232
    :goto_104
    iget v2, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->originX:I

    iget v3, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    mul-int v0, v0, v3

    add-int/2addr v2, v0

    int-to-float v6, v2

    .line 233
    iget v0, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->originY:I

    mul-int v1, v1, v3

    add-int/2addr v0, v1

    int-to-float v9, v0

    .line 234
    int-to-float v0, v3

    add-float v10, v6, v0

    .line 235
    int-to-float v0, v3

    add-float v11, v9, v0

    .line 236
    const/high16 v0, 0x40400000    # 3.0f

    add-float v1, v6, v0

    add-float v2, v9, v0

    sub-float v3, v10, v0

    sub-float v4, v11, v0

    iget-object v5, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->selectBlackPaint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 237
    const/high16 v0, 0x40c00000    # 6.0f

    add-float v1, v6, v0

    add-float v2, v9, v0

    sub-float v3, v10, v0

    sub-float v4, v11, v0

    iget-object v5, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->selectWhitePaint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 240
    :cond_13a
    iget v0, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->originX:I

    int-to-float v1, v0

    const/high16 v2, 0x3f800000    # 1.0f

    add-float/2addr v1, v2

    iget v3, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->originY:I

    int-to-float v4, v3

    add-float/2addr v4, v2

    iget v5, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->boardSize:I

    add-int/2addr v0, v5

    int-to-float v0, v0

    sub-float v6, v0, v2

    add-int/2addr v3, v5

    int-to-float v0, v3

    sub-float v5, v0, v2

    iget-object v9, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->borderPaint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v2, v4

    move v3, v6

    move v4, v5

    move-object v5, v9

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 242
    return-void
.end method

.method protected onMeasure(II)V
    .registers 3

    .line 141
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 142
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 143
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 144
    if-gtz p1, :cond_f

    const/4 p1, 0x1

    .line 145
    :cond_f
    invoke-virtual {p0, p1, p1}, Lde/telekom/epub/ui/chess/ChessBoardView;->setMeasuredDimension(II)V

    .line 146
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 7

    .line 150
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 151
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 152
    div-int/lit8 p3, p3, 0x8

    iput p3, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    .line 153
    const/4 p4, 0x1

    if-ge p3, p4, :cond_10

    iput p4, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    .line 154
    :cond_10
    iget p3, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    mul-int/lit8 v0, p3, 0x8

    iput v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->boardSize:I

    .line 155
    sub-int/2addr p1, v0

    const/4 v1, 0x2

    div-int/2addr p1, v1

    iput p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->originX:I

    .line 156
    sub-int/2addr p2, v0

    div-int/2addr p2, v1

    iput p2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->originY:I

    .line 158
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchPaint:Landroid/graphics/Paint;

    int-to-float p2, p3

    const/high16 p3, 0x42b40000    # 90.0f

    div-float/2addr p2, p3

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {p3, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 159
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->ringPaint:Landroid/graphics/Paint;

    iget p2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    int-to-float p2, p2

    const p3, 0x3d4ccccd    # 0.05f

    mul-float p2, p2, p3

    const/high16 p3, 0x40400000    # 3.0f

    invoke-static {p3, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 160
    iget p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    int-to-float p1, p1

    const p2, 0x3e0f5c29    # 0.14f

    mul-float p1, p1, p2

    const/high16 p2, 0x40a00000    # 5.0f

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 161
    iget-object p2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->ringPaint:Landroid/graphics/Paint;

    new-instance p3, Landroid/graphics/DashPathEffect;

    new-array v0, v1, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    const v1, 0x3f266666    # 0.65f

    mul-float p1, p1, v1

    aput p1, v0, p4

    const/4 p1, 0x0

    invoke-direct {p3, v0, p1}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 162
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectBlackPaint:Landroid/graphics/Paint;

    iget p2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    int-to-float p2, p2

    const p3, 0x3d6147ae    # 0.055f

    mul-float p2, p2, p3

    const/high16 p3, 0x40800000    # 4.0f

    invoke-static {p3, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 163
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectWhitePaint:Landroid/graphics/Paint;

    iget p2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    int-to-float p2, p2

    const p3, 0x3ccccccd    # 0.025f

    mul-float p2, p2, p3

    const/high16 p3, 0x40000000    # 2.0f

    invoke-static {p3, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 164
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 8

    .line 409
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 410
    const/4 v1, 0x1

    if-nez v0, :cond_8

    return v1

    .line 411
    :cond_8
    if-ne v0, v1, :cond_54

    .line 412
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 413
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 414
    iget v2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->originX:I

    int-to-float v3, v2

    cmpg-float v3, v0, v3

    if-ltz v3, :cond_53

    iget v3, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->originY:I

    int-to-float v4, v3

    cmpg-float v4, p1, v4

    if-ltz v4, :cond_53

    iget v4, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->boardSize:I

    add-int v5, v2, v4

    int-to-float v5, v5

    cmpl-float v5, v0, v5

    if-gez v5, :cond_53

    add-int/2addr v4, v3

    int-to-float v4, v4

    cmpl-float v4, p1, v4

    if-ltz v4, :cond_30

    goto :goto_53

    .line 418
    :cond_30
    int-to-float v2, v2

    sub-float/2addr v0, v2

    iget v2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    int-to-float v4, v2

    div-float/2addr v0, v4

    float-to-int v0, v0

    .line 419
    int-to-float v3, v3

    sub-float/2addr p1, v3

    int-to-float v2, v2

    div-float/2addr p1, v2

    float-to-int p1, p1

    .line 420
    if-ltz v0, :cond_52

    const/4 v2, 0x7

    if-gt v0, v2, :cond_52

    if-ltz p1, :cond_52

    if-le p1, v2, :cond_46

    goto :goto_52

    .line 421
    :cond_46
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/chess/ChessBoardView;->squareAtDisplay(II)I

    move-result p1

    .line 422
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->listener:Lde/telekom/epub/ui/chess/ChessBoardView$OnSquareTapListener;

    if-eqz v0, :cond_51

    invoke-interface {v0, p1}, Lde/telekom/epub/ui/chess/ChessBoardView$OnSquareTapListener;->onSquareTap(I)V

    .line 423
    :cond_51
    return v1

    .line 420
    :cond_52
    :goto_52
    return v1

    .line 416
    :cond_53
    :goto_53
    return v1

    .line 425
    :cond_54
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setFlipped(Z)V
    .registers 2

    .line 112
    iput-boolean p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->flipped:Z

    .line 113
    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessBoardView;->invalidate()V

    .line 114
    return-void
.end method

.method public setListener(Lde/telekom/epub/ui/chess/ChessBoardView$OnSquareTapListener;)V
    .registers 2

    .line 108
    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->listener:Lde/telekom/epub/ui/chess/ChessBoardView$OnSquareTapListener;

    .line 109
    return-void
.end method

.method public setState([IILjava/util/List;Z)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([II",
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/chess/ChessEngine$Move;",
            ">;Z)V"
        }
    .end annotation

    .line 119
    const/16 v0, 0x40

    const/4 v1, 0x0

    if-eqz p1, :cond_a

    .line 120
    iget-object v2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->board:[I

    invoke-static {p1, v1, v2, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 122
    :cond_a
    iput p2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selected:I

    .line 123
    iput-boolean p4, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->flipped:Z

    .line 124
    const/4 p1, 0x0

    :goto_f
    if-ge p1, v0, :cond_1c

    .line 125
    iget-object p2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->targetDot:[Z

    aput-boolean v1, p2, p1

    .line 126
    iget-object p2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->targetRing:[Z

    aput-boolean v1, p2, p1

    .line 124
    add-int/lit8 p1, p1, 0x1

    goto :goto_f

    .line 128
    :cond_1c
    if-eqz p3, :cond_4e

    .line 129
    const/4 p1, 0x0

    :goto_1f
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p2

    if-ge p1, p2, :cond_4e

    .line 130
    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    .line 131
    iget-boolean p4, p2, Lde/telekom/epub/ui/chess/ChessEngine$Move;->capture:Z

    const/4 v0, 0x1

    if-nez p4, :cond_3b

    iget-object p4, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->board:[I

    iget v2, p2, Lde/telekom/epub/ui/chess/ChessEngine$Move;->to:I

    aget p4, p4, v2

    if-eqz p4, :cond_39

    goto :goto_3b

    :cond_39
    const/4 p4, 0x0

    goto :goto_3c

    :cond_3b
    :goto_3b
    const/4 p4, 0x1

    .line 132
    :goto_3c
    if-eqz p4, :cond_45

    iget-object p4, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->targetRing:[Z

    iget p2, p2, Lde/telekom/epub/ui/chess/ChessEngine$Move;->to:I

    aput-boolean v0, p4, p2

    goto :goto_4b

    .line 133
    :cond_45
    iget-object p4, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->targetDot:[Z

    iget p2, p2, Lde/telekom/epub/ui/chess/ChessEngine$Move;->to:I

    aput-boolean v0, p4, p2

    .line 129
    :goto_4b
    add-int/lit8 p1, p1, 0x1

    goto :goto_1f

    .line 136
    :cond_4e
    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessBoardView;->invalidate()V

    .line 137
    return-void
.end method
