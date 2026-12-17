.class public Lde/telekom/epub/ui/activities/ArchiveActivity;
.super Lde/telekom/epub/ui/activities/BasicContentActivity;
.source "ArchiveActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;,
        Lde/telekom/epub/ui/activities/ArchiveActivity$ContextMenuButtonListenerImpl;,
        Lde/telekom/epub/ui/activities/ArchiveActivity$ButtonClickListener;
    }
.end annotation


# static fields
.field private static final NUMBER_OF_HORIZONTAL_GRID_ELEMENTS:I = 0x3

.field private static final NUMBER_OF_LIST_ELEMENTS:I = 0x6

.field private static final NUMBER_OF_VERTICAL_GRID_ELEMENTS:I = 0x2


# instance fields
.field private cancelButton:Landroid/view/View;

.field private collection:Lde/telekom/epub/business/beans/BeanCollections;

.field private contentList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation
.end field

.field private controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

.field private deliverableIdsFromContentActivity:[Ljava/lang/String;

.field private loadContentAsynchTask:Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;

.field private pagingView:Lde/telekom/epub/ui/views/PagingView;

.field private readyButton:Landroid/widget/Button;

.field private relatedPublishing:Lde/telekom/epub/business/beans/BeanPublishing;

.field private viewModeButton:Lde/telekom/epub/ui/views/MenuSliderButton;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 48
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;-><init>()V

    const/4 v0, 0x0

    .line 179
    iput-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->deliverableIdsFromContentActivity:[Ljava/lang/String;

    .line 180
    iput-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->contentList:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/ArchiveActivity;)Landroid/view/View;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->cancelButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/ArchiveActivity;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->viewModeButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/ArchiveActivity;)Landroid/widget/Button;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->readyButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/ArchiveActivity;)Ljava/util/List;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->contentList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/ArchiveActivity;)Lde/telekom/epub/ui/controller/ControllerContentView;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/ArchiveActivity;)Lde/telekom/epub/business/beans/BeanPublishing;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->relatedPublishing:Lde/telekom/epub/business/beans/BeanPublishing;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/ArchiveActivity;)Lde/telekom/epub/business/beans/BeanCollections;
    .locals 0

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->collection:Lde/telekom/epub/business/beans/BeanCollections;

    return-object p0
.end method

.method static synthetic access$702(Lde/telekom/epub/ui/activities/ArchiveActivity;Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;)Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;
    .locals 0

    .line 48
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;

    return-object p1
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/ArchiveActivity;Ljava/util/List;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->updateContentList(Ljava/util/List;)V

    return-void
.end method

.method private adjustViewModeButton()V
    .locals 2

    .line 184
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->viewModeButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v0, :cond_1

    .line 185
    iget v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->currentViewMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 186
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->viewModeButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    const v1, 0x7f070165

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setMenuButtonImageResource(I)V

    goto :goto_0

    .line 188
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->viewModeButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    const v1, 0x7f070162

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setMenuButtonImageResource(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private handleIntent(Landroid/content/Intent;)V
    .locals 5

    if-eqz p1, :cond_1

    const-string v0, "de.telekom.epub.intent.EXTRA_PUBLISHING_ID"

    const-wide/16 v1, -0x1

    .line 216
    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v3

    cmp-long v0, v3, v1

    if-eqz v0, :cond_0

    .line 218
    invoke-static {v3, v4}, Lde/telekom/epub/business/DataFacade;->getPublishingById(J)Lde/telekom/epub/business/beans/BeanPublishing;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->relatedPublishing:Lde/telekom/epub/business/beans/BeanPublishing;

    :cond_0
    const-string v0, "de.telekom.epub.intent.EXTRA_COLLECTION"

    .line 220
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanCollections;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->collection:Lde/telekom/epub/business/beans/BeanCollections;

    const/4 v0, 0x0

    const-string v1, "de.telekom.epub.intent.EXTRA_IS_DELETE_MODE"

    .line 222
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->isSelectionMode:Z

    const-string v0, "de.telekom.epub.intent.EXTRA_READY_TO_DELETE_LIST"

    .line 224
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    check-cast p1, [Ljava/lang/String;

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->deliverableIdsFromContentActivity:[Ljava/lang/String;

    :cond_1
    return-void
.end method

.method private initCommonViews()V
    .locals 0

    .line 230
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->initHeaderViews()V

    .line 232
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->initContextMenu()V

    .line 233
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->initPagingView()V

    return-void
.end method

.method private initContextMenu()V
    .locals 4

    const v0, 0x7f0800f3

    .line 237
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/ContextMenu;

    .line 238
    new-instance v1, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    new-instance v2, Lde/telekom/epub/ui/activities/ArchiveActivity$ContextMenuButtonListenerImpl;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lde/telekom/epub/ui/activities/ArchiveActivity$ContextMenuButtonListenerImpl;-><init>(Lde/telekom/epub/ui/activities/ArchiveActivity;Lde/telekom/epub/ui/activities/ArchiveActivity$1;)V

    invoke-direct {v1, p0, v0, v2}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/ui/views/ContextMenu;Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    return-void
.end method

.method private initEmptyViews()V
    .locals 2

    const v0, 0x7f0e00ab

    .line 243
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 244
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/PagingView;->setEmptyViewText(Ljava/lang/String;)V

    return-void
.end method

.method private initHeaderViews()V
    .locals 4

    .line 249
    new-instance v0, Lde/telekom/epub/ui/activities/ArchiveActivity$ButtonClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/ArchiveActivity$ButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/ArchiveActivity;Lde/telekom/epub/ui/activities/ArchiveActivity$1;)V

    const v1, 0x7f0800f5

    .line 250
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 251
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->relatedPublishing:Lde/telekom/epub/business/beans/BeanPublishing;

    if-eqz v2, :cond_2

    .line 252
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanPublishing;->getType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v2

    .line 253
    sget-object v3, Lde/telekom/epub/business/types/PublishingType;->MAGAZINE:Lde/telekom/epub/business/types/PublishingType;

    if-eq v2, v3, :cond_1

    sget-object v3, Lde/telekom/epub/business/types/PublishingType;->NEWSPAPER:Lde/telekom/epub/business/types/PublishingType;

    if-ne v2, v3, :cond_0

    goto :goto_0

    :cond_0
    const v2, 0x7f0e010e

    .line 256
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    goto :goto_1

    :cond_1
    :goto_0
    const v2, 0x7f0e010d

    .line 254
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    :goto_1
    const/16 v2, 0x13

    .line 258
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    :cond_2
    const v1, 0x7f0800f6

    .line 261
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->cancelButton:Landroid/view/View;

    const v2, 0x7f060108

    .line 262
    invoke-static {p0, v1, v2}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 263
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->cancelButton:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0800f8

    .line 265
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->viewModeButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    .line 266
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0800f7

    .line 268
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->readyButton:Landroid/widget/Button;

    .line 269
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 271
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->adjustViewModeButton()V

    .line 272
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->isSelectionMode:Z

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-nez v0, :cond_3

    .line 273
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->viewModeButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 274
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->readyButton:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_2

    .line 276
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->viewModeButton:Lde/telekom/epub/ui/views/MenuSliderButton;

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 277
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->readyButton:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 278
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->setReadyButtonEnableState()V

    :goto_2
    return-void
.end method

.method private initPagingView()V
    .locals 8

    .line 284
    new-instance v7, Lde/telekom/epub/ui/controller/ControllerContentView;

    iget-boolean v4, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->currentShowFinishedReadings:Z

    iget v5, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->currentViewMode:I

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    move-object v6, v0

    check-cast v6, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    const/4 v3, 0x1

    move-object v0, v7

    move-object v1, p0

    move-object v2, p0

    invoke-direct/range {v0 .. v6}, Lde/telekom/epub/ui/controller/ControllerContentView;-><init>(Lde/telekom/epub/reader/ReaderOpeningActivity;Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;ZZILde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)V

    iput-object v7, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    .line 285
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->isSelectionMode:Z

    const/4 v1, 0x0

    const/4 v2, 0x3

    if-eqz v0, :cond_0

    .line 286
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v0, v2, v1}, Lde/telekom/epub/ui/controller/ControllerContentView;->enableSelectionMode(IZ)V

    :cond_0
    const v0, 0x7f0800c2

    .line 289
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    .line 290
    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const v4, 0x7f0800f4

    .line 292
    invoke-virtual {v3, v2, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 293
    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const v0, 0x7f0800e6

    .line 295
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/PagingView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    .line 297
    iget-object v3, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v3}, Lde/telekom/epub/ui/controller/ControllerContentView;->getListAdapter()Lde/telekom/epub/ui/adapter/ContentListAdapter;

    move-result-object v3

    const/4 v4, 0x6

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/ui/views/PagingView;->setListAdapter(Landroid/widget/ListAdapter;I)V

    .line 300
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v3}, Lde/telekom/epub/ui/controller/ControllerContentView;->getGridAdapter()Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    move-result-object v3

    const/4 v4, 0x2

    invoke-virtual {v0, v3, v2, v4, v1}, Lde/telekom/epub/ui/views/PagingView;->setGridAdapter(Landroid/widget/ListAdapter;IIZ)V

    .line 302
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    iget v2, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->currentViewMode:I

    invoke-virtual {v0, v2, v1}, Lde/telekom/epub/ui/views/PagingView;->setViewMode(IZ)V

    .line 303
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/BasicContentActivity$ContextMenuOnPagingViewItemLongClickListener;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/BasicContentActivity$ContextMenuOnPagingViewItemLongClickListener;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/ui/controller/ControllerContentView;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    return-void
.end method

.method private updateContentList(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 430
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 432
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->initEmptyViews()V

    .line 434
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->isSelectionMode()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 435
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->getSelectedItems()Ljava/util/List;

    move-result-object v0

    .line 436
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 437
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->deliverableIdsFromContentActivity:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 438
    invoke-static {v4}, Lde/telekom/epub/business/DataFacade;->getDeliverable(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v4

    .line 439
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 441
    :cond_1
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->contentList:Ljava/util/List;

    .line 443
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz v0, :cond_3

    .line 444
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->updateContentList(Ljava/util/List;)V

    .line 446
    :cond_3
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->setReadyButtonEnableState()V

    return-void
.end method


# virtual methods
.method protected deselectAllItems(Z)V
    .locals 1

    .line 474
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz v0, :cond_0

    .line 475
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->deselectAllItems(Z)V

    .line 476
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->getCurrentAdapter()Landroid/widget/BaseAdapter;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method public getCurrentOrderBy()Lde/telekom/epub/utils/OrderBy;
    .locals 1

    .line 199
    sget-object v0, Lde/telekom/epub/utils/OrderBy;->PURCHASE_DATE:Lde/telekom/epub/utils/OrderBy;

    return-object v0
.end method

.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f0800f2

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

    .line 490
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz v0, :cond_0

    .line 491
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->getSelectedDeliverables()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public leaveSelectionMode(Z)V
    .locals 0

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 318
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 319
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->handleIntent(Landroid/content/Intent;)V

    const p1, 0x7f0b0033

    .line 320
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->setContentView(I)V

    .line 321
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSortingOption()Lde/telekom/epub/utils/OrderBy;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    .line 322
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefApplicationViewMode()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->currentViewMode:I

    .line 323
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->initCommonViews()V

    const/4 p1, 0x1

    .line 324
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->supportsResumeBulkActionAfterInterrupt:Z

    return-void
.end method

.method protected onDataChanged()V
    .locals 0

    .line 333
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->updateContentList()V

    .line 334
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onDataChanged()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 343
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onDestroy()V

    .line 344
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz v0, :cond_0

    .line 345
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->cleanUp()V

    const/4 v0, 0x0

    .line 346
    iput-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    :cond_0
    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 356
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    if-eqz v0, :cond_0

    const-string v1, ""

    .line 357
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setEmptyViewText(Ljava/lang/String;)V

    .line 359
    :cond_0
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onPause()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 377
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onResume()V

    .line 378
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->updateContentList()V

    return-void
.end method

.method protected onShowFinishedReadingsChanged(Z)V
    .locals 0

    .line 468
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->currentShowFinishedReadings:Z

    .line 469
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->refreshContentList()V

    return-void
.end method

.method public onSortationChanged(Lde/telekom/epub/utils/OrderBy;)V
    .locals 1

    .line 452
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    .line 453
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefSortingOption(Lde/telekom/epub/utils/OrderBy;)V

    .line 454
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->clearMainMenuButtons()V

    .line 455
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->updateContentList()V

    .line 456
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PagingView;->resetPaging()V

    return-void
.end method

.method protected onViewModeChanged(I)V
    .locals 2

    .line 516
    iput p1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->currentViewMode:I

    .line 517
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->updateCurrrentViewMode(I)V

    .line 518
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefApplicationViewMode(I)V

    .line 519
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->pagingView:Lde/telekom/epub/ui/views/PagingView;

    iget v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->currentViewMode:I

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setViewMode(IZ)V

    .line 520
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->adjustViewModeButton()V

    return-void
.end method

.method protected refreshContentList()V
    .locals 0

    .line 462
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->updateContentList()V

    return-void
.end method

.method protected selectAllItems()V
    .locals 1

    .line 482
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz v0, :cond_0

    .line 483
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->selectAllItems()V

    .line 484
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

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

.method public setReadyButtonEnableState()V
    .locals 6

    .line 395
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->getSelectedItems()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 399
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 401
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->readyButton:Landroid/widget/Button;

    const v2, 0x7f0e01af

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(I)V

    .line 402
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->readyButton:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    goto :goto_0

    .line 404
    :cond_1
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->readyButton:Landroid/widget/Button;

    const v3, 0x7f0e01b0

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v5, v1

    invoke-virtual {p0, v3, v5}, Lde/telekom/epub/ui/activities/ArchiveActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 405
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->readyButton:Landroid/widget/Button;

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setEnabled(Z)V

    :goto_0
    return-void
.end method

.method public updateContentList()V
    .locals 3

    .line 415
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 416
    new-instance v0, Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;-><init>(Lde/telekom/epub/ui/activities/ArchiveActivity;Lde/telekom/epub/ui/activities/ArchiveActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;

    goto :goto_0

    .line 418
    :cond_0
    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;->cancel(Z)Z

    .line 419
    new-instance v0, Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;-><init>(Lde/telekom/epub/ui/activities/ArchiveActivity;Lde/telekom/epub/ui/activities/ArchiveActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;

    .line 421
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->loadContentAsynchTask:Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;

    new-array v1, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ArchiveActivity$LoadContentAsynchTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method protected updateSelectionToResumeBulkAction()Z
    .locals 2

    .line 498
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    if-eqz v0, :cond_2

    .line 499
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->validateSelectedDeliverable()V

    .line 500
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity;->controllerContentView:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->getSelectedDeliverables()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 501
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 503
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->leaveSelectionMode(Z)V

    goto :goto_1

    .line 505
    :cond_1
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->updateReadyButton(I)V

    :cond_2
    :goto_1
    const/4 v0, 0x1

    return v0
.end method
