.class public Lde/telekom/epub/ui/listeners/ViewerGestureListener;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "ViewerGestureListener.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/listeners/ViewerGestureListener$LeaveModeFastScreenRefreshTask;,
        Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;
    }
.end annotation


# static fields
.field protected static final LOG_TAG:Ljava/lang/String;

.field private static final MIN_FLING_DISTANCE_PIXEL:I

.field protected static final MIN_GESTURE_DISTANCE_PIXEL:I

.field private static final PAGE_BORDER:I = 0x64


# instance fields
.field private downEvent:Landroid/view/MotionEvent;

.field private downX:I

.field fastpageturnHandler:Landroid/os/Handler;

.field fastpageturnRunnable:Ljava/lang/Runnable;

.field fastpageturnTask:Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;

.field private isDebugMode:Z

.field private isFastRefreshMode:Z

.field private isInFastTurnMode:Z

.field private isLongerThanLongClick:Z

.field private isMultiTouch:Z

.field private isScrolling:Z

.field private leaveModeFastRefreshHandler:Landroid/os/Handler;

.field private leaveModeFastScreenRefreshTask:Lde/telekom/epub/ui/listeners/ViewerGestureListener$LeaveModeFastScreenRefreshTask;

.field private moveX:I

.field private moved:Z

.field private final regionBackward:Landroid/graphics/RectF;

.field private final regionBackwardTop:Landroid/graphics/RectF;

.field private final regionForward:Landroid/graphics/RectF;

.field private final regionForwardBottom:Landroid/graphics/RectF;

.field private singleTouchPoint:Landroid/graphics/PointF;

.field private final viewRegion:Landroid/graphics/RectF;

.field private final viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 48
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 49
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060126

    .line 50
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    sput v0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->MIN_FLING_DISTANCE_PIXEL:I

    .line 53
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 54
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0600db

    .line 55
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    sput v0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->MIN_GESTURE_DISTANCE_PIXEL:I

    .line 59
    const-class v0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lde/telekom/epub/ui/interfaces/ViewerGestureAction;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 83
    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    .line 60
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewRegion:Landroid/graphics/RectF;

    .line 61
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->singleTouchPoint:Landroid/graphics/PointF;

    const/4 v0, 0x0

    .line 62
    iput-boolean v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isLongerThanLongClick:Z

    const/4 v1, 0x0

    .line 63
    iput-object v1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->downEvent:Landroid/view/MotionEvent;

    .line 64
    iput-boolean v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isScrolling:Z

    .line 65
    iput-boolean v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isMultiTouch:Z

    .line 66
    iput-boolean v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isFastRefreshMode:Z

    .line 67
    iput-boolean v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isInFastTurnMode:Z

    .line 68
    iput-boolean v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->moved:Z

    .line 69
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v2

    iput-boolean v2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isDebugMode:Z

    .line 214
    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    iput-object v2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->leaveModeFastRefreshHandler:Landroid/os/Handler;

    .line 215
    new-instance v2, Lde/telekom/epub/ui/listeners/ViewerGestureListener$LeaveModeFastScreenRefreshTask;

    invoke-direct {v2, p0, v1}, Lde/telekom/epub/ui/listeners/ViewerGestureListener$LeaveModeFastScreenRefreshTask;-><init>(Lde/telekom/epub/ui/listeners/ViewerGestureListener;Lde/telekom/epub/ui/listeners/ViewerGestureListener$1;)V

    iput-object v2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->leaveModeFastScreenRefreshTask:Lde/telekom/epub/ui/listeners/ViewerGestureListener$LeaveModeFastScreenRefreshTask;

    .line 288
    iput v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->downX:I

    .line 289
    iput v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->moveX:I

    .line 293
    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    iput-object v2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->fastpageturnHandler:Landroid/os/Handler;

    .line 294
    new-instance v2, Lde/telekom/epub/ui/listeners/ViewerGestureListener$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/listeners/ViewerGestureListener$1;-><init>(Lde/telekom/epub/ui/listeners/ViewerGestureListener;)V

    iput-object v2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->fastpageturnRunnable:Ljava/lang/Runnable;

    .line 312
    new-instance v2, Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;

    invoke-direct {v2, p0, v1}, Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;-><init>(Lde/telekom/epub/ui/listeners/ViewerGestureListener;Lde/telekom/epub/ui/listeners/ViewerGestureListener$1;)V

    iput-object v2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->fastpageturnTask:Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;

    if-eqz p2, :cond_0

    .line 87
    iput-object p2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    .line 89
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 90
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->regionForward:Landroid/graphics/RectF;

    const v1, 0x7f060243

    const/4 v2, 0x1

    .line 91
    invoke-virtual {p1, v1, v2, v2}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v1

    iput v1, p2, Landroid/graphics/RectF;->left:F

    .line 92
    iget-object p2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->regionForward:Landroid/graphics/RectF;

    const v1, 0x7f060245

    invoke-virtual {p1, v1, v2, v2}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v1

    iput v1, p2, Landroid/graphics/RectF;->right:F

    .line 93
    iget-object p2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->regionForward:Landroid/graphics/RectF;

    const v1, 0x7f060247

    invoke-virtual {p1, v1, v2, v2}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v1

    iput v1, p2, Landroid/graphics/RectF;->top:F

    .line 94
    iget-object p2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->regionForward:Landroid/graphics/RectF;

    const v1, 0x7f060241

    invoke-virtual {p1, v1, v2, v2}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v1

    iput v1, p2, Landroid/graphics/RectF;->bottom:F

    .line 96
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->regionBackward:Landroid/graphics/RectF;

    const v1, 0x7f06023b

    .line 97
    invoke-virtual {p1, v1, v2, v2}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v1

    iput v1, p2, Landroid/graphics/RectF;->left:F

    .line 98
    iget-object p2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->regionBackward:Landroid/graphics/RectF;

    const v1, 0x7f06023d

    invoke-virtual {p1, v1, v2, v2}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v1

    iput v1, p2, Landroid/graphics/RectF;->right:F

    .line 99
    iget-object p2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->regionBackward:Landroid/graphics/RectF;

    const v1, 0x7f06023f

    invoke-virtual {p1, v1, v2, v2}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v1

    iput v1, p2, Landroid/graphics/RectF;->top:F

    .line 100
    iget-object p2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->regionBackward:Landroid/graphics/RectF;

    const v1, 0x7f060239

    invoke-virtual {p1, v1, v2, v2}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v1

    iput v1, p2, Landroid/graphics/RectF;->bottom:F

    .line 102
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->regionBackwardTop:Landroid/graphics/RectF;

    const v1, 0x7f06023c

    .line 103
    invoke-virtual {p1, v1, v2, v2}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v1

    iput v1, p2, Landroid/graphics/RectF;->left:F

    .line 104
    iget-object p2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->regionBackwardTop:Landroid/graphics/RectF;

    const v1, 0x7f06023e

    invoke-virtual {p1, v1, v2, v2}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v1

    iput v1, p2, Landroid/graphics/RectF;->right:F

    .line 105
    iget-object p2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->regionBackwardTop:Landroid/graphics/RectF;

    const v1, 0x7f060240

    invoke-virtual {p1, v1, v2, v2}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v1

    iput v1, p2, Landroid/graphics/RectF;->top:F

    .line 106
    iget-object p2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->regionBackwardTop:Landroid/graphics/RectF;

    const v1, 0x7f06023a

    invoke-virtual {p1, v1, v2, v2}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v1

    iput v1, p2, Landroid/graphics/RectF;->bottom:F

    .line 108
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->regionForwardBottom:Landroid/graphics/RectF;

    const v1, 0x7f060244

    .line 109
    invoke-virtual {p1, v1, v2, v2}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v1

    iput v1, p2, Landroid/graphics/RectF;->left:F

    .line 110
    iget-object p2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->regionForwardBottom:Landroid/graphics/RectF;

    const v1, 0x7f060246

    invoke-virtual {p1, v1, v2, v2}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v1

    iput v1, p2, Landroid/graphics/RectF;->right:F

    .line 111
    iget-object p2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->regionForwardBottom:Landroid/graphics/RectF;

    const v1, 0x7f060248

    invoke-virtual {p1, v1, v2, v2}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v1

    iput v1, p2, Landroid/graphics/RectF;->top:F

    .line 112
    iget-object p2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->regionForwardBottom:Landroid/graphics/RectF;

    const v1, 0x7f060242

    invoke-virtual {p1, v1, v2, v2}, Landroid/content/res/Resources;->getFraction(III)F

    move-result p1

    iput p1, p2, Landroid/graphics/RectF;->bottom:F

    .line 113
    iput-boolean v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isLongerThanLongClick:Z

    return-void

    .line 85
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "ReaderListener must not be null!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/listeners/ViewerGestureListener;)I
    .locals 0

    .line 29
    iget p0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->downX:I

    return p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/listeners/ViewerGestureListener;)I
    .locals 0

    .line 29
    iget p0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->moveX:I

    return p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/listeners/ViewerGestureListener;)Lde/telekom/epub/ui/interfaces/ViewerGestureAction;
    .locals 0

    .line 29
    iget-object p0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    return-object p0
.end method

.method static synthetic access$502(Lde/telekom/epub/ui/listeners/ViewerGestureListener;Z)Z
    .locals 0

    .line 29
    iput-boolean p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isMultiTouch:Z

    return p1
.end method

.method static synthetic access$602(Lde/telekom/epub/ui/listeners/ViewerGestureListener;Z)Z
    .locals 0

    .line 29
    iput-boolean p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isScrolling:Z

    return p1
.end method

.method static synthetic access$702(Lde/telekom/epub/ui/listeners/ViewerGestureListener;Z)Z
    .locals 0

    .line 29
    iput-boolean p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isFastRefreshMode:Z

    return p1
.end method

.method private disableScrollMode()V
    .locals 4

    .line 229
    iget-boolean v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isScrolling:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 230
    iput-boolean v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isScrolling:Z

    .line 231
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->leaveModeFastRefreshHandler:Landroid/os/Handler;

    iget-object v1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->leaveModeFastScreenRefreshTask:Lde/telekom/epub/ui/listeners/ViewerGestureListener$LeaveModeFastScreenRefreshTask;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method private doneShineFling(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 438
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->downEvent:Landroid/view/MotionEvent;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 439
    iget-boolean v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->moved:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x1f4

    cmp-long v0, v2, v4

    if-gez v0, :cond_0

    .line 440
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->downEvent:Landroid/view/MotionEvent;

    invoke-virtual {v2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    sub-float/2addr v0, v2

    .line 441
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget-object v3, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->downEvent:Landroid/view/MotionEvent;

    invoke-virtual {v3}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    sub-float/2addr v2, v3

    .line 442
    iget-object v3, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->downEvent:Landroid/view/MotionEvent;

    invoke-virtual {p0, v3, p1, v0, v2}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 445
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->downEvent:Landroid/view/MotionEvent;

    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    const/4 v0, 0x0

    .line 446
    iput-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->downEvent:Landroid/view/MotionEvent;

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    .line 448
    :goto_1
    iput-boolean v1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->moved:Z

    return p1
.end method

.method private enableScrollMode()V
    .locals 3

    .line 219
    iget-boolean v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isFastRefreshMode:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 220
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->leaveModeFastRefreshHandler:Landroid/os/Handler;

    iget-object v2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->leaveModeFastScreenRefreshTask:Lde/telekom/epub/ui/listeners/ViewerGestureListener$LeaveModeFastScreenRefreshTask;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 222
    :cond_0
    iput-boolean v1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isFastRefreshMode:Z

    .line 224
    :goto_0
    iput-boolean v1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isScrolling:Z

    return-void
.end method


# virtual methods
.method disableMultiTouchMode()V
    .locals 4

    .line 476
    iget-boolean v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isMultiTouch:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 477
    iput-boolean v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isMultiTouch:Z

    .line 478
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->leaveModeFastRefreshHandler:Landroid/os/Handler;

    iget-object v1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->leaveModeFastScreenRefreshTask:Lde/telekom/epub/ui/listeners/ViewerGestureListener$LeaveModeFastScreenRefreshTask;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method enableMultiTouchMode()V
    .locals 3

    .line 466
    iget-boolean v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isFastRefreshMode:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 467
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->leaveModeFastRefreshHandler:Landroid/os/Handler;

    iget-object v2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->leaveModeFastScreenRefreshTask:Lde/telekom/epub/ui/listeners/ViewerGestureListener$LeaveModeFastScreenRefreshTask;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 469
    :cond_0
    iput-boolean v1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isFastRefreshMode:Z

    .line 471
    :goto_0
    iput-boolean v1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isMultiTouch:Z

    return-void
.end method

.method public isInsideRegion(Landroid/view/MotionEvent;Landroid/graphics/RectF;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 133
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    invoke-interface {v0}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->getWidth()F

    move-result v0

    .line 134
    iget-object v1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    invoke-interface {v1}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->getHeight()F

    move-result v1

    .line 135
    iget-object v2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewRegion:Landroid/graphics/RectF;

    iget v3, p2, Landroid/graphics/RectF;->left:F

    mul-float v3, v3, v0

    iget v4, p2, Landroid/graphics/RectF;->top:F

    mul-float v4, v4, v1

    iget v5, p2, Landroid/graphics/RectF;->right:F

    mul-float v5, v5, v0

    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    mul-float p2, p2, v1

    invoke-virtual {v2, v3, v4, v5, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 137
    iget-object p2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewRegion:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p2, v0, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    return p1

    .line 130
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Event and region must not be null!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 283
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->onSingleTapConfirmed(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 5

    const/4 v0, 0x0

    .line 146
    iput-boolean v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isLongerThanLongClick:Z

    .line 147
    iget-boolean v1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isDebugMode:Z

    if-eqz v1, :cond_0

    .line 148
    sget-object v1, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->LOG_TAG:Ljava/lang/String;

    const-string v2, "onfling detected"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    :cond_0
    iget-boolean v1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isFastRefreshMode:Z

    if-nez v1, :cond_8

    iget-boolean v1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isInFastTurnMode:Z

    if-nez v1, :cond_8

    iget-boolean v1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isMultiTouch:Z

    if-eqz v1, :cond_1

    goto/16 :goto_2

    .line 156
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    invoke-interface {v1}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->isMenuShownOfInSearchMode()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 157
    iget-object p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    invoke-interface {p1}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->toggleMenusVisibility()V

    return v0

    .line 161
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 162
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    sub-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 164
    sget p2, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->MIN_FLING_DISTANCE_PIXEL:I

    int-to-float v2, p2

    cmpl-float v2, v1, v2

    if-lez v2, :cond_4

    int-to-float p2, p2

    cmpl-float p2, p1, p2

    if-lez p2, :cond_4

    .line 165
    iget-boolean p2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isDebugMode:Z

    if-eqz p2, :cond_3

    .line 166
    sget-object p2, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->LOG_TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "abort fling in diagonal direction: distanceX: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p4, "distanceY: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, " threshold: "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p1, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->MIN_FLING_DISTANCE_PIXEL:I

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    return v0

    .line 172
    :cond_4
    sget p2, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->MIN_FLING_DISTANCE_PIXEL:I

    int-to-float v2, p2

    const/4 v3, 0x1

    const/4 v4, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_6

    cmpl-float p1, p3, v4

    if-lez p1, :cond_5

    .line 174
    iget-object p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    sget-object p2, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;->SWIPE:Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    invoke-interface {p1, v0, p2}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->previousPartOfPageLeft(ZLde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V

    goto :goto_0

    .line 176
    :cond_5
    iget-object p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    sget-object p2, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;->SWIPE:Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    invoke-interface {p1, v0, p2}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->nextPartOfPageRight(ZLde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V

    :goto_0
    return v3

    :cond_6
    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_8

    cmpl-float p1, p4, v4

    if-lez p1, :cond_7

    .line 184
    iget-object p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    sget-object p2, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;->SWIPE:Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    invoke-interface {p1, p2}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->previousPartOfPageTop(Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V

    goto :goto_1

    .line 186
    :cond_7
    iget-object p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    sget-object p2, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;->SWIPE:Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    invoke-interface {p1, p2}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->nextPartOfPageBottom(Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V

    :goto_1
    return v3

    :cond_8
    :goto_2
    return v0
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 0

    .line 276
    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onLongPress(Landroid/view/MotionEvent;)V

    const/4 p1, 0x1

    .line 277
    iput-boolean p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isLongerThanLongClick:Z

    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 4

    .line 200
    iget-boolean v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isMultiTouch:Z

    const/4 v1, 0x0

    if-nez v0, :cond_2

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide p1

    sub-long/2addr v2, p1

    const-wide/16 p1, 0xc8

    cmp-long v0, v2, p1

    if-lez v0, :cond_2

    .line 201
    iput-boolean v1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isLongerThanLongClick:Z

    .line 202
    iget-boolean p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isDebugMode:Z

    if-eqz p1, :cond_0

    .line 203
    sget-object p1, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onScroll called "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, " distY = "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    invoke-interface {p1, p3, p4}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->dragBy(FF)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 207
    invoke-direct {p0}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->enableScrollMode()V

    :cond_1
    const/4 p1, 0x1

    return p1

    :cond_2
    return v1
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 244
    iget-boolean v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isFastRefreshMode:Z

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 245
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    invoke-interface {v0}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->isMenuShownOfInSearchMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 246
    iget-object p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    invoke-interface {p1}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->toggleMenusVisibility()V

    goto/16 :goto_0

    .line 248
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->singleTouchPoint:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/PointF;->set(FF)V

    .line 249
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    iget-object v2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->singleTouchPoint:Landroid/graphics/PointF;

    invoke-interface {v0, v2}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->touchSpecialPageArea(Landroid/graphics/PointF;)I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_1

    goto :goto_0

    .line 251
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    iget-object v2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->singleTouchPoint:Landroid/graphics/PointF;

    invoke-interface {v0, v2}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->handleClick(Landroid/graphics/PointF;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 253
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->regionForward:Landroid/graphics/RectF;

    if-eqz v0, :cond_3

    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isInsideRegion(Landroid/view/MotionEvent;Landroid/graphics/RectF;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 254
    iget-object p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    sget-object v0, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;->TAP:Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    invoke-interface {p1, v1, v0}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->nextPartOfPageRight(ZLde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V

    goto :goto_0

    .line 255
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->regionBackward:Landroid/graphics/RectF;

    if-eqz v0, :cond_4

    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isInsideRegion(Landroid/view/MotionEvent;Landroid/graphics/RectF;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 256
    iget-object p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    sget-object v0, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;->TAP:Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    invoke-interface {p1, v1, v0}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->previousPartOfPageLeft(ZLde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V

    goto :goto_0

    .line 257
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->regionForwardBottom:Landroid/graphics/RectF;

    if-eqz v0, :cond_5

    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isInsideRegion(Landroid/view/MotionEvent;Landroid/graphics/RectF;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 258
    iget-object p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    sget-object v0, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;->TAP:Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    invoke-interface {p1, v0}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->nextPartOfPageBottom(Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V

    goto :goto_0

    .line 259
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->regionBackwardTop:Landroid/graphics/RectF;

    if-eqz v0, :cond_6

    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isInsideRegion(Landroid/view/MotionEvent;Landroid/graphics/RectF;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 260
    iget-object p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    sget-object v0, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;->TAP:Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    invoke-interface {p1, v0}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->previousPartOfPageTop(Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V

    goto :goto_0

    .line 263
    :cond_6
    iget-boolean p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isInFastTurnMode:Z

    if-nez p1, :cond_7

    .line 264
    iget-object p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    invoke-interface {p1}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->toggleMenusVisibility()V

    :cond_7
    :goto_0
    const/4 p1, 0x1

    return p1

    :cond_8
    return v1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)V
    .locals 3

    .line 372
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v2, 0x2

    if-eq v0, v2, :cond_3

    const/4 p1, 0x5

    if-eq v0, p1, :cond_1

    const/4 p1, 0x6

    if-eq v0, p1, :cond_0

    goto/16 :goto_0

    .line 421
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->disableMultiTouchMode()V

    goto/16 :goto_0

    .line 374
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    invoke-interface {p1}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->isMenuShownOfInSearchMode()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 375
    iget-object p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    invoke-interface {p1}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->toggleMenusVisibility()V

    goto :goto_0

    .line 378
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->enableMultiTouchMode()V

    goto :goto_0

    .line 392
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->moveX:I

    .line 393
    iput-boolean v1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->moved:Z

    goto :goto_0

    .line 397
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    invoke-interface {v0}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->isMenuShownOfInSearchMode()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_0

    .line 400
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->fastpageturnHandler:Landroid/os/Handler;

    iget-object v2, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->fastpageturnRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 402
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->fastpageturnTask:Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;

    if-eqz v0, :cond_6

    .line 403
    invoke-virtual {v0}, Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;->stop()V

    .line 404
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->fastpageturnTask:Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;->cancel(Z)Z

    const/4 v0, 0x0

    .line 405
    iput-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->fastpageturnTask:Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;

    :cond_6
    const/4 v0, -0x1

    .line 407
    iput v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->moveX:I

    .line 408
    iput v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->downX:I

    .line 410
    iget-boolean v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isScrolling:Z

    if-eqz v0, :cond_7

    .line 411
    invoke-direct {p0}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->disableScrollMode()V

    goto :goto_0

    .line 412
    :cond_7
    iget-boolean v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isMultiTouch:Z

    if-nez v0, :cond_9

    .line 413
    iget-boolean v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isLongerThanLongClick:Z

    if-eqz v0, :cond_9

    .line 414
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->onSingleTapConfirmed(Landroid/view/MotionEvent;)Z

    const/4 p1, 0x0

    .line 415
    iput-boolean p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isLongerThanLongClick:Z

    goto :goto_0

    .line 383
    :cond_8
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->downX:I

    .line 385
    iget-object p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->viewerGestureAction:Lde/telekom/epub/ui/interfaces/ViewerGestureAction;

    invoke-interface {p1}, Lde/telekom/epub/ui/interfaces/ViewerGestureAction;->isMenuShownOfInSearchMode()Z

    move-result p1

    if-nez p1, :cond_9

    .line 386
    iget-object p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->fastpageturnHandler:Landroid/os/Handler;

    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->fastpageturnRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_9
    :goto_0
    return-void
.end method

.method public setInFastTurnMode(Z)V
    .locals 0

    .line 236
    iput-boolean p1, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->isInFastTurnMode:Z

    return-void
.end method

.method public stopFastPageTurnAsyncTask()V
    .locals 1

    .line 315
    iget-object v0, p0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->fastpageturnTask:Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;

    if-eqz v0, :cond_0

    .line 316
    invoke-virtual {v0}, Lde/telekom/epub/ui/listeners/ViewerGestureListener$FastpageturnAsyncTask;->stop()V

    :cond_0
    return-void
.end method
