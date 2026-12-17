.class Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;
.super Ljava/lang/Object;
.source "EpubViewerActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/EpubViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EpubTouchListener"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;,
        Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$LeavePinchZoomModeTask;
    }
.end annotation


# static fields
.field private static final PAGE_BORDER:I = 0x64


# instance fields
.field private final backwardRegionPercentage:F

.field private checkDistanceForLongPressDetection:Z

.field private downTapEventTime:J

.field private downX:I

.field private downY:I

.field private final epubReaderListener:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;

.field fastpageturnHandler:Landroid/os/Handler;

.field fastpageturnRunnable:Ljava/lang/Runnable;

.field fastpageturnTask:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;

.field private final forwardRegionPercentage:F

.field private lastPageTurn:J

.field private final leavePinchZoomModeHandler:Landroid/os/Handler;

.field private final leavePinchZoomModeTask:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$LeavePinchZoomModeTask;

.field private final mScaleDetector:Landroid/view/ScaleGestureDetector;

.field private moveX:I

.field oldX:Ljava/lang/Float;

.field oldY:Ljava/lang/Float;

.field private skipAccidentialActionOnUpEvent:Z

.field final synthetic this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

.field private final touchPoint:Landroid/graphics/PointF;

.field private final touchSelectionController:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;Lde/telekom/epub/ui/controller/EpubTouchSelectionController;)V
    .locals 4

    .line 441
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 403
    new-instance v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$LeavePinchZoomModeTask;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$LeavePinchZoomModeTask;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;Lde/telekom/epub/ui/activities/EpubViewerActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->leavePinchZoomModeTask:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$LeavePinchZoomModeTask;

    .line 404
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->leavePinchZoomModeHandler:Landroid/os/Handler;

    .line 405
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->touchPoint:Landroid/graphics/PointF;

    .line 406
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f06023d

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3, v3}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->backwardRegionPercentage:F

    .line 407
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f060243

    invoke-virtual {v0, v2, v3, v3}, Landroid/content/res/Resources;->getFraction(III)F

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->forwardRegionPercentage:F

    const/4 v0, 0x0

    .line 411
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->skipAccidentialActionOnUpEvent:Z

    .line 449
    iput v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->moveX:I

    .line 453
    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    iput-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->fastpageturnHandler:Landroid/os/Handler;

    .line 454
    new-instance v2, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$1;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;)V

    iput-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->fastpageturnRunnable:Ljava/lang/Runnable;

    .line 475
    new-instance v2, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;

    invoke-direct {v2, p0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;Lde/telekom/epub/ui/activities/EpubViewerActivity$1;)V

    iput-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->fastpageturnTask:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;

    const-wide/16 v2, -0x1

    .line 476
    iput-wide v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->downTapEventTime:J

    .line 477
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->checkDistanceForLongPressDetection:Z

    .line 442
    iput-object p2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->epubReaderListener:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;

    .line 443
    iput-object p3, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->touchSelectionController:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    .line 444
    new-instance p2, Landroid/view/ScaleGestureDetector;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p3

    new-instance v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;

    invoke-direct {v0, p1, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;Lde/telekom/epub/ui/activities/EpubViewerActivity$1;)V

    invoke-direct {p2, p3, v0}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object p2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->mScaleDetector:Landroid/view/ScaleGestureDetector;

    return-void
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;)I
    .locals 0

    .line 391
    iget p0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->downX:I

    return p0
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;)I
    .locals 0

    .line 391
    iget p0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->moveX:I

    return p0
.end method

.method private eventIsNearLocation(FFLandroid/view/MotionEvent;F)Z
    .locals 5

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    .line 527
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    invoke-virtual {p3}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/4 v4, 0x2

    aput-object v1, v0, v4

    invoke-virtual {p3}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/4 v4, 0x3

    aput-object v1, v0, v4

    const-string v1, "locationX: %s , locationY: %s, event.getX(): %s, event.getY(): %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 528
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v0

    add-int/lit8 v0, v0, -0x64

    int-to-float v0, v0

    cmpl-float v0, p2, v0

    if-lez v0, :cond_0

    add-float v0, p1, p4

    .line 529
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    sub-float/2addr p1, p4

    invoke-virtual {p3}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    cmpg-float p1, p1, v0

    if-gez p1, :cond_0

    add-float p1, p2, p4

    .line 530
    invoke-virtual {p3}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_0

    sub-float/2addr p2, p4

    invoke-virtual {p3}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    cmpg-float p1, p2, p1

    if-gez p1, :cond_0

    return v3

    :cond_0
    return v2
.end method

.method private isLongPressWithoutTarget(II)Z
    .locals 7

    .line 746
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->downTapEventTime:J

    sub-long/2addr v0, v2

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-wide/16 v4, 0x3e8

    cmp-long v6, v0, v4

    if-lez v6, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 748
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->checkDistanceForLongPressDetection:Z

    if-eqz v0, :cond_1

    .line 749
    iget v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->downY:I

    sub-int/2addr p2, v0

    int-to-double v0, p1

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    .line 750
    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    int-to-double p1, p2

    invoke-static {p1, p2, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p1

    add-double/2addr v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    double-to-int p1, p1

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Object;

    .line 751
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p2, v2

    sget v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->TAP_MAX_MOVE_DISTANCE_PIXEL:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p2, v3

    const-string v0, "distance with long press: %s, maxDistance: %s"

    invoke-static {v0, p2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 752
    sget p2, Lde/telekom/epub/ui/activities/BasicViewerActivity;->TAP_MAX_MOVE_DISTANCE_PIXEL:I

    if-ge p1, p2, :cond_2

    :cond_1
    const/4 v2, 0x1

    :cond_2
    return v2
.end method


# virtual methods
.method disableMultiTouchMode()V
    .locals 4

    .line 782
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$900(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 783
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$1302(Lde/telekom/epub/ui/activities/EpubViewerActivity;Z)Z

    .line 785
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->leavePinchZoomModeHandler:Landroid/os/Handler;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->leavePinchZoomModeTask:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$LeavePinchZoomModeTask;

    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v2

    if-eqz v2, :cond_0

    const-wide/16 v2, 0x3e8

    goto :goto_0

    :cond_0
    const-wide/16 v2, 0x7d0

    :goto_0
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

.method enableMultiTouchMode()V
    .locals 3

    .line 764
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$800(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 767
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$900(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 769
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$902(Lde/telekom/epub/ui/activities/EpubViewerActivity;Z)Z

    .line 770
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->stopSuspendLeavePreloading(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V

    .line 771
    invoke-static {v1}, Lde/telekom/epub/utils/ScreenHelper;->setEpubDialogOpened(Z)V

    goto :goto_0

    .line 774
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->leavePinchZoomModeHandler:Landroid/os/Handler;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->leavePinchZoomModeTask:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$LeavePinchZoomModeTask;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 775
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$1302(Lde/telekom/epub/ui/activities/EpubViewerActivity;Z)Z

    :goto_0
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 12

    .line 542
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->touchEnabled:Z

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    .line 546
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->mScaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {p1, p2}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 547
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->hideBackToInternalLinkLocationButton()V

    .line 548
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->hideForwardToInternalLinkLocationButton()V

    .line 551
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isMenuVisible:Z

    if-nez p1, :cond_1

    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    invoke-virtual {p1}, Lde/telekom/epub/search/ControllerSearch;->isInSearchMode()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 552
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_26

    if-eq p1, v0, :cond_25

    .line 564
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->detectLightGesture(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_3

    return v0

    .line 569
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->touchSelectionController:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_7

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isBatteryLowWarningAndSelectionEnabled()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 570
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$900(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/EpubView;->isInFastMode()Z

    move-result p1

    if-eqz p1, :cond_5

    :cond_4
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->touchSelectionController:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->isInDefaultState()Z

    move-result p1

    if-nez p1, :cond_7

    .line 572
    :cond_5
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->touchSelectionController:Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 573
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->fastpageturnHandler:Landroid/os/Handler;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->fastpageturnRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 574
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->fastpageturnTask:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;

    if-eqz p1, :cond_6

    .line 575
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;->cancel(Z)Z

    .line 576
    iput-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->fastpageturnTask:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;

    .line 578
    :cond_6
    iput v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->moveX:I

    .line 579
    iput v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->downX:I

    return v0

    .line 586
    :cond_7
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v3, 0x0

    if-eqz p1, :cond_21

    const/4 v4, 0x2

    if-eq p1, v0, :cond_c

    if-eq p1, v4, :cond_b

    const/4 p2, 0x5

    if-eq p1, p2, :cond_8

    goto/16 :goto_7

    .line 606
    :cond_8
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/EpubView;->isInFastMode()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 607
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->skipAccidentialActionOnUpEvent:Z

    goto/16 :goto_7

    .line 609
    :cond_9
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isMenuVisible:Z

    if-eqz p1, :cond_a

    .line 610
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->epubReaderListener:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->toggleMenusVisibility()V

    return v0

    .line 613
    :cond_a
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->enableMultiTouchMode()V

    goto/16 :goto_7

    .line 601
    :cond_b
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->moveX:I

    .line 602
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->checkDistanceForLongPressDetection:Z

    goto/16 :goto_7

    .line 618
    :cond_c
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->fastpageturnHandler:Landroid/os/Handler;

    iget-object v5, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->fastpageturnRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 619
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->fastpageturnTask:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;

    if-eqz p1, :cond_e

    .line 620
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    invoke-virtual {p1, v3}, Lde/telekom/epub/ui/views/EpubView;->notifyPageChanged(Z)V

    .line 621
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    invoke-virtual {p1, v3}, Lde/telekom/epub/ui/views/EpubView;->setInFastTurnGestureRunning(Z)V

    .line 622
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/EpubView;->isInFastMode()Z

    move-result p1

    if-eqz p1, :cond_d

    .line 623
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/EpubView;->setInFastTurnModeShouldStop(Z)V

    .line 625
    :cond_d
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->fastpageturnTask:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;->cancel(Z)Z

    .line 626
    iput-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->fastpageturnTask:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener$FastpageturnAsyncTask;

    .line 628
    :cond_e
    iput v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->moveX:I

    .line 630
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$900(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z

    move-result p1

    if-nez p1, :cond_20

    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$1200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z

    move-result p1

    if-nez p1, :cond_20

    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->skipAccidentialActionOnUpEvent:Z

    if-nez p1, :cond_20

    .line 631
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-int p1, p1

    .line 632
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    float-to-int v5, v5

    .line 633
    iget v6, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->downX:I

    if-lez v6, :cond_24

    sub-int v6, p1, v6

    .line 635
    iput v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->downX:I

    .line 637
    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v1

    sget v7, Lde/telekom/epub/ui/activities/BasicViewerActivity;->MIN_FLING_DISTANCE_PIXEL:I

    if-le v1, v7, :cond_10

    if-gez v6, :cond_f

    .line 639
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->epubReaderListener:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->nextPage()V

    goto :goto_0

    .line 641
    :cond_f
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->epubReaderListener:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->previousPage()V

    :goto_0
    return v0

    .line 644
    :cond_10
    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v1

    sget v7, Lde/telekom/epub/ui/activities/BasicViewerActivity;->TAP_MAX_MOVE_DISTANCE_PIXEL:I

    if-le v1, v7, :cond_11

    const/4 v1, 0x1

    goto :goto_1

    :cond_11
    const/4 v1, 0x0

    .line 648
    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iget-wide v9, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->lastPageTurn:J

    sub-long/2addr v7, v9

    const-wide/16 v9, 0x32

    cmp-long v11, v7, v9

    if-lez v11, :cond_1f

    .line 650
    iget-object v7, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->touchPoint:Landroid/graphics/PointF;

    int-to-float p1, p1

    int-to-float v8, v5

    invoke-virtual {v7, p1, v8}, Landroid/graphics/PointF;->set(FF)V

    .line 652
    iget-object v7, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v7}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v7

    invoke-virtual {v7}, Lde/telekom/epub/ui/views/EpubView;->isInFastMode()Z

    move-result v7

    if-nez v7, :cond_16

    .line 653
    iget-object v7, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v7}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v7

    iget-object v8, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->touchPoint:Landroid/graphics/PointF;

    invoke-virtual {v7, v8}, Lde/telekom/epub/ui/views/EpubView;->getLinkTargetLocationIfItIsALink(Landroid/graphics/PointF;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v7

    new-array v8, v4, [Ljava/lang/Object;

    .line 654
    iget-object v9, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->touchPoint:Landroid/graphics/PointF;

    aput-object v9, v8, v3

    aput-object v7, v8, v0

    const-string v9, "getLinkTargetLocationIfItIsALink(%s):%s"

    invoke-static {v9, v8}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v7, :cond_14

    .line 657
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result p1

    if-eqz p1, :cond_12

    .line 658
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    .line 660
    :cond_12
    invoke-interface {v7}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide p1

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v1}, Lde/telekom/epub/dom/interfaces/Document;->getCurrentLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v1

    invoke-interface {v1}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v1

    cmpl-double v3, p1, v1

    if-lez v3, :cond_13

    .line 661
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getCurrentPageLocation()Ljava/lang/String;

    move-result-object p2

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getCurrentPageNumber()I

    move-result v1

    invoke-virtual {p1, p2, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->showBackToInternalLinkLocationButton(Ljava/lang/String;I)V

    goto :goto_2

    .line 663
    :cond_13
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getCurrentPageLocation()Ljava/lang/String;

    move-result-object p2

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getCurrentPageNumber()I

    move-result v1

    invoke-virtual {p1, p2, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->showForwardToInternalLinkLocationButton(Ljava/lang/String;I)V

    .line 665
    :goto_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->navigateToLocation(Ljava/lang/String;)V

    .line 666
    invoke-interface {v7}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    return v0

    .line 669
    :cond_14
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isExternalLinkEnabled()Z

    move-result v7

    if-eqz v7, :cond_15

    .line 670
    iget-object v7, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v7}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v8

    iget-object v9, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->touchPoint:Landroid/graphics/PointF;

    invoke-virtual {v8, v9}, Lde/telekom/epub/ui/views/EpubView;->getExternalLinkIfItIsALink(Landroid/graphics/PointF;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->openExternalLink(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_15

    return v0

    .line 675
    :cond_15
    invoke-direct {p0, v6, v5}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->isLongPressWithoutTarget(II)Z

    move-result v5

    if-eqz v5, :cond_16

    return v0

    .line 680
    :cond_16
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iput-wide v7, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->lastPageTurn:J

    .line 681
    iget v5, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->backwardRegionPercentage:F

    iget-object v7, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v7}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v7

    invoke-virtual {v7}, Lde/telekom/epub/ui/views/EpubView;->getWidth()I

    move-result v7

    int-to-float v7, v7

    mul-float v5, v5, v7

    const-string v7, "ignore tap because move distance is too long and to the opposite direction, distance: %s, maxDistance: %s"

    cmpl-float v5, v5, p1

    if-lez v5, :cond_19

    if-eqz v1, :cond_17

    if-gez v6, :cond_17

    new-array p1, v4, [Ljava/lang/Object;

    .line 683
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, p1, v3

    sget p2, Lde/telekom/epub/ui/activities/BasicViewerActivity;->TAP_MAX_MOVE_DISTANCE_PIXEL:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, p1, v0

    invoke-static {v7, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return v0

    .line 686
    :cond_17
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->leftHandModeActivated:Z

    if-eqz p1, :cond_18

    .line 687
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->epubReaderListener:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->nextPage()V

    goto :goto_3

    .line 689
    :cond_18
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->epubReaderListener:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->previousPage()V

    :goto_3
    return v0

    .line 693
    :cond_19
    iget-object v5, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->epubReaderListener:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;

    iget-object v8, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->touchPoint:Landroid/graphics/PointF;

    invoke-virtual {v5, v8}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->touchSpecialPageArea(Landroid/graphics/PointF;)I

    move-result v5

    if-eq v5, v0, :cond_1f

    .line 694
    iget v5, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->forwardRegionPercentage:F

    iget-object v8, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v8}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v8

    invoke-virtual {v8}, Lde/telekom/epub/ui/views/EpubView;->getWidth()I

    move-result v8

    int-to-float v8, v8

    mul-float v5, v5, v8

    cmpg-float p1, v5, p1

    if-gez p1, :cond_1c

    if-eqz v1, :cond_1a

    if-lez v6, :cond_1a

    new-array p1, v4, [Ljava/lang/Object;

    .line 696
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, p1, v3

    sget p2, Lde/telekom/epub/ui/activities/BasicViewerActivity;->TAP_MAX_MOVE_DISTANCE_PIXEL:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, p1, v0

    invoke-static {v7, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return v0

    .line 699
    :cond_1a
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->leftHandModeActivated:Z

    if-eqz p1, :cond_1b

    .line 700
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->epubReaderListener:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->previousPage()V

    goto :goto_4

    .line 702
    :cond_1b
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->epubReaderListener:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->nextPage()V

    :goto_4
    return v0

    .line 706
    :cond_1c
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/EpubView;->isInFastMode()Z

    move-result p1

    if-nez p1, :cond_1f

    .line 707
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->oldX:Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->oldY:Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/high16 v3, 0x42480000    # 50.0f

    invoke-direct {p0, p1, v1, p2, v3}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->eventIsNearLocation(FFLandroid/view/MotionEvent;F)Z

    move-result p1

    if-nez p1, :cond_1e

    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->oldY:Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result p2

    add-int/lit8 p2, p2, -0x64

    int-to-float p2, p2

    cmpg-float p1, p1, p2

    if-gez p1, :cond_1d

    goto :goto_5

    .line 712
    :cond_1d
    iput-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->oldX:Ljava/lang/Float;

    iput-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->oldY:Ljava/lang/Float;

    goto :goto_6

    .line 708
    :cond_1e
    :goto_5
    iput-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->oldX:Ljava/lang/Float;

    iput-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->oldY:Ljava/lang/Float;

    .line 709
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->toggleMenusVisibility()V

    :cond_1f
    :goto_6
    return v0

    .line 725
    :cond_20
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$1300(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z

    move-result p1

    if-eqz p1, :cond_24

    .line 726
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->disableMultiTouchMode()V

    goto :goto_7

    .line 588
    :cond_21
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->oldX:Ljava/lang/Float;

    if-eqz p1, :cond_22

    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->oldY:Ljava/lang/Float;

    if-nez p1, :cond_23

    .line 589
    :cond_22
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->oldX:Ljava/lang/Float;

    .line 590
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->oldY:Ljava/lang/Float;

    .line 592
    :cond_23
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->downX:I

    .line 593
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->downY:I

    .line 594
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->skipAccidentialActionOnUpEvent:Z

    .line 596
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->fastpageturnHandler:Landroid/os/Handler;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->fastpageturnRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, p2, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 597
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->downTapEventTime:J

    .line 598
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->checkDistanceForLongPressDetection:Z

    :cond_24
    :goto_7
    return v0

    .line 556
    :cond_25
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->epubReaderListener:Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->toggleMenusVisibility()V

    .line 557
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$900(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z

    move-result p1

    if-eqz p1, :cond_26

    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$1300(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z

    move-result p1

    if-eqz p1, :cond_26

    .line 558
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubTouchListener;->disableMultiTouchMode()V

    :cond_26
    return v0
.end method
