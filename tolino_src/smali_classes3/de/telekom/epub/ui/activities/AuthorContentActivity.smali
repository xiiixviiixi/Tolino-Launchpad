.class public Lde/telekom/epub/ui/activities/AuthorContentActivity;
.super Lde/telekom/epub/ui/activities/BasicContentActivity;
.source "AuthorContentActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;,
        Lde/telekom/epub/ui/activities/AuthorContentActivity$ContextMenuButtonListenerImpl;,
        Lde/telekom/epub/ui/activities/AuthorContentActivity$OverflowMenuButtonListenerDeliverablesImpl;,
        Lde/telekom/epub/ui/activities/AuthorContentActivity$OnMainMenuButtonClickListenerImpl;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static currentPage:I

.field private static numberOfHorizontalGridElements:I

.field private static numberOfListElements:I

.field private static numberOfVerticalGridElements:I


# instance fields
.field private aggregatedAuthors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private beanAuthor:Lde/telekom/epub/business/beans/BeanAuthor;

.field private controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

.field private isAuthorUnkown:Z

.field private loadContentAsynchTask:Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;

.field private pagingView:Lde/telekom/epub/ui/views/PagingView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 271
    const-class v0, Lde/telekom/epub/ui/activities/AuthorContentActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x1

    .line 275
    sput v0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->currentPage:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;-><init>()V

    const/4 v0, 0x0

    .line 267
    iput-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->beanAuthor:Lde/telekom/epub/business/beans/BeanAuthor;

    .line 276
    iput-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->aggregatedAuthors:Ljava/util/List;

    const/4 v0, 0x0

    .line 277
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->isAuthorUnkown:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/AuthorContentActivity;)Lde/telekom/epub/ui/views/PagingView;
    .locals 0

    .line 36
    iget-object p0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/AuthorContentActivity;)Lde/telekom/epub/ui/controller/ControllerContentView;
    .locals 0

    .line 36
    iget-object p0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/AuthorContentActivity;)Lde/telekom/epub/business/beans/BeanAuthor;
    .locals 0

    .line 36
    iget-object p0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->beanAuthor:Lde/telekom/epub/business/beans/BeanAuthor;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/AuthorContentActivity;)Ljava/util/List;
    .locals 0

    .line 36
    iget-object p0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->aggregatedAuthors:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$402(Lde/telekom/epub/ui/activities/AuthorContentActivity;Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;)Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;
    .locals 0

    .line 36
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;

    return-object p1
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/AuthorContentActivity;Ljava/util/List;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->updateContentList(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$902(I)I
    .locals 0

    .line 36
    sput p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->currentPage:I

    return p0
.end method

.method private handleIntent(Landroid/content/Intent;)V
    .locals 5

    const-string v0, "com.telekom.epub.application.EXTRA_PK_AUTHOR"

    .line 280
    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-wide/16 v1, -0x1

    .line 281
    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v0

    const-wide/16 v2, -0x2

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 283
    new-instance v0, Lde/telekom/epub/business/beans/BeanAuthor;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanAuthor;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->beanAuthor:Lde/telekom/epub/business/beans/BeanAuthor;

    .line 284
    invoke-virtual {v0, v2, v3}, Lde/telekom/epub/business/beans/BeanAuthor;->setPrimaryKey(J)V

    const/4 v0, 0x1

    .line 285
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->isAuthorUnkown:Z

    goto :goto_0

    .line 287
    :cond_0
    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getAuthor(J)Lde/telekom/epub/business/beans/BeanAuthor;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->beanAuthor:Lde/telekom/epub/business/beans/BeanAuthor;

    .line 289
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->beanAuthor:Lde/telekom/epub/business/beans/BeanAuthor;

    if-eqz v0, :cond_1

    const-string v0, "com.telekom.epub.application.EXTRA_PK_AUTHORS_AGGREGATED"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 290
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->aggregatedAuthors:Ljava/util/List;

    .line 291
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->beanAuthor:Lde/telekom/epub/business/beans/BeanAuthor;

    invoke-virtual {v0, p1}, Lde/telekom/epub/business/beans/BeanAuthor;->setPrimaryKeysOfAggregatedAuthors(Ljava/util/List;)V

    :cond_1
    return-void
.end method

.method private initCommonViews()V
    .locals 0

    .line 355
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->initHeaderViews()V

    .line 356
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->initMainMenu()V

    .line 357
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->initContextMenu()V

    .line 358
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->initPagingView()V

    return-void
.end method

.method private initContextMenu()V
    .locals 4

    const v0, 0x7f080100

    .line 350
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/ContextMenu;

    .line 351
    new-instance v1, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    new-instance v2, Lde/telekom/epub/ui/activities/AuthorContentActivity$ContextMenuButtonListenerImpl;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lde/telekom/epub/ui/activities/AuthorContentActivity$ContextMenuButtonListenerImpl;-><init>(Lde/telekom/epub/ui/activities/AuthorContentActivity;Lde/telekom/epub/ui/activities/AuthorContentActivity$1;)V

    invoke-direct {v1, p0, v0, v2}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/ui/views/ContextMenu;Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    return-void
.end method

.method private initHeaderViews()V
    .locals 2

    .line 298
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->beanAuthor:Lde/telekom/epub/business/beans/BeanAuthor;

    if-eqz v0, :cond_0

    const v0, 0x7f0800ac

    .line 299
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 300
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->beanAuthor:Lde/telekom/epub/business/beans/BeanAuthor;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanAuthor;->getNameSortable()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 301
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->beanAuthor:Lde/telekom/epub/business/beans/BeanAuthor;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanAuthor;->getNumberOfDocuments()I

    move-result v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->updateSecondTitle(I)V

    :cond_0
    const v0, 0x7f0800ab

    .line 304
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    .line 305
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 306
    new-instance v1, Lde/telekom/epub/ui/activities/AuthorContentActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/AuthorContentActivity$1;-><init>(Lde/telekom/epub/ui/activities/AuthorContentActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initMainMenu()V
    .locals 2

    .line 339
    new-instance v0, Lde/telekom/epub/ui/activities/AuthorContentActivity$OnMainMenuButtonClickListenerImpl;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/AuthorContentActivity$OnMainMenuButtonClickListenerImpl;-><init>(Lde/telekom/epub/ui/activities/AuthorContentActivity;Lde/telekom/epub/ui/activities/AuthorContentActivity$1;)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->initMainMenuViews(ZLde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;)V

    .line 340
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->initOverflowMenu()V

    return-void
.end method

.method private initOverflowMenu()V
    .locals 4

    const v0, 0x7f080101

    .line 344
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/ContextMenu;

    .line 345
    new-instance v1, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    new-instance v2, Lde/telekom/epub/ui/activities/AuthorContentActivity$OverflowMenuButtonListenerDeliverablesImpl;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lde/telekom/epub/ui/activities/AuthorContentActivity$OverflowMenuButtonListenerDeliverablesImpl;-><init>(Lde/telekom/epub/ui/activities/AuthorContentActivity;Lde/telekom/epub/ui/activities/AuthorContentActivity$1;)V

    iget-object v3, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->beanAuthor:Lde/telekom/epub/business/beans/BeanAuthor;

    invoke-direct {v1, v0, v2, v3}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;-><init>(Lde/telekom/epub/ui/views/ContextMenu;Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables$OverflowMenuButtonListenerDeliverables;Lde/telekom/epub/business/beans/BeanAuthor;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->overflowMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    .line 346
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->overflowMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    check-cast v0, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;

    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/OverflowMenuHandlerLibraryForDeliverables;->hideOverflowMenuButtonRemoveFromCollection()V

    return-void
.end method

.method private initPagingView()V
    .locals 11

    const v0, 0x7f0800c2

    .line 363
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    .line 364
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x3

    const v3, 0x7f0801cf

    .line 366
    invoke-virtual {v1, v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 367
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 369
    new-instance v0, Lde/telekom/epub/ui/controller/ControllerContentView;

    iget v9, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->currentViewMode:I

    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    move-object v10, v1

    check-cast v10, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v4, v0

    move-object v5, p0

    move-object v6, p0

    invoke-direct/range {v4 .. v10}, Lde/telekom/epub/ui/controller/ControllerContentView;-><init>(Lde/telekom/epub/reader/ReaderOpeningActivity;Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;ZZILde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    .line 370
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->beanAuthor:Lde/telekom/epub/business/beans/BeanAuthor;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/controller/ControllerContentView;->setContentAuthorGroup(Lde/telekom/epub/business/beans/BeanAuthor;)V

    const v0, 0x7f0800e6

    .line 371
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/PagingView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    .line 372
    sget v1, Lde/telekom/epub/ui/activities/AuthorContentActivity;->currentPage:I

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setCurrentPage(I)V

    .line 373
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/controller/ControllerContentView;->getListAdapter()Lde/telekom/epub/ui/adapter/ContentListAdapter;

    move-result-object v1

    sget v2, Lde/telekom/epub/ui/activities/AuthorContentActivity;->numberOfListElements:I

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/views/PagingView;->setListAdapter(Landroid/widget/ListAdapter;I)V

    .line 375
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/controller/ControllerContentView;->getGridAdapter()Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    move-result-object v1

    sget v2, Lde/telekom/epub/ui/activities/AuthorContentActivity;->numberOfHorizontalGridElements:I

    sget v3, Lde/telekom/epub/ui/activities/AuthorContentActivity;->numberOfVerticalGridElements:I

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Lde/telekom/epub/ui/views/PagingView;->setGridAdapter(Landroid/widget/ListAdapter;IIZ)V

    .line 377
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/AuthorContentActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/AuthorContentActivity$2;-><init>(Lde/telekom/epub/ui/activities/AuthorContentActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setOnPagingChangedListener(Lde/telekom/epub/ui/views/PagingView$OnPagingChangedListener;)V

    .line 400
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/AuthorContentActivity$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/AuthorContentActivity$3;-><init>(Lde/telekom/epub/ui/activities/AuthorContentActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setSwipeGestureDetectionOuterLeftListener(Lde/telekom/epub/ui/views/PagingView$SwipeGestureDetectionOuterLeftListener;)V

    .line 409
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setPagingViewController(Lde/telekom/epub/ui/views/PagingView$PagingViewController;)V

    .line 410
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    iget v1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->currentViewMode:I

    invoke-virtual {v0, v1, v4}, Lde/telekom/epub/ui/views/PagingView;->setViewMode(IZ)V

    .line 411
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/BasicContentActivity$ContextMenuOnPagingViewItemLongClickListener;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/BasicContentActivity$ContextMenuOnPagingViewItemLongClickListener;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/ui/controller/ControllerContentView;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    return-void
.end method

.method private updateContentList(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 436
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 439
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->updateSecondTitle(I)V

    .line 440
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->enabledButtons(Z)V

    .line 441
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz v0, :cond_2

    .line 442
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->updateContentList(Ljava/util/List;)V

    :cond_2
    return-void
.end method

.method private updateSecondTitle(I)V
    .locals 4

    const v0, 0x7f0800ad

    .line 316
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    if-ne p1, v1, :cond_1

    .line 320
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->isAuthorUnkown:Z

    if-eqz p1, :cond_0

    const p1, 0x7f0e035a

    goto :goto_0

    :cond_0
    const p1, 0x7f0e0359

    .line 325
    :goto_0
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 328
    :cond_1
    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->isAuthorUnkown:Z

    if-eqz v2, :cond_2

    const v2, 0x7f0e035b

    goto :goto_1

    :cond_2
    const v2, 0x7f0e0358

    :goto_1
    new-array v1, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 333
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v3

    invoke-virtual {p0, v2, v1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    :goto_2
    return-void
.end method


# virtual methods
.method protected deselectAllItems(Z)V
    .locals 1

    .line 478
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz v0, :cond_0

    .line 479
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->deselectAllItems(Z)V

    .line 480
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->getCurrentAdapter()Landroid/widget/BaseAdapter;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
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

    .line 494
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz v0, :cond_0

    .line 495
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->getSelectedDeliverables()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 224
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 225
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f090026

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    sput p1, Lde/telekom/epub/ui/activities/AuthorContentActivity;->numberOfListElements:I

    .line 226
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f090022

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    sput p1, Lde/telekom/epub/ui/activities/AuthorContentActivity;->numberOfHorizontalGridElements:I

    .line 227
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f090023

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    sput p1, Lde/telekom/epub/ui/activities/AuthorContentActivity;->numberOfVerticalGridElements:I

    .line 228
    sget-object p1, Lde/telekom/epub/ui/activities/AuthorContentActivity;->LOG_TAG:Ljava/lang/String;

    const-string v0, "onCreate()"

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const p1, 0x7f0b0034

    .line 229
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->setContentView(I)V

    .line 230
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSortingOptionAuthorContent()Lde/telekom/epub/utils/OrderBy;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    .line 231
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefApplicationViewModeAuthorContent()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->currentViewMode:I

    .line 232
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->handleIntent(Landroid/content/Intent;)V

    .line 233
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->initCommonViews()V

    const/4 p1, 0x1

    .line 234
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->supportsResumeBulkActionAfterInterrupt:Z

    return-void
.end method

.method protected onDataChanged()V
    .locals 0

    .line 243
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->updateContentList()V

    .line 244
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onDataChanged()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 520
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onDestroy()V

    .line 521
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz v0, :cond_0

    .line 522
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->cleanUp()V

    const/4 v0, 0x0

    .line 523
    iput-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    :cond_0
    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 263
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 264
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 253
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onResume()V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->setupLibraryLocalCloudToggle(Landroid/app/Activity;)V

    .line 254
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->updateContentList()V

    .line 255
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/PagingView;->getPageButtonViewListener()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    return-void
.end method

.method protected onShowFinishedReadingsChanged(Z)V
    .locals 1

    .line 455
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->setShowFinishedReadings(Z)V

    return-void
.end method

.method public onSortationChanged(Lde/telekom/epub/utils/OrderBy;)V
    .locals 1

    .line 462
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    .line 463
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefSortingOptionAuthorContent(Lde/telekom/epub/utils/OrderBy;)V

    .line 464
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->clearMainMenuButtons()V

    .line 465
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->updateContentList()V

    .line 466
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PagingView;->resetPaging()V

    return-void
.end method

.method protected onViewModeChanged(I)V
    .locals 2

    .line 532
    iput p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->currentViewMode:I

    .line 533
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->updateCurrrentViewMode(I)V

    .line 534
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefApplicationViewModeAuthorContent(I)V

    .line 535
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    iget v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->currentViewMode:I

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setViewMode(IZ)V

    return-void
.end method

.method protected refreshContentList()V
    .locals 0

    .line 449
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->updateContentList()V

    return-void
.end method

.method protected selectAllItems()V
    .locals 1

    .line 486
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz v0, :cond_0

    .line 487
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->selectAllItems()V

    .line 488
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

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

    .line 423
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 424
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;->cancel(Z)Z

    .line 426
    :cond_0
    new-instance v0, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;-><init>(Lde/telekom/epub/ui/activities/AuthorContentActivity;Lde/telekom/epub/ui/activities/AuthorContentActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;

    new-array v1, v1, [Ljava/lang/Void;

    .line 427
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/AuthorContentActivity$LoadContentAsynchTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method protected updateSelectionToResumeBulkAction()Z
    .locals 2

    .line 502
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz v0, :cond_2

    .line 503
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->validateSelectedDeliverable()V

    .line 504
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorContentActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->getSelectedDeliverables()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 505
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 507
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->leaveSelectionMode(Z)V

    goto :goto_1

    .line 509
    :cond_1
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AuthorContentActivity;->updateReadyButton(I)V

    :cond_2
    :goto_1
    const/4 v0, 0x1

    return v0
.end method
