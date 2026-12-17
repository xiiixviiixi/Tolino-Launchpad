.class public Lde/telekom/epub/reader/ReaderPresenter;
.super Ljava/lang/Object;
.source "ReaderPresenter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/ReaderPresenter$OnFinishedCleanup;,
        Lde/telekom/epub/reader/ReaderPresenter$MenuInterface;,
        Lde/telekom/epub/reader/ReaderPresenter$GestureMode;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static PINCH_ZOOM_DISABLED:Z


# instance fields
.field private chapterList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/menu/ChapterItem;",
            ">;"
        }
    .end annotation
.end field

.field private contentView:Lde/telekom/epub/reader/IContentLayerHandler;

.field private context:Landroid/content/Context;

.field private currentOpenedPage:Lde/telekom/epub/reader/model/Pagination;

.field private documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

.field dogearInProgress:Z

.field dogearsEnabled:Z

.field downX:F

.field downY:F

.field private engine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

.field private engineInitialized:Z

.field private engineType:Lde/telekom/epub/application/Globals$ReaderEngines;

.field private handleReadingJournalDelay:Ljava/lang/Runnable;

.field private handlepleaseWaitDialogDelay:Landroid/os/Handler;

.field private inBookLightSettingsDialog:Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;

.field private litesWaitDialog:Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;

.field private mode:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

.field private pagingModeManager:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

.field private pinchZoomController:Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;

.field private pleaseWaitDialog:Ljava/lang/Runnable;

.field private readingTimeJournalHandler:Landroid/os/Handler;

.field private registeredReceivers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/BroadcastReceiver;",
            ">;"
        }
    .end annotation
.end field

.field private rotatableView:Lde/telekom/epub/reader/IContentLayerHandler$RotatableView;

.field private toggleLightToast:Lde/telekom/epub/ui/lightSettings/ToggleLightToast;

.field toggleMenuInProgress:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 108
    const-class v0, Lde/telekom/epub/reader/ReaderPresenter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/reader/ReaderPresenter;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 110
    sput-boolean v0, Lde/telekom/epub/reader/ReaderPresenter;->PINCH_ZOOM_DISABLED:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lde/telekom/epub/reader/IContentLayerHandler;Lde/telekom/epub/reader/IContentLayerHandler$RotatableView;Landroid/content/Intent;)V
    .locals 2

    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 120
    iput-boolean v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->engineInitialized:Z

    .line 133
    sget-object v1, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;->NONE:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    iput-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->mode:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    const/4 v1, 0x0

    .line 134
    iput v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->downX:F

    .line 135
    iput v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->downY:F

    .line 136
    iput-boolean v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->dogearInProgress:Z

    .line 137
    iput-boolean v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->dogearsEnabled:Z

    .line 138
    iput-boolean v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->toggleMenuInProgress:Z

    .line 143
    iput-object p2, p0, Lde/telekom/epub/reader/ReaderPresenter;->contentView:Lde/telekom/epub/reader/IContentLayerHandler;

    .line 144
    iput-object p3, p0, Lde/telekom/epub/reader/ReaderPresenter;->rotatableView:Lde/telekom/epub/reader/IContentLayerHandler$RotatableView;

    .line 145
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    .line 146
    invoke-direct {p0, p4}, Lde/telekom/epub/reader/ReaderPresenter;->parseIntent(Landroid/content/Intent;)V

    .line 147
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->initLightGestureHandling()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/reader/ReaderPresenter;)Landroid/content/Context;
    .locals 0

    .line 107
    iget-object p0, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/IContentLayerHandler;
    .locals 0

    .line 107
    iget-object p0, p0, Lde/telekom/epub/reader/ReaderPresenter;->contentView:Lde/telekom/epub/reader/IContentLayerHandler;

    return-object p0
.end method

.method static synthetic access$1100(Lde/telekom/epub/reader/ReaderPresenter;)V
    .locals 0

    .line 107
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->handlePleaseWaitDialogCancel()V

    return-void
.end method

.method static synthetic access$1200(Lde/telekom/epub/reader/ReaderPresenter;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 107
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/ReaderPresenter;->initPagingModeManager(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$1300(Lde/telekom/epub/reader/ReaderPresenter;)V
    .locals 0

    .line 107
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->onEngineInitialized()V

    return-void
.end method

.method static synthetic access$1400(Lde/telekom/epub/reader/ReaderPresenter;)V
    .locals 0

    .line 107
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->handleExpireDate()V

    return-void
.end method

.method static synthetic access$1500(Lde/telekom/epub/reader/ReaderPresenter;)V
    .locals 0

    .line 107
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->updateSleepScreen()V

    return-void
.end method

.method static synthetic access$1600(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;
    .locals 0

    .line 107
    iget-object p0, p0, Lde/telekom/epub/reader/ReaderPresenter;->litesWaitDialog:Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;

    return-object p0
.end method

.method static synthetic access$1702(Lde/telekom/epub/reader/ReaderPresenter;Z)Z
    .locals 0

    .line 107
    iput-boolean p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->engineInitialized:Z

    return p1
.end method

.method static synthetic access$200(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/IContentLayerHandler$RotatableView;
    .locals 0

    .line 107
    iget-object p0, p0, Lde/telekom/epub/reader/ReaderPresenter;->rotatableView:Lde/telekom/epub/reader/IContentLayerHandler$RotatableView;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/reader/ReaderPresenter;Lde/telekom/epub/reader/model/Pagination;)V
    .locals 0

    .line 107
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/ReaderPresenter;->updatePagination(Lde/telekom/epub/reader/model/Pagination;)V

    return-void
.end method

.method static synthetic access$400()Ljava/lang/String;
    .locals 1

    .line 107
    sget-object v0, Lde/telekom/epub/reader/ReaderPresenter;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$500(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/model/Pagination;
    .locals 0

    .line 107
    iget-object p0, p0, Lde/telekom/epub/reader/ReaderPresenter;->currentOpenedPage:Lde/telekom/epub/reader/model/Pagination;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/renderingengine/IRenderingEngine;
    .locals 0

    .line 107
    iget-object p0, p0, Lde/telekom/epub/reader/ReaderPresenter;->engine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;
    .locals 0

    .line 107
    iget-object p0, p0, Lde/telekom/epub/reader/ReaderPresenter;->pagingModeManager:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/reader/ReaderPresenter;)V
    .locals 0

    .line 107
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->handleLastPageOfBook()V

    return-void
.end method

.method static synthetic access$900(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/model/DocumentInfo;
    .locals 0

    .line 107
    iget-object p0, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    return-object p0
.end method

.method private destroyLightDialog()V
    .locals 1

    .line 1125
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->inBookLightSettingsDialog:Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;

    if-eqz v0, :cond_0

    .line 1126
    invoke-virtual {v0}, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->dismiss()V

    :cond_0
    const/4 v0, 0x0

    .line 1128
    iput-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->inBookLightSettingsDialog:Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;

    return-void
.end method

.method private destroyLightToggleToast()V
    .locals 1

    .line 1132
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->toggleLightToast:Lde/telekom/epub/ui/lightSettings/ToggleLightToast;

    if-eqz v0, :cond_0

    .line 1133
    invoke-virtual {v0}, Lde/telekom/epub/ui/lightSettings/ToggleLightToast;->cancel()V

    :cond_0
    const/4 v0, 0x0

    .line 1135
    iput-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->toggleLightToast:Lde/telekom/epub/ui/lightSettings/ToggleLightToast;

    return-void
.end method

.method private engineFromDebugDialogIsReadium()Z
    .locals 2

    .line 347
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefRenderingEngineSelection()I

    move-result v0

    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v1, v1, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private engineFromDebugDialogIsTeng()Z
    .locals 2

    .line 343
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefRenderingEngineSelection()I

    move-result v0

    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_TENG:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v1, v1, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private getDogearHandler()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;
    .locals 1

    .line 563
    new-instance v0, Lde/telekom/epub/reader/ReaderPresenter$7;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/ReaderPresenter$7;-><init>(Lde/telekom/epub/reader/ReaderPresenter;)V

    return-object v0
.end method

.method private getFilteredChapterList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/menu/ChapterItem;",
            ">;"
        }
    .end annotation

    .line 933
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->engine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-interface {v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->isFinishedInitialzing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 934
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->engine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-interface {v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getChapterList()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private getFinishedReadingDialog(Landroid/content/Context;J)Landroid/app/Dialog;
    .locals 2

    .line 1012
    new-instance v0, Lde/telekom/epub/reader/ReaderPresenter$14;

    invoke-direct {v0, p0, p2, p3}, Lde/telekom/epub/reader/ReaderPresenter$14;-><init>(Lde/telekom/epub/reader/ReaderPresenter;J)V

    new-instance v1, Lde/telekom/epub/reader/ReaderPresenter$15;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/ReaderPresenter$15;-><init>(Lde/telekom/epub/reader/ReaderPresenter;)V

    invoke-static {p1, p2, p3, v0, v1}, Lde/telekom/epub/reader/view/dialogs/DialogUtil;->getFinishedReadingDialog(Landroid/content/Context;JLandroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    return-object p1
.end method

.method private getKoboDrmEncryptionHandler()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$KoboDrmDecryptionHandler;
    .locals 1

    .line 577
    new-instance v0, Lde/telekom/epub/reader/ReaderPresenter$8;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/ReaderPresenter$8;-><init>(Lde/telekom/epub/reader/ReaderPresenter;)V

    return-object v0
.end method

.method private getLcpDecryptionHandler()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$LcpDecryptionHandler;
    .locals 1

    .line 616
    new-instance v0, Lde/telekom/epub/reader/ReaderPresenter$9;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/ReaderPresenter$9;-><init>(Lde/telekom/epub/reader/ReaderPresenter;)V

    return-object v0
.end method

.method private getOnInitCompleteListener()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;
    .locals 1

    .line 800
    new-instance v0, Lde/telekom/epub/reader/ReaderPresenter$10;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/ReaderPresenter$10;-><init>(Lde/telekom/epub/reader/ReaderPresenter;)V

    return-object v0
.end method

.method private handleExpireDate()V
    .locals 6

    .line 875
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->engine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-interface {v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->hasExpireDate()Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 876
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    .line 877
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v1, v0}, Lde/telekom/epub/reader/model/DocumentInfo;->setExpireDate(Ljava/lang/Long;)V

    :cond_0
    return-void
.end method

.method private handleLastPageOfBook()V
    .locals 4

    .line 488
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->contentView:Lde/telekom/epub/reader/IContentLayerHandler;

    invoke-interface {v0}, Lde/telekom/epub/reader/IContentLayerHandler;->recosShown()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/DocumentInfo;->isSkotiContent()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 491
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lde/telekom/epub/utils/SDCardChecker$StorageType;->BITMAP:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    invoke-static {v2}, Lde/telekom/epub/utils/SDCardChecker;->getRecommendedStorageDirectoryPath(Lde/telekom/epub/utils/SDCardChecker$StorageType;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlResellerLogo()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 493
    invoke-virtual {v1}, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;->printStackTrace()V

    move-object v1, v0

    .line 495
    :goto_0
    iget-object v2, p0, Lde/telekom/epub/reader/ReaderPresenter;->contentView:Lde/telekom/epub/reader/IContentLayerHandler;

    invoke-static {}, Lde/telekom/epub/utils/RecommandationManager;->getInstance()Lde/telekom/epub/utils/RecommandationManager;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/utils/RecommandationManager;->getRecommendations()Ljava/util/List;

    move-result-object v3

    invoke-interface {v2, v3, v1, v0, v0}, Lde/telekom/epub/reader/IContentLayerHandler;->showRecommendations(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private handleOpenMenuTouchEvent()V
    .locals 6

    .line 394
    iget-boolean v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->toggleMenuInProgress:Z

    if-eqz v0, :cond_0

    return-void

    .line 397
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->currentOpenedPage:Lde/telekom/epub/reader/model/Pagination;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    .line 400
    iput-boolean v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->toggleMenuInProgress:Z

    .line 401
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->chapterList:Ljava/util/List;

    if-nez v1, :cond_2

    .line 402
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->getFilteredChapterList()Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->chapterList:Ljava/util/List;

    .line 404
    :cond_2
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->contentView:Lde/telekom/epub/reader/IContentLayerHandler;

    iget-object v2, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    iget-object v3, p0, Lde/telekom/epub/reader/ReaderPresenter;->chapterList:Ljava/util/List;

    new-instance v4, Lde/telekom/epub/reader/ReaderPresenter$MenuInterface;

    invoke-direct {v4, p0}, Lde/telekom/epub/reader/ReaderPresenter$MenuInterface;-><init>(Lde/telekom/epub/reader/ReaderPresenter;)V

    iget-object v5, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v5}, Lde/telekom/epub/reader/model/DocumentInfo;->isSkotiContent()Z

    move-result v5

    xor-int/2addr v0, v5

    invoke-interface {v1, v2, v3, v4, v0}, Lde/telekom/epub/reader/IContentLayerHandler;->initMenuView(Lde/telekom/epub/reader/model/DocumentInfo;Ljava/util/List;Lde/telekom/epub/reader/menu/IMenuPresenter;Z)V

    .line 407
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->engine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-interface {v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->isFinishedInitialzing()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->pagingModeManager:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    if-eqz v0, :cond_3

    .line 409
    new-instance v1, Lde/telekom/epub/reader/ReaderPresenter$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/ReaderPresenter$4;-><init>(Lde/telekom/epub/reader/ReaderPresenter;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->stopPreloadingPagingModesAsync(Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;)V

    goto :goto_0

    .line 418
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->contentView:Lde/telekom/epub/reader/IContentLayerHandler;

    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->currentOpenedPage:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    new-instance v2, Lde/telekom/epub/reader/model/ViewingConfig;

    iget-object v3, p0, Lde/telekom/epub/reader/ReaderPresenter;->engine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-interface {v3}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getViewingSettingsHandler()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$ViewingSettingsHandler;

    move-result-object v3

    invoke-interface {v3}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$ViewingSettingsHandler;->getViewingConfig()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v3

    invoke-direct {v2, v3}, Lde/telekom/epub/reader/model/ViewingConfig;-><init>(Lde/telekom/epub/reader/model/ViewingConfig;)V

    invoke-interface {v0, v1, v2}, Lde/telekom/epub/reader/IContentLayerHandler;->onToggleMenu(ILde/telekom/epub/reader/model/ViewingConfig;)V

    const/4 v0, 0x0

    .line 419
    iput-boolean v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->toggleMenuInProgress:Z

    :cond_4
    :goto_0
    return-void
.end method

.method private handlePleaseWaitDialog()V
    .locals 4

    .line 846
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/DocumentInfo;->isSkotiContent()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 849
    :cond_0
    new-instance v0, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;

    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    new-instance v2, Lde/telekom/epub/reader/ReaderPresenter$11;

    invoke-direct {v2, p0}, Lde/telekom/epub/reader/ReaderPresenter$11;-><init>(Lde/telekom/epub/reader/ReaderPresenter;)V

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;-><init>(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)V

    iput-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->litesWaitDialog:Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;

    .line 856
    new-instance v0, Lde/telekom/epub/reader/ReaderPresenter$12;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/ReaderPresenter$12;-><init>(Lde/telekom/epub/reader/ReaderPresenter;)V

    iput-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->pleaseWaitDialog:Ljava/lang/Runnable;

    .line 863
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->handlepleaseWaitDialogDelay:Landroid/os/Handler;

    .line 864
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->pleaseWaitDialog:Ljava/lang/Runnable;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private handlePleaseWaitDialogCancel()V
    .locals 2

    .line 837
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->handlepleaseWaitDialogDelay:Landroid/os/Handler;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->pleaseWaitDialog:Ljava/lang/Runnable;

    if-eqz v1, :cond_0

    .line 838
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 839
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->litesWaitDialog:Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;

    invoke-virtual {v0}, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 840
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->litesWaitDialog:Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;

    invoke-virtual {v0}, Lde/telekom/epub/reader/view/dialogs/LitesWaitDialog;->dismissDialog()V

    :cond_0
    return-void
.end method

.method private handleReaderTouchEvent(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)V
    .locals 2

    .line 221
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    .line 222
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->contentView:Lde/telekom/epub/reader/IContentLayerHandler;

    invoke-interface {v0}, Lde/telekom/epub/reader/IContentLayerHandler;->recosShown()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getTouchEventType()Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->PREVIOUS_PAGE:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    if-ne v0, v1, :cond_0

    .line 223
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->contentView:Lde/telekom/epub/reader/IContentLayerHandler;

    invoke-interface {p1}, Lde/telekom/epub/reader/IContentLayerHandler;->hideRecommendations()V

    goto :goto_0

    .line 225
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getTouchEventType()Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->SHOW_MENU:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    if-ne v0, v1, :cond_1

    .line 226
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->handleOpenMenuTouchEvent()V

    goto :goto_0

    .line 228
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->pagingModeManager:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    if-eqz v0, :cond_2

    iget-boolean v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->dogearInProgress:Z

    if-nez v1, :cond_2

    .line 229
    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->inform(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)V

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "canct handle touch, dogear still in progress or pagingmodemanager still null"

    .line 231
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private initLightGestureHandling()V
    .locals 1

    .line 151
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_FRONTLIGHT_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLightGestureOn()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 152
    new-instance v0, Lde/telekom/epub/reader/ReaderPresenter$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/ReaderPresenter$1;-><init>(Lde/telekom/epub/reader/ReaderPresenter;)V

    invoke-static {v0}, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->enableLightGestureDetection(Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureHandler;)V

    :cond_0
    return-void
.end method

.method private initPagingModeManager(Landroid/graphics/Bitmap;)V
    .locals 10

    .line 455
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->pagingModeManager:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    if-nez v0, :cond_0

    .line 456
    new-instance v0, Lde/telekom/epub/reader/ReaderPresenter$6;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/ReaderPresenter$6;-><init>(Lde/telekom/epub/reader/ReaderPresenter;)V

    .line 482
    new-instance v9, Lde/telekom/epub/reader/cache/CacheManager;

    iget-object v2, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/DocumentInfo;->getPkDeliverable()J

    move-result-wide v3

    iget-object v5, p0, Lde/telekom/epub/reader/ReaderPresenter;->engine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    iget-object v6, p0, Lde/telekom/epub/reader/ReaderPresenter;->currentOpenedPage:Lde/telekom/epub/reader/model/Pagination;

    move-object v1, v9

    move-object v7, p1

    move-object v8, v0

    invoke-direct/range {v1 .. v8}, Lde/telekom/epub/reader/cache/CacheManager;-><init>(Landroid/content/Context;JLde/telekom/epub/reader/renderingengine/IRenderingEngine;Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    .line 483
    new-instance p1, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->rotatableView:Lde/telekom/epub/reader/IContentLayerHandler$RotatableView;

    iget-object v2, p0, Lde/telekom/epub/reader/ReaderPresenter;->currentOpenedPage:Lde/telekom/epub/reader/model/Pagination;

    invoke-direct {p1, v9, v1, v2, v0}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;-><init>(Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/IContentLayerHandler$RotatableView;Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->pagingModeManager:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    :cond_0
    return-void
.end method

.method private initializeEngineForKdrm(Lde/telekom/epub/reader/model/ViewingConfig;)V
    .locals 8

    .line 550
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->engine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v2

    iget-object v3, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v3}, Lde/telekom/epub/reader/model/DocumentInfo;->getContentPath()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/reader/ReaderPresenter;->currentOpenedPage:Lde/telekom/epub/reader/model/Pagination;

    .line 551
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->getKoboDrmEncryptionHandler()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$KoboDrmDecryptionHandler;

    move-result-object v5

    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->getOnInitCompleteListener()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;

    move-result-object v7

    move-object v6, p1

    .line 550
    invoke-interface/range {v0 .. v7}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->initialize(IILjava/lang/String;Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$KoboDrmDecryptionHandler;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;)V

    return-void
.end method

.method private initializeEngineForLcpStandalone(Lde/telekom/epub/reader/model/ViewingConfig;)V
    .locals 11

    .line 555
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->engine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v2

    iget-object v3, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v3}, Lde/telekom/epub/reader/model/DocumentInfo;->getContentPath()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/reader/ReaderPresenter;->currentOpenedPage:Lde/telekom/epub/reader/model/Pagination;

    .line 556
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->getLcpDecryptionHandler()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$LcpDecryptionHandler;

    move-result-object v5

    new-instance v6, Lde/telekom/epub/reader/model/Crypto;

    iget-object v7, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    .line 557
    invoke-virtual {v7}, Lde/telekom/epub/reader/model/DocumentInfo;->getCf1()Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v8}, Lde/telekom/epub/reader/model/DocumentInfo;->getCf2()Ljava/lang/String;

    move-result-object v8

    iget-object v9, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v9}, Lde/telekom/epub/reader/model/DocumentInfo;->getIv()[B

    move-result-object v9

    iget-object v10, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v10}, Lde/telekom/epub/reader/model/DocumentInfo;->getPassword()[B

    move-result-object v10

    invoke-direct {v6, v7, v8, v9, v10}, Lde/telekom/epub/reader/model/Crypto;-><init>(Ljava/lang/String;Ljava/lang/String;[B[B)V

    .line 558
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->getOnInitCompleteListener()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;

    move-result-object v8

    iget-object v7, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    iget-object v9, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v9}, Lde/telekom/epub/reader/model/DocumentInfo;->getPkDeliverable()J

    move-result-wide v9

    invoke-static {v7, v9, v10}, Lde/telekom/epub/utils/DogearUtil;->getPublicationDogearCfis(Landroid/content/Context;J)Ljava/util/List;

    move-result-object v9

    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->getDogearHandler()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;

    move-result-object v10

    move-object v7, p1

    .line 555
    invoke-interface/range {v0 .. v10}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->initialize(IILjava/lang/String;Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$LcpDecryptionHandler;Lde/telekom/epub/reader/model/Crypto;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;Ljava/util/List;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;)V

    return-void
.end method

.method private initializeEngineForSkoti(Lde/telekom/epub/reader/model/ViewingConfig;)V
    .locals 12

    .line 542
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->engine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v2

    iget-object v3, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v3}, Lde/telekom/epub/reader/model/DocumentInfo;->getContentPath()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/reader/ReaderPresenter;->currentOpenedPage:Lde/telekom/epub/reader/model/Pagination;

    iget-object v5, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    .line 543
    invoke-virtual {v5}, Lde/telekom/epub/reader/model/DocumentInfo;->getEncryptionType()Lde/telekom/epub/reader/model/EncryptionType;

    move-result-object v5

    new-instance v6, Lde/telekom/epub/reader/model/Crypto;

    iget-object v7, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    .line 544
    invoke-virtual {v7}, Lde/telekom/epub/reader/model/DocumentInfo;->getCf1()Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v8}, Lde/telekom/epub/reader/model/DocumentInfo;->getCf2()Ljava/lang/String;

    move-result-object v8

    iget-object v9, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v9}, Lde/telekom/epub/reader/model/DocumentInfo;->getIv()[B

    move-result-object v9

    iget-object v10, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v10}, Lde/telekom/epub/reader/model/DocumentInfo;->getPassword()[B

    move-result-object v10

    invoke-direct {v6, v7, v8, v9, v10}, Lde/telekom/epub/reader/model/Crypto;-><init>(Ljava/lang/String;Ljava/lang/String;[B[B)V

    .line 545
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->getOnInitCompleteListener()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;

    move-result-object v8

    iget-object v7, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v7}, Lde/telekom/epub/reader/model/DocumentInfo;->getChapterData()Ljava/util/Map;

    move-result-object v9

    iget-object v7, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    iget-object v10, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    .line 546
    invoke-virtual {v10}, Lde/telekom/epub/reader/model/DocumentInfo;->getPkDeliverable()J

    move-result-wide v10

    invoke-static {v7, v10, v11}, Lde/telekom/epub/utils/DogearUtil;->getPublicationDogearCfis(Landroid/content/Context;J)Ljava/util/List;

    move-result-object v10

    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->getDogearHandler()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;

    move-result-object v11

    move-object v7, p1

    .line 542
    invoke-interface/range {v0 .. v11}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->initialize(IILjava/lang/String;Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/model/EncryptionType;Lde/telekom/epub/reader/model/Crypto;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;Ljava/util/Map;Ljava/util/List;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;)V

    return-void
.end method

.method private lcpInReadium()Z
    .locals 2

    .line 339
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isLcpTengDefault()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/DocumentInfo;->getEncryptionType()Lde/telekom/epub/reader/model/EncryptionType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/reader/model/EncryptionType;->LCP:Lde/telekom/epub/reader/model/EncryptionType;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private lcpInTeng()Z
    .locals 2

    .line 335
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isLcpTengDefault()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/DocumentInfo;->getEncryptionType()Lde/telekom/epub/reader/model/EncryptionType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/reader/model/EncryptionType;->LCP:Lde/telekom/epub/reader/model/EncryptionType;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private onEngineInitialized()V
    .locals 3

    .line 882
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->engine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-interface {v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->isFinishedInitialzing()Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->engineInitialized:Z

    .line 884
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->chapterList:Ljava/util/List;

    if-nez v0, :cond_0

    .line 885
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->getFilteredChapterList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->chapterList:Ljava/util/List;

    .line 886
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->contentView:Lde/telekom/epub/reader/IContentLayerHandler;

    iget-object v2, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/DocumentInfo;->getPageCount()I

    move-result v2

    invoke-interface {v1, v0, v2}, Lde/telekom/epub/reader/IContentLayerHandler;->updateMenuUI(Ljava/util/List;I)V

    :cond_0
    return-void
.end method

.method private parseCurrentOpenedPage(Lde/telekom/epub/reader/model/DocumentInfo;)Lde/telekom/epub/reader/model/Pagination;
    .locals 2

    .line 424
    new-instance v0, Lde/telekom/epub/reader/model/Pagination;

    invoke-direct {v0}, Lde/telekom/epub/reader/model/Pagination;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->currentOpenedPage:Lde/telekom/epub/reader/model/Pagination;

    .line 425
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/DocumentInfo;->getLastReadingPosition()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->setRmsdkCfi(Ljava/lang/String;)V

    .line 427
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->currentOpenedPage:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/DocumentInfo;->getCurrentDisplayedPageNumber()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/model/Pagination;->setCurrentPageNumber(I)V

    .line 428
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->currentOpenedPage:Lde/telekom/epub/reader/model/Pagination;

    return-object p1
.end method

.method private parseIntent(Landroid/content/Intent;)V
    .locals 1

    const-string v0, "documentInfo"

    .line 301
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/reader/model/DocumentInfo;

    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    .line 302
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/ReaderPresenter;->parseCurrentOpenedPage(Lde/telekom/epub/reader/model/DocumentInfo;)Lde/telekom/epub/reader/model/Pagination;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->currentOpenedPage:Lde/telekom/epub/reader/model/Pagination;

    .line 304
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->engineFromDebugDialogIsTeng()Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/DocumentInfo;->isSkotiContent()Z

    move-result p1

    if-nez p1, :cond_3

    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->lcpInTeng()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    .line 309
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->engineFromDebugDialogIsReadium()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->lcpInReadium()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    .line 315
    :cond_1
    new-instance p1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    invoke-direct {p1, v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->engine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    .line 316
    sget-object p1, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_TENG:Lde/telekom/epub/application/Globals$ReaderEngines;

    invoke-direct {p0, p1}, Lde/telekom/epub/reader/ReaderPresenter;->updateEngineInfo(Lde/telekom/epub/application/Globals$ReaderEngines;)V

    return-void

    .line 310
    :cond_2
    :goto_0
    new-instance p1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    invoke-direct {p1, v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->engine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    .line 311
    sget-object p1, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

    invoke-direct {p0, p1}, Lde/telekom/epub/reader/ReaderPresenter;->updateEngineInfo(Lde/telekom/epub/application/Globals$ReaderEngines;)V

    return-void

    .line 305
    :cond_3
    :goto_1
    new-instance p1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    invoke-direct {p1, v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->engine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    .line 306
    sget-object p1, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_TENG:Lde/telekom/epub/application/Globals$ReaderEngines;

    invoke-direct {p0, p1}, Lde/telekom/epub/reader/ReaderPresenter;->updateEngineInfo(Lde/telekom/epub/application/Globals$ReaderEngines;)V

    return-void
.end method

.method private pinchZoomReady()Z
    .locals 3

    .line 258
    iget-boolean v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->engineInitialized:Z

    if-eqz v0, :cond_2

    sget-boolean v0, Lde/telekom/epub/reader/ReaderPresenter;->PINCH_ZOOM_DISABLED:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 261
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->pinchZoomController:Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;

    if-nez v0, :cond_1

    .line 262
    new-instance v0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;

    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    new-instance v2, Lde/telekom/epub/reader/ReaderPresenter$MenuInterface;

    invoke-direct {v2, p0}, Lde/telekom/epub/reader/ReaderPresenter$MenuInterface;-><init>(Lde/telekom/epub/reader/ReaderPresenter;)V

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;-><init>(Landroid/content/Context;Lde/telekom/epub/reader/menu/IMenuPresenter;)V

    iput-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->pinchZoomController:Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;

    :cond_1
    const/4 v0, 0x1

    return v0

    :cond_2
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method private registerOnOffReceiver()V
    .locals 2

    .line 448
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.SCREEN_ON"

    .line 449
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.SCREEN_OFF"

    .line 450
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 451
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    check-cast v1, Landroid/app/Activity;

    invoke-static {v1}, Lde/telekom/epub/debug/BatteryLogger;->getRegisterScreenOnOffReceiver(Landroid/app/Activity;)Landroid/content/BroadcastReceiver;

    move-result-object v1

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/reader/ReaderPresenter;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    return-void
.end method

.method private registerPowerOffButtonReceiver()V
    .locals 3

    .line 1060
    new-instance v0, Lde/telekom/epub/reader/ReaderPresenter$17;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/ReaderPresenter$17;-><init>(Lde/telekom/epub/reader/ReaderPresenter;)V

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.POWERKEY_LONGPRESS"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/reader/ReaderPresenter;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    return-void
.end method

.method private registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V
    .locals 1

    .line 1081
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->registeredReceivers:Ljava/util/List;

    if-nez v0, :cond_0

    .line 1082
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->registeredReceivers:Ljava/util/List;

    .line 1084
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->registeredReceivers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1085
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    invoke-virtual {v0, p1, p2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private registerRefreshReceiver()V
    .locals 3

    .line 1037
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "de.telekom.epub.action.OVERLAY_ATTACHED"

    .line 1038
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "de.telekom.epub.action.OVERLAY_DETACHED"

    .line 1039
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.EINK_REFRESH"

    .line 1040
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1041
    new-instance v1, Lde/telekom/epub/epd/ScreenRefreshReceiver;

    iget-object v2, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    check-cast v2, Landroid/app/Activity;

    invoke-direct {v1, v2}, Lde/telekom/epub/epd/ScreenRefreshReceiver;-><init>(Landroid/app/Activity;)V

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/reader/ReaderPresenter;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    return-void
.end method

.method private registerToggleLightReceiver()V
    .locals 3

    .line 1045
    new-instance v0, Lde/telekom/epub/reader/ReaderPresenter$16;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/ReaderPresenter$16;-><init>(Lde/telekom/epub/reader/ReaderPresenter;)V

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.FL_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/reader/ReaderPresenter;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    return-void
.end method

.method private shouldShowFinishedReadingDialog()Z
    .locals 2

    .line 1033
    invoke-virtual {p0}, Lde/telekom/epub/reader/ReaderPresenter;->getDocumentInfo()Lde/telekom/epub/reader/model/DocumentInfo;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/DocumentInfo;->getPageCount()I

    move-result v0

    invoke-virtual {p0}, Lde/telekom/epub/reader/ReaderPresenter;->getDocumentInfo()Lde/telekom/epub/reader/model/DocumentInfo;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/DocumentInfo;->getCurrentDisplayedPageNumber()I

    move-result v1

    sub-int/2addr v0, v1

    const/4 v1, 0x4

    if-gt v0, v1, :cond_0

    iget-boolean v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->engineInitialized:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private unregisterReceivers()V
    .locals 3

    .line 1072
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->registeredReceivers:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 1073
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/BroadcastReceiver;

    .line 1074
    iget-object v2, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    goto :goto_0

    .line 1076
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->registeredReceivers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    :cond_1
    return-void
.end method

.method private updateEngineInfo(Lde/telekom/epub/application/Globals$ReaderEngines;)V
    .locals 1

    .line 320
    sget-object v0, Lde/telekom/epub/reader/ReaderPresenter$18;->$SwitchMap$de$telekom$epub$application$Globals$ReaderEngines:[I

    invoke-virtual {p1}, Lde/telekom/epub/application/Globals$ReaderEngines;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 327
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    const-string v0, "lites_Readium"

    invoke-static {p1, v0}, Lde/telekom/epub/debug/BatteryLogger;->write(Landroid/app/Activity;Ljava/lang/String;)V

    .line 328
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v0, v0, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    invoke-virtual {p1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setLastUsedRenderingEngine(I)V

    .line 329
    sget-object p1, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->engineType:Lde/telekom/epub/application/Globals$ReaderEngines;

    goto :goto_0

    .line 322
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    const-string v0, "lites_TENG"

    invoke-static {p1, v0}, Lde/telekom/epub/debug/BatteryLogger;->write(Landroid/app/Activity;Ljava/lang/String;)V

    .line 323
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_TENG:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v0, v0, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    invoke-virtual {p1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setLastUsedRenderingEngine(I)V

    .line 324
    sget-object p1, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_TENG:Lde/telekom/epub/application/Globals$ReaderEngines;

    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->engineType:Lde/telekom/epub/application/Globals$ReaderEngines;

    :goto_0
    return-void
.end method

.method private updatePagination(Lde/telekom/epub/reader/model/Pagination;)V
    .locals 6

    .line 908
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->currentOpenedPage:Lde/telekom/epub/reader/model/Pagination;

    if-eqz p1, :cond_4

    .line 910
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/DocumentInfo;->isSkotiContent()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 911
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->readingTimeJournalHandler:Landroid/os/Handler;

    if-nez v0, :cond_0

    .line 912
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->readingTimeJournalHandler:Landroid/os/Handler;

    .line 914
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->handleReadingJournalDelay:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    .line 915
    iget-object v2, p0, Lde/telekom/epub/reader/ReaderPresenter;->readingTimeJournalHandler:Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 917
    :cond_1
    invoke-static {}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->getInstance()Lde/telekom/epub/skoti/utils/SkotiJournalLogger;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/DocumentInfo;->getSkotiStableBookId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, p1}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->getDelayedReadingTimeRunnable(Ljava/lang/String;Lde/telekom/epub/reader/model/Pagination;)Lde/telekom/epub/skoti/utils/SkotiJournalLogger$DelayedReadingTimeRunnable;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->handleReadingJournalDelay:Ljava/lang/Runnable;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 918
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v2, 0x1

    invoke-static {}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->getInstance()Lde/telekom/epub/skoti/utils/SkotiJournalLogger;

    move-result-object v3

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getWordCountEnd()I

    move-result v4

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getWordCountStart()I

    move-result v5

    sub-int/2addr v4, v5

    invoke-virtual {v3, v4}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->getWaitTimeForCount(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v2

    const-string v2, "showed page %s , delay till write to journal is: %s"

    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 919
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->readingTimeJournalHandler:Landroid/os/Handler;

    iget-object v2, p0, Lde/telekom/epub/reader/ReaderPresenter;->handleReadingJournalDelay:Ljava/lang/Runnable;

    invoke-static {}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->getInstance()Lde/telekom/epub/skoti/utils/SkotiJournalLogger;

    move-result-object v3

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getWordCountEnd()I

    move-result v4

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getWordCountStart()I

    move-result v5

    sub-int/2addr v4, v5

    invoke-virtual {v3, v4}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->getWaitTimeForCount(I)I

    move-result v3

    int-to-long v3, v3

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 921
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "update pagination in presenter to: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "_"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 922
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getWordCountStart()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "wordcount: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getWordCountStart()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getWordCountEnd()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_3
    const-string p1, ""

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    .line 921
    invoke-static {p1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4
    return-void
.end method

.method private updateSleepScreen()V
    .locals 4

    .line 868
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSleepScreenSetting()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 869
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/DocumentInfo;->getPkDeliverable()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Lde/telekom/epub/reader/model/DocumentInfo;J)V

    .line 870
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->onSleepScreenChanged(Landroid/content/Context;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public getDocumentInfo()Lde/telekom/epub/reader/model/DocumentInfo;
    .locals 2

    .line 901
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->currentOpenedPage:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/DocumentInfo;->setLastReadingPosition(Ljava/lang/String;)V

    .line 903
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->currentOpenedPage:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/DocumentInfo;->setCurrentDisplayedPageNumber(I)V

    .line 904
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    return-object v0
.end method

.method public handleActivityResult(ILandroid/content/Intent;)V
    .locals 1

    const/4 v0, 0x7

    if-eq p1, v0, :cond_2

    const/16 v0, 0xb

    if-eq p1, v0, :cond_1

    const/16 p2, 0xc

    if-eq p1, p2, :cond_0

    goto :goto_0

    .line 956
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/reader/ReaderPresenter;->handleFinish()V

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    const-string v0, "jump to page"

    .line 952
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 953
    iget-object p2, p0, Lde/telekom/epub/reader/ReaderPresenter;->pagingModeManager:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    invoke-virtual {p2, p1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->requestJumpToPage(I)V

    goto :goto_0

    .line 959
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->pagingModeManager:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    const-string v0, "JUMP_TO"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->requestJumpToCfi(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public handleFinish()V
    .locals 4

    .line 986
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->handleReadingJournalDelay:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 987
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->readingTimeJournalHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 989
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/DocumentInfo;->isSkotiContent()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 990
    invoke-static {}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->getInstance()Lde/telekom/epub/skoti/utils/SkotiJournalLogger;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->storeNewJournalData()V

    .line 992
    :cond_1
    invoke-static {}, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->disableDetector()V

    .line 993
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->shouldShowFinishedReadingDialog()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/DocumentInfo;->isSkotiContent()Z

    move-result v0

    if-nez v0, :cond_2

    .line 994
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    .line 995
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->contentView:Lde/telekom/epub/reader/IContentLayerHandler;

    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    invoke-virtual {p0}, Lde/telekom/epub/reader/ReaderPresenter;->getDocumentInfo()Lde/telekom/epub/reader/model/DocumentInfo;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/DocumentInfo;->getPkDeliverable()J

    move-result-wide v2

    invoke-direct {p0, v1, v2, v3}, Lde/telekom/epub/reader/ReaderPresenter;->getFinishedReadingDialog(Landroid/content/Context;J)Landroid/app/Dialog;

    move-result-object v1

    invoke-interface {v0, v1}, Lde/telekom/epub/reader/IContentLayerHandler;->showDialog(Landroid/app/Dialog;)V

    goto :goto_0

    .line 997
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->pagingModeManager:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    if-eqz v0, :cond_3

    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->engine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    if-eqz v1, :cond_3

    .line 998
    new-instance v1, Lde/telekom/epub/reader/ReaderPresenter$13;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/ReaderPresenter$13;-><init>(Lde/telekom/epub/reader/ReaderPresenter;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->onReadingFinished(Lde/telekom/epub/reader/ReaderPresenter$OnFinishedCleanup;)V

    goto :goto_0

    .line 1005
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->contentView:Lde/telekom/epub/reader/IContentLayerHandler;

    invoke-interface {v0}, Lde/telekom/epub/reader/IContentLayerHandler;->endActivity()V

    .line 1008
    :goto_0
    invoke-static {}, Lde/telekom/epub/reader/BackendSyncUtil;->getInstance()Lde/telekom/epub/reader/BackendSyncUtil;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/BackendSyncUtil;->disposeAll()V

    return-void
.end method

.method public handleKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 5

    .line 239
    invoke-static {}, Lde/telekom/epub/reader/touch/Tap2FlipTochUtility;->shouldBeRegistered()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    invoke-static {p1}, Lde/telekom/epub/reader/touch/Tap2FlipTochUtility;->isTap2FlipEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 240
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->contentView:Lde/telekom/epub/reader/IContentLayerHandler;

    invoke-interface {p1}, Lde/telekom/epub/reader/IContentLayerHandler;->getContentView()Landroid/view/View;

    move-result-object p1

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPresLeftHandMode()Z

    move-result v0

    xor-int/2addr v0, v2

    invoke-static {v2, v0}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getMotionEvent(ZZ)Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 241
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->contentView:Lde/telekom/epub/reader/IContentLayerHandler;

    invoke-interface {p1}, Lde/telekom/epub/reader/IContentLayerHandler;->getContentView()Landroid/view/View;

    move-result-object p1

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPresLeftHandMode()Z

    move-result v0

    xor-int/2addr v0, v2

    invoke-static {v1, v0}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getMotionEvent(ZZ)Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    return v2

    .line 245
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v3, 0x3

    if-eq v0, v3, :cond_1

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v4, 0x4

    if-ne v0, v4, :cond_2

    :cond_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v2, :cond_2

    .line 246
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefHomeButtonSettingReader()I

    move-result p1

    if-eq p1, v3, :cond_3

    .line 247
    invoke-virtual {p0}, Lde/telekom/epub/reader/ReaderPresenter;->handleFinish()V

    return v2

    .line 250
    :cond_2
    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->detectLightGesture(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 251
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->contentView:Lde/telekom/epub/reader/IContentLayerHandler;

    invoke-interface {p1}, Lde/telekom/epub/reader/IContentLayerHandler;->showLightSettings()V

    return v2

    :cond_3
    return v1
.end method

.method public handleNewOrientationDialogClicked(I)V
    .locals 3

    .line 978
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Lde/telekom/epub/rotation/SensorOrientationManager;->acceptTurn(Landroid/content/Context;IZ)V

    .line 979
    new-instance v0, Lde/telekom/epub/reader/model/ViewingConfig;

    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->engine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-interface {v1}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getViewingSettingsHandler()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$ViewingSettingsHandler;

    move-result-object v1

    invoke-interface {v1}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$ViewingSettingsHandler;->getViewingConfig()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v1

    invoke-direct {v0, v1}, Lde/telekom/epub/reader/model/ViewingConfig;-><init>(Lde/telekom/epub/reader/model/ViewingConfig;)V

    .line 980
    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/model/ViewingConfig;->setOrientation(I)V

    .line 981
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->contentView:Lde/telekom/epub/reader/IContentLayerHandler;

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/IContentLayerHandler;->updateMenuViewingConfig(Lde/telekom/epub/reader/model/ViewingConfig;)V

    .line 982
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/ReaderPresenter;->handleOnNewRenderingConfig(Lde/telekom/epub/reader/model/ViewingConfig;)V

    return-void
.end method

.method public handleOnCreation()V
    .locals 13

    .line 507
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/DocumentInfo;->getStoredViewingConfigFromBook()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v8

    const/4 v0, 0x1

    .line 508
    invoke-virtual {v8, v0}, Lde/telekom/epub/reader/model/ViewingConfig;->setOrientation(I)V

    .line 510
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->handlePleaseWaitDialog()V

    .line 511
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->contentView:Lde/telekom/epub/reader/IContentLayerHandler;

    invoke-interface {v1}, Lde/telekom/epub/reader/IContentLayerHandler;->initContentArea()V

    .line 512
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->contentView:Lde/telekom/epub/reader/IContentLayerHandler;

    invoke-static {}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->getInstance()Lde/telekom/epub/utils/QuicklyOpenedBookFaker;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v3}, Lde/telekom/epub/reader/model/DocumentInfo;->getCoverUrl()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v4}, Lde/telekom/epub/reader/model/DocumentInfo;->getEncryptionType()Lde/telekom/epub/reader/model/EncryptionType;

    move-result-object v4

    sget-object v5, Lde/telekom/epub/reader/model/EncryptionType;->LCP:Lde/telekom/epub/reader/model/EncryptionType;

    if-ne v4, v5, :cond_0

    sget-object v4, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    invoke-virtual {v4}, Lde/telekom/epub/business/types/PublishingType;->getIntValue()I

    move-result v4

    goto :goto_0

    :cond_0
    iget-object v4, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v4}, Lde/telekom/epub/reader/model/DocumentInfo;->getDocumentPublishingType()I

    move-result v4

    :goto_0
    invoke-virtual {v2, v3, v4}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->getCoverFromCoverUrl(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v2

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Lde/telekom/epub/reader/IContentLayerHandler;->onUpdateContentLayer(Landroid/graphics/Bitmap;Ljava/lang/String;)V

    .line 513
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->contentView:Lde/telekom/epub/reader/IContentLayerHandler;

    invoke-interface {v1}, Lde/telekom/epub/reader/IContentLayerHandler;->initTouchArea()V

    .line 514
    invoke-static {}, Lde/telekom/epub/utils/Benchmarker;->setOpenBookStart()V

    .line 515
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/DocumentInfo;->getBookTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/DocumentInfo;->getDeliverableIdSanitized()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/utils/Benchmarker;->setBookInfo(Ljava/lang/String;)V

    .line 518
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/DocumentInfo;->isSkotiContent()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 519
    invoke-direct {p0, v8}, Lde/telekom/epub/reader/ReaderPresenter;->initializeEngineForSkoti(Lde/telekom/epub/reader/model/ViewingConfig;)V

    .line 520
    iput-boolean v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->dogearsEnabled:Z

    goto/16 :goto_2

    .line 522
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/DocumentInfo;->getEncryptionType()Lde/telekom/epub/reader/model/EncryptionType;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/reader/model/EncryptionType;->KOBO_ENCRYPTED:Lde/telekom/epub/reader/model/EncryptionType;

    if-ne v1, v2, :cond_2

    .line 523
    invoke-direct {p0, v8}, Lde/telekom/epub/reader/ReaderPresenter;->initializeEngineForKdrm(Lde/telekom/epub/reader/model/ViewingConfig;)V

    goto :goto_2

    .line 525
    :cond_2
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/DocumentInfo;->getEncryptionType()Lde/telekom/epub/reader/model/EncryptionType;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/reader/model/EncryptionType;->LCP:Lde/telekom/epub/reader/model/EncryptionType;

    if-ne v1, v2, :cond_3

    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->engineType:Lde/telekom/epub/application/Globals$ReaderEngines;

    sget-object v2, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_TENG:Lde/telekom/epub/application/Globals$ReaderEngines;

    if-ne v1, v2, :cond_3

    .line 526
    invoke-direct {p0, v8}, Lde/telekom/epub/reader/ReaderPresenter;->initializeEngineForLcpStandalone(Lde/telekom/epub/reader/model/ViewingConfig;)V

    .line 527
    iput-boolean v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->dogearsEnabled:Z

    goto :goto_2

    .line 530
    :cond_3
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->engine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v2

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v3

    iget-object v4, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v4}, Lde/telekom/epub/reader/model/DocumentInfo;->getContentPath()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lde/telekom/epub/reader/ReaderPresenter;->currentOpenedPage:Lde/telekom/epub/reader/model/Pagination;

    iget-object v6, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    .line 531
    invoke-virtual {v6}, Lde/telekom/epub/reader/model/DocumentInfo;->getEncryptionType()Lde/telekom/epub/reader/model/EncryptionType;

    move-result-object v6

    new-instance v7, Lde/telekom/epub/reader/model/Crypto;

    iget-object v9, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v9}, Lde/telekom/epub/reader/model/DocumentInfo;->getCf1()Ljava/lang/String;

    move-result-object v9

    iget-object v10, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v10}, Lde/telekom/epub/reader/model/DocumentInfo;->getCf2()Ljava/lang/String;

    move-result-object v10

    iget-object v11, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    .line 532
    invoke-virtual {v11}, Lde/telekom/epub/reader/model/DocumentInfo;->getIv()[B

    move-result-object v11

    iget-object v12, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v12}, Lde/telekom/epub/reader/model/DocumentInfo;->getPassword()[B

    move-result-object v12

    invoke-direct {v7, v9, v10, v11, v12}, Lde/telekom/epub/reader/model/Crypto;-><init>(Ljava/lang/String;Ljava/lang/String;[B[B)V

    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->getOnInitCompleteListener()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;

    move-result-object v9

    iget-object v10, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    iget-object v11, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    .line 533
    invoke-virtual {v11}, Lde/telekom/epub/reader/model/DocumentInfo;->getPkDeliverable()J

    move-result-wide v11

    invoke-static {v10, v11, v12}, Lde/telekom/epub/utils/DogearUtil;->getPublicationDogearCfis(Landroid/content/Context;J)Ljava/util/List;

    move-result-object v10

    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->getDogearHandler()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;

    move-result-object v11

    .line 530
    invoke-interface/range {v1 .. v11}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->initialize(IILjava/lang/String;Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/model/EncryptionType;Lde/telekom/epub/reader/model/Crypto;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;Ljava/util/List;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;)V

    .line 534
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->engineType:Lde/telekom/epub/application/Globals$ReaderEngines;

    sget-object v2, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_TENG:Lde/telekom/epub/application/Globals$ReaderEngines;

    if-ne v1, v2, :cond_4

    goto :goto_1

    :cond_4
    const/4 v0, 0x0

    :goto_1
    iput-boolean v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->dogearsEnabled:Z

    .line 536
    :goto_2
    invoke-static {}, Lde/telekom/epub/debug/EnvironmentConstants;->isADebugEnv()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 537
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->engine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-interface {v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->enableDebugMode()V

    :cond_5
    return-void
.end method

.method public handleOnDestruction()V
    .locals 1

    .line 891
    invoke-static {}, Lde/telekom/epub/utils/Benchmarker;->endBenchmark()V

    .line 892
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->engine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-interface {v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->destroy()V

    const/4 v0, 0x0

    .line 893
    iput-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    .line 894
    iput-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->contentView:Lde/telekom/epub/reader/IContentLayerHandler;

    .line 895
    iput-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->rotatableView:Lde/telekom/epub/reader/IContentLayerHandler$RotatableView;

    .line 896
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->destroyLightDialog()V

    .line 897
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->destroyLightToggleToast()V

    return-void
.end method

.method public handleOnKeyUp(I)Z
    .locals 1

    const/4 v0, 0x4

    if-ne v0, p1, :cond_1

    .line 941
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefHomeButtonSettingReader()I

    move-result p1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    .line 942
    invoke-virtual {p0}, Lde/telekom/epub/reader/ReaderPresenter;->handleFinish()V

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public handleOnNewRenderingConfig(Lde/telekom/epub/reader/model/ViewingConfig;)V
    .locals 5

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 268
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "handleOnNewRenderingConfig: %s "

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 269
    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->pagingModeManager:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    if-nez v1, :cond_0

    return-void

    .line 272
    :cond_0
    new-instance v1, Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-direct {v1, p1}, Lde/telekom/epub/reader/model/ViewingConfig;-><init>(Lde/telekom/epub/reader/model/ViewingConfig;)V

    .line 274
    iget-object v2, p0, Lde/telekom/epub/reader/ReaderPresenter;->engine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-interface {v2}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getViewingSettingsHandler()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$ViewingSettingsHandler;

    move-result-object v2

    invoke-interface {v2}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$ViewingSettingsHandler;->getViewingConfig()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/ViewingConfig;->getOrientation()I

    move-result v2

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/ViewingConfig;->getOrientation()I

    move-result v4

    if-eq v2, v4, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 276
    :goto_0
    iget-object v2, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v2, v1}, Lde/telekom/epub/reader/model/DocumentInfo;->storeViewingConfigForBook(Lde/telekom/epub/reader/model/ViewingConfig;)V

    .line 278
    iget-object v2, p0, Lde/telekom/epub/reader/ReaderPresenter;->pagingModeManager:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    new-instance v3, Lde/telekom/epub/reader/ReaderPresenter$2;

    invoke-direct {v3, p0, v0, v1, p1}, Lde/telekom/epub/reader/ReaderPresenter$2;-><init>(Lde/telekom/epub/reader/ReaderPresenter;ZLde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/model/ViewingConfig;)V

    invoke-virtual {v2, v1, v3}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->informViewerSettingsChange(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;)V

    return-void
.end method

.method public handleOnPause()V
    .locals 4

    .line 968
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {p0}, Lde/telekom/epub/reader/ReaderPresenter;->getDocumentInfo()Lde/telekom/epub/reader/model/DocumentInfo;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/reader/ReaderPresenter;->documentInfo:Lde/telekom/epub/reader/model/DocumentInfo;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/DocumentInfo;->getPkDeliverable()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lde/telekom/epub/persistence/db/DbHelper;->updateDeliverable(Lde/telekom/epub/reader/model/DocumentInfo;J)V

    .line 969
    invoke-static {}, Lde/telekom/epub/reader/BackendSyncUtil;->getInstance()Lde/telekom/epub/reader/BackendSyncUtil;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/BackendSyncUtil;->fireSyncToThatBackend(Landroid/content/Context;)V

    .line 970
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->contentView:Lde/telekom/epub/reader/IContentLayerHandler;

    invoke-interface {v0}, Lde/telekom/epub/reader/IContentLayerHandler;->unInitAutomaticRotation()V

    .line 971
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->unregisterReceivers()V

    .line 972
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->disable2Stepssuspend(Landroid/content/Context;)V

    .line 973
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    return-void
.end method

.method public handleOnResume()V
    .locals 3

    .line 432
    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasAutoRotate()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 433
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->contentView:Lde/telekom/epub/reader/IContentLayerHandler;

    invoke-interface {v0}, Lde/telekom/epub/reader/IContentLayerHandler;->initAutomaticRotation()V

    .line 435
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->registerOnOffReceiver()V

    .line 436
    new-instance v0, Lde/telekom/epub/reader/ReaderPresenter$5;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/ReaderPresenter$5;-><init>(Lde/telekom/epub/reader/ReaderPresenter;)V

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.UMS_CONNECTED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/reader/ReaderPresenter;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 442
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->registerPowerOffButtonReceiver()V

    .line 443
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->registerRefreshReceiver()V

    .line 444
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->registerToggleLightReceiver()V

    return-void
.end method

.method public handleRecommendationClicked(Lde/telekom/epub/reader/model/Recommendation;)V
    .locals 1

    .line 500
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->contentView:Lde/telekom/epub/reader/IContentLayerHandler;

    invoke-interface {v0}, Lde/telekom/epub/reader/IContentLayerHandler;->endActivity()V

    .line 501
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Recommendation;->getLink()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/ui/utils/ActivitySwitcher;->startShop(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public handleToggleDogearButtonPress()V
    .locals 2

    .line 351
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->engine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-interface {v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->isFinishedInitialzing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->dogearInProgress:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->dogearsEnabled:Z

    if-eqz v0, :cond_0

    .line 352
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->pagingModeManager:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 353
    iput-boolean v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->dogearInProgress:Z

    .line 354
    new-instance v1, Lde/telekom/epub/reader/ReaderPresenter$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/ReaderPresenter$3;-><init>(Lde/telekom/epub/reader/ReaderPresenter;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->stopAllPagingModesAsync(Lde/telekom/epub/reader/paging_mode_manager/mode/IMode$OnTerminationFinished;)V

    :cond_0
    return-void
.end method

.method public handleTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 173
    invoke-static {p1}, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->detectLightGesture(Landroid/view/MotionEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 176
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eqz v0, :cond_7

    if-eq v0, v1, :cond_5

    const/4 v2, 0x2

    if-eq v0, v2, :cond_4

    const/4 p1, 0x5

    if-eq v0, p1, :cond_3

    const/4 p1, 0x6

    if-eq v0, p1, :cond_1

    goto/16 :goto_0

    .line 202
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->mode:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    sget-object v0, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;->PINCH_ZOOM:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    if-ne p1, v0, :cond_2

    .line 203
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->pinchZoomReady()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 204
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->pinchZoomController:Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;

    invoke-virtual {p1}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->handleScaleEnd()V

    .line 207
    :cond_2
    sget-object p1, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;->NONE:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->mode:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    goto :goto_0

    .line 184
    :cond_3
    sget-object p1, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;->DOWN_2_FINGER:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->mode:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    .line 185
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->pinchZoomReady()Z

    move-result p1

    if-eqz p1, :cond_8

    .line 186
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->pagingModeManager:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager;->isReady()Z

    move-result p1

    if-eqz p1, :cond_8

    .line 187
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->pinchZoomController:Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;

    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->engine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-interface {v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getViewingSettingsHandler()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$ViewingSettingsHandler;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$ViewingSettingsHandler;->getViewingConfig()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontSize()F

    move-result v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->setCurrentFontSize(F)V

    .line 188
    sget-object p1, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;->PINCH_ZOOM:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->mode:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    goto :goto_0

    .line 194
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->mode:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    sget-object v2, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;->PINCH_ZOOM:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    if-ne v0, v2, :cond_8

    .line 195
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderPresenter;->pinchZoomReady()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 196
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->pinchZoomController:Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->handleScaleMove(Landroid/view/MotionEvent;)V

    goto :goto_0

    .line 211
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->mode:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    sget-object v2, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;->DOWN_1_FINGER:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    if-ne v0, v2, :cond_6

    .line 212
    iget v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->downX:F

    iget v2, p0, Lde/telekom/epub/reader/ReaderPresenter;->downY:F

    invoke-static {p1, v0, v2}, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->processMotionEvent(Landroid/view/MotionEvent;FF)Lde/telekom/epub/reader/touch/ReaderTouchEvent;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/reader/ReaderPresenter;->handleReaderTouchEvent(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)V

    .line 214
    :cond_6
    sget-object p1, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;->NONE:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->mode:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    goto :goto_0

    .line 178
    :cond_7
    sget-object v0, Lde/telekom/epub/reader/ReaderPresenter$GestureMode;->DOWN_1_FINGER:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    iput-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->mode:Lde/telekom/epub/reader/ReaderPresenter$GestureMode;

    .line 179
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->downX:F

    .line 180
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->downY:F

    :cond_8
    :goto_0
    return v1
.end method

.method public informOrientationChange(I)V
    .locals 1

    .line 1089
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->inBookLightSettingsDialog:Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;

    if-eqz v0, :cond_0

    .line 1090
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->handleOrientation(I)V

    :cond_0
    return-void
.end method

.method protected showInBookLightDialog()V
    .locals 3

    .line 1095
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_FRONTLIGHT_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1096
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    .line 1097
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->inBookLightSettingsDialog:Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;

    if-nez v0, :cond_0

    .line 1098
    new-instance v0, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;

    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter;->context:Landroid/content/Context;

    move-object v2, v1

    check-cast v2, Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getRequestedOrientation()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->inBookLightSettingsDialog:Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;

    .line 1100
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->inBookLightSettingsDialog:Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;

    invoke-virtual {v0}, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->isShowing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1101
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->inBookLightSettingsDialog:Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;

    invoke-virtual {v0}, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->show()V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "showInBookLightDialog() was skipped because dialog is already shown!"

    .line 1103
    invoke-static {v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public showLightToggleToast(Landroid/content/Context;Z)V
    .locals 1

    .line 1109
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->inBookLightSettingsDialog:Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/lightSettings/DialogInBookLightSettings;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1112
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->toggleLightToast:Lde/telekom/epub/ui/lightSettings/ToggleLightToast;

    if-nez v0, :cond_1

    .line 1113
    new-instance v0, Lde/telekom/epub/ui/lightSettings/ToggleLightToast;

    invoke-direct {v0, p1}, Lde/telekom/epub/ui/lightSettings/ToggleLightToast;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter;->toggleLightToast:Lde/telekom/epub/ui/lightSettings/ToggleLightToast;

    .line 1115
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->toggleLightToast:Lde/telekom/epub/ui/lightSettings/ToggleLightToast;

    invoke-virtual {p1}, Lde/telekom/epub/ui/lightSettings/ToggleLightToast;->isShown()Z

    move-result p1

    if-nez p1, :cond_3

    if-eqz p2, :cond_2

    .line 1117
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->toggleLightToast:Lde/telekom/epub/ui/lightSettings/ToggleLightToast;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/lightSettings/ToggleLightToast;->show(Z)V

    goto :goto_0

    .line 1119
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter;->toggleLightToast:Lde/telekom/epub/ui/lightSettings/ToggleLightToast;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/lightSettings/ToggleLightToast;->show(Z)V

    :cond_3
    :goto_0
    return-void
.end method
