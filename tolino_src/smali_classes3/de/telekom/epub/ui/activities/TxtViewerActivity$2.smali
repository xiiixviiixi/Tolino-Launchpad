.class Lde/telekom/epub/ui/activities/TxtViewerActivity$2;
.super Ljava/lang/Object;
.source "TxtViewerActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/TxtViewerActivity;->initViews(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# static fields
.field private static final DELAY:I = 0xc8


# instance fields
.field private final backwardRegionPercentage:F

.field private downX:F

.field private final forwardRegionPercentage:F

.field private lastPageTurn:J

.field final synthetic this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

.field final synthetic val$txtViewerListener:Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/TxtViewerActivity;Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;)V
    .locals 1

    .line 463
    iput-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->val$txtViewerListener:Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 468
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f060243

    const/4 v0, 0x1

    .line 469
    invoke-virtual {p1, p2, v0, v0}, Landroid/content/res/Resources;->getFraction(III)F

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->forwardRegionPercentage:F

    .line 472
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f06023d

    invoke-virtual {p1, p2, v0, v0}, Landroid/content/res/Resources;->getFraction(III)F

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->backwardRegionPercentage:F

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 9

    .line 478
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/TxtViewerActivity;->touchEnabled:Z

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    .line 479
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/TxtViewerActivity;->isMenuVisible:Z

    if-nez p1, :cond_1

    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/TxtViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    invoke-virtual {p1}, Lde/telekom/epub/search/ControllerSearch;->isInSearchMode()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 480
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_13

    if-eq p1, v0, :cond_12

    .line 489
    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-int p1, p1

    .line 490
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-eqz v1, :cond_10

    if-eq v1, v0, :cond_3

    goto/16 :goto_4

    .line 495
    :cond_3
    iget p2, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->downX:F

    const/4 v1, 0x0

    cmpl-float v2, p2, v1

    if-lez v2, :cond_11

    int-to-float p1, p1

    sub-float p2, p1, p2

    const/high16 v2, -0x40800000    # -1.0f

    .line 497
    iput v2, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->downX:F

    .line 499
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    sget v3, Lde/telekom/epub/ui/activities/BasicViewerActivity;->MIN_FLING_DISTANCE_PIXEL:I

    int-to-float v3, v3

    cmpl-float v2, v2, v3

    if-lez v2, :cond_5

    cmpg-float p1, p2, v1

    if-gez p1, :cond_4

    .line 501
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->val$txtViewerListener:Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->nextPage()V

    goto :goto_0

    .line 503
    :cond_4
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->val$txtViewerListener:Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->previousPage()V

    :goto_0
    return v0

    .line 506
    :cond_5
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    sget v3, Lde/telekom/epub/ui/activities/BasicViewerActivity;->TAP_MAX_MOVE_DISTANCE_PIXEL:I

    int-to-float v3, v3

    const/4 v4, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_6

    const/4 v2, 0x1

    goto :goto_1

    :cond_6
    const/4 v2, 0x0

    .line 511
    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-wide v7, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->lastPageTurn:J

    sub-long/2addr v5, v7

    const-wide/16 v7, 0xc8

    cmp-long v3, v5, v7

    if-lez v3, :cond_f

    .line 513
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->lastPageTurn:J

    .line 514
    iget v3, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->forwardRegionPercentage:F

    iget-object v4, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-static {v4}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->access$000(Lde/telekom/epub/ui/activities/TxtViewerActivity;)Lde/telekom/epub/ui/views/TxtView;

    move-result-object v4

    invoke-virtual {v4}, Lde/telekom/epub/ui/views/TxtView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float v3, v3, v4

    const-string v4, ", maxDistance: "

    const-string v5, "ignore tap because move distance is too long and to the opposite direction, distance: "

    const-string v6, "debug"

    cmpg-float v3, v3, p1

    if-gez v3, :cond_a

    if-eqz v2, :cond_8

    cmpl-float p1, p2, v1

    if-lez p1, :cond_8

    .line 516
    sget-boolean p1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p1, :cond_7

    .line 517
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p2, Lde/telekom/epub/ui/activities/BasicViewerActivity;->TAP_MAX_MOVE_DISTANCE_PIXEL:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    return v0

    .line 522
    :cond_8
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/TxtViewerActivity;->leftHandModeActivated:Z

    if-eqz p1, :cond_9

    .line 523
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->val$txtViewerListener:Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->previousPage()V

    goto :goto_2

    .line 525
    :cond_9
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->val$txtViewerListener:Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->nextPage()V

    :goto_2
    return v0

    .line 528
    :cond_a
    iget v3, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->backwardRegionPercentage:F

    iget-object v7, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-static {v7}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->access$000(Lde/telekom/epub/ui/activities/TxtViewerActivity;)Lde/telekom/epub/ui/views/TxtView;

    move-result-object v7

    invoke-virtual {v7}, Lde/telekom/epub/ui/views/TxtView;->getWidth()I

    move-result v7

    int-to-float v7, v7

    mul-float v3, v3, v7

    cmpl-float p1, v3, p1

    if-lez p1, :cond_e

    if-eqz v2, :cond_c

    cmpg-float p1, p2, v1

    if-gez p1, :cond_c

    .line 530
    sget-boolean p1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p1, :cond_b

    .line 531
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p2, Lde/telekom/epub/ui/activities/BasicViewerActivity;->TAP_MAX_MOVE_DISTANCE_PIXEL:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b
    return v0

    .line 536
    :cond_c
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    iget-boolean p1, p1, Lde/telekom/epub/ui/activities/TxtViewerActivity;->leftHandModeActivated:Z

    if-eqz p1, :cond_d

    .line 537
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->val$txtViewerListener:Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->nextPage()V

    goto :goto_3

    .line 539
    :cond_d
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->val$txtViewerListener:Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->previousPage()V

    :goto_3
    return v0

    .line 543
    :cond_e
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->toggleMenusVisibility()V

    return v0

    .line 547
    :cond_f
    invoke-static {}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->access$500()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "ignore page turning: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "<"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0xc8

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v4

    .line 492
    :cond_10
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->downX:F

    :cond_11
    :goto_4
    return v0

    .line 484
    :cond_12
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$2;->val$txtViewerListener:Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListener;->toggleMenusVisibility()V

    :cond_13
    return v0
.end method
