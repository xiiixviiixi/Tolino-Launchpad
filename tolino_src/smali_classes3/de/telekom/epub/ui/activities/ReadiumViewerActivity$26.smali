.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->setWebViewOnTouchListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    .line 1495
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0, p2}, Lde/telekom/epub/ui/activities/ReaderChrome;->handleTopSwipe(Landroid/app/Activity;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_topswipe

    const/4 v0, 0x1

    return v0

    :cond_topswipe
    const/4 p1, 0x1

    new-array v0, p1, [Ljava/lang/Object;

    .line 1498
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2300(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "onTouch()  isInSelectionMode=%s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1499
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2400(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v2

    .line 1500
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->touchEnabled:Z

    if-nez v0, :cond_1

    return p1

    .line 1501
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2300(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v2

    .line 1502
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    new-instance v1, Landroid/graphics/Point;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    float-to-int v3, v3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    float-to-int v4, v4

    invoke-direct {v1, v3, v4}, Landroid/graphics/Point;-><init>(II)V

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2502(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/graphics/Point;)Landroid/graphics/Point;

    .line 1503
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->hideBackToInternalLinkLocationButton()V

    .line 1504
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->hideForwardToInternalLinkLocationButton()V

    .line 1505
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isMenuVisible:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    invoke-virtual {v0}, Lde/telekom/epub/search/ControllerSearch;->isInSearchMode()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1506
    :cond_3
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v0

    const-string v1, "isMenuVisible /"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1507
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_10

    if-eq v0, p1, :cond_f

    .line 1518
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2300(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 1519
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2600(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Landroid/view/ScaleGestureDetector;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 1520
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const-string v1, "readium2ss inpinchzoom return true /"

    if-nez v0, :cond_6

    .line 1521
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    float-to-int v3, v3

    invoke-static {v0, v3}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2702(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;I)I

    .line 1522
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    float-to-int p2, p2

    invoke-static {v0, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2802(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;I)I

    .line 1523
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2900(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z

    move-result p2

    if-nez p2, :cond_5

    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3000(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z

    move-result p2

    if-eqz p2, :cond_e

    .line 1524
    :cond_5
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return p1

    .line 1527
    :cond_6
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v3, 0x5

    if-eq v0, v3, :cond_d

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v3, 0x6

    if-ne v0, v3, :cond_7

    goto/16 :goto_1

    .line 1530
    :cond_7
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, p1, :cond_e

    .line 1531
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ACTION_UP /"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1532
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3200(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3102(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 1533
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3400(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3302(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 1534
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3600(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3502(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 1535
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3800(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)I

    move-result v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3702(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;I)I

    .line 1536
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getCurrentChapterTocListIndex()I

    move-result v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3902(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;I)I

    .line 1538
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2900(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z

    move-result v0

    if-nez v0, :cond_b

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3000(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_0

    .line 1545
    :cond_8
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2700(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)I

    move-result v0

    if-lez v0, :cond_e

    .line 1546
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    float-to-int p2, p2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2700(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)I

    move-result v0

    sub-int/2addr p2, v0

    .line 1547
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v0

    sget v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->MIN_FLING_DISTANCE_PIXEL:I

    if-le v0, v1, :cond_e

    .line 1549
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MIN_FLING_DISTANCE_PIXEL /"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-gez p2, :cond_a

    .line 1551
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isAfterLastPage()Z

    move-result p2

    if-eqz p2, :cond_9

    .line 1552
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p2}, Lde/telekom/epub/utils/ScreenHelper;->stopSuspendLeavePreloading(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    .line 1553
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->showRecommendations()V

    .line 1554
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object p2

    const-string v0, "showRecommendations() / return true"

    invoke-static {p2, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return p1

    .line 1557
    :cond_9
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->nextPage()V

    .line 1558
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object p2

    const-string v0, "nextPage() / return true"

    invoke-static {p2, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return p1

    .line 1562
    :cond_a
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->previousPage()V

    .line 1563
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object p2

    const-string v0, "previousPage() / return true"

    invoke-static {p2, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return p1

    .line 1539
    :cond_b
    :goto_0
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$4000(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z

    move-result p2

    if-eqz p2, :cond_c

    .line 1540
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->disableMultiTouchMode()V

    .line 1542
    :cond_c
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object p2

    const-string v0, "inMultiTouchMode || isPinchZoomWindowShown / return true"

    invoke-static {p2, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return p1

    .line 1528
    :cond_d
    :goto_1
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return p1

    .line 1570
    :cond_e
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object p1

    const-string p2, "fallthrough / return false"

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    .line 1512
    :cond_f
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->toggleMenusVisibility()V

    .line 1513
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object p2

    const-string v0, "ACTION_UP / return true"

    invoke-static {p2, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return p1

    .line 1509
    :cond_10
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object p2

    const-string v0, "ACTION_DOWN / return true"

    invoke-static {p2, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return p1
.end method
