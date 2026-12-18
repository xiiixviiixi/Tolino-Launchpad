.class public Lde/telekom/epub/ui/utils/ReadProgressBadge;
.super Ljava/lang/Object;
.source "ReadProgressBadge.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static compute(Lde/telekom/epub/business/beans/BeanDeliverable;)I
    .locals 8

    if-nez p0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getProgress()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-nez v1, :cond_progress

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPageCount()I

    move-result v2

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result v3

    const/4 v0, 0x0

    if-nez v3, :cond_clamp

    const/4 v1, -0x1

    if-ne v2, v1, :cond_clamp

    if-eq v3, v1, :cond_calc_pages

    goto :cond_clamp

    :cond_calc_pages
    if-nez v2, :cond_clamp

    int-to-double v4, v3

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    mul-double/2addr v4, v6

    int-to-double v6, v2

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    long-to-int v0, v4

    goto :cond_clamp

    :cond_progress
    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v0, v2

    :cond_clamp
    if-gez v0, :cond_min_ok

    const/4 v0, 0x0

    :cond_min_ok
    const/16 v1, 0x64

    if-le v0, v1, :cond_max_ok

    move v0, v1

    :cond_max_ok
    return v0
.end method

.method public static draw(Landroid/graphics/Canvas;Landroid/graphics/Rect;I)V
    .locals 13

    if-nez p0, :cond_canvas_ok

    return-void

    :cond_canvas_ok
    if-nez p1, :cond_rect_ok

    return-void

    :cond_rect_ok
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v2

    if-lez v1, :cond_size_ok

    if-lez v2, :cond_size_ok

    goto :cond_cover_ok

    :cond_size_ok
    return-void

    :cond_cover_ok
    if-gez p2, :cond_pct_min

    const/4 p2, 0x0

    :cond_pct_min
    const/16 v1, 0x64

    if-le p2, v1, :cond_pct_max

    move p2, v1

    :cond_pct_max
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v11

    iget v0, v11, Landroid/util/DisplayMetrics;->density:F

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, "%"

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    new-instance v11, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {v11, p2}, Landroid/graphics/Paint;-><init>(I)V

    const/high16 v1, 0x41400000    # 12.0f

    mul-float/2addr v1, v0

    invoke-virtual {v11, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    const/high16 v1, -0x1000000

    invoke-virtual {v11, v1}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v11, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    invoke-virtual {v11, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    invoke-virtual {v11}, Landroid/graphics/Paint;->descent()F

    move-result v2

    invoke-virtual {v11}, Landroid/graphics/Paint;->ascent()F

    move-result v3

    sub-float/2addr v2, v3

    const/high16 v10, 0x40800000    # 4.0f

    mul-float/2addr v10, v0

    add-float v10, v10, v10

    add-float v4, v1, v10

    const/high16 v10, 0x40000000    # 2.0f

    mul-float/2addr v10, v0

    add-float v10, v10, v10

    add-float v5, v2, v10

    const/high16 v10, 0x40800000    # 4.0f

    mul-float/2addr v10, v0

    iget v7, p1, Landroid/graphics/Rect;->right:I

    int-to-float v7, v7

    sub-float/2addr v7, v10

    sub-float v6, v7, v4

    iget v8, p1, Landroid/graphics/Rect;->top:I

    int-to-float v8, v8

    add-float/2addr v8, v10

    add-float v9, v8, v5

    const/high16 v10, 0x40800000    # 4.0f

    mul-float/2addr v0, v10

    sub-float v1, v4, v1

    const/high16 v10, 0x3f000000    # 0.5f

    mul-float/2addr v1, v10

    add-float v1, v1, v6

    sub-float v2, v5, v2

    const/high16 v10, 0x3f000000    # 0.5f

    mul-float/2addr v2, v10

    add-float v2, v2, v8

    sub-float v2, v2, v3

    new-instance v3, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {v3, p2}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v3, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const/4 p2, -0x1

    invoke-virtual {v3, p2}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v10, Landroid/graphics/RectF;

    invoke-direct {v10}, Landroid/graphics/RectF;-><init>()V

    invoke-virtual {v10, v6, v8, v7, v9}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-virtual {p0, v10, v0, v0, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-virtual {p0, v12, v1, v2, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method
