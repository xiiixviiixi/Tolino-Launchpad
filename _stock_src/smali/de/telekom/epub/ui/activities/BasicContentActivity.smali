.class public abstract Lde/telekom/epub/ui/activities/BasicContentActivity;
.super Lde/telekom/epub/reader/ReaderOpeningActivity;
.source "BasicContentActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/dialog/ContentViewModeDialog$OnSortationChangedListener;
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/BasicContentActivity$SelectboxAllCheckedChangeListener;,
        Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;,
        Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;,
        Lde/telekom/epub/ui/activities/BasicContentActivity$ContextMenuOnPagingViewItemLongClickListener;,
        Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;
    }
.end annotation


# static fields
.field public static final ACTION_TYPE_ADD_TO_COLLECTION:I = 0x4

.field public static final ACTION_TYPE_ADD_TO_COLLECTION_FINISHED_READINGS:I = 0x5

.field public static final ACTION_TYPE_ADD_TO_COLLECTION_FROM_COLLECTION:I = 0x8

.field public static final ACTION_TYPE_ADD_TO_COLLECTION_FROM_NEW_COLLECTION:I = 0x9

.field public static final ACTION_TYPE_DELETE:I = 0x3

.field public static final ACTION_TYPE_DOWNLOAD:I = 0x1

.field public static final ACTION_TYPE_NONE:I = 0x0

.field public static final ACTION_TYPE_REMOVE_FROM_COLLECTION:I = 0x6

.field public static final ACTION_TYPE_REMOVE_FROM_COLLECTION_FINISHED_READINGS:I = 0x7

.field public static final ACTION_TYPE_RETURN:I = 0xa

.field public static final ACTION_TYPE_UPLOAD:I = 0x2

.field public static final ADD_TO_COLLECTION_REQUEST_CODE:I = 0x162e

.field public static final ARCHIV_DELETION_REQUEST_CODE:I = 0x4d2

.field public static final MAX_UPLOAD_SIZE:I = 0x1f400000

.field public static final REQUEST_CODE_ADD_TO_COLLECTION_FROM_COLLECTION:I = 0xc

.field public static final REQUEST_CODE_CREATE_COLLECTION:I = 0xd

.field protected static final REQUEST_CODE_EVERTHING_DELETED:I = 0xa

.field protected static final REQUEST_CODE_RESUME_DOWNLOAD_ADOBE_PROTECTED_DOCUMENT:I = 0xb

.field protected static final REQUEST_CODE_RESUME_RETURN_ADOBE_PROTECTED_DOCUMENT:I = 0xe

.field private static final SUCCESS_DIALOG_SHOW_TIME:I = 0xbb8


# instance fields
.field final LOG_TAG:Ljava/lang/String;

.field private activeCall:Lde/telekom/epub/business/CommandCallBean;

.field private compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field protected contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

.field private controllerAppSetupBasicContent:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

.field protected currentActionType:I

.field protected currentOrderBy:Lde/telekom/epub/utils/OrderBy;

.field protected currentShowFinishedReadings:Z

.field protected currentViewMode:I

.field protected deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field private hasTabbar:Z

.field protected isActivityStackEmpty:Z

.field protected isConfigLoaded:Z

.field protected isSelectionMode:Z

.field private isStartedFromSelectionMode:Z

.field private isSyncCanceled:Z

.field private isSyncInterrupted:Z

.field private libUpdateDisposable:Lio/reactivex/rxjava3/disposables/Disposable;

.field protected mainMenuButtonBack:Landroid/view/View;

.field protected mainMenuButtonFamily:Landroid/view/View;

.field protected mainMenuButtonOverflow:Landroid/view/View;

.field protected mainMenuButtonSearch:Landroid/view/View;

.field protected mainMenuButtonSync:Landroid/view/View;

.field protected mainMenuButtonViewModeWithSortMode:Landroid/view/View;

.field mainMenuButtonViewModeWithSortModeVisible:Z

.field protected numberOfActionItems:I

.field protected numberOfCompletedActionItems:I

.field protected overflowMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

.field private previousTextInTitleBar:Ljava/lang/String;

.field protected readyButton:Landroid/widget/Button;

.field private selectAllCheckBox:Landroid/widget/CheckBox;

.field private selectAllCheckBoxText:Landroid/widget/TextView;

.field private final selectAllCheckedChangeListener:Lde/telekom/epub/ui/activities/BasicContentActivity$SelectboxAllCheckedChangeListener;

.field private selectedDeliverables:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation
.end field

.field protected supportsResumeBulkActionAfterInterrupt:Z

.field private tabbar:Landroid/view/View;

.field private title:Landroid/widget/TextView;

.field protected updateSelectedItemsOnReload:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 104
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;-><init>()V

    const/4 v0, 0x0

    .line 473
    iput v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentActionType:I

    .line 493
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->LOG_TAG:Ljava/lang/String;

    .line 515
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isSelectionMode:Z

    .line 520
    new-instance v1, Lde/telekom/epub/ui/activities/BasicContentActivity$SelectboxAllCheckedChangeListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/BasicContentActivity$SelectboxAllCheckedChangeListener;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/ui/activities/BasicContentActivity$1;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->selectAllCheckedChangeListener:Lde/telekom/epub/ui/activities/BasicContentActivity$SelectboxAllCheckedChangeListener;

    .line 526
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->hasTabbar:Z

    .line 527
    iput-object v2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->tabbar:Landroid/view/View;

    .line 530
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isSyncCanceled:Z

    .line 531
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isSyncInterrupted:Z

    const/4 v1, -0x1

    .line 533
    iput v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->numberOfActionItems:I

    .line 534
    iput v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->numberOfCompletedActionItems:I

    .line 535
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isActivityStackEmpty:Z

    .line 536
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isStartedFromSelectionMode:Z

    .line 537
    iput-object v2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->controllerAppSetupBasicContent:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    .line 538
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->updateSelectedItemsOnReload:Z

    .line 539
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->supportsResumeBulkActionAfterInterrupt:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/BasicContentActivity;)Z
    .locals 0

    .line 104
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isSyncCanceled:Z

    return p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/activities/BasicContentActivity;)Lde/telekom/epub/ui/controller/ControllerApplicationSetup;
    .locals 0

    .line 104
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->controllerAppSetupBasicContent:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    return-object p0
.end method

.method static synthetic access$1002(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/ui/controller/ControllerApplicationSetup;)Lde/telekom/epub/ui/controller/ControllerApplicationSetup;
    .locals 0

    .line 104
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->controllerAppSetupBasicContent:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    return-object p1
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/BasicContentActivity;Ljava/util/List;I)V
    .locals 0

    .line 104
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->showSecondDeletionConfirmationDialog(Ljava/util/List;I)V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/BasicContentActivity;Ljava/util/List;I)V
    .locals 0

    .line 104
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->deleteContent(Ljava/util/List;I)V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/BasicContentActivity;)V
    .locals 0

    .line 104
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->startSearch()V

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/BasicContentActivity;)Landroid/widget/CheckBox;
    .locals 0

    .line 104
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->selectAllCheckBox:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/BasicContentActivity;)V
    .locals 0

    .line 104
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->startUpload()V

    return-void
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/BasicContentActivity;)V
    .locals 0

    .line 104
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->startDownload()V

    return-void
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/BasicContentActivity;)V
    .locals 0

    .line 104
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->deleteDeliverableData()V

    return-void
.end method

.method private deleteContent(Ljava/util/List;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;I)V"
        }
    .end annotation

    const/16 v0, 0xb

    if-eq p2, v0, :cond_1

    const/16 v0, 0xc

    if-eq p2, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 272
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->deleteContent(Ljava/util/List;Z)V

    goto :goto_0

    :cond_1
    const/4 p2, 0x1

    .line 269
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->deleteContent(Ljava/util/List;Z)V

    :goto_0
    return-void
.end method

.method private deleteContent(Ljava/util/List;Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;Z)V"
        }
    .end annotation

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 288
    invoke-interface {p1}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "deleteContent(deliverables: %s \n deleteAlsoFromCloud: %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 289
    invoke-virtual {p0, v3, v2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->showProgressDialog(ZZ)V

    .line 290
    new-instance v0, Lde/telekom/epub/ui/activities/BasicContentActivity$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/BasicContentActivity$3;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V

    invoke-static {p1, p2, v0}, Lde/telekom/epub/business/DataFacade;->deleteDeliverable(Ljava/util/List;ZLde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    return-void
.end method

.method private deleteDeliverableData()V
    .locals 3

    .line 1388
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 1389
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1390
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->deleteContent(Ljava/util/List;Z)V

    return-void
.end method

.method private getDownloadResultMessage(Z)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    .line 1615
    iget p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->numberOfActionItems:I

    if-le p1, v1, :cond_0

    const p1, 0x7f0e046f

    .line 1617
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/Object;

    iget v2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->numberOfActionItems:I

    .line 1618
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v0

    .line 1617
    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const p1, 0x7f0e0470

    .line 1620
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1623
    :cond_1
    iget p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->numberOfCompletedActionItems:I

    if-nez p1, :cond_2

    const p1, 0x7f0e046c

    .line 1624
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1626
    :cond_2
    iget v2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->numberOfActionItems:I

    sub-int/2addr v2, p1

    if-ne v2, v1, :cond_3

    const p1, 0x7f0e046e

    .line 1628
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_3
    const p1, 0x7f0e046d

    .line 1631
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/Object;

    .line 1632
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v0

    .line 1631
    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private getUploadResultMessage(Z)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    .line 1643
    iget p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->numberOfActionItems:I

    if-le p1, v1, :cond_0

    const p1, 0x7f0e0477

    .line 1645
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/Object;

    iget v2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->numberOfActionItems:I

    .line 1646
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v0

    .line 1645
    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const p1, 0x7f0e0478

    .line 1648
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1651
    :cond_1
    iget p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->numberOfCompletedActionItems:I

    if-nez p1, :cond_2

    const p1, 0x7f0e0474

    .line 1652
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1654
    :cond_2
    iget v2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->numberOfActionItems:I

    sub-int/2addr v2, p1

    if-ne v2, v1, :cond_3

    const p1, 0x7f0e0476

    .line 1656
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_3
    const p1, 0x7f0e0475

    .line 1659
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/Object;

    .line 1660
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v0

    .line 1659
    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private initEmptyLibraryButton(Landroid/view/View;)V
    .locals 1

    const v0, 0x7f0803af

    .line 1740
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/views/TelekomButton;

    const/4 v0, 0x0

    .line 1741
    invoke-static {v0}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    .line 1742
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    goto :goto_1

    .line 1745
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isConfigLoaded:Z

    if-eqz v0, :cond_1

    const v0, 0x7f0e00bd

    .line 1746
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const v0, 0x7f0e02d2

    .line 1748
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 1750
    :goto_0
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomButton;->setText(Ljava/lang/CharSequence;)V

    .line 1751
    new-instance v0, Lde/telekom/epub/ui/activities/BasicContentActivity$18;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/BasicContentActivity$18;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_1
    return-void
.end method

.method private initEmptyLibraryTextViews(Landroid/view/View;)V
    .locals 8

    .line 1685
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1691
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->hasFinishedReadingItems()Z

    move-result v1

    const v2, 0x7f0e013e

    const-string v3, "<img/>"

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    if-eqz v1, :cond_1

    const v1, 0x7f0e0137

    .line 1693
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v1, 0x7f0e013a

    new-array v7, v4, [Ljava/lang/Object;

    aput-object v3, v7, v5

    .line 1694
    invoke-virtual {p0, v1, v7}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1696
    invoke-static {v5}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1697
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 1698
    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isConfigLoaded:Z

    if-nez v1, :cond_0

    .line 1699
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v2, 0x7f0e0135

    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :cond_0
    const/4 v1, 0x1

    :goto_0
    const/4 v2, 0x0

    goto :goto_2

    .line 1703
    :cond_1
    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isConfigLoaded:Z

    if-eqz v1, :cond_3

    .line 1704
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result v1

    if-eqz v1, :cond_2

    const v1, 0x7f0e013b

    new-array v6, v4, [Ljava/lang/Object;

    aput-object v3, v6, v5

    .line 1705
    invoke-virtual {p0, v1, v6}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1707
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v1, 0x0

    const/4 v2, 0x1

    goto :goto_2

    :cond_2
    const v1, 0x7f0e013c

    .line 1709
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_3
    const v1, 0x7f0e013f

    .line 1712
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    const/4 v1, 0x0

    goto :goto_0

    :goto_2
    const v7, 0x7f0803ae

    .line 1715
    invoke-virtual {p1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lde/telekom/epub/ui/views/TelekomTextView;

    if-nez v1, :cond_5

    if-eqz v2, :cond_4

    goto :goto_3

    .line 1726
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_5

    :cond_5
    :goto_3
    if-eqz v1, :cond_6

    const v1, 0x7f0e030a

    goto :goto_4

    :cond_6
    const v1, 0x7f0e033b

    .line 1723
    :goto_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1, v3}, Lde/telekom/epub/ui/utils/IconFontUtils;->createIconFontSpannableString(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;)Landroid/text/SpannableString;

    move-result-object v0

    .line 1724
    invoke-virtual {v7, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    :goto_5
    if-eqz v6, :cond_7

    goto :goto_6

    :cond_7
    const/4 v4, 0x0

    :goto_6
    if-eqz v4, :cond_8

    const v0, 0x7f0803ad

    .line 1732
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 1733
    invoke-virtual {v0, v6}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    :cond_8
    const v0, 0x7f0803ac

    .line 1735
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz v4, :cond_9

    goto :goto_7

    :cond_9
    const/16 v5, 0x8

    .line 1736
    :goto_7
    invoke-virtual {p1, v5}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method static synthetic lambda$onResume$0(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 949
    instance-of p0, p0, Lde/telekom/epub/utils/RxBus$LibraryChanged;

    return p0
.end method

.method static synthetic lambda$startBulkAction$10(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x1

    .line 1474
    invoke-static {p0, p0}, Lde/telekom/epub/business/rxnet/RxManager;->invokeAuth(ZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$startCloudSync$13(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x1

    .line 1516
    invoke-static {p0, p0}, Lde/telekom/epub/business/rxnet/RxManager;->invokeAuth(ZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$startDownload$2(Lde/telekom/epub/business/DeliverableTransferProgress;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    return-void
.end method

.method static synthetic lambda$startUpload$5(Lde/telekom/epub/business/DeliverableTransferProgress;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    return-void
.end method

.method private showSecondDeletionConfirmationDialog(Ljava/util/List;I)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;I)V"
        }
    .end annotation

    move-object v13, p0

    move/from16 v0, p2

    const v1, 0x7f0e0087

    .line 339
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    const v1, 0x7f0e0167

    .line 340
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xb

    if-ne v0, v2, :cond_0

    .line 342
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v1, 0x7f0e0168

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_0
    move-object v2, v1

    .line 345
    new-instance v7, Lde/telekom/epub/ui/activities/BasicContentActivity$4;

    move-object v1, p1

    invoke-direct {v7, p0, p1, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity$4;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Ljava/util/List;I)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v0, p0

    move-object v1, v5

    .line 354
    invoke-static/range {v0 .. v12}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 357
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private showTabbar()V
    .locals 2

    .line 988
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->hasTabbar:Z

    if-eqz v0, :cond_1

    .line 989
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->tabbar:Landroid/view/View;

    if-nez v0, :cond_0

    const v0, 0x7f0801cc

    .line 990
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->tabbar:Landroid/view/View;

    .line 992
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->tabbar:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method private showTooBigForUploadInformation()V
    .locals 11

    const v0, 0x7f0e01b6

    .line 1138
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f0e0472

    .line 1139
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v1, p0

    .line 1138
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 1140
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private startDownload()V
    .locals 5

    .line 1094
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    iget-object v0, v0, Lde/telekom/epub/application/EPubApplication;->deliverableTransferManager:Lde/telekom/epub/business/DeliverableTransferManager;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v2, 0x1

    .line 1095
    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/business/DeliverableTransferManager;->addDownload(Lde/telekom/epub/business/beans/BeanDeliverable;Z)Lde/telekom/epub/business/TransferHandle;

    move-result-object v0

    .line 1096
    invoke-static {p0, v0}, Lde/telekom/epub/ui/utils/TransferUI;->showDialog(Landroid/content/Context;Lde/telekom/epub/business/TransferHandle;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v1

    .line 1097
    invoke-virtual {v0}, Lde/telekom/epub/business/TransferHandle;->getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v2

    .line 1098
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v3

    invoke-virtual {v2, v3}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v2

    sget-object v3, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$XzA2jBJukhagJ9gY0l8BR96hjiU;->INSTANCE:Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$XzA2jBJukhagJ9gY0l8BR96hjiU;

    new-instance v4, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$9sjFJcfwCCWrUCwyGcBks7P1JBI;

    invoke-direct {v4, p0, v1, v0}, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$9sjFJcfwCCWrUCwyGcBks7P1JBI;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lio/reactivex/rxjava3/disposables/Disposable;Lde/telekom/epub/business/TransferHandle;)V

    new-instance v0, Lde/telekom/epub/ui/activities/-$$Lambda$Ikh5h9dKClXegd5GlDSUHUt5ebQ;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$Ikh5h9dKClXegd5GlDSUHUt5ebQ;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V

    .line 1099
    invoke-virtual {v2, v3, v4, v0}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    .line 1097
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    .line 1109
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method private startSearch()V
    .locals 2

    .line 1199
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1200
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private startUpload()V
    .locals 5

    .line 1114
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1115
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x1f400000

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    .line 1117
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->showTooBigForUploadInformation()V

    return-void

    .line 1121
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    iget-object v0, v0, Lde/telekom/epub/application/EPubApplication;->deliverableTransferManager:Lde/telekom/epub/business/DeliverableTransferManager;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/business/DeliverableTransferManager;->addUpload(Lde/telekom/epub/business/beans/BeanDeliverable;Z)Lde/telekom/epub/business/TransferHandle;

    move-result-object v0

    .line 1122
    invoke-static {p0, v0}, Lde/telekom/epub/ui/utils/TransferUI;->showDialog(Landroid/content/Context;Lde/telekom/epub/business/TransferHandle;)Lio/reactivex/rxjava3/disposables/Disposable;

    .line 1124
    invoke-virtual {v0}, Lde/telekom/epub/business/TransferHandle;->getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v0

    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$78eUESGTTV-Bz9aQ2YkQEe7NnHU;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$78eUESGTTV-Bz9aQ2YkQEe7NnHU;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V

    .line 1125
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 1131
    invoke-virtual {v0}, Lio/reactivex/rxjava3/core/Observable;->onErrorComplete()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/-$$Lambda$Ikh5h9dKClXegd5GlDSUHUt5ebQ;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$Ikh5h9dKClXegd5GlDSUHUt5ebQ;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V

    .line 1132
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->doOnComplete(Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$F2EJi23ps5E2dOmw2WOZvBUbbws;->INSTANCE:Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$F2EJi23ps5E2dOmw2WOZvBUbbws;

    sget-object v2, Lde/telekom/epub/ui/activities/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;->INSTANCE:Lde/telekom/epub/ui/activities/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;

    .line 1133
    invoke-virtual {v0, v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    return-void
.end method


# virtual methods
.method addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 1789
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1790
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 1792
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method protected checkForClearedStackState(Landroid/content/Intent;)V
    .locals 2

    const-string v0, "de.telekom.epub.intent.EXTRA_IS_ACTIVITY_STACK_EMPTY"

    .line 586
    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    .line 587
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isActivityStackEmpty:Z

    :cond_0
    return-void
.end method

.method public checkSelectAllCheckBox(Z)V
    .locals 2

    .line 593
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->selectAllCheckBox:Landroid/widget/CheckBox;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 594
    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 595
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->selectAllCheckBox:Landroid/widget/CheckBox;

    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 596
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->selectAllCheckBox:Landroid/widget/CheckBox;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->selectAllCheckedChangeListener:Lde/telekom/epub/ui/activities/BasicContentActivity$SelectboxAllCheckedChangeListener;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    :cond_0
    return-void
.end method

.method protected clearMainMenuButtons()V
    .locals 2

    .line 605
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonFamily:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 606
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonSearch:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 607
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonSync:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 608
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonBack:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    .line 609
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonViewModeWithSortMode:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setSelected(Z)V

    return-void
.end method

.method protected abstract deselectAllItems(Z)V
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 1209
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_1

    .line 1210
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->overflowMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;->isContextMenuShownAndNotHit(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1211
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->overflowMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    invoke-interface {p1}, Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;->hideMenu()Z

    return v1

    .line 1214
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;->isContextMenuShownAndNotHit(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1215
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    invoke-interface {p1}, Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;->hideMenu()Z

    return v1

    .line 1219
    :cond_1
    invoke-super {p0, p1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public disposeAll()V
    .locals 1

    .line 1796
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1797
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    :cond_0
    return-void
.end method

.method protected enabledButtons(Z)V
    .locals 1

    .line 614
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isSelectionMode:Z

    if-nez v0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 616
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonViewModeWithSortMode:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 617
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonOverflow:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method protected findMainMenuViews()V
    .locals 2

    const v0, 0x7f0800b2

    .line 623
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonFamily:Landroid/view/View;

    .line 624
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->isActive()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 625
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonFamily:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    const v0, 0x7f0800b5

    .line 627
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonSearch:Landroid/view/View;

    const v0, 0x7f0800b6

    .line 628
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonSync:Landroid/view/View;

    .line 629
    invoke-static {v1}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 630
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonSync:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    const v0, 0x7f0800ab

    .line 632
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonBack:Landroid/view/View;

    const v0, 0x7f0800b7

    .line 633
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonViewModeWithSortMode:Landroid/view/View;

    const v0, 0x7f0800b3

    .line 634
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonOverflow:Landroid/view/View;

    const v0, 0x7f0800ac

    .line 636
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->title:Landroid/widget/TextView;

    const v0, 0x7f0800ef

    .line 637
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->selectAllCheckBox:Landroid/widget/CheckBox;

    const v0, 0x7f0800f0

    .line 638
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->selectAllCheckBoxText:Landroid/widget/TextView;

    const v0, 0x7f0800b4

    .line 639
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->readyButton:Landroid/widget/Button;

    return-void
.end method

.method protected getContentHandlingResultDialog(I)Landroid/app/Dialog;
    .locals 11

    .line 1567
    new-instance v9, Lde/telekom/epub/ui/activities/BasicContentActivity$16;

    invoke-direct {v9, p0}, Lde/telekom/epub/ui/activities/BasicContentActivity$16;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V

    .line 1574
    new-instance v10, Lde/telekom/epub/ui/activities/BasicContentActivity$17;

    invoke-direct {v10, p0}, Lde/telekom/epub/ui/activities/BasicContentActivity$17;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V

    .line 1584
    iget v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->numberOfActionItems:I

    iget v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->numberOfCompletedActionItems:I

    const/4 v8, 0x1

    if-eq v0, v1, :cond_1

    const/4 v0, -0x1

    if-ne v1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    const-string v1, ""

    if-ne p1, v8, :cond_2

    const p1, 0x7f0e0471

    .line 1586
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 1587
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getDownloadResultMessage(Z)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_2
    const/4 v2, 0x2

    if-ne p1, v2, :cond_3

    const p1, 0x7f0e0479

    .line 1589
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 1590
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getUploadResultMessage(Z)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_3
    move-object p1, v1

    :goto_2
    const v2, 0x7f0e009e

    .line 1595
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "${CLOUD_NAME}"

    .line 1596
    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    if-eqz v0, :cond_4

    const/4 v2, 0x0

    const/4 v4, 0x0

    const-wide/16 v5, 0xbb8

    move-object v0, p0

    move-object v1, p1

    move-object v7, v10

    .line 1599
    invoke-static/range {v0 .. v7}, Lde/telekom/epub/ui/dialog/DialogFactory;->createAutoCloseDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/content/DialogInterface$OnCancelListener;)Landroid/app/Dialog;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const v0, 0x7f0e02f8

    .line 1601
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setDialogImage(I)V

    .line 1602
    invoke-virtual {p1, v8}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setSubmessageGravity(I)V

    goto :goto_3

    :cond_4
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v9

    .line 1604
    invoke-static/range {v0 .. v9}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    .line 1606
    invoke-virtual {p1, v10}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    :goto_3
    return-object p1
.end method

.method public getCurrentOrderBy()Lde/telekom/epub/utils/OrderBy;
    .locals 1

    .line 649
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    return-object v0
.end method

.method protected abstract getSelectedItems()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation
.end method

.method public hideContextMenu()Z
    .locals 1

    .line 1669
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;->hideMenu()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->overflowMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    if-eqz v0, :cond_2

    .line 1670
    invoke-interface {v0}, Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;->hideMenu()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    return v0

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method protected hideTabbar()V
    .locals 2

    .line 979
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->hasTabbar:Z

    if-eqz v0, :cond_1

    .line 980
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->tabbar:Landroid/view/View;

    if-nez v0, :cond_0

    const v0, 0x7f0801cc

    .line 981
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->tabbar:Landroid/view/View;

    .line 983
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->tabbar:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method protected initEmptyLibraryView(Lde/telekom/epub/ui/views/PagingView;)V
    .locals 3

    .line 1678
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b00cb

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 1679
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->initEmptyLibraryTextViews(Landroid/view/View;)V

    .line 1680
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->initEmptyLibraryButton(Landroid/view/View;)V

    .line 1681
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/PagingView;->setEmptyView(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method protected initMainMenuViews(ZLde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;)V
    .locals 2

    .line 659
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->hasTabbar:Z

    .line 660
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->findMainMenuViews()V

    .line 662
    new-instance p1, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;

    invoke-direct {p1, p0, p2}, Lde/telekom/epub/ui/activities/BasicContentActivity$MainMenuButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;)V

    .line 663
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonFamily:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 664
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonSearch:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 665
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonSync:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 666
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonBack:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 667
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonBack:Landroid/view/View;

    const v1, 0x7f060108

    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 668
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonViewModeWithSortMode:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 669
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->readyButton:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 670
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->selectAllCheckBox:Landroid/widget/CheckBox;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->selectAllCheckedChangeListener:Lde/telekom/epub/ui/activities/BasicContentActivity$SelectboxAllCheckedChangeListener;

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 671
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->selectAllCheckBoxText:Landroid/widget/TextView;

    new-instance v1, Lde/telekom/epub/ui/activities/BasicContentActivity$5;

    invoke-direct {v1, p0, p2}, Lde/telekom/epub/ui/activities/BasicContentActivity$5;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 678
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->selectAllCheckBox:Landroid/widget/CheckBox;

    new-instance v1, Lde/telekom/epub/ui/activities/BasicContentActivity$6;

    invoke-direct {v1, p0, p2}, Lde/telekom/epub/ui/activities/BasicContentActivity$6;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 684
    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonOverflow:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public isSelectionMode()Z
    .locals 1

    .line 689
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isSelectionMode:Z

    return v0
.end method

.method public synthetic lambda$null$11$BasicContentActivity(Lde/telekom/epub/business/MultiTransferHandle;)V
    .locals 0

    .line 1486
    invoke-static {p0, p1}, Lde/telekom/epub/ui/utils/TransferUI;->showMultiDialog(Landroid/content/Context;Lde/telekom/epub/business/MultiTransferHandle;)V

    return-void
.end method

.method public synthetic lambda$onResume$1$BasicContentActivity(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 953
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 954
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$startBulkAction$12$BasicContentActivity(ILjava/util/List;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;Ljava/lang/Boolean;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1476
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object p6

    iget-object p6, p6, Lde/telekom/epub/application/EPubApplication;->deliverableTransferManager:Lde/telekom/epub/business/DeliverableTransferManager;

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 1479
    invoke-virtual {p6, p2, v0}, Lde/telekom/epub/business/DeliverableTransferManager;->addDownloads(Ljava/util/List;Z)Lde/telekom/epub/business/MultiTransferHandle;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-ne p1, v1, :cond_1

    .line 1481
    invoke-virtual {p6, p2, v0}, Lde/telekom/epub/business/DeliverableTransferManager;->addUploads(Ljava/util/List;Z)Lde/telekom/epub/business/MultiTransferHandle;

    move-result-object p1

    .line 1486
    :goto_0
    new-instance p2, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$1TLLx9CJYv3kdYMLjrCYgzvzW8c;

    invoke-direct {p2, p0, p1}, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$1TLLx9CJYv3kdYMLjrCYgzvzW8c;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/business/MultiTransferHandle;)V

    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1489
    invoke-virtual {p1}, Lde/telekom/epub/business/MultiTransferHandle;->getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object p1

    .line 1490
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 1491
    invoke-virtual {p1, p3, p4, p5}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;

    return-void

    .line 1483
    :cond_1
    new-instance p2, Ljava/lang/RuntimeException;

    new-array p3, v0, [Ljava/lang/Object;

    const/4 p4, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p3, p4

    const-string p1, "Invalid action type %s"

    invoke-static {p1, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public synthetic lambda$startBulkAction$6$BasicContentActivity()V
    .locals 1

    const/4 v0, 0x0

    .line 1448
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->leaveSelectionMode(Z)V

    .line 1449
    iput v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentActionType:I

    .line 1450
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->selectedDeliverables:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 1451
    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 1452
    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->selectedDeliverables:Ljava/util/List;

    .line 1454
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->refreshContentList()V

    return-void
.end method

.method public synthetic lambda$startBulkAction$7$BasicContentActivity(Ljava/lang/Runnable;Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1458
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1459
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void
.end method

.method public synthetic lambda$startBulkAction$8$BasicContentActivity(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1463
    instance-of p1, p1, Lde/telekom/epub/business/TransferProgressDeliverableFinished;

    if-eqz p1, :cond_0

    .line 1464
    iget p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->numberOfCompletedActionItems:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->numberOfCompletedActionItems:I

    :cond_0
    return-void
.end method

.method public synthetic lambda$startBulkAction$9$BasicContentActivity(Ljava/lang/Runnable;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1469
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1470
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getContentHandlingResultDialog(I)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public synthetic lambda$startCloudSync$14$BasicContentActivity(Ljava/lang/Boolean;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1520
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isSyncCanceled:Z

    if-nez p1, :cond_0

    const p1, 0x7f0e0141

    .line 1521
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->updateProgressDialogMessage(Ljava/lang/String;)V

    .line 1522
    new-instance p1, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;

    const/4 v0, 0x1

    invoke-direct {p1, p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Z)V

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/business/DataFacade;->synchronizeAllMetaData(Lde/telekom/epub/business/listener/BusinessServiceListener;Z)Lde/telekom/epub/business/BusinessCall;

    :cond_0
    return-void
.end method

.method public synthetic lambda$startCloudSync$15$BasicContentActivity(Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x1

    .line 1525
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isSyncInterrupted:Z

    .line 1526
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->hideProgressDialog()V

    .line 1527
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void
.end method

.method public synthetic lambda$startDownload$3$BasicContentActivity(Lio/reactivex/rxjava3/disposables/Disposable;Lde/telekom/epub/business/TransferHandle;Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1100
    invoke-static {p3}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    .line 1101
    instance-of v0, p3, Lde/telekom/epub/business/TransferAborted;

    if-nez v0, :cond_2

    .line 1102
    invoke-interface {p1}, Lio/reactivex/rxjava3/disposables/Disposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p1}, Lio/reactivex/rxjava3/disposables/Disposable;->dispose()V

    .line 1103
    :cond_0
    invoke-virtual {p2}, Lde/telekom/epub/business/TransferHandle;->isAborted()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p2}, Lde/telekom/epub/business/TransferHandle;->abort()V

    .line 1105
    :cond_1
    invoke-virtual {p0, p3}, Lde/telekom/epub/ui/activities/BasicContentActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    .line 1107
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->refreshContentList()V

    return-void
.end method

.method public synthetic lambda$startUpload$4$BasicContentActivity(Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1126
    instance-of v0, p1, Lde/telekom/epub/business/TransferAborted;

    if-nez v0, :cond_0

    .line 1128
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method protected leaveSelectionMode(Z)V
    .locals 3

    const/4 v0, 0x0

    .line 889
    iput v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentActionType:I

    .line 890
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isSelectionMode:Z

    .line 891
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonSearch:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 892
    invoke-static {v0}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v1

    if-nez v1, :cond_0

    .line 893
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonSync:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 895
    :cond_0
    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonViewModeWithSortModeVisible:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonViewModeWithSortMode:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 896
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonOverflow:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 897
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->title:Landroid/widget/TextView;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->previousTextInTitleBar:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 898
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->selectAllCheckBox:Landroid/widget/CheckBox;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 899
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->selectAllCheckBoxText:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 900
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->selectAllCheckBox:Landroid/widget/CheckBox;

    invoke-virtual {v1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 901
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->readyButton:Landroid/widget/Button;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 902
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->isActive()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 903
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonFamily:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 905
    :cond_2
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->showTabbar()V

    const v1, 0x7f0800ee

    .line 907
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    if-eqz v1, :cond_3

    .line 909
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_3
    const v1, 0x7f0800ad

    .line 911
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz v1, :cond_4

    .line 913
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_4
    const/4 v0, 0x1

    .line 915
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->deselectAllItems(Z)V

    if-eqz p1, :cond_5

    .line 920
    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->fullRefresh(Z)V

    :cond_5
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 8

    .line 694
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 695
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onActivityResult("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 697
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x162e

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne p2, v1, :cond_15

    const/16 p2, 0x4d2

    if-ne p1, p2, :cond_5

    const-string p2, "de.telekom.epub.intent.EXTRA_ARCHIV_CONTENT_LIST"

    .line 701
    invoke-virtual {p3, p2}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    check-cast p2, [Ljava/lang/String;

    .line 702
    array-length v3, p2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, p2, v4

    .line 703
    invoke-static {v5}, Lde/telekom/epub/business/DataFacade;->getDeliverable(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v5

    .line 704
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getSelectedItems()Ljava/util/List;

    move-result-object v6

    .line 705
    invoke-interface {v6, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 706
    invoke-interface {v6, v5}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    const-string p2, "de.telekom.epub.intent.EXTRA_READY_TO_DELETE_LIST"

    .line 709
    invoke-virtual {p3, p2}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    check-cast p2, [Ljava/lang/String;

    .line 710
    array-length v3, p2

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_4

    aget-object v5, p2, v4

    .line 711
    invoke-static {v5}, Lde/telekom/epub/business/DataFacade;->getDeliverable(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v5

    .line 712
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getSelectedItems()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    .line 713
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getSelectedItems()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 716
    :cond_4
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->setReadyButtonEnableState()V

    goto :goto_2

    :cond_5
    const/16 p2, 0xb

    if-ne p1, p2, :cond_6

    .line 718
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->startDownload()V

    goto :goto_2

    :cond_6
    const/16 p2, 0xe

    if-ne p1, p2, :cond_7

    .line 720
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->startReturn()V

    :cond_7
    :goto_2
    if-ne p1, v0, :cond_10

    const-string p1, "de.telekom.epub.intent.EXTRA_COLLECTION"

    .line 722
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanCollections;

    .line 723
    sget-boolean p2, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p2, :cond_8

    .line 724
    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "collection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 727
    :cond_8
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    const-string v0, "de.telekom.epub.intent.EXTRA_COLLECTION_ADD_DELIVERABLES_MULTIPLE"

    .line 728
    invoke-virtual {p3, v0, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p3

    if-eqz p3, :cond_b

    .line 730
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v0

    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getPkDeliverablesByCollection(J)Ljava/util/List;

    move-result-object p3

    .line 731
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getSelectedItems()Ljava/util/List;

    move-result-object v0

    .line 732
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_9
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 733
    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {p3, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9

    .line 734
    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 737
    :cond_a
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p3

    goto :goto_4

    .line 739
    :cond_b
    iget-object p3, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p3, 0x1

    .line 742
    :goto_4
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    .line 743
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionOfFinishedReadings()Z

    move-result v1

    if-eqz v1, :cond_c

    .line 744
    invoke-static {p1, p2}, Lde/telekom/epub/business/DataFacade;->addDeliverablesToCollectionFinishedReadings(Lde/telekom/epub/business/beans/BeanCollections;Ljava/util/List;)V

    goto :goto_5

    .line 746
    :cond_c
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->getPrimaryKey()J

    move-result-wide v3

    invoke-static {v3, v4, p2, v2}, Lde/telekom/epub/business/DataFacade;->addDeliverablesToCollection(JLjava/util/List;Z)V

    .line 748
    :goto_5
    iget-boolean p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isSelectionMode:Z

    if-eqz p2, :cond_d

    .line 749
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->leaveSelectionMode(Z)V

    .line 751
    :cond_d
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->refreshContentList()V

    .line 753
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionOfFinishedReadings()Z

    move-result p2

    if-eqz p2, :cond_e

    .line 754
    invoke-static {p0}, Lde/telekom/epub/business/beans/BeanCollections;->getCollectionNameOfFinishedReadings(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    goto :goto_6

    .line 755
    :cond_e
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->isFamilyCollection()Z

    move-result p2

    if-eqz p2, :cond_f

    .line 756
    invoke-static {p0}, Lde/telekom/epub/business/beans/BeanCollections;->getCollectionNameOfFamily(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    goto :goto_6

    .line 758
    :cond_f
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object p1

    .line 760
    :goto_6
    invoke-virtual {p0, p1, p3, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->showDialogAddToCollectionSuccess(Ljava/lang/String;II)V

    goto :goto_8

    :cond_10
    const/16 p2, 0xc

    if-ne p1, p2, :cond_16

    const-string p1, "de.telekom.epub.intent.EXTRA_COLLECTION_ADD_REMOVE_COUNT"

    .line 762
    invoke-virtual {p3, p1, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 763
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->refreshContentList()V

    const/4 p2, 0x0

    const-string v0, "com.telekom.epub.application.EXTRA_PK_COLLECTION"

    const-wide/16 v1, -0x1

    .line 765
    invoke-virtual {p3, v0, v1, v2}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v3

    cmp-long p3, v3, v1

    if-eqz p3, :cond_13

    .line 767
    invoke-static {v3, v4}, Lde/telekom/epub/business/DataFacade;->getCollection(J)Lde/telekom/epub/business/beans/BeanCollections;

    move-result-object p3

    if-eqz p3, :cond_13

    .line 769
    invoke-virtual {p3}, Lde/telekom/epub/business/beans/BeanCollections;->isCollectionOfFinishedReadings()Z

    move-result p2

    if-eqz p2, :cond_11

    .line 770
    invoke-static {p0}, Lde/telekom/epub/business/beans/BeanCollections;->getCollectionNameOfFinishedReadings(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    goto :goto_7

    .line 771
    :cond_11
    invoke-virtual {p3}, Lde/telekom/epub/business/beans/BeanCollections;->isFamilyCollection()Z

    move-result p2

    if-eqz p2, :cond_12

    .line 772
    invoke-static {p0}, Lde/telekom/epub/business/beans/BeanCollections;->getCollectionNameOfFamily(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    goto :goto_7

    .line 774
    :cond_12
    invoke-virtual {p3}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object p2

    :cond_13
    :goto_7
    if-nez p2, :cond_14

    const-string p2, ""

    .line 781
    :cond_14
    invoke-virtual {p0, p2, p1, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->showDialogAddToCollectionSuccess(Ljava/lang/String;II)V

    goto :goto_8

    .line 784
    :cond_15
    iget-boolean p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isSelectionMode:Z

    if-eqz p2, :cond_16

    if-ne p1, v0, :cond_16

    .line 785
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->leaveSelectionMode(Z)V

    :cond_16
    :goto_8
    return-void
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 0

    .line 192
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onProgressDialogCancel()V

    .line 193
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->hideProgressDialog()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 930
    invoke-super {p0, p1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 931
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->setRequestedOrientation(I)V

    .line 932
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    .line 933
    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLibraryShowFinishedReadings()Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentShowFinishedReadings:Z

    const/4 p1, 0x0

    .line 934
    iput p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentActionType:I

    return-void
.end method

.method protected onCreateDialog(ILandroid/os/Bundle;)Landroid/app/Dialog;
    .locals 8

    const/high16 v0, 0x7000000

    if-ne p1, v0, :cond_0

    const p1, 0x7f0e0143

    .line 1544
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const p1, 0x7f0e0142

    .line 1545
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v2, 0x0

    const/4 v4, 0x0

    const-wide/16 v5, 0xbb8

    .line 1546
    new-instance v7, Lde/telekom/epub/ui/activities/BasicContentActivity$15;

    invoke-direct {v7, p0}, Lde/telekom/epub/ui/activities/BasicContentActivity$15;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V

    move-object v0, p0

    invoke-static/range {v0 .. v7}, Lde/telekom/epub/ui/dialog/DialogFactory;->createAutoCloseDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/content/DialogInterface$OnCancelListener;)Landroid/app/Dialog;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const p2, 0x7f0e02f8

    .line 1554
    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setDialogImage(I)V

    const/4 p2, 0x1

    .line 1555
    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setSubmessageGravity(I)V

    return-object p1

    .line 1558
    :cond_0
    invoke-super {p0, p1, p2}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onCreateDialog(ILandroid/os/Bundle;)Landroid/app/Dialog;

    move-result-object p1

    return-object p1
.end method

.method protected onDestroy()V
    .locals 0

    .line 961
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->disposeAll()V

    .line 962
    invoke-super {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 1224
    invoke-super {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onPause()V

    .line 1225
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->hideContextMenu()Z

    .line 1227
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1228
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->libUpdateDisposable:Lio/reactivex/rxjava3/disposables/Disposable;

    invoke-interface {v0}, Lio/reactivex/rxjava3/disposables/Disposable;->dispose()V

    const/4 v0, 0x0

    .line 1229
    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->libUpdateDisposable:Lio/reactivex/rxjava3/disposables/Disposable;

    :cond_0
    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 1

    const/4 v0, 0x1

    .line 572
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isSyncCanceled:Z

    .line 573
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->activeCall:Lde/telekom/epub/business/CommandCallBean;

    if-eqz v0, :cond_0

    .line 574
    invoke-static {v0}, Lde/telekom/epub/business/ContentFacade;->killCall(Lde/telekom/epub/business/CommandCallBean;)V

    const/4 v0, 0x0

    .line 575
    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->activeCall:Lde/telekom/epub/business/CommandCallBean;

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 940
    invoke-super {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onResume()V

    .line 941
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isConfigLoaded:Z

    .line 943
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isSelectionMode:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getSelectedItems()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getSelectedItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->updateSelectedItemsOnReload:Z

    .line 946
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 947
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->bus()Lde/telekom/epub/utils/RxBus;

    move-result-object v0

    .line 948
    invoke-virtual {v0}, Lde/telekom/epub/utils/RxBus;->toObservable()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$oWOtiaXbXYCtLA5l-LquG_0Pfyw;->INSTANCE:Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$oWOtiaXbXYCtLA5l-LquG_0Pfyw;

    .line 949
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->filter(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 950
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$XrXlHXyPZ-QpxxVpU1esu-9U0R4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$XrXlHXyPZ-QpxxVpU1esu-9U0R4;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V

    sget-object v2, Lde/telekom/epub/ui/activities/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;->INSTANCE:Lde/telekom/epub/ui/activities/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;

    .line 951
    invoke-virtual {v0, v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->libUpdateDisposable:Lio/reactivex/rxjava3/disposables/Disposable;

    :cond_1
    return-void
.end method

.method protected abstract onShowFinishedReadingsChanged(Z)V
.end method

.method public abstract onSortationChanged(Lde/telekom/epub/utils/OrderBy;)V
.end method

.method protected abstract onViewModeChanged(I)V
.end method

.method protected onWifiRequestCanceled()V
    .locals 1

    .line 1086
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->controllerAppSetupBasicContent:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    if-eqz v0, :cond_0

    .line 1087
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->resetWifiProcessStateForAppSetup()V

    const/4 v0, 0x0

    .line 1088
    iput-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->controllerAppSetupBasicContent:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    :cond_0
    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 7

    .line 1149
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isSyncInterrupted:Z

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const v0, 0x7f0e0141

    .line 1151
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    move-object v1, p0

    .line 1150
    invoke-virtual/range {v1 .. v6}, Lde/telekom/epub/ui/activities/BasicContentActivity;->showProgressDialog(ZZLde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1152
    new-instance v0, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity$SynchronizeServiceListener;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Z)V

    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->synchronizeAllMetaData(Lde/telekom/epub/business/listener/BusinessServiceListener;Z)Lde/telekom/epub/business/BusinessCall;

    .line 1153
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isSyncInterrupted:Z

    .line 1155
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentActionType:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    goto :goto_0

    :cond_1
    const/16 v1, 0xa

    if-ne v0, v1, :cond_5

    .line 1166
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->startReturn()V

    goto :goto_1

    .line 1156
    :cond_2
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->selectedDeliverables:Ljava/util/List;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 1157
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->selectedDeliverables:Ljava/util/List;

    iget v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentActionType:I

    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isStartedFromSelectionMode:Z

    invoke-virtual {p0, v0, v1, v2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->startBulkAction(Ljava/util/List;IZ)V

    goto :goto_1

    .line 1159
    :cond_3
    iget v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentActionType:I

    if-ne v0, v1, :cond_4

    .line 1160
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->startDownload()V

    goto :goto_1

    .line 1162
    :cond_4
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->startUpload()V

    .line 1168
    :cond_5
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->controllerAppSetupBasicContent:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->isWifiStartedForAppSetup()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1169
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->controllerAppSetupBasicContent:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->startAppSetupWithEstablishedConnection()V

    .line 1170
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->controllerAppSetupBasicContent:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->resetWifiProcessStateForAppSetup()V

    :cond_6
    return-void
.end method

.method protected abstract refreshContentList()V
.end method

.method public resetCurrentActionType()V
    .locals 1

    const/4 v0, 0x0

    .line 1533
    iput v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentActionType:I

    return-void
.end method

.method protected abstract selectAllItems()V
.end method

.method public setDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    .line 560
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-void
.end method

.method public setReadyButtonEnableState()V
    .locals 7

    .line 1175
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getSelectedItems()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1181
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Object;

    aput-object v3, v5, v1

    const-string v6, "setReadyButtonEnableState(): element=%s"

    .line 1182
    invoke-static {v6, v5}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1183
    instance-of v5, v3, Lde/telekom/epub/business/beans/BeanAuthor;

    if-eqz v5, :cond_3

    .line 1184
    iget v5, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentActionType:I

    if-ne v5, v4, :cond_2

    .line 1185
    check-cast v3, Lde/telekom/epub/business/beans/BeanAuthor;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanAuthor;->countDownloadableDeliverables()I

    move-result v3

    :goto_1
    add-int/2addr v2, v3

    goto :goto_0

    :cond_2
    const/4 v4, 0x2

    if-ne v5, v4, :cond_1

    .line 1187
    check-cast v3, Lde/telekom/epub/business/beans/BeanAuthor;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanAuthor;->countUploadableDeliverables()I

    move-result v3

    goto :goto_1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1194
    :cond_4
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->updateReadyButton(I)V

    return-void
.end method

.method protected showDialogAddToCollectionSuccess(Ljava/lang/String;II)V
    .locals 12

    const v0, 0x7f0e0112

    .line 798
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f0e0111

    const-wide v3, 0x3ff3333333333333L    # 1.2

    const/4 v1, 0x0

    const/4 v9, 0x1

    const/16 v5, 0xbb8

    if-ne p3, v9, :cond_0

    if-ne p2, v9, :cond_0

    int-to-double p2, v5

    .line 802
    invoke-static {p2, p3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double p2, p2, v3

    double-to-int p2, p2

    new-array p3, v9, [Ljava/lang/Object;

    aput-object p1, p3, v1

    .line 803
    invoke-virtual {p0, v0, p3}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 v6, 0x2

    const v7, 0x7f0e010f

    if-ne p3, p2, :cond_1

    int-to-double v10, v5

    .line 805
    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v10, v10, v3

    double-to-int p2, v10

    new-array v0, v6, [Ljava/lang/Object;

    .line 806
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, v0, v1

    aput-object p1, v0, v9

    invoke-virtual {p0, v7, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    move-object v4, p1

    goto/16 :goto_4

    :cond_1
    if-lez p3, :cond_4

    const/16 v3, 0x1770

    sub-int/2addr p2, p3

    if-ne p3, v9, :cond_2

    new-array p3, v9, [Ljava/lang/Object;

    aput-object p1, p3, v1

    .line 811
    invoke-virtual {p0, v0, p3}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_2
    new-array v0, v6, [Ljava/lang/Object;

    .line 813
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, v0, v1

    aput-object p1, v0, v9

    invoke-virtual {p0, v7, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_1
    const-string p3, " "

    if-ne p2, v9, :cond_3

    .line 816
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const p1, 0x7f0e0123

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 818
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const p1, 0x7f0e0122

    new-array p3, v9, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, p3, v1

    invoke-virtual {p0, p1, p3}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_2
    move-object v4, p1

    const/16 p2, 0x1770

    goto :goto_4

    :cond_4
    int-to-double v3, v5

    const-wide v5, 0x3ffb333333333333L    # 1.7

    .line 821
    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v5

    double-to-int p3, v3

    if-ne p2, v9, :cond_5

    const p1, 0x7f0e0124

    .line 823
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    :cond_5
    const p2, 0x7f0e0121

    new-array v0, v9, [Ljava/lang/Object;

    aput-object p1, v0, v1

    .line 825
    invoke-virtual {p0, p2, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_3
    move-object v4, p1

    move p2, p3

    :goto_4
    const/4 v3, 0x0

    const/4 v5, 0x0

    int-to-long v6, p2

    const/4 v8, 0x0

    move-object v1, p0

    .line 828
    invoke-static/range {v1 .. v8}, Lde/telekom/epub/ui/dialog/DialogFactory;->createAutoCloseDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/content/DialogInterface$OnCancelListener;)Landroid/app/Dialog;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const p2, 0x7f0e02f8

    .line 830
    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setDialogImage(I)V

    .line 831
    invoke-virtual {p1, v9}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setSubmessageGravity(I)V

    .line 832
    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->show()V

    return-void
.end method

.method public showExceptionDialog(Ljava/lang/Throwable;)V
    .locals 3

    .line 841
    instance-of v0, p1, Lde/telekom/epub/business/exceptions/BackendFailedAcsmFullfillmentException;

    if-eqz v0, :cond_3

    .line 842
    new-instance v0, Lde/telekom/epub/ui/activities/BasicContentActivity$7;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/BasicContentActivity$7;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V

    .line 850
    check-cast p1, Lde/telekom/epub/business/exceptions/BackendFailedAcsmFullfillmentException;

    invoke-virtual {p1}, Lde/telekom/epub/business/exceptions/BackendFailedAcsmFullfillmentException;->getAcsmError()Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    move-result-object p1

    .line 852
    sget-object v1, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_ACCOUT_MISSING_ACTIVATION:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    const/4 v2, 0x0

    if-ne p1, v1, :cond_0

    const-string v1, "de.telekom.epub.intent.ACTION_ADOBE_ID_ENTER"

    goto :goto_0

    .line 854
    :cond_0
    sget-object v1, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_CONTENT_ALREADY_ASSIGNED:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    if-ne p1, v1, :cond_1

    const-string v1, "de.telekom.epub.intent.ACTION_ADOBE_ID_CHANGE_ACCOUNT"

    goto :goto_0

    :cond_1
    move-object v1, v2

    :goto_0
    if-eqz v1, :cond_2

    .line 861
    new-instance v2, Lde/telekom/epub/ui/activities/BasicContentActivity$8;

    invoke-direct {v2, p0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity$8;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Ljava/lang/String;)V

    .line 878
    :cond_2
    invoke-static {p0, p1, v0, v2}, Lde/telekom/epub/ui/dialog/DialogFactory;->createAcsmErrorDialog(Landroid/content/Context;Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 879
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_4

    .line 880
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    goto :goto_1

    .line 883
    :cond_3
    invoke-super {p0, p1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    :cond_4
    :goto_1
    return-void
.end method

.method public showMarkAsFinishedHint()V
    .locals 11

    const v0, 0x7f0e01b6

    .line 260
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f0e01ad

    .line 261
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v1, p0

    .line 260
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 262
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method protected showNoResellerConfigDialog()V
    .locals 1

    .line 1774
    new-instance v0, Lde/telekom/epub/ui/activities/BasicContentActivity$19;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/BasicContentActivity$19;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V

    .line 1785
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->showNoResellerConfigurationLoadedDialog(Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method protected startBulkAction(Ljava/util/List;IZ)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;IZ)V"
        }
    .end annotation

    .line 1442
    iput-boolean p3, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isStartedFromSelectionMode:Z

    .line 1443
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    iput p3, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->numberOfActionItems:I

    const/4 p3, 0x0

    .line 1444
    iput p3, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->numberOfCompletedActionItems:I

    .line 1445
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->selectedDeliverables:Ljava/util/List;

    .line 1447
    new-instance p3, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$tphfxIGenHbGKYWmInMENwYT1AY;

    invoke-direct {p3, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$tphfxIGenHbGKYWmInMENwYT1AY;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V

    .line 1457
    new-instance v5, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$SSi6140VF8Vpx7xkLct7Lyc4PhU;

    invoke-direct {v5, p0, p3}, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$SSi6140VF8Vpx7xkLct7Lyc4PhU;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Ljava/lang/Runnable;)V

    .line 1462
    new-instance v4, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$4CF9Z4QzorpGSwnty4EYL9LnBX4;

    invoke-direct {v4, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$4CF9Z4QzorpGSwnty4EYL9LnBX4;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V

    .line 1468
    new-instance v6, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$5F5YhxNMOAJ7gP8DXDyGfW7HGJ4;

    invoke-direct {v6, p0, p3, p2}, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$5F5YhxNMOAJ7gP8DXDyGfW7HGJ4;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Ljava/lang/Runnable;I)V

    const/4 p3, 0x1

    .line 1473
    invoke-static {p0, p3, p3, p3}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnection(Landroid/app/Activity;ZZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p3

    sget-object v0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$dYrlA_vnszYTEQrxZwHEmkwhF0I;->INSTANCE:Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$dYrlA_vnszYTEQrxZwHEmkwhF0I;

    .line 1474
    invoke-virtual {p3, v0}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p3

    new-instance v7, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$GpZs7TTn52F2Hs4O15PH2o8AD6w;

    move-object v0, v7

    move-object v1, p0

    move v2, p2

    move-object v3, p1

    invoke-direct/range {v0 .. v6}, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$GpZs7TTn52F2Hs4O15PH2o8AD6w;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;ILjava/util/List;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)V

    sget-object p1, Lde/telekom/epub/ui/activities/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;->INSTANCE:Lde/telekom/epub/ui/activities/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;

    .line 1475
    invoke-virtual {p3, v7, p1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    return-void
.end method

.method protected startCloudSync()V
    .locals 8

    const/4 v0, 0x0

    .line 1509
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isSyncCanceled:Z

    const v1, 0x7f0e0140

    .line 1511
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    .line 1510
    invoke-virtual/range {v2 .. v7}, Lde/telekom/epub/ui/activities/BasicContentActivity;->showProgressDialog(ZZLde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 1515
    invoke-static {p0, v1, v0, v0}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnection(Landroid/app/Activity;ZZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$y6NbC11drgO-4UD64IcoV0eCL5k;->INSTANCE:Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$y6NbC11drgO-4UD64IcoV0eCL5k;

    .line 1516
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 1517
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 1518
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$5ndTMf99DlqnK1lyOt5qcpPtn1s;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$5ndTMf99DlqnK1lyOt5qcpPtn1s;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V

    new-instance v2, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$HyC5v7vR8fM1AUB8uGIhqOmdMT4;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$BasicContentActivity$HyC5v7vR8fM1AUB8uGIhqOmdMT4;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V

    .line 1519
    invoke-virtual {v0, v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    .line 1529
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method public startDeletionDialogs(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    .line 203
    new-instance v0, Lde/telekom/epub/ui/activities/BasicContentActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/BasicContentActivity$1;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V

    .line 210
    new-instance v1, Lde/telekom/epub/ui/activities/BasicContentActivity$2;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity$2;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Ljava/util/List;)V

    .line 232
    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/dialog/DialogFactory;->createDeletionConfirmationDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;

    .line 236
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 237
    invoke-static {v6}, Lde/telekom/epub/application/SDCardHelper;->getFileLocationIndicator(Lde/telekom/epub/business/beans/BeanDeliverable;)Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    move-result-object v6

    .line 238
    sget-object v7, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->CLOUD_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-eq v6, v7, :cond_0

    const/4 v3, 0x0

    .line 241
    :cond_0
    sget-object v7, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->INTERNAL_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-eq v6, v7, :cond_1

    sget-object v7, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->EXTERNAL_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-eq v6, v7, :cond_1

    const/4 v4, 0x0

    goto :goto_0

    :cond_1
    const/4 v5, 0x1

    goto :goto_0

    :cond_2
    if-eqz v3, :cond_3

    .line 249
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->setCloud()V

    goto :goto_1

    :cond_3
    if-eqz v4, :cond_4

    .line 251
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->setLocal()V

    goto :goto_1

    .line 253
    :cond_4
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->setLocalAndCloud()V

    .line 255
    :goto_1
    invoke-virtual {v0, v5}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->setDeliverablesAreLocalOnly(Z)V

    .line 256
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomDeletion2AlertDialog;->show()V

    return-void
.end method

.method protected startDownload(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 8

    .line 1261
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v0, 0x1

    .line 1263
    iput v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentActionType:I

    .line 1264
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    if-ne p1, v0, :cond_0

    invoke-static {}, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->isAdobeIdSet()Z

    move-result p1

    if-nez p1, :cond_0

    .line 1265
    new-instance p1, Lde/telekom/epub/business/exceptions/BackendFailedAcsmFullfillmentException;

    sget-object v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_ACCOUT_MISSING_ACTIVATION:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    invoke-direct {p1, v0}, Lde/telekom/epub/business/exceptions/BackendFailedAcsmFullfillmentException;-><init>(Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;)V

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void

    :cond_0
    const/4 v2, 0x1

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 1270
    new-instance v5, Lde/telekom/epub/ui/activities/BasicContentActivity$10;

    invoke-direct {v5, p0}, Lde/telekom/epub/ui/activities/BasicContentActivity$10;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lde/telekom/epub/ui/activities/BasicContentActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    return-void
.end method

.method protected startLCPRenew(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 3

    .line 1291
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefRenderingEngineSelection()I

    move-result v0

    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_TENG:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v1, v1, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    if-eq v0, v1, :cond_1

    .line 1292
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefRenderingEngineSelection()I

    move-result v0

    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v1, v1, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    if-eq v0, v1, :cond_1

    .line 1293
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefOpenLcpWithLites()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1310
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "ACTION_START_READER_FROM_DELIVERABLE"

    .line 1311
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1312
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    const-string p1, "com.telekom.epub.application.EXTRA_PK_DELIVERABLE"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const/4 p1, 0x1

    const-string v1, "IsRenew"

    .line 1313
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1314
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 1294
    :cond_1
    :goto_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/BasicContentActivity$11;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity$11;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-static {p0, v0, v1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->renewLicense(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;)V

    :goto_1
    return-void
.end method

.method protected startLCPReturn(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 3

    .line 1323
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefRenderingEngineSelection()I

    move-result v0

    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_TENG:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v1, v1, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    if-eq v0, v1, :cond_1

    .line 1324
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefRenderingEngineSelection()I

    move-result v0

    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v1, v1, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    if-eq v0, v1, :cond_1

    .line 1325
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefOpenLcpWithLites()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1341
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "ACTION_START_READER_FROM_DELIVERABLE"

    .line 1342
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1343
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    const-string p1, "com.telekom.epub.application.EXTRA_PK_DELIVERABLE"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const/4 p1, 0x1

    const-string v1, "IsReturn"

    .line 1344
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1345
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 1326
    :cond_1
    :goto_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/BasicContentActivity$12;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity$12;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-static {p0, v0, v1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->returnLicense(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil$OnLicenseUpdateFinished;)V

    :goto_1
    return-void
.end method

.method protected startReturn()V
    .locals 3

    .line 1398
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLoanId()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/activities/BasicContentActivity$14;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/BasicContentActivity$14;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->loanReturn(Ljava/lang/String;Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMDRMWorkflowListener;)Z

    return-void
.end method

.method protected startReturn(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 8

    .line 1355
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 1357
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLoanExpirationDate()J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1358
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "deliverable.getLoanExpirationDate():"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLoanExpirationDate()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "; System.currentTimeMillis():"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_1

    .line 1360
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->deleteDeliverableData()V

    return-void

    :cond_1
    const/16 p1, 0xa

    .line 1364
    iput p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentActionType:I

    .line 1365
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->isAdobeIdSet()Z

    move-result p1

    if-nez p1, :cond_2

    .line 1366
    new-instance p1, Lde/telekom/epub/business/exceptions/BackendFailedAcsmFullfillmentException;

    sget-object v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_ACCOUT_MISSING_ACTIVATION:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    invoke-direct {p1, v0}, Lde/telekom/epub/business/exceptions/BackendFailedAcsmFullfillmentException;-><init>(Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;)V

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void

    :cond_2
    const/4 v2, 0x1

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 1371
    new-instance v5, Lde/telekom/epub/ui/activities/BasicContentActivity$13;

    invoke-direct {v5, p0}, Lde/telekom/epub/ui/activities/BasicContentActivity$13;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lde/telekom/epub/ui/activities/BasicContentActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    return-void
.end method

.method protected startUpload(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 7

    .line 1238
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 p1, 0x2

    .line 1239
    iput p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentActionType:I

    .line 1240
    new-instance v4, Lde/telekom/epub/ui/activities/BasicContentActivity$9;

    invoke-direct {v4, p0}, Lde/telekom/epub/ui/activities/BasicContentActivity$9;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x1

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/ui/activities/BasicContentActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    return-void
.end method

.method protected switchActivityToSelectCollection()V
    .locals 4

    .line 1497
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "android.intent.action.PICK"

    .line 1498
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1499
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getSelectedItems()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    .line 1500
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getSelectedItems()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanDeliverable;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 1501
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    const-string v3, "com.telekom.epub.application.EXTRA_PK_DELIVERABLE"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    goto :goto_0

    :cond_0
    const-string v1, "de.telekom.epub.intent.EXTRA_COLLECTION_ADD_DELIVERABLES_MULTIPLE"

    .line 1503
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    :goto_0
    const/16 v1, 0x162e

    .line 1505
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method protected switchToSelectionMode(I)V
    .locals 3

    .line 1000
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isSelectionMode:Z

    if-nez v0, :cond_3

    const/4 v0, 0x1

    .line 1001
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->isSelectionMode:Z

    .line 1002
    iput p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentActionType:I

    .line 1003
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonSearch:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1004
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonSync:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1005
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonViewModeWithSortMode:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    const/4 v2, 0x0

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonViewModeWithSortModeVisible:Z

    .line 1006
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonViewModeWithSortMode:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1008
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonOverflow:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1009
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->mainMenuButtonFamily:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1011
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->title:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->previousTextInTitleBar:Ljava/lang/String;

    .line 1013
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->selectAllCheckBox:Landroid/widget/CheckBox;

    invoke-virtual {p1, v2}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 1014
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->selectAllCheckBoxText:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1015
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->selectAllCheckBox:Landroid/widget/CheckBox;

    invoke-virtual {p1, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 1016
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->deselectAllItems(Z)V

    .line 1017
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->hideTabbar()V

    const p1, 0x7f0800ee

    .line 1019
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    if-eqz p1, :cond_1

    .line 1021
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_1
    const p1, 0x7f0800ad

    .line 1023
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-eqz p1, :cond_2

    .line 1025
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1027
    :cond_2
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->updateReadyButton(I)V

    .line 1028
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->readyButton:Landroid/widget/Button;

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_1

    .line 1030
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->LOG_TAG:Ljava/lang/String;

    const-string v0, "finish activity due to inconsistent state: delete button shouldn\'t be clickable as long as the user is already in delete mode"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1032
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->finish()V

    :goto_1
    return-void
.end method

.method public updateReadingProgress()V
    .locals 0

    .line 564
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onDataChanged()V

    return-void
.end method

.method protected updateReadyButton(I)V
    .locals 11

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 1037
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string/jumbo v2, "updateReadyButton(%s)"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v1, 0x7

    const/4 v2, 0x6

    const/16 v4, 0x8

    const/4 v5, 0x5

    const/4 v6, 0x4

    const/4 v7, 0x2

    const/4 v8, 0x3

    const/16 v9, 0x9

    if-nez p1, :cond_7

    .line 1039
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->readyButton:Landroid/widget/Button;

    invoke-virtual {p1, v3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 1040
    iget p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentActionType:I

    if-ne p1, v8, :cond_0

    .line 1041
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->readyButton:Landroid/widget/Button;

    const v0, 0x7f0e0087

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(I)V

    goto/16 :goto_4

    :cond_0
    if-ne p1, v0, :cond_1

    .line 1043
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->readyButton:Landroid/widget/Button;

    const v0, 0x7f0e008a

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(I)V

    goto/16 :goto_4

    :cond_1
    if-ne p1, v7, :cond_2

    .line 1045
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->readyButton:Landroid/widget/Button;

    const v0, 0x7f0e009a

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(I)V

    goto/16 :goto_4

    :cond_2
    if-eq p1, v6, :cond_6

    if-eq p1, v5, :cond_6

    if-eq p1, v4, :cond_6

    if-ne p1, v9, :cond_3

    goto :goto_1

    :cond_3
    if-eq p1, v2, :cond_5

    if-ne p1, v1, :cond_4

    goto :goto_0

    .line 1057
    :cond_4
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->readyButton:Landroid/widget/Button;

    const v0, 0x7f0e0098

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(I)V

    goto/16 :goto_4

    .line 1055
    :cond_5
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->readyButton:Landroid/widget/Button;

    const v0, 0x7f0e0093

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(I)V

    goto/16 :goto_4

    .line 1050
    :cond_6
    :goto_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->readyButton:Landroid/widget/Button;

    const v1, 0x7f0e0083

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setText(I)V

    .line 1051
    iget p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentActionType:I

    if-ne p1, v9, :cond_f

    .line 1052
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->readyButton:Landroid/widget/Button;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    goto/16 :goto_4

    .line 1060
    :cond_7
    iget-object v10, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->readyButton:Landroid/widget/Button;

    invoke-virtual {v10, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 1061
    iget v10, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->currentActionType:I

    if-ne v10, v8, :cond_8

    .line 1062
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->readyButton:Landroid/widget/Button;

    const v2, 0x7f0e0088

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v3

    invoke-virtual {p0, v2, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_4

    :cond_8
    if-ne v10, v0, :cond_9

    .line 1064
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->readyButton:Landroid/widget/Button;

    const v2, 0x7f0e008b

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v3

    invoke-virtual {p0, v2, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    :cond_9
    if-ne v10, v7, :cond_a

    .line 1066
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->readyButton:Landroid/widget/Button;

    const v2, 0x7f0e009b

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v3

    invoke-virtual {p0, v2, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    :cond_a
    if-eq v10, v6, :cond_e

    if-eq v10, v5, :cond_e

    if-eq v10, v4, :cond_e

    if-ne v10, v9, :cond_b

    goto :goto_3

    :cond_b
    if-eq v10, v2, :cond_d

    if-ne v10, v1, :cond_c

    goto :goto_2

    .line 1075
    :cond_c
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->readyButton:Landroid/widget/Button;

    const v2, 0x7f0e0099

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v3

    invoke-virtual {p0, v2, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 1073
    :cond_d
    :goto_2
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->readyButton:Landroid/widget/Button;

    const v2, 0x7f0e0094

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v3

    invoke-virtual {p0, v2, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 1071
    :cond_e
    :goto_3
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;->readyButton:Landroid/widget/Button;

    const v2, 0x7f0e0084

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v3

    invoke-virtual {p0, v2, v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :cond_f
    :goto_4
    return-void
.end method

.method protected abstract updateSelectionToResumeBulkAction()Z
.end method
