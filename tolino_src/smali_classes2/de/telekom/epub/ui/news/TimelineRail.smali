.class final Lde/telekom/epub/ui/news/TimelineRail;
.super Landroid/view/View;
.source "TimelineRail.java"


# instance fields
.field private final paint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 17
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 14
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lde/telekom/epub/ui/news/TimelineRail;->paint:Landroid/graphics/Paint;

    .line 18
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 13

    .line 29
    invoke-virtual {p0}, Lde/telekom/epub/ui/news/TimelineRail;->getHeight()I

    move-result v0

    .line 30
    if-gtz v0, :cond_7

    return-void

    .line 31
    :cond_7
    invoke-virtual {p0}, Lde/telekom/epub/ui/news/TimelineRail;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 32
    const/high16 v2, 0x41400000    # 12.0f

    mul-float v2, v2, v1

    .line 33
    const/high16 v3, 0x40a00000    # 5.0f

    mul-float v3, v3, v1

    .line 34
    nop

    .line 35
    iget-object v4, p0, Lde/telekom/epub/ui/news/TimelineRail;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 36
    iget-object v4, p0, Lde/telekom/epub/ui/news/TimelineRail;->paint:Landroid/graphics/Paint;

    const/high16 v5, -0x1000000

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 37
    iget-object v4, p0, Lde/telekom/epub/ui/news/TimelineRail;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 38
    const/high16 v4, 0x3f800000    # 1.0f

    mul-float v5, v1, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 39
    add-float/2addr v3, v2

    const/high16 v5, 0x40400000    # 3.0f

    mul-float v1, v1, v5

    add-float v7, v3, v1

    .line 40
    int-to-float v9, v0

    cmpg-float v0, v7, v9

    if-gez v0, :cond_4b

    .line 41
    sub-float v6, v2, v4

    add-float v8, v2, v4

    iget-object v10, p0, Lde/telekom/epub/ui/news/TimelineRail;->paint:Landroid/graphics/Paint;

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 43
    :cond_4b
    return-void
.end method

.method protected onMeasure(II)V
    .registers 4

    .line 22
    invoke-virtual {p0}, Lde/telekom/epub/ui/news/TimelineRail;->getSuggestedMinimumWidth()I

    move-result v0

    invoke-static {v0, p1}, Lde/telekom/epub/ui/news/TimelineRail;->resolveSize(II)I

    move-result p1

    .line 23
    const/4 v0, 0x0

    invoke-static {v0, p2}, Lde/telekom/epub/ui/news/TimelineRail;->resolveSize(II)I

    move-result p2

    .line 24
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/news/TimelineRail;->setMeasuredDimension(II)V

    .line 25
    return-void
.end method
