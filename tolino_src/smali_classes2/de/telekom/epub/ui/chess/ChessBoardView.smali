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

.field private hatchBitmap:Landroid/graphics/Bitmap;

.field private hatchBitmapSize:I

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

    .line 24
    const/4 v0, 0x7

    new-array v0, v0, [Landroid/graphics/Path;

    sput-object v0, Lde/telekom/epub/ui/chess/ChessBoardView;->PIECE_PATHS:[Landroid/graphics/Path;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 51
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 26
    const/16 p1, 0x40

    new-array v0, p1, [I

    iput-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->board:[I

    .line 27
    new-array v0, p1, [Z

    iput-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->targetDot:[Z

    .line 28
    new-array p1, p1, [Z

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->targetRing:[Z

    .line 30
    const/4 p1, -0x1

    iput p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selected:I

    .line 31
    const/4 p1, 0x0

    iput-boolean p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->flipped:Z

    .line 32
    const/4 v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    .line 33
    iput p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->boardSize:I

    .line 34
    iput p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->originX:I

    .line 35
    iput p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->originY:I

    .line 37
    iput p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchBitmapSize:I

    .line 39
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchPaint:Landroid/graphics/Paint;

    .line 40
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->borderPaint:Landroid/graphics/Paint;

    .line 41
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->dotPaint:Landroid/graphics/Paint;

    .line 42
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->ringPaint:Landroid/graphics/Paint;

    .line 43
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectBlackPaint:Landroid/graphics/Paint;

    .line 44
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectWhitePaint:Landroid/graphics/Paint;

    .line 45
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteFillPaint:Landroid/graphics/Paint;

    .line 46
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteStrokePaint:Landroid/graphics/Paint;

    .line 47
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->pieceHatchPaint:Landroid/graphics/Paint;

    .line 48
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->blackPieceFillPaint:Landroid/graphics/Paint;

    .line 52
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessBoardView;->init()V

    .line 53
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 56
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 26
    const/16 p1, 0x40

    new-array p2, p1, [I

    iput-object p2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->board:[I

    .line 27
    new-array p2, p1, [Z

    iput-object p2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->targetDot:[Z

    .line 28
    new-array p1, p1, [Z

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->targetRing:[Z

    .line 30
    const/4 p1, -0x1

    iput p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selected:I

    .line 31
    const/4 p1, 0x0

    iput-boolean p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->flipped:Z

    .line 32
    const/4 p2, 0x1

    iput p2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    .line 33
    iput p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->boardSize:I

    .line 34
    iput p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->originX:I

    .line 35
    iput p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->originY:I

    .line 37
    iput p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchBitmapSize:I

    .line 39
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchPaint:Landroid/graphics/Paint;

    .line 40
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->borderPaint:Landroid/graphics/Paint;

    .line 41
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->dotPaint:Landroid/graphics/Paint;

    .line 42
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->ringPaint:Landroid/graphics/Paint;

    .line 43
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectBlackPaint:Landroid/graphics/Paint;

    .line 44
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectWhitePaint:Landroid/graphics/Paint;

    .line 45
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteFillPaint:Landroid/graphics/Paint;

    .line 46
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteStrokePaint:Landroid/graphics/Paint;

    .line 47
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->pieceHatchPaint:Landroid/graphics/Paint;

    .line 48
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->blackPieceFillPaint:Landroid/graphics/Paint;

    .line 57
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessBoardView;->init()V

    .line 58
    return-void
.end method

.method private static addBase(Landroid/graphics/Path;)V
    .registers 6

    .line 437
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x42a00000    # 80.0f

    const/high16 v2, 0x42bc0000    # 94.0f

    const/high16 v3, 0x41a00000    # 20.0f

    const/high16 v4, 0x42a60000    # 83.0f

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v1, 0x40a00000    # 5.0f

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {p0, v0, v1, v1, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 438
    return-void
.end method

.method private drawHatch(Landroid/graphics/Canvas;III)V
    .registers 15

    .line 285
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 286
    add-int v0, p2, p4

    add-int v1, p3, p4

    invoke-virtual {p1, p2, p3, v0, v1}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 287
    iget v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    div-int/lit8 v0, v0, 0xd

    const/4 v2, 0x5

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 288
    neg-int v2, p4

    :goto_14
    if-ge v2, p4, :cond_25

    .line 289
    add-int v3, p2, v2

    int-to-float v5, v3

    int-to-float v6, p3

    add-int/2addr v3, p4

    int-to-float v7, v3

    int-to-float v8, v1

    iget-object v9, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchPaint:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 288
    add-int/2addr v2, v0

    goto :goto_14

    .line 291
    :cond_25
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 292
    return-void
.end method

.method private drawPiece(Landroid/graphics/Canvas;IZFFF)V
    .registers 13

    .line 295
    invoke-static {p2}, Lde/telekom/epub/ui/chess/ChessBoardView;->getPiecePath(I)Landroid/graphics/Path;

    move-result-object p2

    .line 296
    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p6, v0

    .line 297
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 298
    const/high16 v0, 0x42480000    # 50.0f

    mul-float v0, v0, p6

    sub-float/2addr p4, v0

    sub-float/2addr p5, v0

    invoke-virtual {p1, p4, p5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 299
    invoke-virtual {p1, p6, p6}, Landroid/graphics/Canvas;->scale(FF)V

    .line 300
    if-eqz p3, :cond_1e

    .line 301
    iget-object p3, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteFillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_5e

    .line 303
    :cond_1e
    iget-object p3, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->blackPieceFillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 304
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 305
    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 306
    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {p3, p6}, Ljava/lang/Math;->max(FF)F

    move-result p4

    .line 307
    iget-object p5, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->pieceHatchPaint:Landroid/graphics/Paint;

    div-float/2addr p3, p4

    invoke-virtual {p5, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 308
    iget p3, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    int-to-float p3, p3

    const/high16 p5, 0x41500000    # 13.0f

    div-float/2addr p3, p5

    const/high16 p5, 0x40a00000    # 5.0f

    invoke-static {p5, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    div-float/2addr p3, p4

    .line 309
    const/high16 p4, -0x3cea0000    # -150.0f

    :goto_44
    const/high16 p5, 0x43160000    # 150.0f

    cmpg-float p5, p4, p5

    if-gez p5, :cond_5b

    .line 310
    const/high16 v2, 0x42dc0000    # 110.0f

    const/high16 p5, 0x42f00000    # 120.0f

    add-float v3, p4, p5

    const/high16 v4, -0x3ee00000    # -10.0f

    iget-object v5, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->pieceHatchPaint:Landroid/graphics/Paint;

    move-object v0, p1

    move v1, p4

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 309
    add-float/2addr p4, p3

    goto :goto_44

    .line 312
    :cond_5b
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 314
    :goto_5e
    iget-object p3, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 315
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 316
    return-void
.end method

.method private static getPiecePath(I)Landroid/graphics/Path;
    .registers 17

    .line 319
    move/from16 v0, p0

    if-ltz v0, :cond_e

    sget-object v1, Lde/telekom/epub/ui/chess/ChessBoardView;->PIECE_PATHS:[Landroid/graphics/Path;

    array-length v2, v1

    if-ge v0, v2, :cond_e

    aget-object v1, v1, v0

    if-eqz v1, :cond_e

    .line 320
    return-object v1

    .line 322
    :cond_e
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 323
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

    .line 324
    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v8, v7, v4, v2}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 325
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v4, 0x42280000    # 42.0f

    const/high16 v7, 0x42740000    # 61.0f

    const/high16 v8, 0x421c0000    # 39.0f

    invoke-direct {v2, v8, v4, v7, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v11, v11, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 326
    invoke-virtual {v1, v3, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 327
    const/high16 v2, 0x427c0000    # 63.0f

    invoke-virtual {v1, v2, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 328
    invoke-virtual {v1, v5, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 329
    invoke-virtual {v1, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 330
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 331
    invoke-static {v1}, Lde/telekom/epub/ui/chess/ChessBoardView;->addBase(Landroid/graphics/Path;)V

    goto/16 :goto_27d

    .line 332
    :cond_53
    const/4 v2, 0x2

    const/high16 v12, 0x42880000    # 68.0f

    const/high16 v13, 0x42680000    # 58.0f

    const/high16 v14, 0x42380000    # 46.0f

    const/high16 v15, 0x41600000    # 14.0f

    if-ne v0, v2, :cond_ae

    .line 333
    const/high16 v2, 0x41d00000    # 26.0f

    const/high16 v4, 0x42b00000    # 88.0f

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 334
    const/high16 v2, 0x42040000    # 33.0f

    invoke-virtual {v1, v2, v13}, Landroid/graphics/Path;->lineTo(FF)V

    .line 335
    const/high16 v2, 0x41b00000    # 22.0f

    const/high16 v4, 0x42540000    # 53.0f

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 336
    invoke-virtual {v1, v15, v14}, Landroid/graphics/Path;->lineTo(FF)V

    .line 337
    const/high16 v2, 0x41880000    # 17.0f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 338
    const/high16 v2, 0x41d80000    # 27.0f

    invoke-virtual {v1, v9, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 339
    const/high16 v2, 0x42200000    # 40.0f

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 340
    const/high16 v2, 0x41100000    # 9.0f

    invoke-virtual {v1, v14, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 341
    const/high16 v2, 0x425c0000    # 55.0f

    const/high16 v3, 0x41a80000    # 21.0f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 342
    const/high16 v3, 0x42880000    # 68.0f

    const/high16 v4, 0x41d00000    # 26.0f

    const/high16 v5, 0x42980000    # 76.0f

    const/high16 v6, 0x42200000    # 40.0f

    const/high16 v7, 0x42920000    # 73.0f

    const/high16 v8, 0x42680000    # 58.0f

    move-object v2, v1

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 343
    const/high16 v2, 0x42b00000    # 88.0f

    invoke-virtual {v1, v12, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 344
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 345
    invoke-static {v1}, Lde/telekom/epub/ui/chess/ChessBoardView;->addBase(Landroid/graphics/Path;)V

    goto/16 :goto_27d

    .line 346
    :cond_ae
    const/4 v2, 0x4

    const/high16 v3, 0x42800000    # 64.0f

    const/high16 v4, 0x42300000    # 44.0f

    const/high16 v14, 0x42100000    # 36.0f

    const/high16 v7, 0x42180000    # 38.0f

    const/high16 v12, 0x41c00000    # 24.0f

    if-ne v0, v2, :cond_112

    .line 347
    const/high16 v2, 0x41d00000    # 26.0f

    invoke-virtual {v1, v2, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 348
    invoke-virtual {v1, v2, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 349
    invoke-virtual {v1, v14, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 350
    invoke-virtual {v1, v14, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 351
    invoke-virtual {v1, v4, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 352
    invoke-virtual {v1, v4, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 353
    const/high16 v2, 0x42600000    # 56.0f

    invoke-virtual {v1, v2, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 354
    invoke-virtual {v1, v2, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 355
    invoke-virtual {v1, v3, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 356
    invoke-virtual {v1, v3, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 357
    const/high16 v2, 0x42940000    # 74.0f

    invoke-virtual {v1, v2, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 358
    invoke-virtual {v1, v2, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 359
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 360
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v3, 0x41f80000    # 31.0f

    const/high16 v7, 0x428a0000    # 69.0f

    invoke-direct {v2, v3, v4, v7, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v3, 0x40400000    # 3.0f

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/high16 v7, 0x40400000    # 3.0f

    invoke-virtual {v1, v2, v7, v3, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 361
    const/high16 v2, 0x420c0000    # 35.0f

    invoke-virtual {v1, v2, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 362
    const/high16 v2, 0x42820000    # 65.0f

    invoke-virtual {v1, v2, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 363
    invoke-virtual {v1, v5, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 364
    invoke-virtual {v1, v9, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 365
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 366
    invoke-static {v1}, Lde/telekom/epub/ui/chess/ChessBoardView;->addBase(Landroid/graphics/Path;)V

    goto/16 :goto_27d

    .line 367
    :cond_112
    const/4 v2, 0x3

    if-ne v0, v2, :cond_16f

    .line 368
    const/high16 v2, 0x41300000    # 11.0f

    invoke-virtual {v1, v8, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 369
    const/high16 v2, 0x42820000    # 65.0f

    const/high16 v4, 0x42400000    # 48.0f

    const/high16 v5, 0x42860000    # 67.0f

    invoke-virtual {v1, v5, v9, v2, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 370
    invoke-virtual {v1, v3, v13}, Landroid/graphics/Path;->lineTo(FF)V

    .line 371
    invoke-virtual {v1, v14, v13}, Landroid/graphics/Path;->lineTo(FF)V

    .line 372
    const/high16 v2, 0x420c0000    # 35.0f

    const/high16 v3, 0x42400000    # 48.0f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 373
    const/high16 v2, 0x42040000    # 33.0f

    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {v1, v2, v9, v8, v3}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 374
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 375
    const/high16 v2, 0x41300000    # 11.0f

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v8, v2, v11, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 376
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v3, 0x42840000    # 66.0f

    const/high16 v4, 0x42880000    # 68.0f

    const/high16 v5, 0x42000000    # 32.0f

    invoke-direct {v2, v5, v13, v4, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v11, v11, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 377
    const/high16 v2, 0x420c0000    # 35.0f

    const/high16 v3, 0x42840000    # 66.0f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 378
    const/high16 v2, 0x42820000    # 65.0f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 379
    const/high16 v2, 0x42920000    # 73.0f

    invoke-virtual {v1, v2, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 380
    const/high16 v2, 0x41d80000    # 27.0f

    invoke-virtual {v1, v2, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 381
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 382
    invoke-static {v1}, Lde/telekom/epub/ui/chess/ChessBoardView;->addBase(Landroid/graphics/Path;)V

    goto/16 :goto_27d

    .line 383
    :cond_16f
    const/4 v2, 0x5

    const/high16 v6, 0x42080000    # 34.0f

    if-ne v0, v2, :cond_1ff

    .line 384
    const/high16 v2, 0x41d80000    # 27.0f

    const/high16 v3, 0x42380000    # 46.0f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 385
    const/high16 v2, 0x41980000    # 19.0f

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 386
    const/high16 v2, 0x42000000    # 32.0f

    invoke-virtual {v1, v2, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 387
    invoke-virtual {v1, v7, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 388
    invoke-virtual {v1, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 389
    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v1, v8, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 390
    const/high16 v3, 0x42580000    # 54.0f

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 391
    const/high16 v2, 0x42780000    # 62.0f

    invoke-virtual {v1, v2, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 392
    const/high16 v2, 0x42880000    # 68.0f

    invoke-virtual {v1, v2, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 393
    const/high16 v2, 0x42a20000    # 81.0f

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 394
    const/high16 v2, 0x42920000    # 73.0f

    const/high16 v4, 0x42380000    # 46.0f

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 395
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 396
    const/high16 v2, 0x41900000    # 18.0f

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/high16 v6, 0x41980000    # 19.0f

    invoke-virtual {v1, v6, v2, v11, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 397
    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v1, v7, v4, v11, v2}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 398
    const/high16 v2, 0x41100000    # 9.0f

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v8, v2, v11, v6}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 399
    const/high16 v2, 0x42780000    # 62.0f

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v4, v11, v6}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 400
    const/high16 v2, 0x41900000    # 18.0f

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/high16 v6, 0x42a20000    # 81.0f

    invoke-virtual {v1, v6, v2, v11, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 401
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v4, 0x42380000    # 46.0f

    invoke-direct {v2, v9, v4, v5, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v11, v11, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 402
    const/high16 v2, 0x42000000    # 32.0f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 403
    const/high16 v2, 0x42880000    # 68.0f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 404
    const/high16 v2, 0x42960000    # 75.0f

    invoke-virtual {v1, v2, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 405
    const/high16 v2, 0x41c80000    # 25.0f

    invoke-virtual {v1, v2, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 406
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 407
    invoke-static {v1}, Lde/telekom/epub/ui/chess/ChessBoardView;->addBase(Landroid/graphics/Path;)V

    goto/16 :goto_27d

    .line 408
    :cond_1ff
    const/4 v2, 0x6

    if-ne v0, v2, :cond_26b

    .line 409
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v11, 0x425c0000    # 55.0f

    const/high16 v13, 0x41f80000    # 31.0f

    const/high16 v10, 0x42340000    # 45.0f

    const/high16 v5, 0x40e00000    # 7.0f

    invoke-direct {v2, v10, v5, v11, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/high16 v10, 0x40000000    # 2.0f

    invoke-virtual {v1, v2, v10, v10, v5}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 410
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v5, 0x427c0000    # 63.0f

    const/high16 v11, 0x41b00000    # 22.0f

    const/high16 v13, 0x42140000    # 37.0f

    invoke-direct {v2, v13, v15, v5, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v10, v10, v5}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 411
    const/high16 v2, 0x42500000    # 52.0f

    invoke-virtual {v1, v9, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 412
    invoke-virtual {v1, v12, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 413
    const/high16 v5, 0x42200000    # 40.0f

    invoke-virtual {v1, v14, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 414
    invoke-virtual {v1, v4, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 415
    invoke-virtual {v1, v8, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 416
    const/high16 v4, 0x42600000    # 56.0f

    invoke-virtual {v1, v4, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 417
    const/high16 v4, 0x42200000    # 40.0f

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 418
    const/high16 v3, 0x42980000    # 76.0f

    invoke-virtual {v1, v3, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 419
    const/high16 v3, 0x42900000    # 72.0f

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 420
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 421
    const/high16 v3, 0x41f00000    # 30.0f

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 422
    const/high16 v3, 0x428c0000    # 70.0f

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 423
    const/high16 v2, 0x42980000    # 76.0f

    const/high16 v3, 0x42a60000    # 83.0f

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 424
    invoke-virtual {v1, v12, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 425
    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 426
    invoke-static {v1}, Lde/telekom/epub/ui/chess/ChessBoardView;->addBase(Landroid/graphics/Path;)V

    goto :goto_27d

    .line 428
    :cond_26b
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v3, 0x42980000    # 76.0f

    const/high16 v4, 0x42a80000    # 84.0f

    invoke-direct {v2, v12, v12, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v3, 0x41000000    # 8.0f

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 430
    :goto_27d
    if-ltz v0, :cond_286

    sget-object v2, Lde/telekom/epub/ui/chess/ChessBoardView;->PIECE_PATHS:[Landroid/graphics/Path;

    array-length v3, v2

    if-ge v0, v3, :cond_286

    .line 431
    aput-object v1, v2, v0

    .line 433
    :cond_286
    return-object v1
.end method

.method private init()V
    .registers 8

    .line 61
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/chess/ChessBoardView;->setFocusable(Z)V

    .line 62
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/chess/ChessBoardView;->setClickable(Z)V

    .line 63
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 64
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchPaint:Landroid/graphics/Paint;

    const/high16 v2, -0x1000000

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 65
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 66
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchPaint:Landroid/graphics/Paint;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 68
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 69
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 70
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->borderPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 71
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->borderPaint:Landroid/graphics/Paint;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 73
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->dotPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 74
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->dotPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 75
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->dotPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 77
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 78
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 79
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->ringPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 80
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->ringPaint:Landroid/graphics/Paint;

    const/high16 v5, 0x40800000    # 4.0f

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 82
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectBlackPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 83
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectBlackPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 84
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectBlackPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 85
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectBlackPaint:Landroid/graphics/Paint;

    const/high16 v5, 0x40a00000    # 5.0f

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 87
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectWhitePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 88
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectWhitePaint:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 89
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectWhitePaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 90
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectWhitePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 92
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 93
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteFillPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 95
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 96
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteStrokePaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 97
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteStrokePaint:Landroid/graphics/Paint;

    const/high16 v4, 0x40600000    # 3.5f

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 98
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteStrokePaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 99
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->whiteStrokePaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 101
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->pieceHatchPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 102
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->pieceHatchPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 103
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->pieceHatchPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 104
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->pieceHatchPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 106
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->blackPieceFillPaint:Landroid/graphics/Paint;

    const v1, -0x404041

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 107
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->blackPieceFillPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 108
    return-void
.end method

.method private rebuildHatchBitmap()V
    .registers 10

    .line 171
    iget v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->boardSize:I

    if-gtz v0, :cond_5

    return-void

    .line 172
    :cond_5
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_e

    iget v2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchBitmapSize:I

    if-ne v2, v0, :cond_e

    return-void

    .line 173
    :cond_e
    if-eqz v1, :cond_13

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 175
    :cond_13
    const/4 v0, 0x0

    :try_start_14
    iget v1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->boardSize:I

    sget-object v2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 176
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 177
    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 178
    const/4 v3, 0x0

    :goto_26
    const/16 v4, 0x8

    if-ge v3, v4, :cond_4d

    .line 179
    const/4 v5, 0x0

    :goto_2b
    if-ge v5, v4, :cond_4a

    .line 180
    invoke-direct {p0, v3, v5}, Lde/telekom/epub/ui/chess/ChessBoardView;->squareAtDisplay(II)I

    move-result v6

    .line 181
    div-int/lit8 v7, v6, 0x8

    rem-int/lit8 v6, v6, 0x8

    add-int/2addr v7, v6

    const/4 v6, 0x1

    and-int/2addr v7, v6

    if-ne v7, v6, :cond_3b

    goto :goto_3c

    :cond_3b
    const/4 v6, 0x0

    .line 182
    :goto_3c
    if-eqz v6, :cond_47

    .line 183
    iget v6, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    mul-int v7, v5, v6

    mul-int v8, v3, v6

    invoke-direct {p0, v2, v7, v8, v6}, Lde/telekom/epub/ui/chess/ChessBoardView;->drawHatch(Landroid/graphics/Canvas;III)V

    .line 179
    :cond_47
    add-int/lit8 v5, v5, 0x1

    goto :goto_2b

    .line 178
    :cond_4a
    add-int/lit8 v3, v3, 0x1

    goto :goto_26

    .line 187
    :cond_4d
    iput-object v1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchBitmap:Landroid/graphics/Bitmap;

    .line 188
    iget v1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->boardSize:I

    iput v1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchBitmapSize:I
    :try_end_53
    .catchall {:try_start_14 .. :try_end_53} :catchall_54

    .line 192
    goto :goto_5a

    .line 189
    :catchall_54
    move-exception v1

    .line 190
    const/4 v1, 0x0

    iput-object v1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchBitmap:Landroid/graphics/Bitmap;

    .line 191
    iput v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchBitmapSize:I

    .line 193
    :goto_5a
    return-void
.end method

.method private squareAtDisplay(II)I
    .registers 4

    .line 278
    iget-boolean v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->flipped:Z

    if-eqz v0, :cond_c

    .line 279
    rsub-int/lit8 p1, p1, 0x7

    mul-int/lit8 p1, p1, 0x8

    rsub-int/lit8 p2, p2, 0x7

    add-int/2addr p1, p2

    return p1

    .line 281
    :cond_c
    mul-int/lit8 p1, p1, 0x8

    add-int/2addr p1, p2

    return p1
.end method


# virtual methods
.method protected onDetachedFromWindow()V
    .registers 2

    .line 442
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 443
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_10

    .line 444
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 445
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchBitmap:Landroid/graphics/Bitmap;

    .line 446
    const/4 v0, 0x0

    iput v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchBitmapSize:I

    .line 448
    :cond_10
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 18

    .line 197
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 198
    const/4 v0, -0x1

    invoke-virtual {v8, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 199
    iget v0, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->boardSize:I

    if-gtz v0, :cond_10

    return-void

    .line 201
    :cond_10
    iget-object v0, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchBitmap:Landroid/graphics/Bitmap;

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/16 v11, 0x8

    if-eqz v0, :cond_2b

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_2b

    .line 202
    iget-object v0, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchBitmap:Landroid/graphics/Bitmap;

    iget v1, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->originX:I

    int-to-float v1, v1

    iget v2, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->originY:I

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-virtual {v8, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_57

    .line 204
    :cond_2b
    const/4 v0, 0x0

    :goto_2c
    if-ge v0, v11, :cond_57

    .line 205
    const/4 v1, 0x0

    :goto_2f
    if-ge v1, v11, :cond_54

    .line 206
    invoke-direct {v7, v0, v1}, Lde/telekom/epub/ui/chess/ChessBoardView;->squareAtDisplay(II)I

    move-result v2

    .line 207
    div-int/lit8 v3, v2, 0x8

    rem-int/2addr v2, v11

    add-int/2addr v3, v2

    and-int/lit8 v2, v3, 0x1

    if-ne v2, v10, :cond_3f

    const/4 v2, 0x1

    goto :goto_40

    :cond_3f
    const/4 v2, 0x0

    .line 208
    :goto_40
    if-eqz v2, :cond_51

    .line 209
    iget v2, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->originX:I

    iget v3, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    mul-int v4, v1, v3

    add-int/2addr v2, v4

    .line 210
    iget v4, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->originY:I

    mul-int v5, v0, v3

    add-int/2addr v4, v5

    .line 211
    invoke-direct {v7, v8, v2, v4, v3}, Lde/telekom/epub/ui/chess/ChessBoardView;->drawHatch(Landroid/graphics/Canvas;III)V

    .line 205
    :cond_51
    add-int/lit8 v1, v1, 0x1

    goto :goto_2f

    .line 204
    :cond_54
    add-int/lit8 v0, v0, 0x1

    goto :goto_2c

    .line 217
    :cond_57
    :goto_57
    const/4 v0, 0x0

    :goto_58
    const/16 v12, 0x40

    const/high16 v13, 0x3f000000    # 0.5f

    if-ge v0, v12, :cond_b5

    .line 218
    iget-object v1, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->targetDot:[Z

    aget-boolean v1, v1, v0

    if-nez v1, :cond_6b

    iget-object v2, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->targetRing:[Z

    aget-boolean v2, v2, v0

    if-nez v2, :cond_6b

    goto :goto_b2

    .line 221
    :cond_6b
    iget-boolean v2, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->flipped:Z

    if-eqz v2, :cond_78

    .line 222
    div-int/lit8 v2, v0, 0x8

    rsub-int/lit8 v2, v2, 0x7

    .line 223
    rem-int/lit8 v3, v0, 0x8

    rsub-int/lit8 v3, v3, 0x7

    goto :goto_7c

    .line 225
    :cond_78
    div-int/lit8 v2, v0, 0x8

    .line 226
    rem-int/lit8 v3, v0, 0x8

    .line 228
    :goto_7c
    iget v4, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->originX:I

    iget v5, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    mul-int v3, v3, v5

    add-int/2addr v4, v3

    int-to-float v3, v4

    int-to-float v4, v5

    mul-float v4, v4, v13

    add-float/2addr v3, v4

    .line 229
    iget v4, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->originY:I

    mul-int v2, v2, v5

    add-int/2addr v4, v2

    int-to-float v2, v4

    int-to-float v4, v5

    mul-float v4, v4, v13

    add-float/2addr v2, v4

    .line 230
    if-eqz v1, :cond_9f

    .line 231
    int-to-float v1, v5

    const v4, 0x3e23d70a    # 0.16f

    mul-float v1, v1, v4

    iget-object v4, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->dotPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v3, v2, v1, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 233
    :cond_9f
    iget-object v1, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->targetRing:[Z

    aget-boolean v1, v1, v0

    if-eqz v1, :cond_b2

    .line 234
    iget v1, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    int-to-float v1, v1

    const v4, 0x3eb851ec    # 0.36f

    mul-float v1, v1, v4

    iget-object v4, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v3, v2, v1, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 217
    :cond_b2
    :goto_b2
    add-int/lit8 v0, v0, 0x1

    goto :goto_58

    .line 238
    :cond_b5
    const/4 v14, 0x0

    :goto_b6
    if-ge v14, v12, :cond_106

    .line 239
    iget-object v0, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->board:[I

    aget v0, v0, v14

    .line 240
    if-nez v0, :cond_bf

    goto :goto_103

    .line 243
    :cond_bf
    iget-boolean v1, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->flipped:Z

    if-eqz v1, :cond_cc

    .line 244
    div-int/lit8 v1, v14, 0x8

    rsub-int/lit8 v1, v1, 0x7

    .line 245
    rem-int/lit8 v2, v14, 0x8

    rsub-int/lit8 v2, v2, 0x7

    goto :goto_d0

    .line 247
    :cond_cc
    div-int/lit8 v1, v14, 0x8

    .line 248
    rem-int/lit8 v2, v14, 0x8

    .line 250
    :goto_d0
    iget v3, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->originX:I

    iget v4, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    mul-int v2, v2, v4

    add-int/2addr v3, v2

    int-to-float v2, v3

    int-to-float v3, v4

    mul-float v3, v3, v13

    add-float v5, v2, v3

    .line 251
    iget v2, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->originY:I

    mul-int v1, v1, v4

    add-int/2addr v2, v1

    int-to-float v1, v2

    int-to-float v2, v4

    mul-float v2, v2, v13

    add-float v6, v1, v2

    .line 252
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-lez v0, :cond_f0

    const/4 v3, 0x1

    goto :goto_f1

    :cond_f0
    const/4 v3, 0x0

    :goto_f1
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

    .line 238
    :goto_103
    add-int/lit8 v14, v14, 0x1

    goto :goto_b6

    .line 255
    :cond_106
    iget v0, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->selected:I

    if-ltz v0, :cond_151

    if-ge v0, v12, :cond_151

    .line 258
    iget-boolean v1, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->flipped:Z

    if-eqz v1, :cond_118

    .line 259
    div-int/lit8 v1, v0, 0x8

    rsub-int/lit8 v1, v1, 0x7

    .line 260
    rem-int/2addr v0, v11

    rsub-int/lit8 v0, v0, 0x7

    goto :goto_11b

    .line 262
    :cond_118
    div-int/lit8 v1, v0, 0x8

    .line 263
    rem-int/2addr v0, v11

    .line 265
    :goto_11b
    iget v2, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->originX:I

    iget v3, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    mul-int v0, v0, v3

    add-int/2addr v2, v0

    int-to-float v6, v2

    .line 266
    iget v0, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->originY:I

    mul-int v1, v1, v3

    add-int/2addr v0, v1

    int-to-float v9, v0

    .line 267
    int-to-float v0, v3

    add-float v10, v6, v0

    .line 268
    int-to-float v0, v3

    add-float v11, v9, v0

    .line 269
    const/high16 v0, 0x40400000    # 3.0f

    add-float v1, v6, v0

    add-float v2, v9, v0

    sub-float v3, v10, v0

    sub-float v4, v11, v0

    iget-object v5, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->selectBlackPaint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 270
    const/high16 v0, 0x40c00000    # 6.0f

    add-float v1, v6, v0

    add-float v2, v9, v0

    sub-float v3, v10, v0

    sub-float v4, v11, v0

    iget-object v5, v7, Lde/telekom/epub/ui/chess/ChessBoardView;->selectWhitePaint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 273
    :cond_151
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

    .line 275
    return-void
.end method

.method protected onMeasure(II)V
    .registers 3

    .line 144
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 145
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 146
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 147
    if-gtz p1, :cond_f

    const/4 p1, 0x1

    .line 148
    :cond_f
    invoke-virtual {p0, p1, p1}, Lde/telekom/epub/ui/chess/ChessBoardView;->setMeasuredDimension(II)V

    .line 149
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 7

    .line 153
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 154
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 155
    div-int/lit8 p3, p3, 0x8

    iput p3, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    .line 156
    const/4 p4, 0x1

    if-ge p3, p4, :cond_10

    iput p4, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    .line 157
    :cond_10
    iget p3, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    mul-int/lit8 v0, p3, 0x8

    iput v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->boardSize:I

    .line 158
    sub-int/2addr p1, v0

    const/4 v1, 0x2

    div-int/2addr p1, v1

    iput p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->originX:I

    .line 159
    sub-int/2addr p2, v0

    div-int/2addr p2, v1

    iput p2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->originY:I

    .line 161
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->hatchPaint:Landroid/graphics/Paint;

    int-to-float p2, p3

    const/high16 p3, 0x42b40000    # 90.0f

    div-float/2addr p2, p3

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {p3, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 162
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->ringPaint:Landroid/graphics/Paint;

    iget p2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    int-to-float p2, p2

    const p3, 0x3d4ccccd    # 0.05f

    mul-float p2, p2, p3

    const/high16 p3, 0x40400000    # 3.0f

    invoke-static {p3, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 163
    iget p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    int-to-float p1, p1

    const p2, 0x3e0f5c29    # 0.14f

    mul-float p1, p1, p2

    const/high16 p2, 0x40a00000    # 5.0f

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 164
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

    .line 165
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectBlackPaint:Landroid/graphics/Paint;

    iget p2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    int-to-float p2, p2

    const p3, 0x3d6147ae    # 0.055f

    mul-float p2, p2, p3

    const/high16 p3, 0x40800000    # 4.0f

    invoke-static {p3, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 166
    iget-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selectWhitePaint:Landroid/graphics/Paint;

    iget p2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    int-to-float p2, p2

    const p3, 0x3ccccccd    # 0.025f

    mul-float p2, p2, p3

    const/high16 p3, 0x40000000    # 2.0f

    invoke-static {p3, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 167
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessBoardView;->rebuildHatchBitmap()V

    .line 168
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 8

    .line 452
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 453
    const/4 v1, 0x1

    if-nez v0, :cond_8

    return v1

    .line 454
    :cond_8
    if-ne v0, v1, :cond_54

    .line 455
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 456
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 457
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

    .line 461
    :cond_30
    int-to-float v2, v2

    sub-float/2addr v0, v2

    iget v2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->cellSize:I

    int-to-float v4, v2

    div-float/2addr v0, v4

    float-to-int v0, v0

    .line 462
    int-to-float v3, v3

    sub-float/2addr p1, v3

    int-to-float v2, v2

    div-float/2addr p1, v2

    float-to-int p1, p1

    .line 463
    if-ltz v0, :cond_52

    const/4 v2, 0x7

    if-gt v0, v2, :cond_52

    if-ltz p1, :cond_52

    if-le p1, v2, :cond_46

    goto :goto_52

    .line 464
    :cond_46
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/chess/ChessBoardView;->squareAtDisplay(II)I

    move-result p1

    .line 465
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->listener:Lde/telekom/epub/ui/chess/ChessBoardView$OnSquareTapListener;

    if-eqz v0, :cond_51

    invoke-interface {v0, p1}, Lde/telekom/epub/ui/chess/ChessBoardView$OnSquareTapListener;->onSquareTap(I)V

    .line 466
    :cond_51
    return v1

    .line 463
    :cond_52
    :goto_52
    return v1

    .line 459
    :cond_53
    :goto_53
    return v1

    .line 468
    :cond_54
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setFlipped(Z)V
    .registers 2

    .line 115
    iput-boolean p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->flipped:Z

    .line 116
    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessBoardView;->invalidate()V

    .line 117
    return-void
.end method

.method public setListener(Lde/telekom/epub/ui/chess/ChessBoardView$OnSquareTapListener;)V
    .registers 2

    .line 111
    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->listener:Lde/telekom/epub/ui/chess/ChessBoardView$OnSquareTapListener;

    .line 112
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

    .line 122
    const/16 v0, 0x40

    const/4 v1, 0x0

    if-eqz p1, :cond_a

    .line 123
    iget-object v2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->board:[I

    invoke-static {p1, v1, v2, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 125
    :cond_a
    iput p2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->selected:I

    .line 126
    iput-boolean p4, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->flipped:Z

    .line 127
    const/4 p1, 0x0

    :goto_f
    if-ge p1, v0, :cond_1c

    .line 128
    iget-object p2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->targetDot:[Z

    aput-boolean v1, p2, p1

    .line 129
    iget-object p2, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->targetRing:[Z

    aput-boolean v1, p2, p1

    .line 127
    add-int/lit8 p1, p1, 0x1

    goto :goto_f

    .line 131
    :cond_1c
    if-eqz p3, :cond_4e

    .line 132
    const/4 p1, 0x0

    :goto_1f
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p2

    if-ge p1, p2, :cond_4e

    .line 133
    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/ui/chess/ChessEngine$Move;

    .line 134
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

    .line 135
    :goto_3c
    if-eqz p4, :cond_45

    iget-object p4, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->targetRing:[Z

    iget p2, p2, Lde/telekom/epub/ui/chess/ChessEngine$Move;->to:I

    aput-boolean v0, p4, p2

    goto :goto_4b

    .line 136
    :cond_45
    iget-object p4, p0, Lde/telekom/epub/ui/chess/ChessBoardView;->targetDot:[Z

    iget p2, p2, Lde/telekom/epub/ui/chess/ChessEngine$Move;->to:I

    aput-boolean v0, p4, p2

    .line 132
    :goto_4b
    add-int/lit8 p1, p1, 0x1

    goto :goto_1f

    .line 139
    :cond_4e
    invoke-virtual {p0}, Lde/telekom/epub/ui/chess/ChessBoardView;->invalidate()V

    .line 140
    return-void
.end method
