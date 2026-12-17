.class public Lde/telekom/epub/ui/controller/ControllerContentView;
.super Lde/telekom/epub/ui/controller/AbstractControllerContentView;
.source "ControllerContentView.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PagingView$PagingViewController;


# instance fields
.field private collectionContent:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private contentAuthorGroup:Lde/telekom/epub/business/beans/BeanAuthor;

.field private contentGridAdapter:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

.field private contentListAdapter:Lde/telekom/epub/ui/adapter/ContentListAdapter;

.field private contextMenuHandler:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

.field private currentActionType:I

.field private currentViewMode:I

.field private final isArchive:Z

.field private isSelectionMode:Z

.field private noAuthorString:Ljava/lang/String;

.field selectableDeliverables:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation
.end field

.field private showFinishedReadings:Z

.field private updateSelectableItems:Z


# direct methods
.method public constructor <init>(Lde/telekom/epub/reader/ReaderOpeningActivity;Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;ZLde/telekom/epub/business/beans/BeanCollections;ZILde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)V
    .locals 0

    .line 150
    invoke-direct {p0, p1, p2, p4}, Lde/telekom/epub/ui/controller/AbstractControllerContentView;-><init>(Lde/telekom/epub/reader/ReaderOpeningActivity;Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;Lde/telekom/epub/business/beans/BeanCollections;)V

    const/4 p2, 0x0

    .line 46
    iput p2, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->currentActionType:I

    .line 47
    iput-boolean p2, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->isSelectionMode:Z

    .line 49
    iput-boolean p2, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->updateSelectableItems:Z

    const/4 p2, 0x0

    .line 50
    iput-object p2, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->selectableDeliverables:Ljava/util/List;

    .line 51
    iput-object p2, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentAuthorGroup:Lde/telekom/epub/business/beans/BeanAuthor;

    const/4 p4, 0x1

    .line 52
    iput p4, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->currentViewMode:I

    .line 53
    iput-object p2, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->noAuthorString:Ljava/lang/String;

    .line 151
    iput-boolean p3, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->isArchive:Z

    .line 152
    new-instance p3, Lde/telekom/epub/ui/adapter/ContentListAdapter;

    invoke-direct {p3, p1, p2, p0, p5}, Lde/telekom/epub/ui/adapter/ContentListAdapter;-><init>(Landroid/app/Activity;Ljava/util/List;Lde/telekom/epub/ui/controller/ControllerContentView;Z)V

    iput-object p3, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentListAdapter:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    .line 153
    new-instance p3, Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-direct {p3, p1, p2, p0, p5}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;-><init>(Landroid/app/Activity;Ljava/util/List;Lde/telekom/epub/ui/controller/ControllerContentView;Z)V

    iput-object p3, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentGridAdapter:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    .line 154
    iput-boolean p5, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->showFinishedReadings:Z

    .line 155
    iput p6, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->currentViewMode:I

    .line 156
    iput-object p7, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contextMenuHandler:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    const p2, 0x7f0e00cd

    .line 157
    invoke-virtual {p1, p2}, Lde/telekom/epub/reader/ReaderOpeningActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->noAuthorString:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/reader/ReaderOpeningActivity;Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;ZZILde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)V
    .locals 8

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v5, p4

    move v6, p5

    move-object v7, p6

    .line 137
    invoke-direct/range {v0 .. v7}, Lde/telekom/epub/ui/controller/ControllerContentView;-><init>(Lde/telekom/epub/reader/ReaderOpeningActivity;Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;ZLde/telekom/epub/business/beans/BeanCollections;ZILde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;)V

    return-void
.end method

.method private getDeliverablesDownloadAble()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 330
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 331
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 332
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/controller/ControllerContentView;->isDeliverableDownloadAble(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 333
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private getDeliverablesFinishedReadings()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 368
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 369
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 370
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isFinishedReading()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 371
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private getDeliverablesNotInsideCollection()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 378
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 379
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 380
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v3

    invoke-virtual {p0, v3, v4}, Lde/telekom/epub/ui/controller/ControllerContentView;->isInsideCollection(J)Z

    move-result v3

    if-nez v3, :cond_0

    .line 381
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private getDeliverablesUnfinishedReadings()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 358
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 359
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 360
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isFinishedReading()Z

    move-result v3

    if-nez v3, :cond_0

    .line 361
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private getDeliverablesUploadAble()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 340
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 341
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 342
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/controller/ControllerContentView;->isDeliverableUploadAble(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 343
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private getSelectableDeliverables()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 410
    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->isActionTypeDeletion()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->isActionTypeAddToCollection()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->isActionTypeAddToCollectionFromNewCollection()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 413
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->isActionTypeDownload()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 414
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->getDeliverablesDownloadAble()Ljava/util/List;

    move-result-object v0

    goto :goto_1

    .line 415
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->isActionTypeUpload()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 416
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->getDeliverablesUploadAble()Ljava/util/List;

    move-result-object v0

    goto :goto_1

    .line 417
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->isActionTypeAddToCollectionFinishedReadings()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 418
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->getDeliverablesUnfinishedReadings()Ljava/util/List;

    move-result-object v0

    goto :goto_1

    .line 419
    :cond_3
    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->isActionTypeRemoveFromCollectionFinishedReadings()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 420
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->getDeliverablesFinishedReadings()Ljava/util/List;

    move-result-object v0

    goto :goto_1

    .line 421
    :cond_4
    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->isActionTypeAddToCollectionFromCollection()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 422
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->getDeliverablesNotInsideCollection()Ljava/util/List;

    move-result-object v0

    goto :goto_1

    .line 424
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentList:Ljava/util/List;

    goto :goto_1

    .line 411
    :cond_6
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentList:Ljava/util/List;

    :goto_1
    return-object v0
.end method

.method private updateSelectableItems()V
    .locals 2

    .line 75
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->getSelectableDeliverables()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->selectableDeliverables:Ljava/util/List;

    const/4 v1, 0x0

    .line 76
    iput-boolean v1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->updateSelectableItems:Z

    .line 77
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 78
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentListAdapter:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    if-eqz v1, :cond_0

    .line 79
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->setNumberOfSelectableItems(I)V

    .line 81
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentGridAdapter:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    if-eqz v1, :cond_1

    .line 82
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->setNumberOfSelectableItems(I)V

    :cond_1
    return-void
.end method


# virtual methods
.method public cleanUp()V
    .locals 2

    .line 179
    invoke-super {p0}, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->cleanUp()V

    .line 180
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentListAdapter:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->cleanUp()V

    const/4 v0, 0x0

    .line 181
    iput-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentListAdapter:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    .line 182
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentGridAdapter:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-virtual {v1}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->cleanUp()V

    .line 183
    iput-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentGridAdapter:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    .line 184
    iput-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->collectionContent:Ljava/util/List;

    return-void
.end method

.method public deselectAllItems(Z)V
    .locals 0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 314
    iput-boolean p1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->isSelectionMode:Z

    .line 315
    iput p1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->currentActionType:I

    .line 317
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentListAdapter:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    if-eqz p1, :cond_1

    .line 318
    invoke-virtual {p1}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->deselectAllItems()V

    .line 320
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentGridAdapter:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    if-eqz p1, :cond_2

    .line 321
    invoke-virtual {p1}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->deselectAllItems()V

    :cond_2
    return-void
.end method

.method public disableSelectionMode()V
    .locals 1

    const/4 v0, 0x0

    .line 87
    iput v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->currentActionType:I

    .line 88
    iput-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->isSelectionMode:Z

    return-void
.end method

.method public disableViewForSelection(Landroid/view/View;Lde/telekom/epub/business/beans/BeanDeliverable;)Z
    .locals 1

    .line 460
    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->isActionTypeDeletion()Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_4

    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->isActionTypeAddToCollection()Z

    move-result p1

    if-nez p1, :cond_4

    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->isActionTypeAddToCollectionFromNewCollection()Z

    move-result p1

    if-nez p1, :cond_4

    .line 461
    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->isActionTypeDownload()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 462
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/controller/ControllerContentView;->isDeliverableDownloadAble(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    .line 465
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->isActionTypeUpload()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 466
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/controller/ControllerContentView;->isDeliverableUploadAble(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    .line 469
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->isActionTypeAddToCollectionFinishedReadings()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 470
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isFinishedReading()Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_0

    .line 473
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->isActionTypeRemoveFromCollectionFinishedReadings()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 474
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isFinishedReading()Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    .line 477
    :cond_3
    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->isActionTypeAddToCollectionFromCollection()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 478
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/controller/ControllerContentView;->isInsideCollection(J)Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public enableSelectionMode(IZ)V
    .locals 1

    .line 61
    iput p1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->currentActionType:I

    const/4 p1, 0x1

    .line 62
    iput-boolean p1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->isSelectionMode:Z

    .line 63
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentList:Ljava/util/List;

    if-nez v0, :cond_0

    .line 64
    iput-boolean p1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->updateSelectableItems:Z

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 66
    iput-boolean p1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->updateSelectableItems:Z

    .line 67
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->updateSelectableItems()V

    :goto_0
    if-eqz p2, :cond_1

    .line 70
    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->getCurrentAdapter()Landroid/widget/BaseAdapter;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    :cond_1
    return-void
.end method

.method public getCurrentAdapter()Landroid/widget/BaseAdapter;
    .locals 2

    .line 303
    iget v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->currentViewMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 304
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentListAdapter:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    return-object v0

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 306
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentGridAdapter:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getGridAdapter()Lde/telekom/epub/ui/adapter/ContentGridAdapter;
    .locals 1

    .line 195
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentGridAdapter:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    return-object v0
.end method

.method public getListAdapter()Lde/telekom/epub/ui/adapter/ContentListAdapter;
    .locals 1

    .line 206
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentListAdapter:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    return-object v0
.end method

.method public getSelectedDeliverables()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 443
    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->getCurrentAdapter()Landroid/widget/BaseAdapter;

    move-result-object v0

    .line 444
    instance-of v1, v0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    if-eqz v1, :cond_0

    .line 445
    check-cast v0, Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->getSelectedDeliverables()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 447
    :cond_0
    instance-of v1, v0, Lde/telekom/epub/ui/adapter/ContentListAdapter;

    if-eqz v1, :cond_1

    .line 448
    check-cast v0, Lde/telekom/epub/ui/adapter/ContentListAdapter;

    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->getSelectedDeliverables()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getViewItemFirstText(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;
    .locals 4

    if-eqz p1, :cond_4

    .line 213
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 214
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_READER_CLIPPING:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 215
    sget-object p1, Lde/telekom/epub/application/SDCardHelper;->FILE_READER_CLIPPING:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 217
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 218
    sget-object v1, Lde/telekom/epub/business/types/PublishingType;->BOOK:Lde/telekom/epub/business/types/PublishingType;

    if-eq v0, v1, :cond_2

    sget-object v1, Lde/telekom/epub/business/types/PublishingType;->EDATA:Lde/telekom/epub/business/types/PublishingType;

    if-eq v0, v1, :cond_2

    sget-object v1, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 225
    :cond_1
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublicationDate()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_4

    .line 227
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    const v2, 0x7f0e00ac

    invoke-virtual {p1, v2}, Lde/telekom/epub/reader/ReaderOpeningActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0, v1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object p1

    .line 228
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 220
    :cond_2
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->controllerContentViewHandler:Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;

    invoke-interface {v0}, Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;->getCurrentOrderBy()Lde/telekom/epub/utils/OrderBy;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result v0

    sget-object v1, Lde/telekom/epub/utils/OrderBy;->AUTHOR:Lde/telekom/epub/utils/OrderBy;

    invoke-virtual {v1}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result v1

    if-ne v0, v1, :cond_3

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_3
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorStringWesternOrder()Ljava/lang/String;

    move-result-object p1

    .line 221
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 222
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->noAuthorString:Ljava/lang/String;

    goto :goto_2

    :cond_4
    const/4 p1, 0x0

    :cond_5
    :goto_2
    if-nez p1, :cond_6

    const-string p1, ""

    :cond_6
    return-object p1
.end method

.method public isActionTypeAddToCollection()Z
    .locals 2

    .line 108
    iget-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->isSelectionMode:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->currentActionType:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isActionTypeAddToCollectionFinishedReadings()Z
    .locals 2

    .line 112
    iget-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->isSelectionMode:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->currentActionType:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isActionTypeAddToCollectionFromCollection()Z
    .locals 2

    .line 120
    iget-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->isSelectionMode:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->currentActionType:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isActionTypeAddToCollectionFromNewCollection()Z
    .locals 2

    .line 124
    iget-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->isSelectionMode:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->currentActionType:I

    const/16 v1, 0x9

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isActionTypeDeletion()Z
    .locals 2

    .line 96
    iget-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->isSelectionMode:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->currentActionType:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isActionTypeDownload()Z
    .locals 2

    .line 100
    iget-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->isSelectionMode:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->currentActionType:I

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isActionTypeRemoveFromCollectionFinishedReadings()Z
    .locals 2

    .line 116
    iget-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->isSelectionMode:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->currentActionType:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isActionTypeUpload()Z
    .locals 2

    .line 104
    iget-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->isSelectionMode:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->currentActionType:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isDeliverableDownloadAble(Lde/telekom/epub/business/beans/BeanDeliverable;)Z
    .locals 0

    .line 326
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public isDeliverableUploadAble(Lde/telekom/epub/business/beans/BeanDeliverable;)Z
    .locals 5

    .line 350
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    if-eq v0, v1, :cond_0

    .line 351
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    if-eq v0, v1, :cond_0

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentTolinoEncrypted()Z

    move-result v0

    if-nez v0, :cond_0

    .line 352
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentKoboEncrypted()Z

    move-result v0

    if-nez v0, :cond_0

    .line 353
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLoanExpirationDate()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    .line 354
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    if-eq p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public isInsideCollection(J)Z
    .locals 1

    .line 388
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->collectionContent:Ljava/util/List;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public isSelectionMode()Z
    .locals 1

    .line 92
    iget-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->isSelectionMode:Z

    return v0
.end method

.method public selectAllItems()V
    .locals 2

    .line 431
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->selectableDeliverables:Ljava/util/List;

    if-nez v0, :cond_0

    .line 432
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->selectableDeliverables:Ljava/util/List;

    .line 434
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentListAdapter:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    if-eqz v0, :cond_1

    .line 435
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->selectableDeliverables:Ljava/util/List;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->selectAllItems(Ljava/util/List;)V

    .line 437
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentGridAdapter:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    if-eqz v0, :cond_2

    .line 438
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->selectableDeliverables:Ljava/util/List;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->selectAllItems(Ljava/util/List;)V

    :cond_2
    return-void
.end method

.method public setCollectionContent(J)V
    .locals 0

    .line 455
    invoke-static {p1, p2}, Lde/telekom/epub/business/DataFacade;->getPkDeliverablesByCollection(J)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->collectionContent:Ljava/util/List;

    return-void
.end method

.method public setContentAuthorGroup(Lde/telekom/epub/business/beans/BeanAuthor;)V
    .locals 0

    .line 487
    iput-object p1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentAuthorGroup:Lde/telekom/epub/business/beans/BeanAuthor;

    return-void
.end method

.method public setShowFinishedReadings(Z)V
    .locals 0

    .line 57
    iput-boolean p1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->showFinishedReadings:Z

    return-void
.end method

.method public showContextMenu(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/View;)V
    .locals 1

    .line 167
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contextMenuHandler:Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    if-eqz v0, :cond_0

    .line 168
    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;->showContextMenuForDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public showProductDetail(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 4

    .line 258
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentAuthorGroup:Lde/telekom/epub/business/beans/BeanAuthor;

    if-eqz v0, :cond_0

    .line 259
    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/controller/ControllerContentView;->showProductDetailFromAuthorGroup(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/beans/BeanAuthor;)V

    return-void

    .line 262
    :cond_0
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    const-class v2, Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 263
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->controllerContentViewHandler:Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;

    .line 264
    invoke-interface {v1}, Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;->getCurrentOrderBy()Lde/telekom/epub/utils/OrderBy;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result v1

    const-string v2, "de.telekom.epub.intent.EXTRA_PRODUCT_DETAIL_ORDER_BY"

    .line 263
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 265
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->collection:Lde/telekom/epub/business/beans/BeanCollections;

    if-eqz v1, :cond_1

    .line 266
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->collection:Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v1

    const-string v3, "de.telekom.epub.intent.EXTRA_PRODUCT_DETAIL_COLLECTION_ID"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    :cond_1
    if-eqz p1, :cond_2

    .line 269
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    const-string v3, "de.telekom.epub.intent.EXTRA_PRODUCT_DETAIL_START_DELIVERABLE_ID"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 270
    iget-boolean v1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->showFinishedReadings:Z

    const-string v2, "de.telekom.epub.intent.EXTRA_PRODUCT_DETAIL_SHOW_FINISHED_READINGS"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 271
    iget-boolean v1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->isArchive:Z

    if-eqz v1, :cond_2

    .line 273
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFKeyPublishing()J

    move-result-wide v1

    const-string p1, "de.telekom.epub.intent.EXTRA_PRODUCT_DETAIL_RELATED_PUBLISHING"

    .line 272
    invoke-virtual {v0, p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 276
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public showProductDetailFromAuthorGroup(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/beans/BeanAuthor;)V
    .locals 3

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 245
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    const-class v2, Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 246
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->controllerContentViewHandler:Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;

    invoke-interface {v1}, Lde/telekom/epub/ui/controller/AbstractControllerContentView$ControllerContentViewHandler;->getCurrentOrderBy()Lde/telekom/epub/utils/OrderBy;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/utils/OrderBy;->getId()I

    move-result v1

    const-string v2, "de.telekom.epub.intent.EXTRA_PRODUCT_DETAIL_ORDER_BY"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 247
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    const-string p1, "de.telekom.epub.intent.EXTRA_PRODUCT_DETAIL_START_DELIVERABLE_ID"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const/4 p1, 0x1

    const-string v1, "de.telekom.epub.intent.EXTRA_PRODUCT_DETAIL_SHOW_FINISHED_READINGS"

    .line 248
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 249
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanAuthor;->getPrimaryKey()J

    move-result-wide v1

    const-string p1, "com.telekom.epub.application.EXTRA_PK_AUTHOR"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 250
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanAuthor;->isAggregatedAuthor()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 251
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanAuthor;->getPrimaryKeysOfAggregatedAuthors()Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    const-string p2, "com.telekom.epub.application.EXTRA_PK_AUTHORS_AGGREGATED"

    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 253
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->activity:Lde/telekom/epub/reader/ReaderOpeningActivity;

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->startActivity(Landroid/content/Intent;)V

    :cond_1
    return-void
.end method

.method public updateContentList(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    .line 290
    invoke-super {p0, p1}, Lde/telekom/epub/ui/controller/AbstractControllerContentView;->updateContentList(Ljava/util/List;)V

    .line 291
    iget-boolean v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->updateSelectableItems:Z

    if-eqz v0, :cond_0

    .line 292
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->updateSelectableItems()V

    .line 294
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentListAdapter:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->updateContentList(Ljava/util/List;)V

    .line 295
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentGridAdapter:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->updateContentList(Ljava/util/List;)V

    return-void
.end method

.method public updateCurrrentViewMode(I)V
    .locals 0

    .line 299
    iput p1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->currentViewMode:I

    return-void
.end method

.method public validateSelectedDeliverable()V
    .locals 2

    .line 396
    invoke-direct {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->getSelectableDeliverables()Ljava/util/List;

    move-result-object v0

    .line 397
    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->getSelectedDeliverables()Ljava/util/List;

    move-result-object v1

    .line 398
    invoke-interface {v0, v1}, Ljava/util/List;->retainAll(Ljava/util/Collection;)Z

    .line 399
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentListAdapter:Lde/telekom/epub/ui/adapter/ContentListAdapter;

    if-eqz v1, :cond_0

    .line 400
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->setSelectedDeliverables(Ljava/util/List;)V

    .line 402
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/controller/ControllerContentView;->contentGridAdapter:Lde/telekom/epub/ui/adapter/ContentGridAdapter;

    if-eqz v1, :cond_1

    .line 403
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/adapter/ContentGridAdapter;->setSelectedDeliverables(Ljava/util/List;)V

    .line 405
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/controller/ControllerContentView;->getCurrentAdapter()Landroid/widget/BaseAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void
.end method
