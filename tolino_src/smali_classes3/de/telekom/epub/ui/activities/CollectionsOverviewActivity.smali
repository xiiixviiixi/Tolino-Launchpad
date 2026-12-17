.class public Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;
.super Lde/telekom/epub/ui/activities/BasicContentActivity;
.source "CollectionsOverviewActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$CollectionSelectionListenerImpl;,
        Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuOnPagingViewItemLongClickListener;,
        Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;,
        Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;,
        Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;,
        Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OnMainMenuButtonClickListenerImpl;
    }
.end annotation


# static fields
.field public static final COLLECTION_ASTERIX_CATEGORY:Ljava/lang/String; = "autocollection"

.field public static final COLLECTION_FINISHED_CATEGORY:Ljava/lang/String; = "system"

.field public static final COLLECTION_FINISHED_ITEMS_LOGICAL_NAME:Ljava/lang/String; = "##+finished+##"

.field private static final METADATA_SHOW_DIALOG_TIMES:I = 0x2

.field private static numberOfGridElementsHorizontal:I

.field private static numberOfGridElementsVertical:I

.field private static numberOfListElements:I


# instance fields
.field private controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

.field private currentPage:I

.field private enableSelectModeForDeletion:Z

.field private isPickMode:Z

.field private isPickModeForMultipleDeliverables:Z

.field private loadContentAsynchTask:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;

.field private mPagingView:Lde/telekom/epub/ui/views/PagingView;

.field private m_toast:Lde/telekom/epub/ui/dialog/TelekomToast;

.field private menuButtonAddCollection:Landroid/view/View;

.field private metadataSyncDialog:Landroid/app/Dialog;

.field private pkDeliverable:J

.field private tabBar:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 57
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;-><init>()V

    const/4 v0, 0x0

    .line 329
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isPickMode:Z

    .line 330
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isPickModeForMultipleDeliverables:Z

    const/4 v1, 0x0

    .line 333
    iput-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->m_toast:Lde/telekom/epub/ui/dialog/TelekomToast;

    const/4 v2, 0x1

    .line 337
    iput v2, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->currentPage:I

    .line 338
    iput-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->tabBar:Landroid/view/View;

    .line 339
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->enableSelectModeForDeletion:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)Lde/telekom/epub/ui/views/PagingView;
    .locals 0

    .line 57
    iget-object p0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->mPagingView:Lde/telekom/epub/ui/views/PagingView;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;I)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->showCollectionDeletedDialog(I)V

    return-void
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;I)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->adjustTabBarHeight(I)V

    return-void
.end method

.method static synthetic access$1102(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;)Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;
    .locals 0

    .line 57
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;

    return-object p1
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->hideLoadingDialog()V

    return-void
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->onAddCollectionButtonPressed()V

    return-void
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)Z
    .locals 0

    .line 57
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isPickMode:Z

    return p0
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)Lde/telekom/epub/ui/dialog/TelekomToast;
    .locals 0

    .line 57
    iget-object p0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->m_toast:Lde/telekom/epub/ui/dialog/TelekomToast;

    return-object p0
.end method

.method static synthetic access$1602(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Lde/telekom/epub/ui/dialog/TelekomToast;)Lde/telekom/epub/ui/dialog/TelekomToast;
    .locals 0

    .line 57
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->m_toast:Lde/telekom/epub/ui/dialog/TelekomToast;

    return-object p1
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)J
    .locals 2

    .line 57
    iget-wide v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->pkDeliverable:J

    return-wide v0
.end method

.method static synthetic access$1800(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)Z
    .locals 0

    .line 57
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isPickModeForMultipleDeliverables:Z

    return p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)Landroid/view/View;
    .locals 0

    .line 57
    iget-object p0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->menuButtonAddCollection:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$2002(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;I)I
    .locals 0

    .line 57
    iput p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->currentPage:I

    return p1
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)Z
    .locals 0

    .line 57
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->enableSelectModeForDeletion:Z

    return p0
.end method

.method static synthetic access$302(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Z)Z
    .locals 0

    .line 57
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->enableSelectModeForDeletion:Z

    return p1
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)Lde/telekom/epub/ui/controller/ControllerContentViewCollections;
    .locals 0

    .line 57
    iget-object p0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->showForcedSyncDialog()V

    return-void
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->initEmptyScreenViews()V

    return-void
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Ljava/util/List;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->updateOverflowMenuButton(Ljava/util/List;)V

    return-void
.end method

.method private adjustTabBarHeight(I)V
    .locals 4

    .line 765
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_IS_LARGE_SCREEN()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 766
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->tabBar:Landroid/view/View;

    if-nez v0, :cond_0

    const v0, 0x7f0801ce

    .line 767
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->tabBar:Landroid/view/View;

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 769
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->mPagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PagingView;->isShownEmptyView()Z

    move-result p1

    if-nez p1, :cond_1

    .line 770
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f060059

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    .line 771
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->tabBar:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->tabBar:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    iget-object v3, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->tabBar:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_0

    .line 773
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->tabBar:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->tabBar:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->tabBar:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    :cond_2
    :goto_0
    return-void
.end method

.method private handleIntent(Landroid/content/Intent;)V
    .locals 6

    .line 362
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.PICK"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 363
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isPickMode:Z

    const-string v1, "com.telekom.epub.application.EXTRA_PK_DELIVERABLE"

    const-wide/16 v2, -0x1

    .line 364
    invoke-virtual {p1, v1, v2, v3}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v4

    iput-wide v4, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->pkDeliverable:J

    cmp-long v1, v4, v2

    if-nez v1, :cond_0

    const-string v1, "de.telekom.epub.intent.EXTRA_COLLECTION_ADD_DELIVERABLES_MULTIPLE"

    .line 365
    invoke-virtual {p1, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 366
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isPickModeForMultipleDeliverables:Z

    .line 369
    :cond_0
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->checkForClearedStackState(Landroid/content/Intent;)V

    return-void
.end method

.method private hideLoadingDialog()V
    .locals 1

    .line 670
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->metadataSyncDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 671
    new-instance v0, Lde/telekom/epub/ui/activities/-$$Lambda$CollectionsOverviewActivity$pXgFw3V2ZZnrGQd1HlRJRWV05ok;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$CollectionsOverviewActivity$pXgFw3V2ZZnrGQd1HlRJRWV05ok;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method private hideTabbarElements()V
    .locals 2

    const v0, 0x7f0801cd

    .line 739
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/4 v1, 0x4

    .line 740
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    const v0, 0x7f0801ca

    .line 741
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 742
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    const v0, 0x7f0801cb

    .line 743
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 744
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private initCommonViews()V
    .locals 2

    const v0, 0x7f0800ac

    .line 374
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 375
    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isPickMode:Z

    if-eqz v1, :cond_0

    const v1, 0x7f0e0357

    .line 376
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    const v1, 0x7f0e0356

    .line 378
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 380
    :goto_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->initTabs()V

    .line 381
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->initMainMenu()V

    .line 382
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->initContextMenu()V

    .line 383
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->initPagingView()V

    return-void
.end method

.method private initContextMenu()V
    .locals 4

    const v0, 0x7f080194

    .line 404
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/ContextMenu;

    .line 405
    new-instance v1, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;

    new-instance v2, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuButtonListenerCollectionsImpl;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$1;)V

    invoke-direct {v1, v0, v2}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections;-><init>(Lde/telekom/epub/ui/views/ContextMenu;Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForCollections$ContextMenuButtonListenerCollections;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    return-void
.end method

.method private initEmptyScreenViews()V
    .locals 3

    .line 387
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->getNumberOfDeliverables()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 389
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->mPagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->initEmptyLibraryView(Lde/telekom/epub/ui/views/PagingView;)V

    goto :goto_1

    .line 391
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b004c

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const v1, 0x7f080199

    .line 392
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 393
    new-instance v2, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$1;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 399
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->mPagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/PagingView;->setEmptyView(Landroid/widget/LinearLayout;)V

    :goto_1
    return-void
.end method

.method private initMainMenu()V
    .locals 2

    .line 624
    new-instance v0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OnMainMenuButtonClickListenerImpl;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OnMainMenuButtonClickListenerImpl;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$1;)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->initMainMenuViews(ZLde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;)V

    .line 625
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->mainMenuButtonSync:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0800b0

    .line 626
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->menuButtonAddCollection:Landroid/view/View;

    const/4 v1, 0x0

    .line 627
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 628
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->menuButtonAddCollection:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$7;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$7;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 634
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->initOverflowMenu()V

    return-void
.end method

.method private initOverflowMenu()V
    .locals 4

    const v0, 0x7f080195

    .line 638
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/ContextMenu;

    .line 639
    new-instance v1, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;

    new-instance v2, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$OverflowMenuButtonListenerCollectionsImpl;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$1;)V

    invoke-direct {v1, v0, v2}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;-><init>(Lde/telekom/epub/ui/views/ContextMenu;Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections$OverflowMenuButtonListenerCollections;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->overflowMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    return-void
.end method

.method private initPagingView()V
    .locals 8

    const v0, 0x7f0800c2

    .line 523
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    .line 524
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x3

    const v3, 0x7f0801ce

    .line 526
    invoke-virtual {v1, v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 527
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const v0, 0x7f0800e6

    .line 529
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/PagingView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->mPagingView:Lde/telekom/epub/ui/views/PagingView;

    .line 530
    new-instance v0, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    iget v3, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->currentViewMode:I

    iget-boolean v4, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isPickMode:Z

    new-instance v5, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$CollectionSelectionListenerImpl;

    const/4 v7, 0x0

    invoke-direct {v5, p0, v7}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$CollectionSelectionListenerImpl;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$1;)V

    sget v6, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->numberOfListElements:I

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;IZLde/telekom/epub/ui/controller/ControllerContentViewCollections$CollectionSelectionListener;I)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    .line 533
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->mPagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->getListAdapter()Lde/telekom/epub/ui/adapter/CollectionsListAdapter;

    move-result-object v0

    sget v2, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->numberOfListElements:I

    invoke-virtual {v1, v0, v2}, Lde/telekom/epub/ui/views/PagingView;->setListAdapter(Landroid/widget/ListAdapter;I)V

    .line 534
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->mPagingView:Lde/telekom/epub/ui/views/PagingView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    invoke-virtual {v1}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->getGridAdapter()Lde/telekom/epub/ui/adapter/CollectionsGridAdapter;

    move-result-object v1

    sget v2, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->numberOfGridElementsHorizontal:I

    sget v3, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->numberOfGridElementsVertical:I

    const/4 v4, 0x1

    invoke-virtual {v0, v1, v2, v3, v4}, Lde/telekom/epub/ui/views/PagingView;->setGridAdapter(Landroid/widget/ListAdapter;IIZ)V

    .line 536
    iget v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->currentViewMode:I

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->adjustTabBarHeight(I)V

    .line 537
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->mPagingView:Lde/telekom/epub/ui/views/PagingView;

    iget v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->currentViewMode:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/views/PagingView;->setViewMode(IZ)V

    .line 538
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefCurrentPageCollections()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->currentPage:I

    .line 539
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->mPagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/PagingView;->setCurrentPage(I)V

    .line 540
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->mPagingView:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$5;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$5;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setOnPagingChangedListener(Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;)V

    .line 562
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->mPagingView:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuOnPagingViewItemLongClickListener;

    invoke-direct {v1, p0, v7}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$ContextMenuOnPagingViewItemLongClickListener;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 563
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->mPagingView:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$6;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$6;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setSwipeGestureDetectionOuterLeftListener(Lde/telekom/epub/ui/views/PagingView$SwipeGestureDetectionOuterLeftListener;)V

    return-void
.end method

.method private initTabs()V
    .locals 5

    .line 410
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "initTabs"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const v0, 0x7f0801cd

    .line 411
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f0801ca

    .line 412
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    const v2, 0x7f0801cb

    .line 413
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 415
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isMagnModeEnabled()Z

    move-result v3

    if-nez v3, :cond_0

    .line 416
    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 417
    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TelekomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 418
    invoke-virtual {v2}, Lde/telekom/epub/ui/views/TelekomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    const/4 v3, 0x1

    .line 421
    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setSelected(Z)V

    .line 422
    iget-boolean v3, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isSelectionMode:Z

    if-nez v3, :cond_1

    iget-boolean v3, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isPickMode:Z

    if-nez v3, :cond_1

    .line 423
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v3

    const/4 v4, 0x3

    invoke-virtual {v3, v4}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLibraryTab(I)V

    .line 426
    :cond_1
    new-instance v3, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$2;

    invoke-direct {v3, p0, v0, v1, v2}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$2;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Lde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomTextView;)V

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 443
    new-instance v3, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$3;

    invoke-direct {v3, p0, v0, v1, v2}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$3;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Lde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomTextView;)V

    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 460
    new-instance v3, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$4;

    invoke-direct {v3, p0, v0, v1, v2}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$4;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Lde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomTextView;)V

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private onAddCollectionButtonPressed()V
    .locals 2

    .line 344
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->mPagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->hideKeyboard()Z

    .line 345
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 346
    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isPickMode:Z

    if-eqz v1, :cond_0

    const-string v1, "android.intent.action.PICK"

    .line 347
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    :cond_0
    const/16 v1, 0xd

    .line 349
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private showCollectionDeletedDialog(I)V
    .locals 9

    if-lez p1, :cond_1

    .line 643
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    const v0, 0x7f0e011a

    .line 644
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v0, 0x1

    if-le p1, v0, :cond_0

    const p1, 0x7f0e011c

    .line 647
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const p1, 0x7f0e011b

    .line 649
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    move-object v3, p1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-wide/16 v6, 0xbb8

    const/4 v8, 0x0

    move-object v1, p0

    .line 651
    invoke-static/range {v1 .. v8}, Lde/telekom/epub/ui/dialog/DialogFactory;->createAutoCloseDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/content/DialogInterface$OnCancelListener;)Landroid/app/Dialog;

    move-result-object p1

    .line 652
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :cond_1
    return-void
.end method

.method private showForcedSyncDialog()V
    .locals 2

    .line 268
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isMetadataSyncFinished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 269
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getMetadataDialogTimesShown()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    .line 270
    invoke-static {}, Lde/telekom/epub/business/rxnet/RxManager;->invokeConnAuth()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 271
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 272
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/-$$Lambda$CollectionsOverviewActivity$TDE5jvaMI0DqnCp8meLhB-Xybxw;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$CollectionsOverviewActivity$TDE5jvaMI0DqnCp8meLhB-Xybxw;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V

    .line 273
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    .line 294
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "metadata -> no sync!"

    .line 296
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private showLoadingDialog()V
    .locals 1

    .line 676
    new-instance v0, Lde/telekom/epub/ui/activities/-$$Lambda$CollectionsOverviewActivity$sjXOAzsNUVkdVbGlXhB1Z1Yrna4;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$CollectionsOverviewActivity$sjXOAzsNUVkdVbGlXhB1Z1Yrna4;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private updateOverflowMenuButton(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanCollections;",
            ">;)V"
        }
    .end annotation

    .line 688
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isSelectionMode:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isPickMode:Z

    if-nez v0, :cond_1

    iget v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->currentActionType:I

    if-nez v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->overflowMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    if-eqz v0, :cond_1

    .line 689
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->overflowMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    check-cast v0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForCollections;->shouldOverflowMenuVisible(Ljava/util/List;)Z

    move-result p1

    .line 690
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->mainMenuButtonOverflow:Landroid/view/View;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method


# virtual methods
.method protected deselectAllItems(Z)V
    .locals 1

    .line 781
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    if-eqz v0, :cond_0

    .line 782
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->deselectAllItems(Z)V

    :cond_0
    return-void
.end method

.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f080193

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

    .line 796
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    if-eqz v0, :cond_0

    .line 797
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->getSelectedItems()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 799
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public synthetic lambda$hideLoadingDialog$3$CollectionsOverviewActivity()V
    .locals 1

    .line 671
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->metadataSyncDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method public synthetic lambda$null$0$CollectionsOverviewActivity(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 283
    instance-of p1, p1, Lde/telekom/epub/utils/RxBus$EventMetadataSynced;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "metadata -> eventbus received event \'EventMetadataSynced\'!"

    .line 284
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 285
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->hideLoadingDialog()V

    .line 286
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->onDataChanged()V

    :cond_0
    return-void
.end method

.method public synthetic lambda$null$1$CollectionsOverviewActivity(Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 289
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->hideLoadingDialog()V

    .line 290
    invoke-static {p1}, Ltimber/log/Timber;->d(Ljava/lang/Throwable;)V

    return-void
.end method

.method public synthetic lambda$showForcedSyncDialog$2$CollectionsOverviewActivity(Ljava/lang/Boolean;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "metadata -> sync sync sync!"

    .line 274
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 275
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->incrementMetadataDialogTimesShown()V

    .line 277
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->showLoadingDialog()V

    .line 278
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object p1

    .line 279
    invoke-virtual {p1}, Lde/telekom/epub/application/EPubApplication;->bus()Lde/telekom/epub/utils/RxBus;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/utils/RxBus;->toObservable()Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 280
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 281
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/ui/activities/-$$Lambda$CollectionsOverviewActivity$R8bXod4BnVj52a0BRPNOI1P819s;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$CollectionsOverviewActivity$R8bXod4BnVj52a0BRPNOI1P819s;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V

    new-instance v1, Lde/telekom/epub/ui/activities/-$$Lambda$CollectionsOverviewActivity$cbGaLRlrwVTKQUxgmD2UpzXwEYE;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$CollectionsOverviewActivity$cbGaLRlrwVTKQUxgmD2UpzXwEYE;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;)V

    .line 282
    invoke-virtual {p1, v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 292
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method public synthetic lambda$showLoadingDialog$4$CollectionsOverviewActivity()V
    .locals 2

    .line 677
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->metadataSyncDialog:Landroid/app/Dialog;

    if-nez v0, :cond_0

    const v0, 0x7f0e05b9

    .line 678
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 679
    invoke-static {p0, v1, v0}, Lde/telekom/epub/skoti/utils/SkotiUi;->createProgressDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnCancelListener;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->metadataSyncDialog:Landroid/app/Dialog;

    .line 681
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->metadataSyncDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 682
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->metadataSyncDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_1
    return-void
.end method

.method protected leaveSelectionMode(Z)V
    .locals 3

    .line 815
    iget v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->currentActionType:I

    const/4 v1, 0x0

    const/4 v2, 0x3

    if-ne v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 816
    :goto_0
    iget-object v2, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->menuButtonAddCollection:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 817
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->leaveSelectionMode(Z)V

    .line 818
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->mainMenuButtonSync:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    if-eqz v0, :cond_1

    .line 820
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->refreshContentList()V

    :cond_1
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 579
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, -0x1

    if-ne p2, v0, :cond_2

    const/16 p2, 0xd

    if-ne p1, p2, :cond_2

    .line 581
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isPickMode:Z

    if-eqz p1, :cond_1

    const-string p1, "de.telekom.epub.intent.EXTRA_COLLECTION"

    .line 582
    invoke-virtual {p3, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 583
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/business/beans/BeanCollections;

    .line 584
    new-instance p3, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/CollectionContentActivity;

    invoke-direct {p3, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 586
    invoke-virtual {p3, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    const-string p1, "de.telekom.epub.intent.EXTRA_COLLECTION_IS_STARTED_FROM_COLLECTION_OVERVIEW"

    const/4 p2, 0x1

    .line 587
    invoke-virtual {p3, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 588
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isPickModeForMultipleDeliverables:Z

    if-eqz p1, :cond_0

    const-string p1, "de.telekom.epub.intent.EXTRA_COLLECTION_ADD_DELIVERABLES_MULTIPLE"

    .line 589
    invoke-virtual {p3, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 591
    :cond_0
    invoke-virtual {p0, v0, p3}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->setResult(ILandroid/content/Intent;)V

    .line 592
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->finish()V

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    const-string p2, "com.telekom.epub.application.EXTRA_NO_DELIVERABLES"

    .line 594
    invoke-virtual {p3, p2, p1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    const p1, 0x7f0e012e

    .line 595
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lde/telekom/epub/ui/dialog/TelekomToast;->showToast(Landroid/content/Context;Ljava/lang/String;)Lde/telekom/epub/ui/dialog/TelekomToast;

    :cond_2
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 612
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 613
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f09002b

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    sput p1, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->numberOfListElements:I

    .line 614
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f090021

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    sput p1, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->numberOfGridElementsVertical:I

    .line 615
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f090020

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    sput p1, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->numberOfGridElementsHorizontal:I

    const p1, 0x7f0b0049

    .line 616
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->setContentView(I)V

    .line 617
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSortingOptionCollectionsOverview()Lde/telekom/epub/utils/OrderBy;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    .line 618
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefApplicationViewModeCollectionsOverview()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->currentViewMode:I

    .line 619
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->handleIntent(Landroid/content/Intent;)V

    .line 620
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->initCommonViews()V

    return-void
.end method

.method protected onDataChanged()V
    .locals 3

    .line 661
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 662
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;->cancel(Z)Z

    .line 664
    :cond_0
    new-instance v0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;-><init>(Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;

    new-array v1, v1, [Ljava/lang/Void;

    .line 665
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity$LoadCollectionsAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 666
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onDataChanged()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 829
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onDestroy()V

    .line 830
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    if-eqz v0, :cond_0

    .line 831
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->cleanup()V

    const/4 v0, 0x0

    .line 832
    iput-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    :cond_0
    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 732
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 733
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onPause()V

    .line 734
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->currentPage:I

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefCurrentPageCollections(I)V

    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 705
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onResume()V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setupLibraryLocalCloudToggle(Landroid/app/Activity;)V

    .line 706
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isPickMode:Z

    if-eqz v0, :cond_1

    .line 707
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    if-eqz v0, :cond_0

    .line 708
    iget-wide v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->pkDeliverable:J

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->markCollectionsAlreadyContainingDeliverable(J)V

    .line 710
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->mainMenuButtonSearch:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 711
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->mainMenuButtonOverflow:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 712
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->hideTabbarElements()V

    goto :goto_0

    .line 713
    :cond_1
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->isSelectionMode:Z

    if-nez v0, :cond_2

    .line 714
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->mainMenuButtonSearch:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 716
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->onDataChanged()V

    .line 717
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->mPagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/PagingView;->getPageButtonViewListener()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 719
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Loading library finished"

    invoke-static {v0, v1}, Lde/telekom/epub/utils/wifi/PerformanceLoggerUtil;->logEnd(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onShowFinishedReadingsChanged(Z)V
    .locals 0

    return-void
.end method

.method public onSortationChanged(Lde/telekom/epub/utils/OrderBy;)V
    .locals 1

    .line 724
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    .line 725
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefSortingOptionCollectionsOverview(Lde/telekom/epub/utils/OrderBy;)V

    .line 726
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->clearMainMenuButtons()V

    .line 727
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->onDataChanged()V

    return-void
.end method

.method protected onViewModeChanged(I)V
    .locals 2

    .line 750
    iput p1, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->currentViewMode:I

    .line 751
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefApplicationViewModeCollectionsOverview(I)V

    .line 752
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    if-eqz v0, :cond_0

    .line 753
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->setCurrentViewMode(I)V

    .line 755
    :cond_0
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->adjustTabBarHeight(I)V

    .line 756
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->mPagingView:Lde/telekom/epub/ui/views/PagingView;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/ui/views/PagingView;->setViewMode(IZ)V

    return-void
.end method

.method protected refreshContentList()V
    .locals 0

    .line 696
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->onDataChanged()V

    return-void
.end method

.method protected selectAllItems()V
    .locals 1

    .line 788
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentViewCollections;

    if-eqz v0, :cond_0

    .line 789
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentViewCollections;->selectAllItems()V

    :cond_0
    return-void
.end method

.method protected updateSelectionToResumeBulkAction()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
