.class final Lde/telekom/epub/ui/news/TimelineDivider;
.super Landroid/view/View;
.source "TimelineDivider.java"


# instance fields
.field private final paint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 7

    .line 15
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 12
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lde/telekom/epub/ui/news/TimelineDivider;->paint:Landroid/graphics/Paint;

    .line 16
    invoke-virtual {p0}, Lde/telekom/epub/ui/news/TimelineDivider;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 17
    const/high16 v2, -0x1000000

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 18
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 19
    const/high16 v2, 0x3f800000    # 1.0f

    mul-float v3, v1, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 20
    new-instance v2, Landroid/graphics/DashPathEffect;

    const/4 v3, 0x2

    new-array v3, v3, [F

    const/high16 v4, 0x40400000    # 3.0f

    mul-float v1, v1, v4

    const/4 v4, 0x0

    aput v1, v3, v4

    aput v1, v3, v0

    const/4 v1, 0x0

    invoke-direct {v2, v3, v1}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 21
    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Lde/telekom/epub/ui/news/TimelineDivider;->setLayerType(ILandroid/graphics/Paint;)V

    .line 22
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 11

    .line 26
    invoke-virtual {p0}, Lde/telekom/epub/ui/news/TimelineDivider;->getWidth()I

    move-result v0

    .line 27
    invoke-virtual {p0}, Lde/telekom/epub/ui/news/TimelineDivider;->getHeight()I

    move-result v1

    .line 28
    if-lez v0, :cond_1c

    if-gtz v1, :cond_d

    goto :goto_1c

    .line 29
    :cond_d
    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float v7, v1, v2

    .line 30
    const/4 v4, 0x0

    int-to-float v6, v0

    iget-object v8, p0, Lde/telekom/epub/ui/news/TimelineDivider;->paint:Landroid/graphics/Paint;

    move-object v3, p1

    move v5, v7

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 31
    return-void

    .line 28
    :cond_1c
    :goto_1c
    return-void
.end method
