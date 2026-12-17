.class public Lde/telekom/epub/ui/views/MenuSliderSeekbar;
.super Landroid/widget/LinearLayout;
.source "MenuSliderSeekbar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/views/MenuSliderSeekbar$OnMenuSliderSeekbarChangeListener;
    }
.end annotation


# instance fields
.field private centerPosition:I

.field private final context:Landroid/content/Context;

.field private indicatorHeight:I

.field private indicatorWidth:F

.field private seekbarChangeListener:Lde/telekom/epub/ui/views/MenuSliderSeekbar$OnMenuSliderSeekbarChangeListener;

.field private seekbarDrawableCenterHighlight:Landroid/graphics/drawable/Drawable;

.field private seekbarDrawableFirstHighlight:Landroid/graphics/drawable/Drawable;

.field private seekbarDrawableFourthHighlight:Landroid/graphics/drawable/Drawable;

.field private seekbarDrawableLayoutParams:Landroid/view/ViewGroup$LayoutParams;

.field private seekbarDrawableNormal:Landroid/graphics/drawable/Drawable;

.field private seekbarDrawableProgressIndicator:Landroid/graphics/drawable/Drawable;

.field private seekbarDrawableSecondHighlight:Landroid/graphics/drawable/Drawable;

.field private seekbarDrawableThirdHighlight:Landroid/graphics/drawable/Drawable;

.field private seekbarWidth:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 163
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 151
    iput v0, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->centerPosition:I

    .line 164
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->context:Landroid/content/Context;

    .line 165
    invoke-direct {p0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 199
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 151
    iput v0, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->centerPosition:I

    .line 200
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->context:Landroid/content/Context;

    .line 201
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->getParameterFromXml(Landroid/util/AttributeSet;)V

    .line 202
    invoke-direct {p0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->init()V

    return-void
.end method

.method private determineCenterPosition(F)I
    .locals 3

    const/4 v0, 0x0

    .line 212
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v1

    int-to-float v1, v1

    cmpg-float v2, p1, v1

    if-gez v2, :cond_0

    return v0

    .line 217
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 218
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result v2

    int-to-float v2, v2

    cmpl-float v2, p1, v2

    if-lez v2, :cond_1

    return v0

    :cond_1
    sub-float/2addr p1, v1

    .line 222
    iget v1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->indicatorWidth:F

    div-float/2addr p1, v1

    float-to-int p1, p1

    .line 223
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method

.method private getParameterFromXml(Landroid/util/AttributeSet;)V
    .locals 4

    .line 229
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->context:Landroid/content/Context;

    sget-object v1, Lde/telekom/epub/R$styleable;->MenuSliderSeekbar:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 v0, 0x4

    const/4 v1, -0x1

    .line 232
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    if-le v0, v1, :cond_8

    .line 235
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->setSeekbarDrawableNormal(I)V

    const/4 v2, 0x0

    .line 241
    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    if-le v2, v1, :cond_7

    .line 244
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->setSeekbarDrawableCenterHighlight(I)V

    const/4 v2, 0x1

    .line 250
    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    if-le v3, v1, :cond_0

    .line 253
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->setSeekbarDrawableFirstHighlight(I)V

    goto :goto_0

    .line 255
    :cond_0
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->setSeekbarDrawableFirstHighlight(I)V

    :goto_0
    const/4 v3, 0x6

    .line 259
    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    if-le v3, v1, :cond_1

    .line 262
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->setSeekbarDrawableSecondHighlight(I)V

    goto :goto_1

    .line 264
    :cond_1
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->setSeekbarDrawableSecondHighlight(I)V

    :goto_1
    const/4 v3, 0x7

    .line 268
    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    if-le v3, v1, :cond_2

    .line 271
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->setSeekbarDrawableThirdHighlight(I)V

    goto :goto_2

    .line 273
    :cond_2
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->setSeekbarDrawableThirdHighlight(I)V

    :goto_2
    const/4 v3, 0x2

    .line 277
    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    if-le v3, v1, :cond_3

    .line 280
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->setSeekbarDrawableFourthHighlight(I)V

    goto :goto_3

    .line 282
    :cond_3
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->setSeekbarDrawableFourthHighlight(I)V

    :goto_3
    const/4 v3, 0x5

    .line 286
    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    if-le v3, v1, :cond_4

    .line 289
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->setSeekbarDrawableProgressIndicator(I)V

    goto :goto_4

    .line 291
    :cond_4
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->setSeekbarDrawableProgressIndicator(I)V

    :goto_4
    const/16 v0, 0x8

    const/high16 v1, -0x40800000    # -1.0f

    .line 295
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    const/4 v3, 0x3

    .line 297
    invoke-virtual {p1, v3, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v1

    float-to-int v1, v1

    const/4 v3, -0x2

    if-ge v0, v2, :cond_5

    const/4 v0, -0x2

    :cond_5
    if-ge v1, v2, :cond_6

    const/4 v1, -0x2

    .line 305
    :cond_6
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v2, v0, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 307
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->setSeekbarDrawableLayoutParameter(Landroid/view/ViewGroup$LayoutParams;)V

    .line 308
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    .line 246
    :cond_7
    new-instance p1, Landroid/view/InflateException;

    const-string v0, "seekbar_drawable_center_highlight must be specified in xml"

    invoke-direct {p1, v0}, Landroid/view/InflateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 237
    :cond_8
    new-instance p1, Landroid/view/InflateException;

    const-string v0, "seekbar_drawable_normal must be specified in xml"

    invoke-direct {p1, v0}, Landroid/view/InflateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private init()V
    .locals 0

    .line 412
    invoke-direct {p0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->initSeekbar()V

    .line 413
    invoke-direct {p0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->initIndicators()V

    return-void
.end method

.method private initIndicators()V
    .locals 2

    .line 418
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 419
    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableNormal:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 420
    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableLayoutParams:Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, 0x0

    .line 421
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->addView(Landroid/view/View;I)V

    return-void
.end method

.method private initSeekbar()V
    .locals 1

    const/4 v0, 0x0

    .line 426
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->setOrientation(I)V

    return-void
.end method

.method private layoutSeekbarImages()V
    .locals 8

    .line 431
    iget v0, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarWidth:F

    iget v1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->indicatorWidth:F

    div-float v2, v0, v1

    float-to-int v2, v2

    rem-float/2addr v0, v1

    float-to-int v0, v0

    .line 434
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->removeAllViews()V

    const/4 v1, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    .line 437
    new-instance v4, Landroid/widget/ImageView;

    iget-object v5, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 438
    iget-object v5, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableNormal:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 439
    iget-object v5, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableLayoutParams:Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 440
    invoke-virtual {p0, v4, v3}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->addView(Landroid/view/View;I)V

    .line 441
    div-int/lit8 v5, v0, 0x2

    int-to-float v6, v3

    iget v7, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->indicatorWidth:F

    mul-float v6, v6, v7

    float-to-int v6, v6

    add-int/2addr v5, v6

    int-to-float v6, v5

    add-float/2addr v6, v7

    float-to-int v6, v6

    .line 442
    iget v7, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->indicatorHeight:I

    invoke-virtual {v4, v5, v1, v6, v7}, Landroid/widget/ImageView;->layout(IIII)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private resetSeekbarDrawables(I)V
    .locals 3

    const/4 v0, -0x4

    :goto_0
    const/4 v1, 0x5

    if-ge v0, v1, :cond_1

    add-int v1, p1, v0

    const/4 v2, -0x1

    if-le v1, v2, :cond_0

    .line 519
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 520
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iget-object v2, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableNormal:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private setSeekbarDrawables(I)V
    .locals 8

    const/16 v0, 0x9

    new-array v0, v0, [Landroid/graphics/drawable/Drawable;

    .line 674
    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableFourthHighlight:Landroid/graphics/drawable/Drawable;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v3, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableThirdHighlight:Landroid/graphics/drawable/Drawable;

    const/4 v4, 0x1

    aput-object v3, v0, v4

    iget-object v4, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableSecondHighlight:Landroid/graphics/drawable/Drawable;

    const/4 v5, 0x2

    aput-object v4, v0, v5

    iget-object v5, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableFirstHighlight:Landroid/graphics/drawable/Drawable;

    const/4 v6, 0x3

    aput-object v5, v0, v6

    iget-object v6, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableCenterHighlight:Landroid/graphics/drawable/Drawable;

    const/4 v7, 0x4

    aput-object v6, v0, v7

    const/4 v6, 0x5

    aput-object v5, v0, v6

    const/4 v5, 0x6

    aput-object v4, v0, v5

    const/4 v4, 0x7

    aput-object v3, v0, v4

    const/16 v3, 0x8

    aput-object v1, v0, v3

    const/4 v1, -0x4

    :goto_0
    if-ge v1, v6, :cond_1

    add-int v3, p1, v1

    const/4 v4, -0x1

    if-le v3, v4, :cond_0

    .line 681
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 682
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    aget-object v4, v0, v2

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private triggerOnProgressChanged(F)V
    .locals 2

    .line 757
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarChangeListener:Lde/telekom/epub/ui/views/MenuSliderSeekbar$OnMenuSliderSeekbarChangeListener;

    if-eqz v0, :cond_0

    .line 758
    iget v1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarWidth:F

    invoke-interface {v0, v1, p1}, Lde/telekom/epub/ui/views/MenuSliderSeekbar$OnMenuSliderSeekbarChangeListener;->onProgressChanged(FF)V

    :cond_0
    return-void
.end method

.method private triggerOnStartTrackingTouch(F)V
    .locals 2

    .line 764
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarChangeListener:Lde/telekom/epub/ui/views/MenuSliderSeekbar$OnMenuSliderSeekbarChangeListener;

    if-eqz v0, :cond_0

    .line 765
    iget v1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarWidth:F

    invoke-interface {v0, v1, p1}, Lde/telekom/epub/ui/views/MenuSliderSeekbar$OnMenuSliderSeekbarChangeListener;->onStartTrackingTouch(FF)V

    :cond_0
    return-void
.end method

.method private triggerOnStopTrackingTouch(F)V
    .locals 2

    .line 771
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarChangeListener:Lde/telekom/epub/ui/views/MenuSliderSeekbar$OnMenuSliderSeekbarChangeListener;

    if-eqz v0, :cond_0

    .line 772
    iget v1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarWidth:F

    invoke-interface {v0, v1, p1}, Lde/telekom/epub/ui/views/MenuSliderSeekbar$OnMenuSliderSeekbarChangeListener;->onStopTrackingTouch(FF)V

    :cond_0
    return-void
.end method


# virtual methods
.method public clearSeekbar()V
    .locals 1

    .line 207
    iget v0, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->centerPosition:I

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->resetSeekbarDrawables(I)V

    return-void
.end method

.method public getSeekbarDrawableCenterHighlight()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 319
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableCenterHighlight:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getSeekbarDrawableFirstHighlight()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 330
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableFirstHighlight:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getSeekbarDrawableFourthHighlight()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 341
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableFourthHighlight:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getSeekbarDrawableLayoutParameter()Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 352
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableLayoutParams:Landroid/view/ViewGroup$LayoutParams;

    return-object v0
.end method

.method public getSeekbarDrawableNormal()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 363
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableNormal:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getSeekbarDrawableProgressIndicator()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 374
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableProgressIndicator:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getSeekbarDrawableSecondHighlight()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 385
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableSecondHighlight:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getSeekbarDrawableThirdHighlight()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 396
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableThirdHighlight:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getTotalLength()F
    .locals 1

    .line 407
    iget v0, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarWidth:F

    return v0
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 452
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    .line 453
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->getWidth()I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarWidth:F

    const/4 p2, 0x0

    .line 454
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    invoke-virtual {p3}, Landroid/view/View;->getWidth()I

    move-result p3

    int-to-float p3, p3

    iput p3, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->indicatorWidth:F

    .line 455
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p2

    iput p2, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->indicatorHeight:I

    if-eqz p1, :cond_0

    .line 457
    invoke-direct {p0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->layoutSeekbarImages()V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 467
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 468
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_7

    const/4 v3, 0x0

    if-eq v1, v2, :cond_4

    const/4 v4, 0x2

    if-eq v1, v4, :cond_0

    const/4 v4, 0x3

    if-eq v1, v4, :cond_4

    .line 511
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_0
    cmpg-float p1, v0, v3

    if-ltz p1, :cond_3

    .line 481
    iget p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarWidth:F

    cmpl-float p1, v0, p1

    if-lez p1, :cond_1

    goto :goto_0

    .line 485
    :cond_1
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->determineCenterPosition(F)I

    move-result p1

    .line 487
    iget v1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->centerPosition:I

    if-eq p1, v1, :cond_2

    .line 488
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->resetSeekbarDrawables(I)V

    .line 489
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->setSeekbarDrawables(I)V

    .line 490
    iput p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->centerPosition:I

    .line 493
    :cond_2
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->triggerOnProgressChanged(F)V

    :cond_3
    :goto_0
    return v2

    :cond_4
    cmpg-float p1, v0, v3

    if-gez p1, :cond_5

    const/4 v0, 0x0

    goto :goto_1

    .line 501
    :cond_5
    iget p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarWidth:F

    cmpl-float v1, v0, p1

    if-lez v1, :cond_6

    move v0, p1

    .line 504
    :cond_6
    :goto_1
    iget p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->centerPosition:I

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->resetSeekbarDrawables(I)V

    const/4 p1, 0x0

    .line 505
    iput p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->centerPosition:I

    .line 507
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->triggerOnStopTrackingTouch(F)V

    return v2

    .line 471
    :cond_7
    iget p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->centerPosition:I

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->resetSeekbarDrawables(I)V

    .line 473
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->determineCenterPosition(F)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->centerPosition:I

    .line 474
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->setSeekbarDrawables(I)V

    .line 476
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->triggerOnStartTrackingTouch(F)V

    return v2
.end method

.method public setOnMenuSliderSeekbarChangeListener(Lde/telekom/epub/ui/views/MenuSliderSeekbar$OnMenuSliderSeekbarChangeListener;)V
    .locals 0

    .line 533
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarChangeListener:Lde/telekom/epub/ui/views/MenuSliderSeekbar$OnMenuSliderSeekbarChangeListener;

    return-void
.end method

.method public setSeekbarDrawableCenterHighlight(I)V
    .locals 1

    .line 557
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableCenterHighlight:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setSeekbarDrawableCenterHighlight(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 545
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableCenterHighlight:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setSeekbarDrawableFirstHighlight(I)V
    .locals 1

    .line 581
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableFirstHighlight:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setSeekbarDrawableFirstHighlight(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 569
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableFirstHighlight:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setSeekbarDrawableFourthHighlight(I)V
    .locals 1

    .line 605
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableFourthHighlight:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setSeekbarDrawableFourthHighlight(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 593
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableFourthHighlight:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setSeekbarDrawableLayoutParameter(Landroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 618
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableLayoutParams:Landroid/view/ViewGroup$LayoutParams;

    :cond_0
    return-void
.end method

.method public setSeekbarDrawableNormal(I)V
    .locals 1

    .line 643
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableNormal:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setSeekbarDrawableNormal(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 631
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableNormal:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setSeekbarDrawableProgressIndicator(I)V
    .locals 1

    .line 667
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableProgressIndicator:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setSeekbarDrawableProgressIndicator(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 655
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableProgressIndicator:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setSeekbarDrawableSecondHighlight(I)V
    .locals 1

    .line 709
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableSecondHighlight:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setSeekbarDrawableSecondHighlight(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 697
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableSecondHighlight:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setSeekbarDrawableThirdHighlight(I)V
    .locals 1

    .line 733
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableThirdHighlight:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public setSeekbarDrawableThirdHighlight(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 721
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableThirdHighlight:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public showProgress(II)V
    .locals 2

    if-le p1, p2, :cond_0

    return-void

    .line 741
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->centerPosition:I

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->resetSeekbarDrawables(I)V

    const/4 v0, 0x0

    .line 743
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    .line 744
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getRight()I

    move-result v1

    sub-int/2addr v1, v0

    int-to-float v0, v0

    int-to-float p1, p1

    int-to-float p2, p2

    div-float/2addr p1, p2

    int-to-float p2, v1

    mul-float p1, p1, p2

    add-float/2addr v0, p1

    float-to-int p1, v0

    int-to-float p1, p1

    .line 748
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->determineCenterPosition(F)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->centerPosition:I

    const/4 p2, -0x1

    if-le p1, p2, :cond_1

    .line 750
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->getChildCount()I

    move-result p2

    if-ge p1, p2, :cond_1

    .line 751
    iget p1, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->centerPosition:I

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iget-object p2, p0, Lde/telekom/epub/ui/views/MenuSliderSeekbar;->seekbarDrawableProgressIndicator:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    return-void
.end method
