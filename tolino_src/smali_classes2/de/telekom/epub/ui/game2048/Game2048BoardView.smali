.class public final Lde/telekom/epub/ui/game2048/Game2048BoardView;
.super Landroid/view/View;
.source "Game2048BoardView.java"


# static fields
.field private static final EMPTY_LINE:I = -0x4f4f50

.field private static final INK:I = -0x1000000

.field private static final PAPER:I = -0x1


# instance fields
.field private final board:[I

.field private final dashPaint:Landroid/graphics/Paint;

.field private final fillPaint:Landroid/graphics/Paint;

.field private final ringRect:Landroid/graphics/RectF;

.field private final shadowRect:Landroid/graphics/RectF;

.field private final strokePaint:Landroid/graphics/Paint;

.field private final textPaint:Landroid/graphics/Paint;

.field private tileRadius:F

.field private final tileRect:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 35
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

    .line 31
    const/16 p1, 0x10

    new-array p1, p1, [I

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->board:[I

    .line 36
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->init()V

    .line 37
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 40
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

    .line 31
    const/16 p1, 0x10

    new-array p1, p1, [I

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->board:[I

    .line 41
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->init()V

    .line 42
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 45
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

    .line 31
    const/16 p1, 0x10

    new-array p1, p1, [I

    iput-object p1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->board:[I

    .line 46
    invoke-direct {p0}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->init()V

    .line 47
    return-void
.end method

.method private drawShadow(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V
    .registers 8

    .line 214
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

    .line 216
    iget-object p2, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    const/high16 p3, -0x1000000

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 217
    iget-object p2, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->shadowRect:Landroid/graphics/RectF;

    iget p3, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRadius:F

    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p3, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 218
    return-void
.end method

.method private drawStrokedRounded(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V
    .registers 9

    .line 230
    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p3, v0

    .line 231
    iget v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRadius:F

    sub-float/2addr v0, p3

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 232
    new-instance v1, Landroid/graphics/RectF;

    iget v2, p2, Landroid/graphics/RectF;->left:F

    add-float/2addr v2, p3

    iget v3, p2, Landroid/graphics/RectF;->top:F

    add-float/2addr v3, p3

    iget v4, p2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v4, p3

    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr p2, p3

    invoke-direct {v1, v2, v3, v4, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object p2, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, p2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 234
    return-void
.end method

.method private drawTile(Landroid/graphics/Canvas;ILandroid/graphics/RectF;F)V
    .registers 19

    .line 148
    move-object v7, p0

    move-object v1, p1

    move/from16 v4, p2

    move-object/from16 v2, p3

    const v0, 0x3cc49ba6    # 0.024f

    mul-float v0, v0, p4

    const/high16 v3, 0x40200000    # 2.5f

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 149
    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 151
    const/high16 v3, 0x40000000    # 2.0f

    const/4 v6, 0x0

    const/4 v8, -0x1

    const/high16 v9, 0x3f800000    # 1.0f

    if-gtz v4, :cond_89

    .line 152
    iget-object v0, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 153
    iget v0, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRadius:F

    iget-object v4, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v0, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 154
    iget-object v0, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->dashPaint:Landroid/graphics/Paint;

    const v4, 0x3c449ba6    # 0.012f

    mul-float v4, v4, p4

    const v5, 0x3fb33333    # 1.4f

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 155
    const v0, 0x3d3851ec    # 0.045f

    mul-float v0, v0, p4

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 156
    iget-object v4, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->dashPaint:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/DashPathEffect;

    const/4 v8, 0x2

    new-array v8, v8, [F

    const/4 v10, 0x0

    aput v0, v8, v10

    const v10, 0x3f59999a    # 0.85f

    mul-float v0, v0, v10

    const/4 v10, 0x1

    aput v0, v8, v10

    invoke-direct {v5, v8, v6}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 157
    iget-object v0, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->dashPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v0

    div-float/2addr v0, v3

    .line 158
    new-instance v3, Landroid/graphics/RectF;

    iget v4, v2, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v0

    iget v5, v2, Landroid/graphics/RectF;->top:F

    add-float/2addr v5, v0

    iget v6, v2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v6, v0

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v2, v0

    invoke-direct {v3, v4, v5, v6, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget v2, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRadius:F

    sub-float/2addr v2, v0

    .line 160
    invoke-static {v9, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget v4, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRadius:F

    sub-float/2addr v4, v0

    invoke-static {v9, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v4, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->dashPaint:Landroid/graphics/Paint;

    .line 158
    invoke-virtual {p1, v3, v2, v0, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 161
    return-void

    .line 164
    :cond_89
    const/16 v10, 0x8

    if-gt v4, v10, :cond_a2

    .line 166
    invoke-direct {p0, p1, v2, v0}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->drawShadow(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V

    .line 167
    invoke-direct {p0, p1, v2, v5}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->drawWhiteTile(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V

    .line 168
    const/high16 v5, -0x1000000

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p2

    invoke-direct/range {v0 .. v6}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->drawValue(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIIF)V

    .line 169
    return-void

    .line 172
    :cond_a2
    const/16 v10, 0x40

    const/4 v11, 0x0

    const/high16 v12, -0x1000000

    if-gt v4, v10, :cond_fc

    .line 174
    invoke-direct {p0, p1, v2, v0}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->drawShadow(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V

    .line 175
    invoke-direct {p0, p1, v2, v5}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->drawWhiteTile(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V

    .line 176
    const v0, 0x4009999a    # 2.15f

    mul-float v6, v5, v0

    .line 177
    const v0, 0x3f333333    # 0.7f

    mul-float v5, v5, v0

    const/high16 v0, 0x3fc00000    # 1.5f

    invoke-static {v0, v5}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 178
    div-float v3, v0, v3

    .line 179
    add-float/2addr v3, v6

    .line 180
    iget v5, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRadius:F

    sub-float/2addr v5, v6

    invoke-static {v9, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 181
    iget-object v8, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 182
    iget-object v8, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 183
    iget-object v0, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v11}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 184
    new-instance v0, Landroid/graphics/RectF;

    iget v8, v2, Landroid/graphics/RectF;->left:F

    add-float/2addr v8, v3

    iget v9, v2, Landroid/graphics/RectF;->top:F

    add-float/2addr v9, v3

    iget v10, v2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v10, v3

    iget v11, v2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v11, v3

    invoke-direct {v0, v8, v9, v10, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v5, v5, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 187
    const/high16 v5, -0x1000000

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p2

    invoke-direct/range {v0 .. v6}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->drawValue(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIIF)V

    .line 188
    return-void

    .line 192
    :cond_fc
    iget-object v0, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 193
    iget v0, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRadius:F

    iget-object v3, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v0, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 195
    nop

    .line 196
    const/16 v0, 0x400

    if-lt v4, v0, :cond_154

    .line 198
    const v0, 0x3dcccccd    # 0.1f

    mul-float v0, v0, p4

    .line 199
    const v3, 0x3d23d70a    # 0.04f

    mul-float v3, v3, p4

    const/high16 v5, 0x40400000    # 3.0f

    invoke-static {v5, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 200
    iget-object v5, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->ringRect:Landroid/graphics/RectF;

    iget v6, v2, Landroid/graphics/RectF;->left:F

    add-float/2addr v6, v0

    iget v10, v2, Landroid/graphics/RectF;->top:F

    add-float/2addr v10, v0

    iget v12, v2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v12, v0

    iget v13, v2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v13, v0

    invoke-virtual {v5, v6, v10, v12, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 202
    iget-object v5, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 203
    iget-object v5, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v5, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 204
    iget-object v5, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v5, v11}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 205
    iget-object v5, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->ringRect:Landroid/graphics/RectF;

    iget v6, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRadius:F

    sub-float/2addr v6, v0

    invoke-static {v9, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iget v8, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRadius:F

    sub-float/2addr v8, v0

    .line 206
    invoke-static {v9, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    iget-object v9, v7, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    .line 205
    invoke-virtual {p1, v5, v6, v8, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 207
    add-float/2addr v0, v3

    move v6, v0

    .line 210
    :cond_154
    const/4 v5, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p2

    invoke-direct/range {v0 .. v6}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->drawValue(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIIF)V

    .line 211
    return-void
.end method

.method private drawValue(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIIF)V
    .registers 10

    .line 238
    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p4

    .line 239
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 241
    const p5, 0x3f3d70a4    # 0.74f

    mul-float p5, p5, p3

    const/high16 v0, 0x40000000    # 2.0f

    mul-float p6, p6, v0

    sub-float/2addr p5, p6

    const/high16 p6, 0x41000000    # 8.0f

    invoke-static {p6, p5}, Ljava/lang/Math;->max(FF)F

    move-result p5

    .line 242
    const v1, 0x3ed70a3d    # 0.42f

    mul-float p3, p3, v1

    .line 243
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, p3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 244
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, p4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 245
    cmpl-float v2, v1, p5

    if-lez v2, :cond_40

    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-lez v2, :cond_40

    .line 246
    mul-float p3, p3, p5

    div-float/2addr p3, v1

    .line 247
    cmpg-float p5, p3, p6

    if-gez p5, :cond_3a

    goto :goto_3b

    :cond_3a
    move p6, p3

    .line 248
    :goto_3b
    iget-object p3, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p3, p6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 250
    :cond_40
    iget-object p3, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p3}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p3

    .line 251
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result p5

    .line 252
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result p2

    .line 253
    iget p6, p3, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget p3, p3, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr p6, p3

    div-float/2addr p6, v0

    sub-float/2addr p2, p6

    .line 254
    iget-object p3, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p4, p5, p2, p3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 255
    return-void
.end method

.method private drawWhiteTile(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V
    .registers 6

    .line 221
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 222
    iget v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRadius:F

    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, v0, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 223
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 224
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 225
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 226
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->drawStrokedRounded(Landroid/graphics/Canvas;Landroid/graphics/RectF;F)V

    .line 227
    return-void
.end method

.method private init()V
    .registers 4

    .line 51
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 53
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 54
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 56
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 57
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 59
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 60
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 61
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->textPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-static {v2, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 63
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->dashPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 64
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->dashPaint:Landroid/graphics/Paint;

    const v2, -0x4f4f50

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 65
    iget-object v0, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->dashPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 66
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    .line 99
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 100
    invoke-virtual {p0}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->getWidth()I

    move-result v0

    .line 101
    invoke-virtual {p0}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->getHeight()I

    move-result v1

    .line 102
    if-lez v0, :cond_b1

    if-gtz v1, :cond_11

    goto/16 :goto_b1

    .line 103
    :cond_11
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    .line 104
    const/4 v1, -0x1

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 109
    nop

    .line 110
    nop

    .line 111
    const/high16 v2, 0x40400000    # 3.0f

    sub-float/2addr v0, v2

    .line 112
    const v3, 0x3d0f5c29    # 0.035f

    mul-float v3, v3, v0

    .line 113
    iget-object v4, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    const/high16 v5, -0x1000000

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 114
    new-instance v4, Landroid/graphics/RectF;

    add-float v6, v0, v2

    invoke-direct {v4, v2, v2, v6, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v6, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v3, v3, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 117
    iget-object v4, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 118
    new-instance v1, Landroid/graphics/RectF;

    const/4 v4, 0x0

    invoke-direct {v1, v4, v4, v0, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v4, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 120
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 121
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 122
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 123
    nop

    .line 124
    new-instance v1, Landroid/graphics/RectF;

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float v6, v0, v5

    invoke-direct {v1, v5, v5, v6, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v5, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 129
    const v1, 0x3cb43958    # 0.022f

    mul-float v1, v1, v0

    .line 130
    const v3, 0x3cc49ba6    # 0.024f

    mul-float v3, v3, v0

    .line 131
    const/high16 v5, 0x40800000    # 4.0f

    sub-float/2addr v0, v5

    mul-float v6, v1, v4

    sub-float/2addr v0, v6

    .line 132
    mul-float v2, v2, v3

    sub-float/2addr v0, v2

    div-float/2addr v0, v5

    .line 133
    const v2, 0x3dd70a3d    # 0.105f

    mul-float v2, v2, v0

    iput v2, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRadius:F

    .line 134
    add-float/2addr v1, v4

    .line 135
    add-float/2addr v3, v0

    .line 137
    const/4 v2, 0x0

    const/4 v4, 0x0

    :goto_87
    const/4 v5, 0x4

    if-ge v4, v5, :cond_b0

    .line 138
    const/4 v6, 0x0

    :goto_8b
    if-ge v6, v5, :cond_ad

    .line 139
    int-to-float v7, v6

    mul-float v7, v7, v3

    add-float/2addr v7, v1

    .line 140
    int-to-float v8, v4

    mul-float v8, v8, v3

    add-float/2addr v8, v1

    .line 141
    iget-object v9, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRect:Landroid/graphics/RectF;

    add-float v10, v7, v0

    add-float v11, v8, v0

    invoke-virtual {v9, v7, v8, v10, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 142
    iget-object v7, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->board:[I

    mul-int/lit8 v8, v4, 0x4

    add-int/2addr v8, v6

    aget v7, v7, v8

    iget-object v8, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->tileRect:Landroid/graphics/RectF;

    invoke-direct {p0, p1, v7, v8, v0}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->drawTile(Landroid/graphics/Canvas;ILandroid/graphics/RectF;F)V

    .line 138
    add-int/lit8 v6, v6, 0x1

    goto :goto_8b

    .line 137
    :cond_ad
    add-int/lit8 v4, v4, 0x1

    goto :goto_87

    .line 145
    :cond_b0
    return-void

    .line 102
    :cond_b1
    :goto_b1
    return-void
.end method

.method protected onMeasure(II)V
    .registers 5

    .line 80
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 81
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    .line 82
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p1

    .line 83
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p2

    .line 85
    if-nez p1, :cond_1f

    if-nez p2, :cond_1f

    .line 86
    invoke-virtual {p0}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 p2, 0x43f00000    # 480.0f

    invoke-static {p1, p2}, Lde/telekom/epub/ui/game2048/Game2048Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    goto :goto_2a

    .line 87
    :cond_1f
    if-nez p1, :cond_23

    .line 88
    move v0, v1

    goto :goto_2a

    .line 89
    :cond_23
    if-nez p2, :cond_26

    .line 90
    goto :goto_2a

    .line 92
    :cond_26
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 94
    :goto_2a
    invoke-virtual {p0, v0, v0}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->setMeasuredDimension(II)V

    .line 95
    return-void
.end method

.method public setBoard([I)V
    .registers 6

    .line 69
    const/4 v0, 0x0

    if-nez p1, :cond_e

    .line 70
    const/4 p1, 0x0

    :goto_4
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->board:[I

    array-length v2, v1

    if-ge p1, v2, :cond_22

    aput v0, v1, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    .line 72
    :cond_e
    iget-object v1, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->board:[I

    array-length v1, v1

    array-length v2, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 73
    nop

    :goto_17
    if-ge v0, v1, :cond_22

    iget-object v2, p0, Lde/telekom/epub/ui/game2048/Game2048BoardView;->board:[I

    aget v3, p1, v0

    aput v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    .line 75
    :cond_22
    invoke-virtual {p0}, Lde/telekom/epub/ui/game2048/Game2048BoardView;->invalidate()V

    .line 76
    return-void
.end method
