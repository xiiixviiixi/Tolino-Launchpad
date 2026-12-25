.class public final Lde/telekom/epub/ui/game2048/Game2048BoardView;
.super Landroid/view/View;
.source "Game2048BoardView.java"


# static fields
.field private static final EMPTY_LINE:I = -0x4f4f50

.field private static final INK:I = -0x1000000

.field private static final PAPER:I = -0x1

.field private static final POWER_TEXT:[Ljava/lang/String;


# instance fields
.field private final board:[I

.field private dashCell:F

.field private dashEffect:Landroid/graphics/DashPathEffect;

.field private final dashPaint:Landroid/graphics/Paint;

.field private final fillPaint:Landroid/graphics/Paint;

.field private final outerRect:Landroid/graphics/RectF;

.field private final outerShadowRect:Landroid/graphics/RectF;

.field private final outerStrokeRect:Landroid/graphics/RectF;

.field private final ringRect:Landroid/graphics/RectF;

.field private final shadowRect:Landroid/graphics/RectF;

.field private final strokePaint:Landroid/graphics/Paint;

.field private final textMetrics:Landroid/graphics/Paint$FontMetrics;

.field private final textPaint:Landroid/graphics/Paint;

.field private tileRadius:F

.field private final tileRect:Landroid/graphics/RectF;

.field private final workRect:Landroid/graphics/RectF;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 35
    const/16 v0, 0x20

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->POWER_TEXT:[Ljava/lang/String;

    .line 37
    const/4 v0, 0x0

    :goto_7
    sget-object v1, Lde/telekom/epub/ui/game2048/Game2048BoardView;->POWER_TEXT:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_17

    const/4 v2, 0x1

    shl-int/2addr v2, v0

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 38
    :cond_17
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 46
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 23
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    .line 24
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    .line 25
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textPaint:Landroid/graphics/Paint;

    .line 26
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->dashPaint:Landroid/graphics/Paint;

    .line 27
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRect:Landroid/graphics/RectF;

    .line 28
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->shadowRect:Landroid/graphics/RectF;

    .line 29
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->ringRect:Landroid/graphics/RectF;

    .line 30
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->workRect:Landroid/graphics/RectF;

    .line 31
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->outerShadowRect:Landroid/graphics/RectF;

    .line 32
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->outerRect:Landroid/graphics/RectF;

    .line 33
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->outerStrokeRect:Landroid/graphics/RectF;

    .line 34
    new-instance p1, Landroid/graphics/Paint$FontMetrics;

    invoke-direct {p1}, Landroid/graphics/Paint$FontMetrics;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textMetrics:Landroid/graphics/Paint$FontMetrics;

    .line 40
    const/16 p1, 0x10

    new-array p1, p1, [I

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->board:[I

    .line 42
    const/high16 p1, -0x40800000    # -1.0f

    iput p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->dashCell:F

    .line 47
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->init()V

    .line 48
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 51
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 23
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    .line 24
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    .line 25
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textPaint:Landroid/graphics/Paint;

    .line 26
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->dashPaint:Landroid/graphics/Paint;

    .line 27
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRect:Landroid/graphics/RectF;

    .line 28
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->shadowRect:Landroid/graphics/RectF;

    .line 29
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->ringRect:Landroid/graphics/RectF;

    .line 30
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->workRect:Landroid/graphics/RectF;

    .line 31
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->outerShadowRect:Landroid/graphics/RectF;

    .line 32
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->outerRect:Landroid/graphics/RectF;

    .line 33
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->outerStrokeRect:Landroid/graphics/RectF;

    .line 34
    new-instance p1, Landroid/graphics/Paint$FontMetrics;

    invoke-direct {p1}, Landroid/graphics/Paint$FontMetrics;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textMetrics:Landroid/graphics/Paint$FontMetrics;

    .line 40
    const/16 p1, 0x10

    new-array p1, p1, [I

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->board:[I

    .line 42
    const/high16 p1, -0x40800000    # -1.0f

    iput p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->dashCell:F

    .line 52
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->init()V

    .line 53
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 56
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 23
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    .line 24
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    .line 25
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textPaint:Landroid/graphics/Paint;

    .line 26
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->dashPaint:Landroid/graphics/Paint;

    .line 27
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRect:Landroid/graphics/RectF;

    .line 28
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->shadowRect:Landroid/graphics/RectF;

    .line 29
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->ringRect:Landroid/graphics/RectF;

    .line 30
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->workRect:Landroid/graphics/RectF;

    .line 31
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->outerShadowRect:Landroid/graphics/RectF;

    .line 32
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->outerRect:Landroid/graphics/RectF;

    .line 33
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->outerStrokeRect:Landroid/graphics/RectF;

    .line 34
    new-instance p1, Landroid/graphics/Paint$FontMetrics;

    invoke-direct {p1}, Landroid/graphics/Paint$FontMetrics;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textMetrics:Landroid/graphics/Paint$FontMetrics;

    .line 40
    const/16 p1, 0x10

    new-array p1, p1, [I

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->board:[I

    .line 42
    const/high16 p1, -0x40800000    # -1.0f

    iput p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->dashCell:F

    .line 57
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->init()V

    .line 58
    return-void
.end method

.method private drawShadow(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V
    .registers 8

    .line 230
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->shadowRect:Landroid/graphics/RectF;

    iget v1, p2, Landroid/graphics/RectF;->left:F

    add-float/2addr v1, p3

    iget v2, p2, Landroid/graphics/RectF;->top:F

    add-float/2addr v2, p3

    iget v3, p2, Landroid/graphics/RectF;->right:F

    add-float/2addr v3, p3

    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    add-float/2addr p2, p3

    invoke-virtual {v0, v1, v2, v3, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 232
    iget-object p2, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    const/high16 p3, -0x1000000

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 233
    iget-object p2, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->shadowRect:Landroid/graphics/RectF;

    iget p3, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRadius:F

    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p3, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 234
    return-void
.end method

.method private drawStrokedRounded(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V
    .registers 9

    .line 246
    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p3, v0

    .line 247
    iget v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRadius:F

    sub-float/2addr v0, p3

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 248
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->workRect:Landroid/graphics/RectF;

    iget v2, p2, Landroid/graphics/RectF;->left:F

    add-float/2addr v2, p3

    iget v3, p2, Landroid/graphics/RectF;->top:F

    add-float/2addr v3, p3

    iget v4, p2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v4, p3

    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr p2, p3

    invoke-virtual {v1, v2, v3, v4, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 250
    iget-object p2, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->workRect:Landroid/graphics/RectF;

    iget-object p3, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, v0, p3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 251
    return-void
.end method

.method private drawTile(Landroid/graphics/Canvas;ILandroid/graphics/RectF;F)V
    .registers 20

    .line 159
    move-object v7, p0

    move-object/from16 v1, p1

    move/from16 v4, p2

    move-object/from16 v2, p3

    move/from16 v3, p4

    const v0, 0x3cc49ba6    # 0.024f

    mul-float v0, v0, v3

    const/high16 v5, 0x40200000    # 2.5f

    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 160
    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 162
    const/high16 v5, 0x40000000    # 2.0f

    const/4 v8, 0x0

    const/4 v9, -0x1

    const/high16 v10, 0x3f800000    # 1.0f

    if-gtz v4, :cond_9c

    .line 163
    iget-object v0, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 164
    iget v0, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRadius:F

    iget-object v4, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v0, v0, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 165
    iget-object v0, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->dashPaint:Landroid/graphics/Paint;

    const v4, 0x3c449ba6    # 0.012f

    mul-float v4, v4, v3

    const v6, 0x3fb33333    # 1.4f

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 166
    iget-object v0, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->dashEffect:Landroid/graphics/DashPathEffect;

    if-eqz v0, :cond_47

    iget v0, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->dashCell:F

    cmpl-float v0, v0, v3

    if-eqz v0, :cond_6e

    .line 167
    :cond_47
    const v0, 0x3d3851ec    # 0.045f

    mul-float v0, v0, v3

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 168
    new-instance v4, Landroid/graphics/DashPathEffect;

    const/4 v6, 0x2

    new-array v6, v6, [F

    const/4 v9, 0x0

    aput v0, v6, v9

    const v9, 0x3f59999a    # 0.85f

    mul-float v0, v0, v9

    const/4 v9, 0x1

    aput v0, v6, v9

    invoke-direct {v4, v6, v8}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    iput-object v4, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->dashEffect:Landroid/graphics/DashPathEffect;

    .line 169
    iput v3, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->dashCell:F

    .line 170
    iget-object v0, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->dashPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 172
    :cond_6e
    iget-object v0, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->dashPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v0

    div-float/2addr v0, v5

    .line 173
    iget-object v3, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->workRect:Landroid/graphics/RectF;

    iget v4, v2, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v0

    iget v5, v2, Landroid/graphics/RectF;->top:F

    add-float/2addr v5, v0

    iget v6, v2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v6, v0

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v2, v0

    invoke-virtual {v3, v4, v5, v6, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 175
    iget-object v2, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->workRect:Landroid/graphics/RectF;

    iget v3, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRadius:F

    sub-float/2addr v3, v0

    .line 176
    invoke-static {v10, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iget v4, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRadius:F

    sub-float/2addr v4, v0

    invoke-static {v10, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v4, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->dashPaint:Landroid/graphics/Paint;

    .line 175
    invoke-virtual {v1, v2, v3, v0, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 177
    return-void

    .line 180
    :cond_9c
    const/16 v11, 0x8

    if-gt v4, v11, :cond_b6

    .line 182
    invoke-direct {p0, v1, v2, v0}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->drawShadow(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V

    .line 183
    invoke-direct {p0, v1, v2, v6}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->drawWhiteTile(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V

    .line 184
    const/high16 v5, -0x1000000

    const/4 v6, 0x0

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p2

    invoke-direct/range {v0 .. v6}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->drawValue(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIIF)V

    .line 185
    return-void

    .line 188
    :cond_b6
    const/16 v11, 0x40

    const/4 v12, 0x0

    const/high16 v13, -0x1000000

    if-gt v4, v11, :cond_114

    .line 190
    invoke-direct {p0, v1, v2, v0}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->drawShadow(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V

    .line 191
    invoke-direct {p0, v1, v2, v6}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->drawWhiteTile(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V

    .line 192
    const v0, 0x4009999a    # 2.15f

    mul-float v8, v6, v0

    .line 193
    const v0, 0x3f333333    # 0.7f

    mul-float v6, v6, v0

    const/high16 v0, 0x3fc00000    # 1.5f

    invoke-static {v0, v6}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 194
    div-float v5, v0, v5

    .line 195
    add-float/2addr v5, v8

    .line 196
    iget v6, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRadius:F

    sub-float/2addr v6, v8

    invoke-static {v10, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 197
    iget-object v9, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v9, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 198
    iget-object v9, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 199
    iget-object v0, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v12}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 200
    iget-object v0, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->workRect:Landroid/graphics/RectF;

    iget v9, v2, Landroid/graphics/RectF;->left:F

    add-float/2addr v9, v5

    iget v10, v2, Landroid/graphics/RectF;->top:F

    add-float/2addr v10, v5

    iget v11, v2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v11, v5

    iget v12, v2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v12, v5

    invoke-virtual {v0, v9, v10, v11, v12}, Landroid/graphics/RectF;->set(FFFF)V

    .line 202
    iget-object v0, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->workRect:Landroid/graphics/RectF;

    iget-object v5, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v0, v6, v6, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 203
    const/high16 v5, -0x1000000

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p2

    move v6, v8

    invoke-direct/range {v0 .. v6}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->drawValue(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIIF)V

    .line 204
    return-void

    .line 208
    :cond_114
    iget-object v0, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 209
    iget v0, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRadius:F

    iget-object v5, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v0, v0, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 211
    nop

    .line 212
    const/16 v0, 0x400

    if-lt v4, v0, :cond_16d

    .line 214
    const v0, 0x3dcccccd    # 0.1f

    mul-float v0, v0, v3

    .line 215
    const v5, 0x3d23d70a    # 0.04f

    mul-float v5, v5, v3

    const/high16 v6, 0x40400000    # 3.0f

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 216
    iget-object v6, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->ringRect:Landroid/graphics/RectF;

    iget v8, v2, Landroid/graphics/RectF;->left:F

    add-float/2addr v8, v0

    iget v11, v2, Landroid/graphics/RectF;->top:F

    add-float/2addr v11, v0

    iget v13, v2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v13, v0

    iget v14, v2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v14, v0

    invoke-virtual {v6, v8, v11, v13, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 218
    iget-object v6, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 219
    iget-object v6, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 220
    iget-object v6, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v6, v12}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 221
    iget-object v6, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->ringRect:Landroid/graphics/RectF;

    iget v8, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRadius:F

    sub-float/2addr v8, v0

    invoke-static {v10, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    iget v9, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRadius:F

    sub-float/2addr v9, v0

    .line 222
    invoke-static {v10, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    iget-object v10, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    .line 221
    invoke-virtual {v1, v6, v8, v9, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 223
    add-float/2addr v0, v5

    move v6, v0

    goto :goto_16e

    .line 212
    :cond_16d
    const/4 v6, 0x0

    .line 226
    :goto_16e
    const/4 v5, -0x1

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p2

    invoke-direct/range {v0 .. v6}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->drawValue(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIIF)V

    .line 227
    return-void
.end method

.method private drawValue(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIIF)V
    .registers 10

    .line 255
    invoke-static {p4}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileText(I)Ljava/lang/String;

    move-result-object p4

    .line 256
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 258
    const p5, 0x3f3d70a4    # 0.74f

    mul-float p5, p5, p3

    const/high16 v0, 0x40000000    # 2.0f

    mul-float p6, p6, v0

    sub-float/2addr p5, p6

    const/high16 p6, 0x41000000    # 8.0f

    invoke-static {p6, p5}, Ljava/lang/Math;->max(FF)F

    move-result p5

    .line 259
    const v1, 0x3ed70a3d    # 0.42f

    mul-float p3, p3, v1

    .line 260
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, p3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 261
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, p4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 262
    cmpl-float v2, v1, p5

    if-lez v2, :cond_40

    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-lez v2, :cond_40

    .line 263
    mul-float p3, p3, p5

    div-float/2addr p3, v1

    .line 264
    cmpg-float p5, p3, p6

    if-gez p5, :cond_3a

    goto :goto_3b

    :cond_3a
    move p6, p3

    .line 265
    :goto_3b
    iget-object p3, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p3, p6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 267
    :cond_40
    iget-object p3, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textPaint:Landroid/graphics/Paint;

    iget-object p5, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textMetrics:Landroid/graphics/Paint$FontMetrics;

    invoke-virtual {p3, p5}, Landroid/graphics/Paint;->getFontMetrics(Landroid/graphics/Paint$FontMetrics;)F

    .line 268
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result p3

    .line 269
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result p2

    .line 270
    iget-object p5, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textMetrics:Landroid/graphics/Paint$FontMetrics;

    iget p5, p5, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget-object p6, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textMetrics:Landroid/graphics/Paint$FontMetrics;

    iget p6, p6, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr p5, p6

    div-float/2addr p5, v0

    sub-float/2addr p2, p5

    .line 271
    iget-object p5, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p4, p3, p2, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 272
    return-void
.end method

.method private drawWhiteTile(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V
    .registers 6

    .line 237
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 238
    iget v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRadius:F

    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, v0, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 239
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 240
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 241
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 242
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->drawStrokedRounded(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V

    .line 243
    return-void
.end method

.method private init()V
    .registers 4

    .line 62
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 64
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 65
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 67
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 68
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 70
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 71
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 72
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v2, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 74
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->dashPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 75
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->dashPaint:Landroid/graphics/Paint;

    const v2, -0x4f4f50

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 76
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->dashPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 77
    return-void
.end method

.method private static tileText(I)Ljava/lang/String;
    .registers 4

    .line 275
    if-lez p0, :cond_13

    add-int/lit8 v0, p0, -0x1

    and-int/2addr v0, p0

    if-nez v0, :cond_13

    .line 276
    invoke-static {p0}, Ljava/lang/Integer;->numberOfTrailingZeros(I)I

    move-result v0

    .line 277
    sget-object v1, Lde/telekom/epub/ui/game2048/Game2048BoardView;->POWER_TEXT:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_13

    aget-object p0, v1, v0

    return-object p0

    .line 279
    :cond_13
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    .line 110
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 111
    invoke-virtual {p0}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->getWidth()I

    move-result v0

    .line 112
    invoke-virtual {p0}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->getHeight()I

    move-result v1

    .line 113
    if-lez v0, :cond_b7

    if-gtz v1, :cond_11

    goto/16 :goto_b7

    .line 114
    :cond_11
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    .line 115
    const/4 v1, -0x1

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 120
    nop

    .line 121
    nop

    .line 122
    const/high16 v2, 0x40400000    # 3.0f

    sub-float/2addr v0, v2

    .line 123
    const v3, 0x3d0f5c29    # 0.035f

    mul-float v3, v3, v0

    .line 124
    iget-object v4, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    const/high16 v5, -0x1000000

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 125
    iget-object v4, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->outerShadowRect:Landroid/graphics/RectF;

    add-float v6, v0, v2

    invoke-virtual {v4, v2, v2, v6, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 127
    iget-object v4, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->outerShadowRect:Landroid/graphics/RectF;

    iget-object v6, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v3, v3, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 128
    iget-object v4, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 129
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->outerRect:Landroid/graphics/RectF;

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v4, v0, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 130
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->outerRect:Landroid/graphics/RectF;

    iget-object v4, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 131
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 132
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 133
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 134
    nop

    .line 135
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->outerStrokeRect:Landroid/graphics/RectF;

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float v6, v0, v5

    invoke-virtual {v1, v5, v5, v6, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 137
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->outerStrokeRect:Landroid/graphics/RectF;

    iget-object v5, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 140
    const v1, 0x3cb43958    # 0.022f

    mul-float v1, v1, v0

    .line 141
    const v3, 0x3cc49ba6    # 0.024f

    mul-float v3, v3, v0

    .line 142
    const/high16 v5, 0x40800000    # 4.0f

    sub-float/2addr v0, v5

    mul-float v6, v1, v4

    sub-float/2addr v0, v6

    .line 143
    mul-float v2, v2, v3

    sub-float/2addr v0, v2

    div-float/2addr v0, v5

    .line 144
    const v2, 0x3dd70a3d    # 0.105f

    mul-float v2, v2, v0

    iput v2, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRadius:F

    .line 145
    add-float/2addr v1, v4

    .line 146
    add-float/2addr v3, v0

    .line 148
    const/4 v2, 0x0

    const/4 v4, 0x0

    :goto_8d
    const/4 v5, 0x4

    if-ge v4, v5, :cond_b6

    .line 149
    const/4 v6, 0x0

    :goto_91
    if-ge v6, v5, :cond_b3

    .line 150
    int-to-float v7, v6

    mul-float v7, v7, v3

    add-float/2addr v7, v1

    .line 151
    int-to-float v8, v4

    mul-float v8, v8, v3

    add-float/2addr v8, v1

    .line 152
    iget-object v9, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRect:Landroid/graphics/RectF;

    add-float v10, v7, v0

    add-float v11, v8, v0

    invoke-virtual {v9, v7, v8, v10, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 153
    iget-object v7, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->board:[I

    mul-int/lit8 v8, v4, 0x4

    add-int/2addr v8, v6

    aget v7, v7, v8

    iget-object v8, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRect:Landroid/graphics/RectF;

    invoke-direct {p0, p1, v7, v8, v0}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->drawTile(Landroid/graphics/Canvas;ILandroid/graphics/RectF;F)V

    .line 149
    add-int/lit8 v6, v6, 0x1

    goto :goto_91

    .line 148
    :cond_b3
    add-int/lit8 v4, v4, 0x1

    goto :goto_8d

    .line 156
    :cond_b6
    return-void

    .line 113
    :cond_b7
    :goto_b7
    return-void
.end method

.method protected onMeasure(II)V
    .registers 5

    .line 91
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 92
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    .line 93
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p1

    .line 94
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p2

    .line 96
    if-nez p1, :cond_1f

    if-nez p2, :cond_1f

    .line 97
    invoke-virtual {p0}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 p2, 0x43f00000    # 480.0f

    invoke-static {p1, p2}, Lde/telekom/epub/ui/game2048/Game2048Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    goto :goto_2a

    .line 98
    :cond_1f
    if-nez p1, :cond_23

    .line 99
    move v0, v1

    goto :goto_2a

    .line 100
    :cond_23
    if-nez p2, :cond_26

    .line 101
    goto :goto_2a

    .line 103
    :cond_26
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 105
    :goto_2a
    invoke-virtual {p0, v0, v0}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->setMeasuredDimension(II)V

    .line 106
    return-void
.end method

.method public setBoard([I)V
    .registers 6

    .line 80
    const/4 v0, 0x0

    if-nez p1, :cond_e

    .line 81
    const/4 p1, 0x0

    :goto_4
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->board:[I

    array-length v2, v1

    if-ge p1, v2, :cond_22

    aput v0, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    .line 83
    :cond_e
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->board:[I

    array-length v1, v1

    array-length v2, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 84
    nop

    :goto_17
    if-ge v0, v1, :cond_22

    iget-object v2, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->board:[I

    aget v3, p1, v0

    aput v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    .line 86
    :cond_22
    invoke-virtual {p0}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->invalidate()V

    .line 87
    return-void
.end method
