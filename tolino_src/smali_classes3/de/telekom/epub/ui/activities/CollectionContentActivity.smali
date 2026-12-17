.class public Lde/telekom/epub/ui/activities/CollectionContentActivity;
.super Lde/telekom/epub/ui/activities/BasicContentActivity;
.source "CollectionContentActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;,
        Lde/telekom/epub/ui/activities/CollectionContentActivity$ContextMenuButtonListenerImpl;,
        Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;,
        Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;
    }
.end annotation


# static fields
.field private static final DIALOG_ID_SHOW_SUCCESSFUL_REMOVE_ADD_INFO:I = 0x2df0ca6

.field public static final SUCCESS_DIALOG_SHOW_TIME:I = 0xbb8

.field private static currentPage:I = 0x1

.field private static numberOfHorizontalGridElements:I

.field private static numberOfListElements:I

.field private static numberOfVerticalGridElements:I


# instance fields
.field private collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

.field private controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

.field private isActivityStartedFromCollectionsOverviewActivity:Z

.field private isFamilyCollection:Z

.field private lastActionRemove:Z

.field private lastCount:I

.field private loadContentAsynchTask:Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;

.field private pagingView:Lde/telekom/epub/ui/views/PagingView;

.field private uploadBusinessCall:Lde/telekom/epub/business/BusinessCall;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 50
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;-><init>()V

    const/4 v0, 0x0

    .line 257
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->lastActionRemove:Z

    .line 258
    iput v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->lastCount:I

    .line 259
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->isActivityStartedFromCollectionsOverviewActivity:Z

    .line 260
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->isFamilyCollection:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/CollectionContentActivity;)Lde/telekom/epub/ui/views/PagingView;
    .locals 0

    .line 50
    iget-object p0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/CollectionContentActivity;)Lde/telekom/epub/business/beans/BeanCollections;
    .locals 0

    .line 50
    iget-object p0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    return-object p0
.end method

.method static synthetic access$1102(I)I
    .locals 0

    .line 50
    sput p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->currentPage:I

    return p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/CollectionContentActivity;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->navigateBack()V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/CollectionContentActivity;)Lde/telekom/epub/ui/controller/ControllerContentView;
    .locals 0

    .line 50
    iget-object p0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/CollectionContentActivity;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->startAddTitlesToCollection()V

    return-void
.end method

.method static synthetic access$602(Lde/telekom/epub/ui/activities/CollectionContentActivity;Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;)Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;
    .locals 0

    .line 50
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;

    return-object p1
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/CollectionContentActivity;Ljava/util/List;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->updateContentList(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/CollectionContentActivity;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->startAddRemoveFromCollectionActivity()V

    return-void
.end method

.method private getRemoveAddMessage()Ljava/lang/String;
    .locals 5

    .line 288
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->lastActionRemove:Z

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    .line 289
    iget v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->lastCount:I

    if-le v0, v3, :cond_0

    const v0, 0x7f0e0117

    .line 290
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    .line 291
    iget v4, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->lastCount:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v2

    iget-object v2, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    :cond_0
    if-ne v0, v3, :cond_1

    const v0, 0x7f0e0119

    .line 293
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-array v1, v3, [Ljava/lang/Object;

    .line 294
    iget-object v3, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const v0, 0x7f0e0118

    .line 296
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-array v1, v3, [Ljava/lang/Object;

    .line 297
    iget-object v3, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 300
    :cond_2
    iget v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->lastCount:I

    if-le v0, v3, :cond_3

    const v0, 0x7f0e010f

    .line 301
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    .line 302
    iget v4, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->lastCount:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v2

    iget-object v2, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_3
    if-ne v0, v3, :cond_4

    const v0, 0x7f0e0111

    .line 304
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-array v1, v3, [Ljava/lang/Object;

    .line 305
    iget-object v3, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_4
    const v0, 0x7f0e0110

    .line 307
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-array v1, v3, [Ljava/lang/Object;

    .line 308
    iget-object v3, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private getRemoveAddTitle()Ljava/lang/String;
    .locals 1

    .line 316
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->lastActionRemove:Z

    if-eqz v0, :cond_0

    const v0, 0x7f0e011a

    .line 317
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const v0, 0x7f0e0112

    .line 319
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private handleIntent(Landroid/content/Intent;)V
    .locals 2

    const-string v0, "de.telekom.epub.intent.EXTRA_COLLECTION"

    .line 334
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanCollections;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    if-nez v0, :cond_0

    .line 336
    new-instance v0, Lde/telekom/epub/business/beans/BeanCollections;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanCollections;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    :cond_0
    const-string v0, "de.telekom.epub.intent.EXTRA_COLLECTION_IS_IN_REMOVE_VIEW"

    .line 338
    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 339
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->lastActionRemove:Z

    const-string v0, "de.telekom.epub.intent.EXTRA_COLLECTION_ADD_REMOVE_COUNT"

    .line 340
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->lastCount:I

    const v0, 0x2df0ca6

    .line 341
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->showDialog(I)V

    :cond_1
    const-string v0, "de.telekom.epub.intent.EXTRA_COLLECTION_IS_STARTED_FROM_COLLECTION_OVERVIEW"

    .line 343
    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    .line 345
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->isActivityStartedFromCollectionsOverviewActivity:Z

    .line 348
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->isFamilyCollection()Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->isFamilyCollection:Z

    return-void
.end method

.method private initCommonViews()V
    .locals 0

    .line 352
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->updateCollectionTitle()V

    .line 353
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->initMainMenu()V

    .line 354
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->initContextMenu()V

    .line 355
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->initPagingView()V

    return-void
.end method

.method private initContextMenu()V
    .locals 4

    const v0, 0x7f080182

    .line 360
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/ContextMenu;

    .line 361
    new-instance v1, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    new-instance v2, Lde/telekom/epub/ui/activities/CollectionContentActivity$ContextMenuButtonListenerImpl;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lde/telekom/epub/ui/activities/CollectionContentActivity$ContextMenuButtonListenerImpl;-><init>(Lde/telekom/epub/ui/activities/CollectionContentActivity;Lde/telekom/epub/ui/activities/CollectionContentActivity$1;)V

    invoke-direct {v1, p0, v0, v2}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/ui/views/ContextMenu;Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    .line 362
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    check-cast v0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->isFamilyCollection:Z

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->setIsFamilyCollection(Z)V

    .line 363
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionOfFinishedReadings()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionAsterix()Z

    move-result v0

    if-nez v0, :cond_0

    .line 364
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    check-cast v0, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->showContextMenuButtonRemoveFromCollection()V

    :cond_0
    return-void
.end method

.method private initEmptyViews()V
    .locals 3

    .line 369
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->getNumberOfDeliverables()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 371
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->initEmptyLibraryView(Lde/telekom/epub/ui/views/PagingView;)V

    goto :goto_1

    .line 372
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanCollections;->isFamilyCollection()Z

    move-result v0

    if-nez v0, :cond_2

    .line 373
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b0047

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const v1, 0x7f080185

    .line 374
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 375
    new-instance v2, Lde/telekom/epub/ui/activities/CollectionContentActivity$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity$1;-><init>(Lde/telekom/epub/ui/activities/CollectionContentActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 382
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/PagingView;->setEmptyView(Landroid/widget/LinearLayout;)V

    :cond_2
    :goto_1
    return-void
.end method

.method private initMainMenu()V
    .locals 2

    .line 387
    new-instance v0, Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/CollectionContentActivity$OnMainMenuButtonClickListenerImpl;-><init>(Lde/telekom/epub/ui/activities/CollectionContentActivity;Lde/telekom/epub/ui/activities/CollectionContentActivity$1;)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->initMainMenuViews(ZLde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;)V

    .line 388
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->mainMenuButtonSync:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 389
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->initOverflowMenu()V

    return-void
.end method

.method private initOverflowMenu()V
    .locals 4

    const v0, 0x7f080183

    .line 454
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/ContextMenu;

    .line 455
    new-instance v1, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    new-instance v2, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lde/telekom/epub/ui/activities/CollectionContentActivity$OverflowMenuButtonListenerDeliverablesImpl;-><init>(Lde/telekom/epub/ui/activities/CollectionContentActivity;Lde/telekom/epub/ui/activities/CollectionContentActivity$1;)V

    iget-object v3, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-direct {v1, v0, v2, v3}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;-><init>(Lde/telekom/epub/ui/views/ContextMenu;Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;Lde/telekom/epub/business/beans/BeanCollections;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->overflowMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    .line 456
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->overflowMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    check-cast v0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->isFamilyCollection:Z

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->setIsFamilyCollection(Z)V

    return-void
.end method

.method private initPagingView()V
    .locals 12

    const v0, 0x7f0800c2

    .line 400
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    .line 401
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x3

    const v3, 0x7f0801cf

    .line 403
    invoke-virtual {v1, v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 404
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 407
    new-instance v0, Lde/telekom/epub/ui/controller/ControllerContentView;

    iget-object v8, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    iget v10, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->currentViewMode:I

    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    move-object v11, v1

    check-cast v11, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    const/4 v7, 0x0

    const/4 v9, 0x1

    move-object v4, v0

    move-object v5, p0

    move-object v6, p0

    invoke-direct/range {v4 .. v11}, Lde/telekom/epub/ui/controller/ControllerContentView;-><init>(Lde/telekom/epub/reader/ReaderOpeningActivity;Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;ZLde/telekom/epub/business/beans/BeanCollections;ZILde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    const v0, 0x7f0800e6

    .line 408
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/PagingView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    .line 409
    sget v1, Lde/telekom/epub/ui/activities/CollectionContentActivity;->currentPage:I

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setCurrentPage(I)V

    .line 410
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/controller/ControllerContentView;->getListAdapter()Lde/telekom/epub/ui/adapter/ContentListAdapter;

    move-result-object v1

    sget v2, Lde/telekom/epub/ui/activities/CollectionContentActivity;->numberOfListElements:I

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/views/PagingView;->setListAdapter(Landroid/widget/ListAdapter;I)V

    .line 413
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/controller/ControllerContentView;->getGridAdapter()Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    move-result-object v1

    sget v2, Lde/telekom/epub/ui/activities/CollectionContentActivity;->numberOfHorizontalGridElements:I

    sget v3, Lde/telekom/epub/ui/activities/CollectionContentActivity;->numberOfVerticalGridElements:I

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lde/telekom/epub/ui/views/PagingView;->setGridAdapter(Landroid/widget/ListAdapter;IIZ)V

    .line 416
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/CollectionContentActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity$2;-><init>(Lde/telekom/epub/ui/activities/CollectionContentActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setOnPagingChangedListener(Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;)V

    .line 439
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setPagingViewController(Lde/telekom/epub/ui/views/PagingView$PagingViewController;)V

    .line 440
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    iget v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->currentViewMode:I

    invoke-virtual {v0, v1, v4}, Lde/telekom/epub/ui/views/PagingView;->setViewMode(IZ)V

    .line 441
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/BasicContentActivity$ContextMenuOnPagingViewItemLongClickListener;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/BasicContentActivity$ContextMenuOnPagingViewItemLongClickListener;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/ui/controller/ControllerContentView;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 442
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/CollectionContentActivity$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity$3;-><init>(Lde/telekom/epub/ui/activities/CollectionContentActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setSwipeGestureDetectionOuterLeftListener(Lde/telekom/epub/ui/views/PagingView$SwipeGestureDetectionOuterLeftListener;)V

    return-void
.end method

.method private navigateBack()V
    .locals 2

    .line 280
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->isActivityStartedFromCollectionsOverviewActivity:Z

    if-nez v0, :cond_0

    .line 281
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->startActivity(Landroid/content/Intent;)V

    .line 283
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->finish()V

    return-void
.end method

.method private startAddRemoveFromCollectionActivity()V
    .locals 0

    .line 609
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->startAddTitlesToCollection()V

    return-void
.end method

.method private startAddTitlesToCollection()V
    .locals 4

    .line 267
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->getNumberOfDeliverables()I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanCollections;->getItemCount()I

    move-result v1

    if-gt v0, v1, :cond_0

    const v0, 0x7f0e012d

    .line 268
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomToast;->showToast(Landroid/content/Context;Ljava/lang/String;)Lde/telekom/epub/ui/dialog/TelekomToast;

    goto :goto_0

    .line 270
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 271
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v1

    const-string v3, "com.telekom.epub.application.EXTRA_PK_COLLECTION"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 272
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionOfFinishedReadings()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    const-string v2, "de.telekom.epub.intent.EXTRA_BOOLEAN_IS_COLLECTION_FINISHED_READINGS"

    .line 273
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    :cond_1
    const/16 v1, 0xc

    .line 275
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :goto_0
    return-void
.end method

.method private updateCollectionTitle()V
    .locals 3

    const v0, 0x7f0800ac

    .line 614
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 616
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    if-nez v1, :cond_0

    const-string v1, ""

    goto :goto_1

    .line 619
    :cond_0
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionOfFinishedReadings()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 620
    invoke-static {p0}, Lde/telekom/epub/business/beans/BeanCollections;->getCollectionNameOfFinishedReadings(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 621
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanCollections;->isFamilyCollection()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 622
    invoke-static {p0}, Lde/telekom/epub/business/beans/BeanCollections;->getCollectionNameOfFamily(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 624
    :cond_2
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object v1

    .line 626
    :goto_0
    iget-object v2, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanCollections;->getItemCount()I

    move-result v2

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->updateSecondTitle(I)V

    .line 628
    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updateContentList(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 663
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 665
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 666
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionAsterix()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 667
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->finish()V

    return-void

    .line 670
    :cond_1
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->initEmptyViews()V

    .line 672
    :cond_2
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->enabledButtons(Z)V

    .line 673
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->updateSecondTitle(I)V

    .line 674
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanCollections;->setItemCount(I)V

    .line 675
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz v0, :cond_3

    .line 676
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->updateContentList(Ljava/util/List;)V

    :cond_3
    return-void
.end method

.method private updateSecondTitle(I)V
    .locals 4

    const v0, 0x7f0800ad

    .line 633
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    const p1, 0x7f0e035d

    .line 636
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    const v2, 0x7f0e035c

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 638
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v3

    invoke-virtual {p0, v2, v1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method protected deselectAllItems(Z)V
    .locals 1

    .line 704
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz v0, :cond_0

    .line 705
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->deselectAllItems(Z)V

    .line 706
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->getCurrentAdapter()Landroid/widget/BaseAdapter;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method protected getCollectionToShow()Lde/telekom/epub/business/beans/BeanCollections;
    .locals 1

    .line 263
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    return-object v0
.end method

.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f0800ff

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

    .line 720
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz v0, :cond_0

    .line 721
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->getSelectedDeliverables()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method protected leaveSelectionMode(Z)V
    .locals 1

    .line 394
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->leaveSelectionMode(Z)V

    .line 395
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->mainMenuButtonSync:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 465
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    const p2, 0x698ca4

    if-ne p1, p2, :cond_0

    .line 468
    invoke-direct {p0, p3}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->handleIntent(Landroid/content/Intent;)V

    .line 469
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->updateCollectionTitle()V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 480
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 481
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f090026

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    sput p1, Lde/telekom/epub/ui/activities/CollectionContentActivity;->numberOfListElements:I

    .line 482
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f090022

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    sput p1, Lde/telekom/epub/ui/activities/CollectionContentActivity;->numberOfHorizontalGridElements:I

    .line 483
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f090023

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    sput p1, Lde/telekom/epub/ui/activities/CollectionContentActivity;->numberOfVerticalGridElements:I

    const p1, 0x7f0b0046

    .line 484
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->setContentView(I)V

    .line 485
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSortingOptionCollectionContent()Lde/telekom/epub/utils/OrderBy;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    .line 486
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefApplicationViewModeCollectionContent()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->currentViewMode:I

    .line 487
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->handleIntent(Landroid/content/Intent;)V

    .line 488
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->initCommonViews()V

    const/4 p1, 0x1

    .line 489
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->supportsResumeBulkActionAfterInterrupt:Z

    return-void
.end method

.method protected onCreateDialog(I)Landroid/app/Dialog;
    .locals 8

    const v0, 0x2df0ca6

    if-eq p1, v0, :cond_0

    .line 517
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onCreateDialog(I)Landroid/app/Dialog;

    move-result-object p1

    return-object p1

    .line 501
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->getRemoveAddMessage()Ljava/lang/String;

    move-result-object v3

    .line 502
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->getRemoveAddTitle()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v4, 0x0

    const-wide/16 v5, 0xbb8

    .line 503
    new-instance v7, Lde/telekom/epub/ui/activities/CollectionContentActivity$4;

    invoke-direct {v7, p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity$4;-><init>(Lde/telekom/epub/ui/activities/CollectionContentActivity;)V

    move-object v0, p0

    invoke-static/range {v0 .. v7}, Lde/telekom/epub/ui/dialog/DialogFactory;->createAutoCloseDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/content/DialogInterface$OnCancelListener;)Landroid/app/Dialog;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const v0, 0x7f0e02f8

    .line 511
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setDialogImage(I)V

    const/4 v0, 0x1

    .line 512
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setSubmessageGravity(I)V

    return-object p1
.end method

.method protected onDataChanged()V
    .locals 0

    .line 526
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->updateContentList()V

    .line 527
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onDataChanged()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 536
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onDestroy()V

    .line 537
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz v0, :cond_0

    .line 538
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->cleanUp()V

    const/4 v0, 0x0

    .line 539
    iput-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    :cond_0
    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 570
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 571
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onPause()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 1

    .line 549
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->uploadBusinessCall:Lde/telekom/epub/business/BusinessCall;

    if-eqz v0, :cond_0

    .line 550
    invoke-static {v0}, Lde/telekom/epub/business/ContentFacade;->servicekillCall(Lde/telekom/epub/business/BusinessCall;)V

    const/4 v0, 0x0

    .line 551
    iput-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->uploadBusinessCall:Lde/telekom/epub/business/BusinessCall;

    .line 553
    :cond_0
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onProgressDialogCancel()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 562
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onResume()V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setupLibraryLocalCloudToggle(Landroid/app/Activity;)V

    .line 563
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->updateContentList()V

    const/4 v0, 0x1

    .line 564
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->alertOptionalUpdateIfAvailable(Z)Z

    .line 565
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/PagingView;->getPageButtonViewListener()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    return-void
.end method

.method protected onShowFinishedReadingsChanged(Z)V
    .locals 1

    .line 697
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->currentShowFinishedReadings:Z

    .line 698
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->setShowFinishedReadings(Z)V

    return-void
.end method

.method public onSortationChanged(Lde/telekom/epub/utils/OrderBy;)V
    .locals 1

    .line 579
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    .line 580
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefSortingOptionCollectionContent(Lde/telekom/epub/utils/OrderBy;)V

    .line 581
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->clearMainMenuButtons()V

    .line 582
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->updateContentList()V

    .line 583
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PagingView;->resetPaging()V

    return-void
.end method

.method protected onViewModeChanged(I)V
    .locals 2

    .line 592
    iput p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->currentViewMode:I

    .line 593
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->updateCurrrentViewMode(I)V

    .line 594
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefApplicationViewModeCollectionContent(I)V

    .line 595
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    iget v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->currentViewMode:I

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setViewMode(IZ)V

    return-void
.end method

.method protected refreshContentList()V
    .locals 0

    .line 683
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->updateContentList()V

    return-void
.end method

.method public removeDelivearbleFromCollection(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 688
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 689
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 690
    iget-object p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->collectionToShow:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-static {p1, v0}, Lde/telekom/epub/business/DataFacade;->removeDeliverablesFromCollection(Lde/telekom/epub/business/beans/BeanCollections;Ljava/util/List;)V

    .line 691
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->updateContentList()V

    return-void
.end method

.method protected selectAllItems()V
    .locals 1

    .line 712
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz v0, :cond_0

    .line 713
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->selectAllItems()V

    .line 714
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->getCurrentAdapter()Landroid/widget/BaseAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method public setActiveCallBean(Lde/telekom/epub/business/BusinessCall;)V
    .locals 0

    .line 604
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->uploadBusinessCall:Lde/telekom/epub/business/BusinessCall;

    return-void
.end method

.method public updateContentList()V
    .locals 3

    .line 650
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 651
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;->cancel(Z)Z

    .line 653
    :cond_0
    new-instance v0, Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;-><init>(Lde/telekom/epub/ui/activities/CollectionContentActivity;Lde/telekom/epub/ui/activities/CollectionContentActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;

    new-array v1, v1, [Ljava/lang/Void;

    .line 654
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/CollectionContentActivity$LoadContentAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method protected updateSelectionToResumeBulkAction()Z
    .locals 2

    .line 728
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz v0, :cond_2

    .line 729
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->validateSelectedDeliverable()V

    .line 730
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->getSelectedDeliverables()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 731
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 733
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->leaveSelectionMode(Z)V

    goto :goto_1

    .line 735
    :cond_1
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/CollectionContentActivity;->updateReadyButton(I)V

    :cond_2
    :goto_1
    const/4 v0, 0x1

    return v0
.end method
