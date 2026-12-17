.class public Lde/telekom/epub/ui/views/VerticalScrollView;
.super Landroid/widget/LinearLayout;
.source "VerticalScrollView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/views/VerticalScrollView$OnVerticalScrollChangedListener;
    }
.end annotation


# static fields
.field private static final CLICK_THRESHOLD:F = 30.0f

.field private static final INVALIDE_MOTION_Y:I = -0x1


# instance fields
.field private firstMotionY:F

.field private lastMotionY:F

.field private lastScrollToY:I

.field private onVerticalScrollChangedListener:Lde/telekom/epub/ui/views/VerticalScrollView$OnVerticalScrollChangedListener;

.field private screenScroller:Landroid/widget/Scroller;

.field private scrollOffsetBottom:I

.field private scrollOffsetTop:I

.field private velocityTracker:Landroid/view/VelocityTracker;

.field private viewHeight:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 48
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 30
    iput-object v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->velocityTracker:Landroid/view/VelocityTracker;

    const/high16 v0, -0x40800000    # -1.0f

    .line 32
    iput v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->lastMotionY:F

    .line 36
    iput v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->firstMotionY:F

    .line 49
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/VerticalScrollView;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 54
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 30
    iput-object v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->velocityTracker:Landroid/view/VelocityTracker;

    const/high16 v0, -0x40800000    # -1.0f

    .line 32
    iput v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->lastMotionY:F

    .line 36
    iput v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->firstMotionY:F

    .line 55
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/views/VerticalScrollView;->getParameterFromXml(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 56
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/VerticalScrollView;->init(Landroid/content/Context;)V

    return-void
.end method

.method private getParameterFromXml(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 82
    sget-object v0, Lde/telekom/epub/R$styleable;->VerticalScrollView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x1

    const/4 v0, 0x0

    .line 84
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    float-to-int p2, p2

    iput p2, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->scrollOffsetTop:I

    const/4 p2, 0x0

    .line 86
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    float-to-int p2, p2

    iput p2, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->scrollOffsetBottom:I

    .line 88
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private getViewHeight()V
    .locals 1

    .line 93
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 94
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/VerticalScrollView;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 95
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->viewHeight:I

    return-void
.end method

.method private layoutChild()I
    .locals 6

    const/4 v0, 0x0

    .line 108
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/VerticalScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 109
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v1

    .line 110
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v2

    .line 111
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    .line 112
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    add-int/2addr v3, v1

    add-int v5, v2, v4

    .line 113
    invoke-virtual {v0, v1, v2, v3, v5}, Landroid/view/View;->layout(IIII)V

    return v4
.end method

.method private onActionDown(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 119
    iget-object v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->screenScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 120
    iget-object v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->screenScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    .line 123
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->lastMotionY:F

    .line 124
    iput p1, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->firstMotionY:F

    const/4 p1, 0x0

    return p1
.end method

.method private onActionMove(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 130
    iget v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->lastMotionY:F

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    .line 131
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->lastMotionY:F

    .line 133
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->firstMotionY:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1

    .line 134
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->firstMotionY:F

    .line 137
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 138
    iget v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->lastMotionY:F

    sub-float/2addr v0, p1

    .line 140
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/VerticalScrollView;->scrollContainer(F)V

    .line 141
    iput p1, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->lastMotionY:F

    const/4 p1, 0x0

    return p1
.end method

.method private onActionUp(Landroid/view/MotionEvent;)Z
    .locals 8

    .line 148
    iget-object v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->velocityTracker:Landroid/view/VelocityTracker;

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 149
    iget-object v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v0

    .line 151
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x447a0000    # 1000.0f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_0

    neg-float v0, v0

    const/high16 v1, 0x40800000    # 4.0f

    div-float/2addr v0, v1

    .line 153
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/VerticalScrollView;->getScrollY()I

    move-result v1

    iput v1, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->lastScrollToY:I

    .line 154
    iget-object v2, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->screenScroller:Landroid/widget/Scroller;

    const/4 v3, 0x0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/VerticalScrollView;->getScrollY()I

    move-result v4

    const/4 v5, 0x0

    float-to-int v6, v0

    .line 155
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3f8ccccd    # 1.1f

    mul-float v0, v0, v1

    float-to-int v7, v0

    .line 154
    invoke-virtual/range {v2 .. v7}, Landroid/widget/Scroller;->startScroll(IIIII)V

    .line 156
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/VerticalScrollView;->invalidate()V

    .line 159
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    .line 160
    iput-object v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->velocityTracker:Landroid/view/VelocityTracker;

    .line 161
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->firstMotionY:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v0, 0x41f00000    # 30.0f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method public computeScroll()V
    .locals 4

    .line 66
    iget-object v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->screenScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 67
    iget-object v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->screenScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrY()I

    move-result v0

    .line 68
    iget v1, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->scrollOffsetTop:I

    rsub-int/lit8 v1, v1, 0x0

    if-le v0, v1, :cond_0

    iget v1, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->viewHeight:I

    add-int/2addr v1, v0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/VerticalScrollView;->getHeight()I

    move-result v2

    iget v3, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->scrollOffsetBottom:I

    add-int/2addr v2, v3

    if-ge v1, v2, :cond_0

    .line 69
    iget v1, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->lastScrollToY:I

    sub-int v1, v0, v1

    int-to-float v1, v1

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/views/VerticalScrollView;->scrollContainer(F)V

    .line 70
    iput v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->lastScrollToY:I

    goto :goto_0

    .line 72
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->screenScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    .line 74
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/VerticalScrollView;->invalidate()V

    .line 76
    :cond_1
    invoke-super {p0}, Landroid/widget/LinearLayout;->computeScroll()V

    return-void
.end method

.method public init(Landroid/content/Context;)V
    .locals 3

    .line 100
    iget-object v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->screenScroller:Landroid/widget/Scroller;

    if-nez v0, :cond_0

    .line 101
    new-instance v0, Landroid/widget/Scroller;

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    const v2, 0x400ccccd    # 2.2f

    invoke-direct {v1, v2}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-direct {v0, p1, v1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->screenScroller:Landroid/widget/Scroller;

    :cond_0
    const/4 p1, 0x0

    .line 103
    invoke-virtual {p0, p1, p1}, Lde/telekom/epub/ui/views/VerticalScrollView;->scrollTo(II)V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 167
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V

    .line 168
    iget p1, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->viewHeight:I

    .line 169
    invoke-direct {p0}, Lde/telekom/epub/ui/views/VerticalScrollView;->getViewHeight()V

    .line 170
    iget p2, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->viewHeight:I

    if-eq p2, p1, :cond_0

    .line 171
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/VerticalScrollView;->getWidth()I

    move-result p1

    const/high16 p2, -0x80000000

    invoke-static {p1, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    iget p3, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->viewHeight:I

    .line 172
    invoke-static {p3, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 171
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/views/VerticalScrollView;->measure(II)V

    .line 173
    invoke-direct {p0}, Lde/telekom/epub/ui/views/VerticalScrollView;->layoutChild()I

    :cond_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 183
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/VerticalScrollView;->getMeasuredHeight()I

    move-result p2

    const/4 v0, 0x0

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 185
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    .line 187
    invoke-direct {p0}, Lde/telekom/epub/ui/views/VerticalScrollView;->getViewHeight()V

    .line 188
    invoke-direct {p0}, Lde/telekom/epub/ui/views/VerticalScrollView;->layoutChild()I

    move-result p2

    .line 190
    iget v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->viewHeight:I

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    const/high16 v0, 0x40000000    # 2.0f

    .line 192
    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 194
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void
.end method

.method public onTouchScrollEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 199
    iget-object v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->velocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_0

    .line 200
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->velocityTracker:Landroid/view/VelocityTracker;

    .line 202
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->velocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    const/4 v0, 0x0

    .line 206
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-eqz v1, :cond_3

    const/4 v2, 0x1

    if-eq v1, v2, :cond_2

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    goto :goto_0

    .line 212
    :cond_1
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/VerticalScrollView;->onActionMove(Landroid/view/MotionEvent;)Z

    move-result v0

    goto :goto_0

    .line 216
    :cond_2
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/VerticalScrollView;->onActionUp(Landroid/view/MotionEvent;)Z

    move-result v0

    const/high16 p1, -0x40800000    # -1.0f

    .line 217
    iput p1, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->firstMotionY:F

    .line 218
    iput p1, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->lastMotionY:F

    goto :goto_0

    .line 208
    :cond_3
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/VerticalScrollView;->onActionDown(Landroid/view/MotionEvent;)Z

    move-result v0

    :goto_0
    return v0
.end method

.method public scrollContainer(F)V
    .locals 4

    .line 229
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/VerticalScrollView;->getScrollY()I

    move-result v0

    const/4 v1, 0x0

    cmpg-float v1, p1, v1

    if-gez v1, :cond_0

    int-to-float v1, v0

    add-float/2addr v1, p1

    .line 231
    iget v2, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->scrollOffsetTop:I

    rsub-int/lit8 v3, v2, 0x0

    int-to-float v3, v3

    cmpg-float v1, v1, v3

    if-gez v1, :cond_1

    neg-int p1, v0

    sub-int/2addr p1, v2

    goto :goto_0

    .line 235
    :cond_0
    iget v1, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->viewHeight:I

    add-int/2addr v1, v0

    int-to-float v1, v1

    add-float/2addr v1, p1

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/VerticalScrollView;->getHeight()I

    move-result v2

    iget v3, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->scrollOffsetBottom:I

    add-int/2addr v2, v3

    int-to-float v2, v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_1

    .line 236
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/VerticalScrollView;->getHeight()I

    move-result p1

    iget v1, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->scrollOffsetBottom:I

    add-int/2addr p1, v1

    iget v1, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->viewHeight:I

    add-int/2addr v0, v1

    sub-int/2addr p1, v0

    :goto_0
    int-to-float p1, p1

    :cond_1
    float-to-int p1, p1

    const/4 v0, 0x0

    .line 239
    invoke-virtual {p0, v0, p1}, Lde/telekom/epub/ui/views/VerticalScrollView;->scrollBy(II)V

    .line 240
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/VerticalScrollView;->invalidate()V

    .line 241
    iget-object v0, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->onVerticalScrollChangedListener:Lde/telekom/epub/ui/views/VerticalScrollView$OnVerticalScrollChangedListener;

    if-eqz v0, :cond_2

    .line 242
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/VerticalScrollView;->getScrollY()I

    move-result v1

    invoke-interface {v0, p1, v1}, Lde/telekom/epub/ui/views/VerticalScrollView$OnVerticalScrollChangedListener;->onVerticalScrollChanged(II)V

    :cond_2
    return-void
.end method

.method public setOnVerticalScrollChangedListener(Lde/telekom/epub/ui/views/VerticalScrollView$OnVerticalScrollChangedListener;)V
    .locals 0

    .line 248
    iput-object p1, p0, Lde/telekom/epub/ui/views/VerticalScrollView;->onVerticalScrollChangedListener:Lde/telekom/epub/ui/views/VerticalScrollView$OnVerticalScrollChangedListener;

    return-void
.end method
