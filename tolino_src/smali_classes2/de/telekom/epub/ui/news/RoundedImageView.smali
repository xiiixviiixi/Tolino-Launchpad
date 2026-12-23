.class public Lde/telekom/epub/ui/news/RoundedImageView;
.super Landroid/widget/ImageView;
.source "RoundedImageView.java"


# static fields
.field private static final RADIUS_DP:F = 8.0f


# instance fields
.field private aspectHeight:F

.field private aspectWidth:F

.field private final clipPath:Landroid/graphics/Path;

.field private radiusPx:F

.field private final rect:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 25
    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 18
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/news/RoundedImageView;->clipPath:Landroid/graphics/Path;

    .line 19
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/news/RoundedImageView;->rect:Landroid/graphics/RectF;

    .line 26
    invoke-direct {p0}, Lde/telekom/epub/ui/news/RoundedImageView;->init()V

    .line 27
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 30
    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 18
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/news/RoundedImageView;->clipPath:Landroid/graphics/Path;

    .line 19
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/news/RoundedImageView;->rect:Landroid/graphics/RectF;

    .line 31
    invoke-direct {p0}, Lde/telekom/epub/ui/news/RoundedImageView;->init()V

    .line 32
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 35
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 18
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/news/RoundedImageView;->clipPath:Landroid/graphics/Path;

    .line 19
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/news/RoundedImageView;->rect:Landroid/graphics/RectF;

    .line 36
    invoke-direct {p0}, Lde/telekom/epub/ui/news/RoundedImageView;->init()V

    .line 37
    return-void
.end method

.method private init()V
    .registers 3

    .line 40
    invoke-virtual {p0}, Lde/telekom/epub/ui/news/RoundedImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41000000    # 8.0f

    mul-float v0, v0, v1

    iput v0, p0, Lde/telekom/epub/ui/news/RoundedImageView;->radiusPx:F

    .line 41
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/news/RoundedImageView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 42
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 8

    .line 69
    invoke-virtual {p0}, Lde/telekom/epub/ui/news/RoundedImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_a

    .line 70
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 71
    return-void

    .line 73
    :cond_a
    invoke-virtual {p0}, Lde/telekom/epub/ui/news/RoundedImageView;->getWidth()I

    move-result v0

    .line 74
    invoke-virtual {p0}, Lde/telekom/epub/ui/news/RoundedImageView;->getHeight()I

    move-result v1

    .line 75
    if-lez v0, :cond_4a

    if-gtz v1, :cond_17

    goto :goto_4a

    .line 79
    :cond_17
    iget-object v2, p0, Lde/telekom/epub/ui/news/RoundedImageView;->clipPath:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 80
    iget-object v2, p0, Lde/telekom/epub/ui/news/RoundedImageView;->rect:Landroid/graphics/RectF;

    int-to-float v3, v0

    int-to-float v4, v1

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v5, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 81
    iget v2, p0, Lde/telekom/epub/ui/news/RoundedImageView;->radiusPx:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 82
    iget-object v1, p0, Lde/telekom/epub/ui/news/RoundedImageView;->clipPath:Landroid/graphics/Path;

    iget-object v2, p0, Lde/telekom/epub/ui/news/RoundedImageView;->rect:Landroid/graphics/RectF;

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v0, v0, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 83
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 84
    iget-object v0, p0, Lde/telekom/epub/ui/news/RoundedImageView;->clipPath:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 85
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 86
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 87
    return-void

    .line 76
    :cond_4a
    :goto_4a
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 77
    return-void
.end method

.method protected onMeasure(II)V
    .registers 5

    .line 54
    iget v0, p0, Lde/telekom/epub/ui/news/RoundedImageView;->aspectWidth:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_30

    iget v0, p0, Lde/telekom/epub/ui/news/RoundedImageView;->aspectHeight:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_30

    .line 55
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 56
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    .line 57
    if-eqz v0, :cond_30

    if-lez v1, :cond_30

    .line 58
    int-to-float p2, v1

    iget v0, p0, Lde/telekom/epub/ui/news/RoundedImageView;->aspectHeight:F

    mul-float p2, p2, v0

    iget v0, p0, Lde/telekom/epub/ui/news/RoundedImageView;->aspectWidth:F

    div-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 59
    nop

    .line 60
    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 59
    invoke-super {p0, p1, p2}, Landroid/widget/ImageView;->onMeasure(II)V

    .line 61
    return-void

    .line 64
    :cond_30
    invoke-super {p0, p1, p2}, Landroid/widget/ImageView;->onMeasure(II)V

    .line 65
    return-void
.end method

.method public setAspectRatio(FF)V
    .registers 5

    .line 46
    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-lez v1, :cond_12

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_a

    goto :goto_12

    .line 47
    :cond_a
    iput p1, p0, Lde/telekom/epub/ui/news/RoundedImageView;->aspectWidth:F

    .line 48
    iput p2, p0, Lde/telekom/epub/ui/news/RoundedImageView;->aspectHeight:F

    .line 49
    invoke-virtual {p0}, Lde/telekom/epub/ui/news/RoundedImageView;->requestLayout()V

    .line 50
    return-void

    .line 46
    :cond_12
    :goto_12
    return-void
.end method
