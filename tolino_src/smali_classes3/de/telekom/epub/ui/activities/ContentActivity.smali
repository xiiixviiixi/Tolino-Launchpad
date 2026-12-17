.class public Lde/telekom/epub/ui/activities/ContentActivity;
.super Lde/telekom/epub/ui/activities/BasicContentActivity;
.source "ContentActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/ContentActivity$ContextMenuButtonListenerImpl;,
        Lde/telekom/epub/ui/activities/ContentActivity$WiFiConnectionListenerInitAndLogin;,
        Lde/telekom/epub/ui/activities/ContentActivity$OnInitAndLoginButtonAction;,
        Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;,
        Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;,
        Lde/telekom/epub/ui/activities/ContentActivity$OverflowMenuButtonListenerDeliverablesImpl;,
        Lde/telekom/epub/ui/activities/ContentActivity$AddOrRemoveCollectionsToFinishedReadingsAsynchTask;,
        Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static currentPage:I

.field private static numberOfHorizontalGridElements:I

.field private static numberOfListElements:I

.field private static numberOfVerticalGridElements:I


# instance fields
.field private chooseTitlesForCollection:Z

.field private controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

.field private isWifiStartedForInitialization:Z

.field private isWorkflowStartedForCollectionFinishedReadings:Z

.field private loadContentAsynchTask:Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;

.field private pagingView:Lde/telekom/epub/ui/views/PagingView;

.field private pkCollectionAddDeliverablesTo:J

.field private selectTitlesForNewCollection:Z

.field private titleSetViaIntent:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 386
    const-class v0, Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/ContentActivity;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x1

    .line 390
    sput v0, Lde/telekom/epub/ui/activities/ContentActivity;->currentPage:I

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 50
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;-><init>()V

    const/4 v0, 0x0

    .line 385
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->isWifiStartedForInitialization:Z

    const-wide/16 v1, -0x1

    .line 391
    iput-wide v1, p0, Lde/telekom/epub/ui/activities/ContentActivity;->pkCollectionAddDeliverablesTo:J

    .line 392
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->selectTitlesForNewCollection:Z

    .line 394
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->titleSetViaIntent:Z

    .line 395
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->chooseTitlesForCollection:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/ContentActivity;)Lde/telekom/epub/ui/views/PagingView;
    .locals 0

    .line 50
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/ContentActivity;)J
    .locals 2

    .line 50
    iget-wide v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->pkCollectionAddDeliverablesTo:J

    return-wide v0
.end method

.method static synthetic access$1302(I)I
    .locals 0

    .line 50
    sput p0, Lde/telekom/epub/ui/activities/ContentActivity;->currentPage:I

    return p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/ContentActivity;)Z
    .locals 0

    .line 50
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->isWorkflowStartedForCollectionFinishedReadings:Z

    return p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/ContentActivity;)Lde/telekom/epub/ui/controller/ControllerContentView;
    .locals 0

    .line 50
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    return-object p0
.end method

.method static synthetic access$402(Lde/telekom/epub/ui/activities/ContentActivity;Z)Z
    .locals 0

    .line 50
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/ContentActivity;->isWifiStartedForInitialization:Z

    return p1
.end method

.method static synthetic access$502(Lde/telekom/epub/ui/activities/ContentActivity;Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;)Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;
    .locals 0

    .line 50
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;

    return-object p1
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/ContentActivity;Ljava/util/List;Z)V
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/ContentActivity;->updateContentList(Ljava/util/List;Z)V

    return-void
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/ContentActivity;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ContentActivity;->startWifiSettingsForResult()V

    return-void
.end method

.method private continueWorkflowToAddDeliverableToCollection()V
    .locals 4

    .line 442
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->selectTitlesForNewCollection:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    .line 447
    :goto_0
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ContentActivity;->switchToSelectionMode(I)V

    .line 448
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz v1, :cond_1

    .line 449
    iget-wide v2, p0, Lde/telekom/epub/ui/activities/ContentActivity;->pkCollectionAddDeliverablesTo:J

    invoke-virtual {v1, v2, v3}, Lde/telekom/epub/ui/controller/ControllerContentView;->setCollectionContent(J)V

    .line 450
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Lde/telekom/epub/ui/controller/ControllerContentView;->enableSelectionMode(IZ)V

    :cond_1
    return-void
.end method

.method private handleIntent(Landroid/content/Intent;)V
    .locals 6

    const-string v0, "de.telekom.epub.intent.EXTRA_IS_LIBRARY_EMPTY"

    .line 406
    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    .line 407
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ContentActivity;->findMainMenuViews()V

    .line 408
    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    xor-int/2addr v0, v3

    .line 409
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ContentActivity;->enabledButtons(Z)V

    :cond_0
    const-string v0, "de.telekom.epub.intent.EXTRA_SHOULD_TRY_TO_SYNC"

    .line 411
    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 412
    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 413
    new-instance v0, Lde/telekom/epub/ui/activities/ContentActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/ContentActivity$1;-><init>(Lde/telekom/epub/ui/activities/ContentActivity;)V

    invoke-virtual {p0, v3, v0}, Lde/telekom/epub/ui/activities/ContentActivity;->sync(ZLjava/lang/Runnable;)V

    :cond_1
    const-string v0, "com.telekom.epub.application.EXTRA_PK_COLLECTION"

    .line 422
    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-wide/16 v4, -0x1

    .line 423
    invoke-virtual {p1, v0, v4, v5}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->pkCollectionAddDeliverablesTo:J

    const-string v0, "de.telekom.epub.intent.EXTRA_COLLECTION_IS_NEW"

    .line 424
    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->selectTitlesForNewCollection:Z

    const-string v0, "de.telekom.epub.intent.EXTRA_BOOLEAN_IS_COLLECTION_FINISHED_READINGS"

    .line 425
    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->isWorkflowStartedForCollectionFinishedReadings:Z

    .line 426
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/ContentActivity;->titleSetViaIntent:Z

    .line 427
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/ContentActivity;->chooseTitlesForCollection:Z

    if-nez v0, :cond_2

    .line 429
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/ContentActivity;->currentShowFinishedReadings:Z

    .line 432
    :cond_2
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/ContentActivity;->checkForClearedStackState(Landroid/content/Intent;)V

    return-void
.end method

.method private initCommonViews()V
    .locals 2

    .line 518
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->titleSetViaIntent:Z

    const v1, 0x7f0800ac

    if-nez v0, :cond_0

    .line 519
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/ContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0e0356

    .line 520
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/ContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 522
    :cond_0
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/ContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0e0357

    .line 523
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/ContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0800f0

    .line 524
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0e035e

    .line 525
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/ContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    .line 526
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->titleSetViaIntent:Z

    .line 528
    :goto_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ContentActivity;->initTabs()V

    .line 529
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ContentActivity;->initMainMenu()V

    .line 530
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ContentActivity;->initContextMenu()V

    .line 531
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ContentActivity;->initPagingView()V

    return-void
.end method

.method private initContextMenu()V
    .locals 4

    const v0, 0x7f0801af

    .line 536
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/ContextMenu;

    .line 537
    new-instance v1, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    new-instance v2, Lde/telekom/epub/ui/activities/ContentActivity$ContextMenuButtonListenerImpl;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lde/telekom/epub/ui/activities/ContentActivity$ContextMenuButtonListenerImpl;-><init>(Lde/telekom/epub/ui/activities/ContentActivity;Lde/telekom/epub/ui/activities/ContentActivity$1;)V

    invoke-direct {v1, p0, v0, v2}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/ui/views/ContextMenu;Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    return-void
.end method

.method private initMainMenu()V
    .locals 2

    .line 541
    new-instance v0, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/ContentActivity$OnMainMenuButtonClickListenerImpl;-><init>(Lde/telekom/epub/ui/activities/ContentActivity;Lde/telekom/epub/ui/activities/ContentActivity$1;)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/activities/ContentActivity;->initMainMenuViews(ZLde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;)V

    .line 542
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ContentActivity;->initOverflowMenu()V

    return-void
.end method

.method private initOverflowMenu()V
    .locals 4

    const v0, 0x7f0801b2

    .line 546
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/ContextMenu;

    .line 547
    new-instance v1, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    new-instance v2, Lde/telekom/epub/ui/activities/ContentActivity$OverflowMenuButtonListenerDeliverablesImpl;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lde/telekom/epub/ui/activities/ContentActivity$OverflowMenuButtonListenerDeliverablesImpl;-><init>(Lde/telekom/epub/ui/activities/ContentActivity;Lde/telekom/epub/ui/activities/ContentActivity$1;)V

    invoke-direct {v1, v0, v2}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;-><init>(Lde/telekom/epub/ui/views/ContextMenu;Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity;->overflowMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    .line 548
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->overflowMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    check-cast v0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->hideOverflowMenuButtonRemoveFromCollection()V

    return-void
.end method

.method private initPagingView()V
    .locals 11

    const v0, 0x7f0800c2

    .line 553
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    .line 554
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x3

    const v3, 0x7f0801ce

    .line 556
    invoke-virtual {v1, v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 557
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 559
    new-instance v0, Lde/telekom/epub/ui/controller/ControllerContentView;

    iget-boolean v8, p0, Lde/telekom/epub/ui/activities/ContentActivity;->currentShowFinishedReadings:Z

    iget v9, p0, Lde/telekom/epub/ui/activities/ContentActivity;->currentViewMode:I

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    move-object v10, v1

    check-cast v10, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    const/4 v7, 0x0

    move-object v4, v0

    move-object v5, p0

    move-object v6, p0

    invoke-direct/range {v4 .. v10}, Lde/telekom/epub/ui/controller/ControllerContentView;-><init>(Lde/telekom/epub/reader/ReaderOpeningActivity;Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;ZZILde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    const v0, 0x7f0800e6

    .line 560
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/PagingView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    .line 561
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefCurrentPageTitles()I

    move-result v0

    sput v0, Lde/telekom/epub/ui/activities/ContentActivity;->currentPage:I

    .line 562
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/PagingView;->setCurrentPage(I)V

    .line 563
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/controller/ControllerContentView;->getListAdapter()Lde/telekom/epub/ui/adapter/ContentListAdapter;

    move-result-object v1

    sget v2, Lde/telekom/epub/ui/activities/ContentActivity;->numberOfListElements:I

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/views/PagingView;->setListAdapter(Landroid/widget/ListAdapter;I)V

    .line 566
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/controller/ControllerContentView;->getGridAdapter()Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    move-result-object v1

    sget v2, Lde/telekom/epub/ui/activities/ContentActivity;->numberOfHorizontalGridElements:I

    sget v3, Lde/telekom/epub/ui/activities/ContentActivity;->numberOfVerticalGridElements:I

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lde/telekom/epub/ui/views/PagingView;->setGridAdapter(Landroid/widget/ListAdapter;IIZ)V

    .line 571
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/ContentActivity$5;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ContentActivity$5;-><init>(Lde/telekom/epub/ui/activities/ContentActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setOnPagingChangedListener(Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;)V

    .line 594
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/ContentActivity$6;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ContentActivity$6;-><init>(Lde/telekom/epub/ui/activities/ContentActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setSwipeGestureDetectionOuterLeftListener(Lde/telekom/epub/ui/views/PagingView$SwipeGestureDetectionOuterLeftListener;)V

    .line 605
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setPagingViewController(Lde/telekom/epub/ui/views/PagingView$PagingViewController;)V

    .line 606
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    iget v1, p0, Lde/telekom/epub/ui/activities/ContentActivity;->currentViewMode:I

    invoke-virtual {v0, v1, v4}, Lde/telekom/epub/ui/views/PagingView;->setViewMode(IZ)V

    .line 607
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/BasicContentActivity$ContextMenuOnPagingViewItemLongClickListener;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/BasicContentActivity$ContextMenuOnPagingViewItemLongClickListener;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/ui/controller/ControllerContentView;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    return-void
.end method

.method private initTabs()V
    .locals 5

    .line 456
    sget-object v0, Lde/telekom/epub/ui/activities/ContentActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "initTabs"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const v0, 0x7f0801cd

    .line 457
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f0801ca

    .line 458
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/ContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    const v2, 0x7f0801cb

    .line 459
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/ContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 461
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isMagnModeEnabled()Z

    move-result v3

    if-nez v3, :cond_0

    .line 462
    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 463
    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TelekomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 464
    invoke-virtual {v2}, Lde/telekom/epub/ui/views/TelekomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    const/4 v3, 0x1

    .line 466
    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setSelected(Z)V

    .line 467
    iget-boolean v4, p0, Lde/telekom/epub/ui/activities/ContentActivity;->isSelectionMode:Z

    if-nez v4, :cond_1

    iget-boolean v4, p0, Lde/telekom/epub/ui/activities/ContentActivity;->chooseTitlesForCollection:Z

    if-nez v4, :cond_1

    .line 468
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v4

    invoke-virtual {v4, v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLibraryTab(I)V

    .line 471
    :cond_1
    new-instance v3, Lde/telekom/epub/ui/activities/ContentActivity$2;

    invoke-direct {v3, p0, v0, v1, v2}, Lde/telekom/epub/ui/activities/ContentActivity$2;-><init>(Lde/telekom/epub/ui/activities/ContentActivity;Lde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomTextView;)V

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 481
    new-instance v3, Lde/telekom/epub/ui/activities/ContentActivity$3;

    invoke-direct {v3, p0, v0, v1, v2}, Lde/telekom/epub/ui/activities/ContentActivity$3;-><init>(Lde/telekom/epub/ui/activities/ContentActivity;Lde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomTextView;)V

    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 498
    new-instance v3, Lde/telekom/epub/ui/activities/ContentActivity$4;

    invoke-direct {v3, p0, v0, v1, v2}, Lde/telekom/epub/ui/activities/ContentActivity$4;-><init>(Lde/telekom/epub/ui/activities/ContentActivity;Lde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomTextView;)V

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private startWifiSettingsForResult()V
    .locals 2

    .line 772
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "de.telekom.epub.intent.ACTION_WIFI_SETTINGS_CLOSE_ON_CONNECTION"

    .line 773
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/16 v1, 0xa

    .line 774
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/ContentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private updateContentList(Ljava/util/List;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;Z)V"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 800
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 802
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 806
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ContentActivity;->initEmptyLibraryView(Lde/telekom/epub/ui/views/PagingView;)V

    .line 807
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->mainMenuButtonOverflow:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 808
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->mainMenuButtonViewModeWithSortMode:Landroid/view/View;

    if-eqz p2, :cond_1

    const/4 v1, 0x0

    :cond_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_2
    const/4 p2, 0x1

    .line 813
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/activities/ContentActivity;->enabledButtons(Z)V

    .line 815
    :goto_0
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz p2, :cond_3

    .line 816
    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->updateContentList(Ljava/util/List;)V

    :cond_3
    return-void
.end method


# virtual methods
.method protected deselectAllItems(Z)V
    .locals 1

    .line 678
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz v0, :cond_0

    .line 679
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->deselectAllItems(Z)V

    .line 680
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->getCurrentAdapter()Landroid/widget/BaseAdapter;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f0801ae

    return v0
.end method

.method protected getSelectedItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation

    .line 694
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz v0, :cond_0

    .line 695
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->getSelectedDeliverables()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 613
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0xa

    if-ne p1, v0, :cond_0

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    if-eqz p3, :cond_0

    const-string p1, "de.telekom.epub.intent.EXTRA_BOOLEAN_ALL_CONTENT_DELETED"

    .line 615
    invoke-virtual {p3, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    .line 616
    invoke-virtual {p3, p1, p2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 617
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ContentActivity;->updateContentList()V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 628
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 629
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ContentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f090026

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    sput p1, Lde/telekom/epub/ui/activities/ContentActivity;->numberOfListElements:I

    .line 630
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ContentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f090022

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    sput p1, Lde/telekom/epub/ui/activities/ContentActivity;->numberOfHorizontalGridElements:I

    .line 631
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ContentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f090023

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    sput p1, Lde/telekom/epub/ui/activities/ContentActivity;->numberOfVerticalGridElements:I

    const p1, 0x7f0b004e

    .line 633
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/ContentActivity;->setContentView(I)V

    .line 634
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSortingOption()Lde/telekom/epub/utils/OrderBy;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    .line 635
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefApplicationViewMode()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/activities/ContentActivity;->currentViewMode:I

    .line 636
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ContentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ContentActivity;->handleIntent(Landroid/content/Intent;)V

    .line 637
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ContentActivity;->initCommonViews()V

    const/4 p1, 0x1

    .line 638
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/ContentActivity;->supportsResumeBulkActionAfterInterrupt:Z

    .line 640
    iget-wide v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->pkCollectionAddDeliverablesTo:J

    const-wide/16 v2, -0x1

    cmp-long p1, v0, v2

    if-eqz p1, :cond_0

    .line 641
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ContentActivity;->continueWorkflowToAddDeliverableToCollection()V

    :cond_0
    return-void
.end method

.method protected onDataChanged()V
    .locals 0

    .line 658
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ContentActivity;->updateContentList()V

    .line 659
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onDataChanged()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 668
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onDestroy()V

    .line 669
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz v0, :cond_0

    .line 670
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->cleanUp()V

    const/4 v0, 0x0

    .line 671
    iput-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    :cond_0
    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 647
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 648
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onPause()V

    .line 649
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    sget v1, Lde/telekom/epub/ui/activities/ContentActivity;->currentPage:I

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefCurrentPageTitles(I)V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 720
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onResume()V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setupLibraryLocalCloudToggle(Landroid/app/Activity;)V

    .line 721
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ContentActivity;->updateContentList()V

    const/4 v0, 0x1

    .line 722
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ContentActivity;->alertOptionalUpdateIfAvailable(Z)Z

    .line 723
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/PagingView;->getPageButtonViewListener()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 724
    sget-object v0, Lde/telekom/epub/ui/activities/ContentActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Loading library finished"

    invoke-static {v0, v1}, Lde/telekom/epub/utils/wifi/PerformanceLoggerUtil;->logEnd(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onShowFinishedReadingsChanged(Z)V
    .locals 1

    .line 835
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/ContentActivity;->currentShowFinishedReadings:Z

    .line 836
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->setShowFinishedReadings(Z)V

    .line 837
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ContentActivity;->refreshContentList()V

    return-void
.end method

.method public onSortationChanged(Lde/telekom/epub/utils/OrderBy;)V
    .locals 1

    .line 733
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    .line 734
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefSortingOption(Lde/telekom/epub/utils/OrderBy;)V

    .line 735
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ContentActivity;->clearMainMenuButtons()V

    .line 736
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ContentActivity;->updateContentList()V

    .line 737
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PagingView;->resetPaging()V

    return-void
.end method

.method protected onViewModeChanged(I)V
    .locals 2

    .line 746
    iput p1, p0, Lde/telekom/epub/ui/activities/ContentActivity;->currentViewMode:I

    .line 747
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->updateCurrrentViewMode(I)V

    .line 748
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefApplicationViewMode(I)V

    .line 749
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    iget v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->currentViewMode:I

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setViewMode(IZ)V

    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 1

    .line 755
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onWifiRequestCanceled()V

    const/4 v0, 0x0

    .line 756
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->isWifiStartedForInitialization:Z

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 3

    .line 762
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onWifiRequestSuccessful()V

    .line 763
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->isWifiStartedForInitialization:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 764
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/ContentActivity;->showProgressDialog(ZZ)V

    .line 765
    new-instance v0, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lde/telekom/epub/ui/activities/ContentActivity$AppInitializationListener;-><init>(Lde/telekom/epub/ui/activities/ContentActivity;Lde/telekom/epub/ui/activities/ContentActivity$1;)V

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->initializeApplication(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    .line 766
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/ContentActivity;->isWifiStartedForInitialization:Z

    :cond_0
    return-void
.end method

.method protected refreshContentList()V
    .locals 0

    .line 829
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ContentActivity;->updateContentList()V

    return-void
.end method

.method protected selectAllItems()V
    .locals 1

    .line 686
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz v0, :cond_0

    .line 687
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->selectAllItems()V

    .line 688
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->getCurrentAdapter()Landroid/widget/BaseAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method public setActiveCallBean(Lde/telekom/epub/business/BusinessCall;)V
    .locals 0

    return-void
.end method

.method public updateContentList()V
    .locals 3

    .line 784
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 785
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;->cancel(Z)Z

    .line 787
    :cond_0
    new-instance v0, Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;-><init>(Lde/telekom/epub/ui/activities/ContentActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;

    new-array v1, v1, [Ljava/lang/Void;

    # Load in parallel so the Library does not wait behind the Home async task.
    sget-object v2, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    .line 788
    invoke-virtual {v0, v2, v1}, Lde/telekom/epub/ui/activities/ContentActivity$LoadContentAsynchTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method protected updateSelectionToResumeBulkAction()Z
    .locals 2

    .line 702
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz v0, :cond_2

    .line 703
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->validateSelectedDeliverable()V

    .line 704
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->getSelectedDeliverables()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 705
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 707
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/ContentActivity;->leaveSelectionMode(Z)V

    goto :goto_1

    .line 709
    :cond_1
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ContentActivity;->updateReadyButton(I)V

    :cond_2
    :goto_1
    const/4 v0, 0x1

    return v0
.end method
