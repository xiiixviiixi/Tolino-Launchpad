.class public Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;
.super Ljava/lang/Object;
.source "EpubViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/interfaces/ViewerGestureAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/EpubViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "EpubReaderListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V
    .locals 0

    .line 214
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private nextPageCore()V
    .locals 6

    .line 297
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isAfterLastPage()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView;->getDrawingStatus()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 298
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->stopSuspendLeavePreloading(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V

    .line 299
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->showRecommendations()V

    goto :goto_0

    .line 309
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_PRELOADING()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 310
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$500(Lde/telekom/epub/ui/activities/EpubViewerActivity;)J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x7d0

    cmp-long v0, v2, v4

    if-gez v0, :cond_1

    .line 311
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/EpubView;->setNextPageNotForPreloading(Z)V

    .line 315
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$600(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 316
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v0

    iget-object v3, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v3}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getCurrentPageLocation()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v4}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getCurrentPageNumber()I

    move-result v4

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/ui/views/EpubView;->setStartLocationAndPage(Ljava/lang/String;I)V

    .line 317
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$602(Lde/telekom/epub/ui/activities/EpubViewerActivity;Z)Z

    .line 321
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView;->getDrawingStatus()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 322
    new-instance v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4}, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;Lde/telekom/epub/ui/activities/EpubViewerActivity$1;)V

    new-array v3, v1, [Ljava/lang/Boolean;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    aput-object v1, v3, v2

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 324
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->makeMenuInvisible()V

    :goto_0
    return-void
.end method

.method private previousPageCore()V
    .locals 5

    .line 338
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$800(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 339
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->showProgressDialog(ZZ)V

    return-void

    .line 343
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$600(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 344
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v0

    iget-object v3, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v3}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getCurrentPageLocation()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v4}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getCurrentPageNumber()I

    move-result v4

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/ui/views/EpubView;->setStartLocationAndPage(Ljava/lang/String;I)V

    .line 345
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$602(Lde/telekom/epub/ui/activities/EpubViewerActivity;Z)Z

    .line 347
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView;->getDrawingStatus()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 348
    new-instance v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4}, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;Lde/telekom/epub/ui/activities/EpubViewerActivity$1;)V

    new-array v1, v1, [Ljava/lang/Boolean;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$PagingAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 350
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->makeMenuInvisible()V

    return-void
.end method


# virtual methods
.method public dragBy(FF)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public getHeight()F
    .locals 1

    .line 225
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    return v0
.end method

.method public getWidth()F
    .locals 1

    .line 231
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    return v0
.end method

.method public handleClick(Landroid/graphics/PointF;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public invalidate()V
    .locals 0

    return-void
.end method

.method public isMenuShownOfInSearchMode()Z
    .locals 1

    .line 387
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isMenuVisible:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    invoke-virtual {v0}, Lde/telekom/epub/search/ControllerSearch;->isInSearchMode()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public nextPage()V
    .locals 1

    .line 288
    sget-object v0, Lde/telekom/epub/utils/Benchmarker;->PAGE_TURN_TYPE_NEXT:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/utils/Benchmarker;->startPageTurn(Ljava/lang/String;)V

    .line 289
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 290
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->nextPageCore()V

    :cond_0
    return-void
.end method

.method public nextPartOfPage()V
    .locals 0

    return-void
.end method

.method public nextPartOfPageBottom(Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V
    .locals 0

    return-void
.end method

.method public nextPartOfPageRight(ZLde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V
    .locals 0

    return-void
.end method

.method public previousPage()V
    .locals 1

    .line 331
    sget-object v0, Lde/telekom/epub/utils/Benchmarker;->PAGE_TURN_TYPE_PREV:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/utils/Benchmarker;->startPageTurn(Ljava/lang/String;)V

    .line 332
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 333
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->previousPageCore()V

    :cond_0
    return-void
.end method

.method public previousPartOfPage()V
    .locals 0

    return-void
.end method

.method public previousPartOfPageLeft(ZLde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V
    .locals 0

    return-void
.end method

.method public previousPartOfPageTop(Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V
    .locals 0

    return-void
.end method

.method public toggleMenusVisibility()V
    .locals 4

    .line 356
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$800(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 357
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->showProgressDialog(ZZ)V

    return-void

    .line 360
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$502(Lde/telekom/epub/ui/activities/EpubViewerActivity;J)J

    .line 361
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    invoke-virtual {v0}, Lde/telekom/epub/search/ControllerSearch;->isInSearchMode()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 362
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    invoke-virtual {v0, v1}, Lde/telekom/epub/search/ControllerSearch;->cancelSearchMode(Z)V

    return-void

    .line 365
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isNavigationMenuVisible:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isMenuVisible:Z

    if-nez v0, :cond_2

    .line 366
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->hideNavigationMenu()V

    return-void

    .line 369
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$900(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isMenuVisible:Z

    if-eqz v0, :cond_4

    .line 370
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->toggleMenusVisibility()V

    :cond_4
    return-void
.end method

.method public touchSpecialPageArea(Landroid/graphics/PointF;)I
    .locals 1

    .line 378
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$EpubReaderListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/EpubView;->touchDogear(Landroid/graphics/PointF;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    return p1
.end method
