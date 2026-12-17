.class public Lde/telekom/epub/ui/views/MenuSlider;
.super Landroid/widget/LinearLayout;
.source "MenuSlider.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/views/MenuSlider$OnSliderOpenListener;,
        Lde/telekom/epub/ui/views/MenuSlider$OnSliderCloseListener;
    }
.end annotation


# instance fields
.field private allowHandleTap:Z

.field private animateOnHandleClick:Z

.field private attachBottom:Z

.field private attachLeft:Z

.field private content:Landroid/view/View;

.field private contentClickListener:Landroid/view/View$OnClickListener;

.field private contentId:I

.field private final context:Landroid/content/Context;

.field private handle:Landroid/view/View;

.field private handleClickListener:Landroid/view/View$OnClickListener;

.field private handleId:I

.field private handleOffset:I

.field private isMoving:Z

.field private isOpen:Z

.field private isUpdated:Z

.field private isVisible:Z

.field private lastScrollPositionX:I

.field private lastScrollPositionY:I

.field private onSliderCloseListener:Lde/telekom/epub/ui/views/MenuSlider$OnSliderCloseListener;

.field private onSliderOpenListener:Lde/telekom/epub/ui/views/MenuSlider$OnSliderOpenListener;

.field private orientation:I

.field final scale:F

.field private scroller:Landroid/widget/Scroller;

.field private slideDuration:I

.field private slideInterpolator:Landroid/view/animation/Interpolator;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    .line 207
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 151
    iput v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handleOffset:I

    const/4 v1, 0x1

    .line 153
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->attachLeft:Z

    .line 155
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->attachBottom:Z

    const/16 v2, 0x3e8

    .line 157
    iput v2, p0, Lde/telekom/epub/ui/views/MenuSlider;->slideDuration:I

    .line 159
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->allowHandleTap:Z

    .line 160
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->animateOnHandleClick:Z

    .line 163
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->isVisible:Z

    .line 169
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->isUpdated:Z

    .line 208
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSlider;->context:Landroid/content/Context;

    .line 209
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lde/telekom/epub/ui/views/MenuSlider;->scale:F

    .line 210
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/views/MenuSlider;->getParameterFromXml(Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/views/MenuSlider;)Landroid/view/View$OnClickListener;
    .locals 0

    .line 104
    iget-object p0, p0, Lde/telekom/epub/ui/views/MenuSlider;->contentClickListener:Landroid/view/View$OnClickListener;

    return-object p0
.end method

.method private getParameterFromXml(Landroid/util/AttributeSet;)V
    .locals 3

    .line 349
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->context:Landroid/content/Context;

    sget-object v1, Lde/telekom/epub/R$styleable;->MenuSlider:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 v0, 0x5

    const/4 v1, -0x1

    .line 352
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handleId:I

    const/4 v0, 0x4

    .line 355
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->contentId:I

    const/4 v0, 0x6

    const/4 v2, 0x0

    .line 358
    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    .line 359
    iput v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handleOffset:I

    const/4 v0, 0x0

    const/4 v2, 0x1

    .line 362
    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->allowHandleTap:Z

    .line 363
    invoke-virtual {p1, v2, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->animateOnHandleClick:Z

    const/4 v0, 0x3

    .line 366
    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->attachLeft:Z

    const/4 v0, 0x2

    .line 367
    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->attachBottom:Z

    const/4 v0, 0x7

    const/16 v2, 0x3e8

    .line 370
    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSlider;->setSlideDuration(I)V

    const/16 v0, 0x8

    .line 374
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    if-le v0, v1, :cond_0

    .line 376
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSlider;->setSlideInterpolator(I)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 378
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSlider;->setSlideInterpolator(Landroid/view/animation/Interpolator;)V

    .line 381
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getOrientation()I

    move-result v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSlider;->setOrientation(I)V

    .line 382
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private init()V
    .locals 3

    .line 464
    iget v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handleId:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSlider;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    .line 465
    iget v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->contentId:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSlider;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->content:Landroid/view/View;

    .line 467
    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    if-eqz v1, :cond_9

    if-eqz v0, :cond_9

    .line 471
    invoke-virtual {v1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 472
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->content:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/ui/views/MenuSlider$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/views/MenuSlider$1;-><init>(Lde/telekom/epub/ui/views/MenuSlider;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 482
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->removeAllViews()V

    .line 484
    iget v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->orientation:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    .line 485
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->attachBottom:Z

    if-eqz v0, :cond_0

    .line 486
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/views/MenuSlider;->addView(Landroid/view/View;I)V

    .line 487
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->content:Landroid/view/View;

    invoke-virtual {p0, v0, v2}, Lde/telekom/epub/ui/views/MenuSlider;->addView(Landroid/view/View;I)V

    goto :goto_0

    .line 489
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->content:Landroid/view/View;

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/views/MenuSlider;->addView(Landroid/view/View;I)V

    .line 490
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {p0, v0, v2}, Lde/telekom/epub/ui/views/MenuSlider;->addView(Landroid/view/View;I)V

    goto :goto_0

    :cond_1
    if-nez v0, :cond_3

    .line 493
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->attachLeft:Z

    if-eqz v0, :cond_2

    .line 494
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->content:Landroid/view/View;

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/views/MenuSlider;->addView(Landroid/view/View;I)V

    .line 495
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {p0, v0, v2}, Lde/telekom/epub/ui/views/MenuSlider;->addView(Landroid/view/View;I)V

    goto :goto_0

    .line 497
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/views/MenuSlider;->addView(Landroid/view/View;I)V

    .line 498
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->content:Landroid/view/View;

    invoke-virtual {p0, v0, v2}, Lde/telekom/epub/ui/views/MenuSlider;->addView(Landroid/view/View;I)V

    .line 501
    :cond_3
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->invalidate()V

    .line 503
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->isVisible:Z

    if-eqz v0, :cond_5

    .line 504
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->isOpen:Z

    if-nez v0, :cond_4

    .line 505
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->closeMenuSlider()V

    goto :goto_1

    .line 507
    :cond_4
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->openMenuSlider()V

    goto :goto_1

    .line 510
    :cond_5
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->hideMenuSlider()V

    .line 513
    :goto_1
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->isUpdated:Z

    if-eqz v0, :cond_8

    .line 514
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->isUpdated:Z

    .line 515
    iget v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->lastScrollPositionX:I

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    .line 516
    iget v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->lastScrollPositionY:I

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getHeight()I

    move-result v2

    sub-int/2addr v1, v2

    if-gtz v0, :cond_7

    if-gtz v1, :cond_7

    .line 518
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/views/MenuSlider;->scrollTo(II)V

    .line 519
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->invalidate()V

    .line 520
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->isOpen:Z

    if-nez v0, :cond_6

    .line 521
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->closeMenuSlider()V

    goto :goto_2

    .line 523
    :cond_6
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->openMenuSliderAnimated()V

    .line 526
    :cond_7
    :goto_2
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->isVisible:Z

    if-nez v0, :cond_8

    .line 527
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->hideMenuSlider()V

    :cond_8
    return-void

    .line 468
    :cond_9
    new-instance v0, Landroid/view/InflateException;

    const-string v1, "the handle or the content couldn\'t be found in xml"

    invoke-direct {v0, v1}, Landroid/view/InflateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private setIsOpen(Z)V
    .locals 2

    .line 782
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/MenuSlider;->isOpen:Z

    .line 783
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    instance-of v1, v0, Lde/telekom/epub/ui/views/MenuSliderHandle;

    if-eqz v1, :cond_0

    .line 784
    check-cast v0, Lde/telekom/epub/ui/views/MenuSliderHandle;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/MenuSliderHandle;->toggleIndicator(Z)V

    :cond_0
    return-void
.end method

.method private setIsVisible(Z)V
    .locals 0

    .line 790
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/MenuSlider;->isVisible:Z

    return-void
.end method

.method private triggerOnSliderClosed()V
    .locals 1

    .line 954
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->onSliderCloseListener:Lde/telekom/epub/ui/views/MenuSlider$OnSliderCloseListener;

    if-nez v0, :cond_0

    return-void

    .line 957
    :cond_0
    invoke-interface {v0}, Lde/telekom/epub/ui/views/MenuSlider$OnSliderCloseListener;->onSliderClosed()V

    return-void
.end method

.method private triggerOnSliderOpen()V
    .locals 1

    .line 962
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->onSliderOpenListener:Lde/telekom/epub/ui/views/MenuSlider$OnSliderOpenListener;

    if-nez v0, :cond_0

    return-void

    .line 965
    :cond_0
    invoke-interface {v0}, Lde/telekom/epub/ui/views/MenuSlider$OnSliderOpenListener;->onSliderOpen()V

    return-void
.end method


# virtual methods
.method public animateToggle()V
    .locals 1

    .line 218
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->isOpen:Z

    if-eqz v0, :cond_0

    .line 219
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->closeMenuSliderAnimated()V

    goto :goto_0

    .line 221
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->openMenuSliderAnimated()V

    :goto_0
    return-void
.end method

.method public animateToggleVisibility()V
    .locals 1

    .line 230
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->isVisible:Z

    if-eqz v0, :cond_0

    .line 231
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->hideMenuSliderAnimated()V

    goto :goto_0

    .line 233
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->showMenuSliderAnimated()V

    :goto_0
    return-void
.end method

.method public closeMenuSlider()V
    .locals 3

    .line 242
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 243
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    .line 245
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->orientation:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2

    .line 246
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->attachBottom:Z

    if-eqz v0, :cond_1

    .line 247
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v0

    iget v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->handleOffset:I

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v2, v0}, Lde/telekom/epub/ui/views/MenuSlider;->scrollTo(II)V

    goto :goto_0

    .line 249
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    iget v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->handleOffset:I

    add-int/2addr v0, v1

    invoke-virtual {p0, v2, v0}, Lde/telekom/epub/ui/views/MenuSlider;->scrollTo(II)V

    goto :goto_0

    :cond_2
    if-nez v0, :cond_4

    .line 252
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->attachLeft:Z

    if-eqz v0, :cond_3

    .line 253
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    iget v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->handleOffset:I

    add-int/2addr v0, v1

    invoke-virtual {p0, v0, v2}, Lde/telekom/epub/ui/views/MenuSlider;->scrollTo(II)V

    goto :goto_0

    .line 255
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    iget v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->handleOffset:I

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0, v2}, Lde/telekom/epub/ui/views/MenuSlider;->scrollTo(II)V

    .line 258
    :cond_4
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->invalidate()V

    .line 259
    invoke-direct {p0}, Lde/telekom/epub/ui/views/MenuSlider;->triggerOnSliderClosed()V

    .line 260
    invoke-direct {p0, v2}, Lde/telekom/epub/ui/views/MenuSlider;->setIsOpen(Z)V

    return-void
.end method

.method public closeMenuSliderAnimated()V
    .locals 13

    .line 268
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 269
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    .line 271
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->orientation:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 272
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->attachBottom:Z

    if-eqz v0, :cond_1

    .line 273
    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    const/4 v2, 0x0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollY()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollY()I

    move-result v0

    neg-int v0, v0

    iget-object v5, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getBottom()I

    move-result v5

    add-int/2addr v0, v5

    iget v5, p0, Lde/telekom/epub/ui/views/MenuSlider;->handleOffset:I

    sub-int/2addr v0, v5

    .line 274
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getHeight()I

    move-result v5

    sub-int v5, v0, v5

    iget v6, p0, Lde/telekom/epub/ui/views/MenuSlider;->slideDuration:I

    .line 273
    invoke-virtual/range {v1 .. v6}, Landroid/widget/Scroller;->startScroll(IIIII)V

    goto :goto_0

    .line 276
    :cond_1
    iget-object v7, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    const/4 v8, 0x0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollY()I

    move-result v9

    const/4 v10, 0x0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollY()I

    move-result v0

    neg-int v0, v0

    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    add-int/2addr v0, v1

    iget v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->handleOffset:I

    add-int v11, v0, v1

    iget v12, p0, Lde/telekom/epub/ui/views/MenuSlider;->slideDuration:I

    invoke-virtual/range {v7 .. v12}, Landroid/widget/Scroller;->startScroll(IIIII)V

    goto :goto_0

    :cond_2
    if-nez v0, :cond_4

    .line 279
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->attachLeft:Z

    if-eqz v0, :cond_3

    .line 280
    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollX()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollX()I

    move-result v0

    neg-int v0, v0

    iget-object v4, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v4

    add-int/2addr v0, v4

    iget v4, p0, Lde/telekom/epub/ui/views/MenuSlider;->handleOffset:I

    add-int/2addr v4, v0

    const/4 v5, 0x0

    iget v6, p0, Lde/telekom/epub/ui/views/MenuSlider;->slideDuration:I

    invoke-virtual/range {v1 .. v6}, Landroid/widget/Scroller;->startScroll(IIIII)V

    goto :goto_0

    .line 282
    :cond_3
    iget-object v7, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollX()I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollX()I

    move-result v0

    neg-int v0, v0

    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getRight()I

    move-result v1

    add-int/2addr v0, v1

    iget v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->handleOffset:I

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getWidth()I

    move-result v1

    sub-int v10, v0, v1

    const/4 v11, 0x0

    iget v12, p0, Lde/telekom/epub/ui/views/MenuSlider;->slideDuration:I

    invoke-virtual/range {v7 .. v12}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 286
    :cond_4
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->invalidate()V

    const/4 v0, 0x0

    .line 287
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/views/MenuSlider;->setIsOpen(Z)V

    return-void
.end method

.method public computeScroll()V
    .locals 2

    .line 296
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 297
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->isMoving:Z

    .line 298
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrX()I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->getCurrY()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/views/MenuSlider;->scrollTo(II)V

    .line 299
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->invalidate()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 301
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->isMoving:Z

    .line 302
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->isOpen:Z

    if-eqz v0, :cond_1

    .line 303
    invoke-direct {p0}, Lde/telekom/epub/ui/views/MenuSlider;->triggerOnSliderOpen()V

    goto :goto_0

    .line 305
    :cond_1
    invoke-direct {p0}, Lde/telekom/epub/ui/views/MenuSlider;->triggerOnSliderClosed()V

    .line 308
    :goto_0
    invoke-super {p0}, Landroid/widget/LinearLayout;->computeScroll()V

    return-void
.end method

.method public getContent()Landroid/view/View;
    .locals 1

    .line 319
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->content:Landroid/view/View;

    return-object v0
.end method

.method public getHandle()Landroid/view/View;
    .locals 1

    .line 330
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    return-object v0
.end method

.method public getHandleOffset()I
    .locals 1

    .line 342
    iget v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handleOffset:I

    return v0
.end method

.method public getSlideDuration()I
    .locals 1

    .line 394
    iget v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->slideDuration:I

    return v0
.end method

.method public getSlideInterpolator()Landroid/view/animation/Interpolator;
    .locals 1

    .line 406
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->slideInterpolator:Landroid/view/animation/Interpolator;

    return-object v0
.end method

.method public hideMenuSlider()V
    .locals 3

    .line 414
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 415
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    .line 417
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->orientation:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2

    .line 418
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->attachBottom:Z

    if-eqz v0, :cond_1

    .line 419
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v2, v0}, Lde/telekom/epub/ui/views/MenuSlider;->scrollTo(II)V

    goto :goto_0

    .line 421
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v0

    invoke-virtual {p0, v2, v0}, Lde/telekom/epub/ui/views/MenuSlider;->scrollTo(II)V

    goto :goto_0

    :cond_2
    if-nez v0, :cond_4

    .line 424
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->attachLeft:Z

    if-eqz v0, :cond_3

    .line 425
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    invoke-virtual {p0, v0, v2}, Lde/telekom/epub/ui/views/MenuSlider;->scrollTo(II)V

    goto :goto_0

    .line 427
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0, v2}, Lde/telekom/epub/ui/views/MenuSlider;->scrollTo(II)V

    .line 430
    :cond_4
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->invalidate()V

    .line 431
    invoke-direct {p0}, Lde/telekom/epub/ui/views/MenuSlider;->triggerOnSliderClosed()V

    .line 432
    invoke-direct {p0, v2}, Lde/telekom/epub/ui/views/MenuSlider;->setIsOpen(Z)V

    .line 433
    invoke-direct {p0, v2}, Lde/telekom/epub/ui/views/MenuSlider;->setIsVisible(Z)V

    return-void
.end method

.method public hideMenuSliderAnimated()V
    .locals 13

    .line 441
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 442
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    .line 444
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->orientation:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 445
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->attachBottom:Z

    if-eqz v0, :cond_1

    .line 446
    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    const/4 v2, 0x0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollY()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollY()I

    move-result v0

    neg-int v0, v0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getHeight()I

    move-result v5

    sub-int v5, v0, v5

    iget v6, p0, Lde/telekom/epub/ui/views/MenuSlider;->slideDuration:I

    invoke-virtual/range {v1 .. v6}, Landroid/widget/Scroller;->startScroll(IIIII)V

    goto :goto_0

    .line 448
    :cond_1
    iget-object v7, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    const/4 v8, 0x0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollY()I

    move-result v9

    const/4 v10, 0x0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollY()I

    move-result v0

    neg-int v0, v0

    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getBottom()I

    move-result v1

    add-int v11, v0, v1

    iget v12, p0, Lde/telekom/epub/ui/views/MenuSlider;->slideDuration:I

    invoke-virtual/range {v7 .. v12}, Landroid/widget/Scroller;->startScroll(IIIII)V

    goto :goto_0

    :cond_2
    if-nez v0, :cond_4

    .line 451
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->attachLeft:Z

    if-eqz v0, :cond_3

    .line 452
    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollX()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollX()I

    move-result v0

    neg-int v0, v0

    iget-object v4, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getRight()I

    move-result v4

    add-int/2addr v4, v0

    const/4 v5, 0x0

    iget v6, p0, Lde/telekom/epub/ui/views/MenuSlider;->slideDuration:I

    invoke-virtual/range {v1 .. v6}, Landroid/widget/Scroller;->startScroll(IIIII)V

    goto :goto_0

    .line 454
    :cond_3
    iget-object v7, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollX()I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollX()I

    move-result v0

    neg-int v0, v0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getWidth()I

    move-result v1

    sub-int v10, v0, v1

    const/4 v11, 0x0

    iget v12, p0, Lde/telekom/epub/ui/views/MenuSlider;->slideDuration:I

    invoke-virtual/range {v7 .. v12}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 457
    :cond_4
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->invalidate()V

    const/4 v0, 0x0

    .line 458
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/views/MenuSlider;->setIsOpen(Z)V

    .line 459
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/views/MenuSlider;->setIsVisible(Z)V

    return-void
.end method

.method public isAllowHandleTap()Z
    .locals 1

    .line 541
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->allowHandleTap:Z

    return v0
.end method

.method public isAnimateOnHandleClick()Z
    .locals 1

    .line 554
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->animateOnHandleClick:Z

    return v0
.end method

.method public isMoving()Z
    .locals 1

    .line 564
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->isMoving:Z

    return v0
.end method

.method public isOpen()Z
    .locals 1

    .line 574
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->isOpen:Z

    return v0
.end method

.method public isVisible()Z
    .locals 1

    .line 584
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->isVisible:Z

    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 593
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->allowHandleTap:Z

    if-eqz v0, :cond_3

    .line 594
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->animateOnHandleClick:Z

    if-eqz v0, :cond_1

    .line 595
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->isOpen:Z

    if-eqz v0, :cond_0

    .line 596
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->closeMenuSliderAnimated()V

    goto :goto_0

    .line 598
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->openMenuSliderAnimated()V

    goto :goto_0

    .line 601
    :cond_1
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->isOpen:Z

    if-eqz v0, :cond_2

    .line 602
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->closeMenuSlider()V

    goto :goto_0

    .line 604
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->openMenuSlider()V

    .line 608
    :cond_3
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handleClickListener:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_4

    .line 609
    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_4
    return-void
.end method

.method public onContentChanged()V
    .locals 2

    .line 618
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollX()I

    move-result v1

    sub-int/2addr v0, v1

    iput v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->lastScrollPositionX:I

    .line 619
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollY()I

    move-result v1

    sub-int/2addr v0, v1

    iput v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->lastScrollPositionY:I

    const/4 v0, 0x1

    .line 620
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->isUpdated:Z

    .line 621
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->content:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 622
    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    :cond_0
    return-void
.end method

.method public onHandleChanged()V
    .locals 2

    .line 631
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollX()I

    move-result v1

    sub-int/2addr v0, v1

    iput v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->lastScrollPositionX:I

    .line 632
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollY()I

    move-result v1

    sub-int/2addr v0, v1

    iput v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->lastScrollPositionY:I

    const/4 v0, 0x1

    .line 633
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->isUpdated:Z

    .line 634
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 635
    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    :cond_0
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 645
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    .line 646
    invoke-direct {p0}, Lde/telekom/epub/ui/views/MenuSlider;->init()V

    return-void
.end method

.method public openMenuSlider()V
    .locals 1

    .line 654
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 655
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    :cond_0
    const/4 v0, 0x0

    .line 657
    invoke-virtual {p0, v0, v0}, Lde/telekom/epub/ui/views/MenuSlider;->scrollTo(II)V

    .line 658
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->invalidate()V

    .line 659
    invoke-direct {p0}, Lde/telekom/epub/ui/views/MenuSlider;->triggerOnSliderOpen()V

    const/4 v0, 0x1

    .line 660
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/views/MenuSlider;->setIsOpen(Z)V

    return-void
.end method

.method public openMenuSliderAnimated()V
    .locals 7

    .line 668
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 669
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    .line 671
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollX()I

    move-result v2

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollY()I

    move-result v3

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollX()I

    move-result v0

    neg-int v4, v0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollY()I

    move-result v0

    neg-int v5, v0

    iget v6, p0, Lde/telekom/epub/ui/views/MenuSlider;->slideDuration:I

    invoke-virtual/range {v1 .. v6}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 672
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->invalidate()V

    const/4 v0, 0x1

    .line 673
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/views/MenuSlider;->setIsOpen(Z)V

    return-void
.end method

.method public setAllowHandleTap(Z)V
    .locals 0

    .line 686
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/MenuSlider;->allowHandleTap:Z

    return-void
.end method

.method public setAnimateOnHandleClick(Z)V
    .locals 0

    .line 700
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/MenuSlider;->animateOnHandleClick:Z

    return-void
.end method

.method public setContent(Landroid/view/View;)V
    .locals 1

    .line 712
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/MenuSlider;->indexOfChild(Landroid/view/View;)I

    move-result v0

    .line 713
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSlider;->content:Landroid/view/View;

    .line 714
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSlider;->removeViewAt(I)V

    .line 715
    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/views/MenuSlider;->addView(Landroid/view/View;I)V

    .line 716
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->invalidate()V

    .line 717
    iget-boolean p1, p0, Lde/telekom/epub/ui/views/MenuSlider;->isOpen:Z

    if-nez p1, :cond_0

    .line 718
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->closeMenuSlider()V

    goto :goto_0

    .line 720
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->openMenuSliderAnimated()V

    :goto_0
    return-void
.end method

.method public setContentClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 732
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSlider;->contentClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public setHandle(Landroid/view/View;)V
    .locals 1

    .line 744
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/MenuSlider;->indexOfChild(Landroid/view/View;)I

    move-result v0

    .line 745
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    .line 746
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSlider;->removeViewAt(I)V

    .line 747
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/views/MenuSlider;->addView(Landroid/view/View;I)V

    .line 748
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->invalidate()V

    .line 749
    iget-boolean p1, p0, Lde/telekom/epub/ui/views/MenuSlider;->isOpen:Z

    if-nez p1, :cond_0

    .line 750
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->closeMenuSliderAnimated()V

    goto :goto_0

    .line 752
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->openMenuSliderAnimated()V

    :goto_0
    return-void
.end method

.method public setHandleClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 764
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSlider;->handleClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public setHandleOffset(I)V
    .locals 1

    int-to-float p1, p1

    .line 777
    iget v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->scale:F

    mul-float p1, p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    iput p1, p0, Lde/telekom/epub/ui/views/MenuSlider;->handleOffset:I

    return-void
.end method

.method public setOnSliderCloseListener(Lde/telekom/epub/ui/views/MenuSlider$OnSliderCloseListener;)V
    .locals 0

    .line 801
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSlider;->onSliderCloseListener:Lde/telekom/epub/ui/views/MenuSlider$OnSliderCloseListener;

    return-void
.end method

.method public setOnSliderOpenListener(Lde/telekom/epub/ui/views/MenuSlider$OnSliderOpenListener;)V
    .locals 0

    .line 812
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSlider;->onSliderOpenListener:Lde/telekom/epub/ui/views/MenuSlider$OnSliderOpenListener;

    return-void
.end method

.method public setOrientation(I)V
    .locals 0

    .line 821
    iput p1, p0, Lde/telekom/epub/ui/views/MenuSlider;->orientation:I

    .line 822
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-void
.end method

.method public setSlideDuration(I)V
    .locals 0

    if-lez p1, :cond_0

    .line 836
    iput p1, p0, Lde/telekom/epub/ui/views/MenuSlider;->slideDuration:I

    :cond_0
    return-void
.end method

.method public setSlideInterpolator(I)V
    .locals 2

    const/4 v0, -0x1

    if-le p1, v0, :cond_0

    .line 851
    new-instance v0, Landroid/view/animation/LayoutAnimationController;

    new-instance v1, Lde/telekom/epub/ui/views/MenuSlider$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/views/MenuSlider$2;-><init>(Lde/telekom/epub/ui/views/MenuSlider;)V

    invoke-direct {v0, v1}, Landroid/view/animation/LayoutAnimationController;-><init>(Landroid/view/animation/Animation;)V

    .line 853
    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->context:Landroid/content/Context;

    invoke-virtual {v0, v1, p1}, Landroid/view/animation/LayoutAnimationController;->setInterpolator(Landroid/content/Context;I)V

    .line 854
    invoke-virtual {v0}, Landroid/view/animation/LayoutAnimationController;->getInterpolator()Landroid/view/animation/Interpolator;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSlider;->slideInterpolator:Landroid/view/animation/Interpolator;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 856
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSlider;->slideInterpolator:Landroid/view/animation/Interpolator;

    .line 858
    :goto_0
    new-instance p1, Landroid/widget/Scroller;

    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->context:Landroid/content/Context;

    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->slideInterpolator:Landroid/view/animation/Interpolator;

    invoke-direct {p1, v0, v1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    return-void
.end method

.method public setSlideInterpolator(Landroid/view/animation/Interpolator;)V
    .locals 2

    .line 872
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSlider;->slideInterpolator:Landroid/view/animation/Interpolator;

    .line 873
    new-instance v0, Landroid/widget/Scroller;

    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSlider;->context:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    return-void
.end method

.method public showMenuSlider()V
    .locals 4

    .line 881
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 882
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    .line 884
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->orientation:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2

    .line 885
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->attachBottom:Z

    if-eqz v0, :cond_1

    .line 886
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v0

    iget v3, p0, Lde/telekom/epub/ui/views/MenuSlider;->handleOffset:I

    add-int/2addr v0, v3

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getHeight()I

    move-result v3

    sub-int/2addr v0, v3

    invoke-virtual {p0, v2, v0}, Lde/telekom/epub/ui/views/MenuSlider;->scrollTo(II)V

    goto :goto_0

    .line 888
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    iget v3, p0, Lde/telekom/epub/ui/views/MenuSlider;->handleOffset:I

    sub-int/2addr v0, v3

    invoke-virtual {p0, v2, v0}, Lde/telekom/epub/ui/views/MenuSlider;->scrollTo(II)V

    goto :goto_0

    :cond_2
    if-nez v0, :cond_4

    .line 891
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->attachLeft:Z

    if-eqz v0, :cond_3

    .line 892
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    iget v3, p0, Lde/telekom/epub/ui/views/MenuSlider;->handleOffset:I

    add-int/2addr v0, v3

    invoke-virtual {p0, v0, v2}, Lde/telekom/epub/ui/views/MenuSlider;->scrollTo(II)V

    goto :goto_0

    .line 894
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    iget v3, p0, Lde/telekom/epub/ui/views/MenuSlider;->handleOffset:I

    add-int/2addr v0, v3

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getWidth()I

    move-result v3

    sub-int/2addr v0, v3

    invoke-virtual {p0, v0, v2}, Lde/telekom/epub/ui/views/MenuSlider;->scrollTo(II)V

    .line 897
    :cond_4
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->invalidate()V

    .line 898
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/views/MenuSlider;->setIsVisible(Z)V

    return-void
.end method

.method public showMenuSliderAnimated()V
    .locals 14

    .line 906
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 907
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    .line 909
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->orientation:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 910
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->attachBottom:Z

    if-eqz v0, :cond_1

    .line 911
    iget-object v2, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    const/4 v3, 0x0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollY()I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollY()I

    move-result v0

    neg-int v0, v0

    iget-object v6, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v6

    add-int/2addr v0, v6

    iget v6, p0, Lde/telekom/epub/ui/views/MenuSlider;->handleOffset:I

    sub-int/2addr v0, v6

    .line 912
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getHeight()I

    move-result v6

    sub-int v6, v0, v6

    iget v7, p0, Lde/telekom/epub/ui/views/MenuSlider;->slideDuration:I

    .line 911
    invoke-virtual/range {v2 .. v7}, Landroid/widget/Scroller;->startScroll(IIIII)V

    goto :goto_0

    .line 914
    :cond_1
    iget-object v8, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    const/4 v9, 0x0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollY()I

    move-result v10

    const/4 v11, 0x0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollY()I

    move-result v0

    neg-int v0, v0

    iget-object v2, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v2

    add-int/2addr v0, v2

    iget v2, p0, Lde/telekom/epub/ui/views/MenuSlider;->handleOffset:I

    add-int v12, v0, v2

    iget v13, p0, Lde/telekom/epub/ui/views/MenuSlider;->slideDuration:I

    invoke-virtual/range {v8 .. v13}, Landroid/widget/Scroller;->startScroll(IIIII)V

    goto :goto_0

    :cond_2
    if-nez v0, :cond_4

    .line 917
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->attachLeft:Z

    if-eqz v0, :cond_3

    .line 918
    iget-object v2, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollX()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollX()I

    move-result v0

    neg-int v0, v0

    iget-object v5, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getLeft()I

    move-result v5

    add-int/2addr v0, v5

    iget v5, p0, Lde/telekom/epub/ui/views/MenuSlider;->handleOffset:I

    add-int/2addr v5, v0

    const/4 v6, 0x0

    iget v7, p0, Lde/telekom/epub/ui/views/MenuSlider;->slideDuration:I

    invoke-virtual/range {v2 .. v7}, Landroid/widget/Scroller;->startScroll(IIIII)V

    goto :goto_0

    .line 920
    :cond_3
    iget-object v8, p0, Lde/telekom/epub/ui/views/MenuSlider;->scroller:Landroid/widget/Scroller;

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollX()I

    move-result v9

    const/4 v10, 0x0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getScrollX()I

    move-result v0

    neg-int v0, v0

    iget-object v2, p0, Lde/telekom/epub/ui/views/MenuSlider;->handle:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result v2

    add-int/2addr v0, v2

    iget v2, p0, Lde/telekom/epub/ui/views/MenuSlider;->handleOffset:I

    sub-int/2addr v0, v2

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->getWidth()I

    move-result v2

    sub-int v11, v0, v2

    const/4 v12, 0x0

    iget v13, p0, Lde/telekom/epub/ui/views/MenuSlider;->slideDuration:I

    invoke-virtual/range {v8 .. v13}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 924
    :cond_4
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->invalidate()V

    .line 925
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/views/MenuSlider;->setIsVisible(Z)V

    return-void
.end method

.method public toggle()V
    .locals 1

    .line 933
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->isOpen:Z

    if-eqz v0, :cond_0

    .line 934
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->closeMenuSlider()V

    goto :goto_0

    .line 936
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->openMenuSlider()V

    :goto_0
    return-void
.end method

.method public toggleVisibility()V
    .locals 1

    .line 945
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/MenuSlider;->isVisible:Z

    if-eqz v0, :cond_0

    .line 946
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->hideMenuSlider()V

    goto :goto_0

    .line 948
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSlider;->showMenuSlider()V

    :goto_0
    return-void
.end method

.method public wasHit(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 970
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 971
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSlider;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 972
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {v0, v1, p1}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
