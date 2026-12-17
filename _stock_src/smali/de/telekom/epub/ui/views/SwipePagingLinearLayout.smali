.class public Lde/telekom/epub/ui/views/SwipePagingLinearLayout;
.super Landroid/widget/LinearLayout;
.source "SwipePagingLinearLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;
    }
.end annotation


# static fields
.field private static final MIN_FLING_DISTANCE_PIXEL:I


# instance fields
.field private disableKeyButtonPaging:Z

.field private disableTouchInterception:Z

.field private lastDownX:I

.field private final mTouchSlop:I

.field private swipeGestureDetectionListener:Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 25
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 26
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060126

    .line 27
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    sput v0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->MIN_FLING_DISTANCE_PIXEL:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 30
    iput-object p1, p0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->swipeGestureDetectionListener:Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;

    const/4 p1, 0x0

    .line 31
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->disableTouchInterception:Z

    .line 32
    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasAutoRotate()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->disableKeyButtonPaging:Z

    .line 106
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->mTouchSlop:I

    .line 41
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->requestFocus()Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 30
    iput-object p1, p0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->swipeGestureDetectionListener:Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;

    const/4 p1, 0x0

    .line 31
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->disableTouchInterception:Z

    .line 32
    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasAutoRotate()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->disableKeyButtonPaging:Z

    .line 106
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->mTouchSlop:I

    .line 36
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->requestFocus()Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/views/SwipePagingLinearLayout;)Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;
    .locals 0

    .line 14
    iget-object p0, p0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->swipeGestureDetectionListener:Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;

    return-object p0
.end method


# virtual methods
.method public disableTouchInterception()V
    .locals 1

    const/4 v0, 0x1

    .line 52
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->disableTouchInterception:Z

    return-void
.end method

.method public getPageButtonViewListener()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;
    .locals 1

    .line 61
    new-instance v0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout$1;-><init>(Lde/telekom/epub/ui/views/SwipePagingLinearLayout;)V

    return-object v0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 112
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->disableTouchInterception:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 119
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_2

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    goto :goto_0

    .line 132
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-int p1, p1

    .line 133
    iget v0, p0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->lastDownX:I

    sub-int/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    .line 135
    iget v0, p0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->mTouchSlop:I

    if-le p1, v0, :cond_3

    const/4 p1, 0x1

    return p1

    .line 121
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->lastDownX:I

    :cond_3
    :goto_0
    return v1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 80
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    .line 81
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_4

    if-eq v1, v2, :cond_0

    goto :goto_1

    .line 86
    :cond_0
    iget v1, p0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->lastDownX:I

    sub-int/2addr v0, v1

    .line 87
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v1

    sget v3, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->MIN_FLING_DISTANCE_PIXEL:I

    if-le v1, v3, :cond_3

    if-gez v0, :cond_1

    .line 89
    iget-object p1, p0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->swipeGestureDetectionListener:Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;

    if-eqz p1, :cond_2

    .line 90
    invoke-interface {p1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;->onNavigateToRightSwipeDetected()V

    goto :goto_0

    .line 93
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->swipeGestureDetectionListener:Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;

    if-eqz p1, :cond_2

    .line 94
    invoke-interface {p1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;->onNavigateToLeftSwipeDetected()V

    :cond_2
    :goto_0
    return v2

    .line 102
    :cond_3
    :goto_1
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 83
    :cond_4
    iput v0, p0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->lastDownX:I

    return v2
.end method

.method public setSwipeGestureDetectedListener(Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->swipeGestureDetectionListener:Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;

    return-void
.end method
