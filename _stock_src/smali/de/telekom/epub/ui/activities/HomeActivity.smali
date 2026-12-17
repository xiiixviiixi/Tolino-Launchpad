.class public Lde/telekom/epub/ui/activities/HomeActivity;
.super Lde/telekom/epub/ui/activities/BasicContentActivity;
.source "HomeActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/HomeActivity$ContextMenuButtonListenerImpl;,
        Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener;,
        Lde/telekom/epub/ui/activities/HomeActivity$RecommendationAreaAsyncTask;,
        Lde/telekom/epub/ui/activities/HomeActivity$OnAfterAppInitializedListener;,
        Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;,
        Lde/telekom/epub/ui/activities/HomeActivity$DeliverableClickListener;,
        Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;,
        Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;,
        Lde/telekom/epub/ui/activities/HomeActivity$DeliverableContextMenuLongClickListener;
    }
.end annotation


# static fields
.field public static final INTENT_EXTRA_AFTER_GUIDED_TOUR_WAS_RUN:Ljava/lang/String; = "de.telekom.epub.ui.activities.HomeActivity.GUIDED_TOUR_WAS_RUN"

.field private static final INTERVAL_DICTIONARY_CHECK_TIMESTAMP:J = 0x337f9800L

.field private static final INTERVAL_SYNC_TIMESTAMP:J = 0x36ee80L

.field private static final RESET_DELTA_MILLIS:J = 0x249f00L

.field private static final TAG:Ljava/lang/String;

.field public static final bariolTypeFace:Landroid/graphics/Typeface;

.field private static mLogoImageFailover:Landroid/graphics/Bitmap;


# instance fields
.field private activationArea:Landroid/view/ViewGroup;

.field private activationAreaContainerBulletPoints:Landroid/widget/LinearLayout;

.field private appAreaCovers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/views/GridCoverImageView;",
            ">;"
        }
    .end annotation
.end field

.field private appAreaEmptyView:Landroid/widget/RelativeLayout;

.field private appAreaFinishedMark:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private appAreaFirstPart:Landroid/view/ViewGroup;

.field private appAreaProgressBar:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/ProgressBar;",
            ">;"
        }
    .end annotation
.end field

.field private appAreaSecondPart:Landroid/widget/RelativeLayout;

.field private final buttonClickListener:Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;

.field private controllerAppSetup:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

.field private hotelModeImageView:Landroid/widget/ImageView;

.field private final imageProvider:Lde/telekom/epub/provider/CoverImageProvider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lde/telekom/epub/provider/CoverImageProvider<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private indexStartDisplayRecommendations:I

.field private initializeListener:Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;

.field private isHomeScreen:Z

.field private isSwitchedToAddLocalFilesActivity:Z

.field private lastReadPageCount:Landroid/widget/TextView;

.field private lastReadPageCountArea:Landroid/view/ViewGroup;

.field private lastReadPageCountDefault:Landroid/widget/TextView;

.field private lastResetCallMillis:J

.field private libraryButton:Landroid/widget/LinearLayout;

.field private libraryButtonEmptyArea:Landroid/widget/LinearLayout;

.field locked:Z

.field private loginButton:Landroid/widget/Button;

.field private menuButton:Landroid/view/View;

.field private paginationDotsContainer:Landroidx/appcompat/widget/LinearLayoutCompat;

.field private progressBarMarginRightWithoutHook:I

.field private promptLogin:Z

.field private recommendationArea:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

.field private recommendationAreaCovers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/views/GridCoverImageView;",
            ">;"
        }
    .end annotation
.end field

.field private recommendationAreaResellerLogo:Landroid/widget/ImageView;

.field private recommendationAreaResellerName:Landroid/widget/TextView;

.field private searchButton:Landroid/view/View;

.field private shopButton:Landroid/widget/LinearLayout;

.field private shopRecommendations:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanRecommendation;",
            ">;"
        }
    .end annotation
.end field

.field private shopTextView:Landroid/widget/TextView;

.field private toTheLibTextView:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 439
    const-class v0, Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/HomeActivity;->TAG:Ljava/lang/String;

    const-string v0, "/system/fonts/Bariol-Bold.ttf"

    .line 472
    invoke-static {v0}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/HomeActivity;->bariolTypeFace:Landroid/graphics/Typeface;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 99
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;-><init>()V

    .line 448
    new-instance v0, Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;Lde/telekom/epub/ui/activities/HomeActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->buttonClickListener:Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;

    .line 449
    new-instance v0, Lde/telekom/epub/provider/CoverImageProvider;

    invoke-direct {v0}, Lde/telekom/epub/provider/CoverImageProvider;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    const/4 v0, 0x0

    .line 450
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->isHomeScreen:Z

    .line 451
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->isSwitchedToAddLocalFilesActivity:Z

    .line 468
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f060073

    .line 469
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p0, Lde/telekom/epub/ui/activities/HomeActivity;->progressBarMarginRightWithoutHook:I

    .line 478
    iput v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->indexStartDisplayRecommendations:I

    .line 479
    iput-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->shopRecommendations:Ljava/util/List;

    .line 480
    iput-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->hotelModeImageView:Landroid/widget/ImageView;

    .line 481
    iput-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->controllerAppSetup:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    .line 724
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->locked:Z

    const-wide/16 v0, 0x0

    .line 1217
    iput-wide v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->lastResetCallMillis:J

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/HomeActivity;Ljava/util/List;)V
    .locals 0

    .line 99
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity;->initLibraryCovers(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/HomeActivity;)Landroid/view/ViewGroup;
    .locals 0

    .line 99
    iget-object p0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaFirstPart:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/activities/HomeActivity;)Z
    .locals 0

    .line 99
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->promptLogin:Z

    return p0
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/activities/HomeActivity;)Landroid/widget/Button;
    .locals 0

    .line 99
    iget-object p0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->loginButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$1200()Ljava/lang/String;
    .locals 1

    .line 99
    sget-object v0, Lde/telekom/epub/ui/activities/HomeActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/activities/HomeActivity;)Landroid/widget/TextView;
    .locals 0

    .line 99
    iget-object p0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationAreaResellerName:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/activities/HomeActivity;)Landroid/widget/ImageView;
    .locals 0

    .line 99
    iget-object p0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationAreaResellerLogo:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/activities/HomeActivity;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 99
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity;->showShopLogo(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/activities/HomeActivity;)V
    .locals 0

    .line 99
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->initAllViews()V

    return-void
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/activities/HomeActivity;)V
    .locals 0

    .line 99
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->startLogin()V

    return-void
.end method

.method static synthetic access$1802(Lde/telekom/epub/ui/activities/HomeActivity;I)I
    .locals 0

    .line 99
    iput p1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->indexStartDisplayRecommendations:I

    return p1
.end method

.method static synthetic access$1900(Lde/telekom/epub/ui/activities/HomeActivity;)Ljava/util/List;
    .locals 0

    .line 99
    iget-object p0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->shopRecommendations:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1902(Lde/telekom/epub/ui/activities/HomeActivity;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 99
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->shopRecommendations:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/HomeActivity;)Landroid/widget/RelativeLayout;
    .locals 0

    .line 99
    iget-object p0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaSecondPart:Landroid/widget/RelativeLayout;

    return-object p0
.end method

.method static synthetic access$2000(Lde/telekom/epub/ui/activities/HomeActivity;)V
    .locals 0

    .line 99
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->showRecommendations()V

    return-void
.end method

.method static synthetic access$2400(Lde/telekom/epub/ui/activities/HomeActivity;Z)V
    .locals 0

    .line 99
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationsNavigateTo(Z)V

    return-void
.end method

.method static synthetic access$2700(Lde/telekom/epub/ui/activities/HomeActivity;)Lde/telekom/epub/ui/controller/ControllerApplicationSetup;
    .locals 0

    .line 99
    iget-object p0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->controllerAppSetup:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    return-object p0
.end method

.method static synthetic access$2702(Lde/telekom/epub/ui/activities/HomeActivity;Lde/telekom/epub/ui/controller/ControllerApplicationSetup;)Lde/telekom/epub/ui/controller/ControllerApplicationSetup;
    .locals 0

    .line 99
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->controllerAppSetup:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    return-object p1
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/HomeActivity;)Landroid/widget/RelativeLayout;
    .locals 0

    .line 99
    iget-object p0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaEmptyView:Landroid/widget/RelativeLayout;

    return-object p0
.end method

.method static synthetic access$3100(Lde/telekom/epub/ui/activities/HomeActivity;)Z
    .locals 0

    .line 99
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->triggerLockedUsbConnection()Z

    move-result p0

    return p0
.end method

.method static synthetic access$3200(Lde/telekom/epub/ui/activities/HomeActivity;)Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;
    .locals 0

    .line 99
    iget-object p0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->initializeListener:Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;

    return-object p0
.end method

.method static synthetic access$3300(Lde/telekom/epub/ui/activities/HomeActivity;)V
    .locals 0

    .line 99
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->showGridCoverImageViewsAfterAppInitialization()V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/HomeActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 99
    iget-object p0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->libraryButton:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/HomeActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 99
    iget-object p0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->libraryButtonEmptyArea:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/HomeActivity;)V
    .locals 0

    .line 99
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->startLibraryCollection()V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/HomeActivity;)Landroid/view/View;
    .locals 0

    .line 99
    iget-object p0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->menuButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/HomeActivity;)Landroid/view/View;
    .locals 0

    .line 99
    iget-object p0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->searchButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/HomeActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 99
    iget-object p0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->shopButton:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method private checkAppUpdateAvailability()V
    .locals 7

    .line 506
    new-instance v4, Lde/telekom/epub/ui/activities/HomeActivity$1;

    invoke-direct {v4, p0}, Lde/telekom/epub/ui/activities/HomeActivity$1;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;)V

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/ui/activities/HomeActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    return-void
.end method

.method private cleanUpStaleData()V
    .locals 6

    .line 527
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_SD_CARD_SLOT_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 528
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 529
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    .line 530
    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefHomeScreenMetadataCleanup()J

    move-result-wide v2

    const-wide v4, 0x3ae6bc400L

    add-long/2addr v2, v4

    cmp-long v4, v2, v0

    if-gez v4, :cond_0

    .line 532
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v2

    .line 533
    new-instance v3, Lde/telekom/epub/business/commands/backend/CommandCleanUpLocalUserContent;

    invoke-direct {v3}, Lde/telekom/epub/business/commands/backend/CommandCleanUpLocalUserContent;-><init>()V

    const/4 v4, 0x0

    const/4 v5, 0x1

    .line 534
    invoke-virtual {v2, v3, v4, v5}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 535
    invoke-virtual {v2}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    .line 536
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefHomescreenMetadataCleanupTimestamp(J)V

    :cond_0
    return-void
.end method

.method private dictionaryTimestampCheck()Z
    .locals 7

    .line 543
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 544
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    .line 545
    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefHomescreenDictionaryCheckTimestamp()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-eqz v6, :cond_1

    const-wide/32 v4, 0x337f9800

    add-long/2addr v2, v4

    cmp-long v4, v2, v0

    if-gez v4, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method private doCyclicalChecks()V
    .locals 3

    .line 1267
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->isConfigLoaded:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 1268
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->syncTimestampCheck()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1269
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result v0

    .line 1270
    new-instance v2, Lde/telekom/epub/ui/activities/HomeActivity$11;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/HomeActivity$11;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;)V

    invoke-virtual {p0, v0, v2}, Lde/telekom/epub/ui/activities/HomeActivity;->sync(ZLjava/lang/Runnable;)V

    .line 1278
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->dictionaryTimestampCheck()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1279
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    .line 1280
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefDictionaryRefreshFromBackend()Z

    move-result v0

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->checkDictionaryUpdate(ZZ)V

    :cond_1
    const/4 v0, 0x0

    .line 1283
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->updateTimestampCheck(Z)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1284
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->isConfigLoaded:Z

    if-eqz v0, :cond_3

    .line 1285
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->checkAppUpdateAvailability()V

    goto :goto_0

    .line 1288
    :cond_2
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/HomeActivity;->alertOptionalUpdateIfAvailable(Z)Z

    .line 1290
    :cond_3
    :goto_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->cleanUpStaleData()V

    return-void
.end method

.method private drawDotPagination(II)V
    .locals 10

    .line 593
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->paginationDotsContainer:Landroidx/appcompat/widget/LinearLayoutCompat;

    invoke-virtual {v0}, Landroidx/appcompat/widget/LinearLayoutCompat;->removeAllViews()V

    const/4 v0, 0x1

    :goto_0
    add-int/lit8 v1, p2, 0x1

    if-ge v0, v1, :cond_2

    .line 595
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 596
    new-instance v8, Landroid/widget/ImageView;

    invoke-direct {v8, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x8

    .line 597
    invoke-static {p0, v2}, Lde/telekom/epub/utils/UtilsDeviceInfo;->transformDpToPx(Landroid/content/Context;I)I

    move-result v9

    .line 598
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v2, v9, v9}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    if-ne v0, p1, :cond_0

    const v3, 0x7f07013c

    goto :goto_1

    :cond_0
    const v3, 0x7f07013b

    .line 599
    :goto_1
    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 600
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const v3, 0x7f07013d

    .line 601
    invoke-virtual {v8, v3}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 602
    invoke-virtual {v8, v2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, v1

    move v6, v9

    .line 603
    invoke-direct/range {v2 .. v7}, Lde/telekom/epub/ui/activities/HomeActivity;->setMargins(Landroid/view/View;IIII)V

    move-object v3, v8

    .line 604
    invoke-direct/range {v2 .. v7}, Lde/telekom/epub/ui/activities/HomeActivity;->setMargins(Landroid/view/View;IIII)V

    .line 605
    iget-object v2, p0, Lde/telekom/epub/ui/activities/HomeActivity;->paginationDotsContainer:Landroidx/appcompat/widget/LinearLayoutCompat;

    invoke-virtual {v2, v1}, Landroidx/appcompat/widget/LinearLayoutCompat;->addView(Landroid/view/View;)V

    if-ge v0, p2, :cond_1

    .line 607
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->paginationDotsContainer:Landroidx/appcompat/widget/LinearLayoutCompat;

    invoke-virtual {v1, v8}, Landroidx/appcompat/widget/LinearLayoutCompat;->addView(Landroid/view/View;)V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private findCommonViews()V
    .locals 0

    .line 719
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->findHeaderViews()V

    .line 720
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->findLibraryAreaViews()V

    .line 721
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->findShopAreaViews()V

    return-void
.end method

.method private findHeaderViews()V
    .locals 2

    const v0, 0x7f080377

    .line 727
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->loginButton:Landroid/widget/Button;

    const v0, 0x7f08037a

    .line 728
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->menuButton:Landroid/view/View;

    const v0, 0x7f080378

    .line 729
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->searchButton:Landroid/view/View;

    .line 731
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060108

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    .line 733
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->menuButton:Landroid/view/View;

    invoke-static {v1, v0, v0, v0, v0}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/view/View;IIII)V

    .line 735
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->searchButton:Landroid/view/View;

    invoke-static {v1, v0, v0, v0, v0}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/view/View;IIII)V

    return-void
.end method

.method private findLibraryAreaViews()V
    .locals 4

    const v0, 0x7f080364

    .line 669
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    .line 670
    new-instance v1, Lde/telekom/epub/ui/activities/HomeActivity$5;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/HomeActivity$5;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->setSwipeGestureDetectedListener(Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;)V

    const v1, 0x7f080363

    .line 684
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaFirstPart:Landroid/view/ViewGroup;

    const v1, 0x7f08036e

    .line 685
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaSecondPart:Landroid/widget/RelativeLayout;

    const v1, 0x7f08035e

    .line 686
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaEmptyView:Landroid/widget/RelativeLayout;

    .line 688
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaFirstPart:Landroid/view/ViewGroup;

    const v2, 0x7f080369

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->lastReadPageCount:Landroid/widget/TextView;

    .line 689
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaFirstPart:Landroid/view/ViewGroup;

    const v2, 0x7f08036b

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->lastReadPageCountDefault:Landroid/widget/TextView;

    .line 690
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaFirstPart:Landroid/view/ViewGroup;

    const v2, 0x7f080368

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->lastReadPageCountArea:Landroid/view/ViewGroup;

    .line 692
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaCovers:Ljava/util/List;

    .line 693
    iget-object v2, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaFirstPart:Landroid/view/ViewGroup;

    const v3, 0x7f080367

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 694
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaCovers:Ljava/util/List;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaSecondPart:Landroid/widget/RelativeLayout;

    const v3, 0x7f080362

    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 695
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaCovers:Ljava/util/List;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaSecondPart:Landroid/widget/RelativeLayout;

    const v3, 0x7f08036d

    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 697
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaProgressBar:Ljava/util/List;

    .line 698
    iget-object v2, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaFirstPart:Landroid/view/ViewGroup;

    const v3, 0x7f080365

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ProgressBar;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 699
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaProgressBar:Ljava/util/List;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaSecondPart:Landroid/widget/RelativeLayout;

    const v3, 0x7f08036f

    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ProgressBar;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 700
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaProgressBar:Ljava/util/List;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaSecondPart:Landroid/widget/RelativeLayout;

    const v3, 0x7f080370

    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ProgressBar;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 702
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaFinishedMark:Ljava/util/List;

    .line 703
    iget-object v2, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaFirstPart:Landroid/view/ViewGroup;

    const v3, 0x7f080366

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 704
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaFinishedMark:Ljava/util/List;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaSecondPart:Landroid/widget/RelativeLayout;

    const v3, 0x7f080371

    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 705
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaFinishedMark:Ljava/util/List;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaSecondPart:Landroid/widget/RelativeLayout;

    const v3, 0x7f080372

    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 707
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaEmptyView:Landroid/widget/RelativeLayout;

    const v2, 0x7f08035f

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->libraryButtonEmptyArea:Landroid/widget/LinearLayout;

    .line 708
    iget-object v2, p0, Lde/telekom/epub/ui/activities/HomeActivity;->buttonClickListener:Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f08036c

    .line 710
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->libraryButton:Landroid/widget/LinearLayout;

    .line 711
    iget-object v2, p0, Lde/telekom/epub/ui/activities/HomeActivity;->buttonClickListener:Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f080389

    .line 712
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->toTheLibTextView:Landroid/widget/TextView;

    .line 713
    sget-object v1, Lde/telekom/epub/ui/activities/HomeActivity;->bariolTypeFace:Landroid/graphics/Typeface;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 714
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->initShopTextView()V

    return-void
.end method

.method private findShopAreaViews()V
    .locals 3

    const v0, 0x7f08037f

    .line 613
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationArea:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    .line 614
    new-instance v1, Lde/telekom/epub/ui/activities/HomeActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/HomeActivity$2;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->setSwipeGestureDetectedListener(Lde/telekom/epub/ui/views/SwipePagingLinearLayout$SwipeGestureDetectionListener;)V

    .line 626
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationArea:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    const v1, 0x7f080384

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->shopButton:Landroid/widget/LinearLayout;

    .line 627
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->buttonClickListener:Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 629
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationArea:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    const v1, 0x7f080387

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationAreaResellerName:Landroid/widget/TextView;

    .line 630
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationArea:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    const v1, 0x7f080386

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationAreaResellerLogo:Landroid/widget/ImageView;

    .line 632
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationAreaCovers:Ljava/util/List;

    .line 633
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationArea:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    const v2, 0x7f08037c

    .line 634
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 635
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationAreaCovers:Ljava/util/List;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationArea:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    const v2, 0x7f080383

    .line 636
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 637
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationAreaCovers:Ljava/util/List;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationArea:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    const v2, 0x7f080385

    .line 638
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 639
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationAreaCovers:Ljava/util/List;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationArea:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    const v2, 0x7f08037d

    .line 640
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 641
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationArea:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    const v1, 0x7f08037b

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/GridCoverImageView;

    if-eqz v0, :cond_0

    .line 643
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationAreaCovers:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    const v0, 0x7f080296

    .line 647
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/LinearLayoutCompat;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->paginationDotsContainer:Landroidx/appcompat/widget/LinearLayoutCompat;

    const v0, 0x7f080382

    .line 650
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 651
    new-instance v1, Lde/telekom/epub/ui/activities/HomeActivity$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/HomeActivity$3;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080381

    .line 658
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 659
    new-instance v1, Lde/telekom/epub/ui/activities/HomeActivity$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/HomeActivity$4;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private handleIntent(Landroid/content/Intent;)V
    .locals 2

    if-eqz p1, :cond_1

    const-string v0, "de.telekom.epub.ui.activities.HomeActivity.GUIDED_TOUR_WAS_RUN"

    .line 750
    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 751
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 753
    invoke-static {}, Lde/telekom/epub/utils/SDCardChecker;->isExternalMemoryInSlot()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {v1}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 754
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->startAutoImportFromLocalFiles()V

    :cond_1
    return-void
.end method

.method private init(Z)V
    .locals 2

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 763
    invoke-static {}, Lde/telekom/epub/application/receiver/SystemEventReceiver;->lock()V

    const/4 p1, 0x0

    .line 764
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->isHomeScreen:Z

    .line 765
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->disableHomeButton()V

    .line 766
    invoke-static {}, Lde/telekom/epub/application/Globals;->noHomeButtonDevice()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 767
    invoke-static {p1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setHomeGestureState(I)V

    .line 769
    :cond_0
    invoke-static {v0}, Lde/telekom/epub/utils/wifi/WiFiUtils;->setWifiEnabled(Z)V

    .line 770
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 771
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    .line 772
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->finish()V

    goto :goto_0

    .line 774
    :cond_1
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->isHomeScreen:Z

    .line 775
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->showStatusBarNonFullscreen()V

    const p1, 0x7f0b00c3

    .line 776
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity;->setContentView(I)V

    .line 777
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->findCommonViews()V

    .line 778
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->initContextMenu()V

    .line 779
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->initGestureState()V

    .line 780
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->showNewFeatureDialog()V

    :goto_0
    return-void
.end method

.method private initActivationAreaViews()V
    .locals 11

    .line 854
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->activationArea:Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    const v0, 0x7f080359

    .line 855
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->activationArea:Landroid/view/ViewGroup;

    const v1, 0x7f08035b

    .line 856
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->activationAreaContainerBulletPoints:Landroid/widget/LinearLayout;

    .line 857
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->activationArea:Landroid/view/ViewGroup;

    const v1, 0x7f08035a

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 858
    new-instance v1, Lde/telekom/epub/ui/activities/HomeActivity$6;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/HomeActivity$6;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 868
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->activationAreaContainerBulletPoints:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    const v0, 0x7f0e009e

    .line 869
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 870
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v1

    .line 871
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f020004

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    .line 874
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    .line 875
    array-length v4, v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v4, :cond_2

    aget-object v7, v2, v6

    .line 876
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v8

    invoke-virtual {v8}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isMagnModeEnabled()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_1

    .line 877
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    goto :goto_1

    :cond_1
    const-string v8, "${CLOUD_NAME}"

    .line 880
    invoke-virtual {v7, v8, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "${PRODUCT_NAME}"

    invoke-virtual {v7, v8, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    .line 882
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v8

    const v9, 0x7f0b0029

    const/4 v10, 0x0

    invoke-virtual {v8, v9, v10}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v8

    const v9, 0x7f080085

    .line 883
    invoke-virtual {v8, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 884
    iget-object v7, p0, Lde/telekom/epub/ui/activities/HomeActivity;->activationAreaContainerBulletPoints:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 886
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationArea:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->setVisibility(I)V

    .line 887
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->activationArea:Landroid/view/ViewGroup;

    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->setVisibility(I)V

    return-void
.end method

.method private initAllViews()V
    .locals 6

    .line 808
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->initMenuViews()V

    .line 809
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->initAppAreaAsync()V

    .line 811
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->isConfigLoaded:Z

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 812
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    .line 813
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringBrandName()Ljava/lang/String;

    move-result-object v3

    .line 814
    iget-object v4, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationAreaResellerName:Landroid/widget/TextView;

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 815
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlResellerLogo()Ljava/lang/String;

    move-result-object v0

    .line 816
    sget-boolean v3, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v3, :cond_0

    .line 817
    sget-object v3, Lde/telekom/epub/ui/activities/HomeActivity;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "logoImageUrl="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    if-eqz v0, :cond_1

    .line 819
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    sget-boolean v3, Lde/telekom/epub/application/EPubApplication;->isAppCompletelyInitialized:Z

    if-eqz v3, :cond_1

    .line 820
    sget-object v3, Lde/telekom/epub/ui/activities/HomeActivity;->mLogoImageFailover:Landroid/graphics/Bitmap;

    invoke-direct {p0, v3}, Lde/telekom/epub/ui/activities/HomeActivity;->showShopLogo(Landroid/graphics/Bitmap;)V

    .line 821
    new-instance v3, Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;Lde/telekom/epub/ui/activities/HomeActivity$1;)V

    invoke-static {v3, v0}, Lde/telekom/epub/business/ContentFacade;->getBitmapAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;Ljava/lang/String;)Lde/telekom/epub/business/CommandCallBean;

    goto :goto_0

    .line 823
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationAreaResellerName:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 824
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationAreaResellerLogo:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 826
    :goto_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->initRecommendationAreaAsync()V

    .line 827
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationArea:Lde/telekom/epub/ui/views/SwipePagingLinearLayout;

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/SwipePagingLinearLayout;->setVisibility(I)V

    .line 828
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->activationArea:Landroid/view/ViewGroup;

    if-eqz v0, :cond_6

    .line 829
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    goto :goto_1

    .line 832
    :cond_2
    invoke-static {v2}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 833
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->activationArea:Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    .line 835
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 837
    :cond_3
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lde/telekom/epub/application/SDCardHelper;->FILE_HOTEL_MODE:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/hotelMode.png"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 838
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 839
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    const v1, 0x7f080374

    .line 840
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->hotelModeImageView:Landroid/widget/ImageView;

    .line 841
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 842
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->hotelModeImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1

    .line 845
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->hotelModeImageView:Landroid/widget/ImageView;

    if-eqz v0, :cond_5

    .line 846
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 848
    :cond_5
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->initActivationAreaViews()V

    :cond_6
    :goto_1
    return-void
.end method

.method private initAppAreaAsync()V
    .locals 2

    .line 891
    new-instance v0, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;Lde/telekom/epub/ui/activities/HomeActivity$1;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/HomeActivity$AppAreaAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private initContextMenu()V
    .locals 4

    const v0, 0x7f080373

    .line 802
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/ContextMenu;

    .line 803
    new-instance v1, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;

    new-instance v2, Lde/telekom/epub/ui/activities/HomeActivity$ContextMenuButtonListenerImpl;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lde/telekom/epub/ui/activities/HomeActivity$ContextMenuButtonListenerImpl;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;Lde/telekom/epub/ui/activities/HomeActivity$1;)V

    invoke-direct {v1, p0, v0, v2}, Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/ui/views/ContextMenu;Lde/telekom/epub/ui/handler/ContextMenuHandlerLibraryForDeliverables$LibraryContextMenuButtonListener;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    return-void
.end method

.method private initCoverFooterArea(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/widget/ProgressBar;Landroid/view/View;ZLde/telekom/epub/ui/activities/HomeActivity$DeliverableClickListener;)V
    .locals 5

    .line 912
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/HomeActivity;->initProgressBar(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/widget/ProgressBar;)V

    .line 913
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isFinishedReading()Z

    move-result p2

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    .line 914
    invoke-virtual {p3, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 916
    :cond_0
    invoke-virtual {p3, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    if-eqz p4, :cond_5

    .line 919
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLastReadDate()J

    move-result-wide p2

    const-wide/16 v2, 0x0

    const/4 p4, 0x1

    cmp-long v4, p2, v2

    if-nez v4, :cond_1

    const/4 p2, 0x1

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    :goto_1
    if-eqz p2, :cond_2

    .line 921
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->lastReadPageCount:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 922
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->lastReadPageCountDefault:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 923
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->lastReadPageCountDefault:Landroid/widget/TextView;

    invoke-virtual {p1, p5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_4

    .line 925
    :cond_2
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result p2

    .line 926
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPageCount()I

    move-result p1

    const/4 p3, -0x1

    if-eq p1, p3, :cond_3

    if-eq p2, p3, :cond_3

    const/4 p3, 0x1

    goto :goto_2

    :cond_3
    const/4 p3, 0x0

    :goto_2
    if-eqz p3, :cond_4

    const p3, 0x7f0e02d4

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    .line 929
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v2, v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, p4

    invoke-virtual {p0, p3, v2}, Lde/telekom/epub/ui/activities/HomeActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 930
    iget-object p2, p0, Lde/telekom/epub/ui/activities/HomeActivity;->lastReadPageCount:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 931
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->lastReadPageCount:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 932
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->lastReadPageCount:Landroid/widget/TextView;

    invoke-virtual {p1, p5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_3

    .line 934
    :cond_4
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->lastReadPageCount:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 936
    :goto_3
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->lastReadPageCountDefault:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 938
    :goto_4
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->lastReadPageCountArea:Landroid/view/ViewGroup;

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 939
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->lastReadPageCountArea:Landroid/view/ViewGroup;

    invoke-virtual {p1, p5}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_5
    return-void
.end method

.method private initFamilySharingButton()V
    .locals 2

    const v0, 0x7f080376

    .line 1054
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    .line 1055
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1056
    new-instance v1, Lde/telekom/epub/ui/activities/HomeActivity$8;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/HomeActivity$8;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initGestureState()V
    .locals 1

    .line 796
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLightGestureOn()Z

    move-result v0

    invoke-static {p0, v0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setLightGestureState(Landroid/content/Context;Z)V

    .line 797
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefHomeGestureOn()Z

    move-result v0

    invoke-static {v0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setHomeGestureState(I)V

    return-void
.end method

.method private initLibraryCoverSlot(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/views/GridCoverImageView;Landroid/widget/ProgressBar;Landroid/view/View;Z)V
    .locals 6

    .line 896
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x1

    move-object v0, p2

    move-object v2, p1

    invoke-virtual/range {v0 .. v5}, Lde/telekom/epub/ui/views/GridCoverImageView;->initialize(Lde/telekom/epub/provider/CoverImageProvider;Lde/telekom/epub/business/beans/BeanDeliverable;ZZZ)V

    .line 897
    new-instance v5, Lde/telekom/epub/ui/activities/HomeActivity$DeliverableClickListener;

    invoke-direct {v5, p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity$DeliverableClickListener;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 898
    invoke-virtual {p2, v5}, Lde/telekom/epub/ui/views/GridCoverImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 899
    new-instance v0, Lde/telekom/epub/ui/activities/HomeActivity$DeliverableContextMenuLongClickListener;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity$DeliverableContextMenuLongClickListener;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/views/GridCoverImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 901
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isLoanExpired()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 902
    invoke-static {p2}, Lde/telekom/epub/utils/Utils;->setAlphaForDisabledItems(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    .line 904
    invoke-static {p2, v0}, Lde/telekom/epub/utils/Utils;->setAlpha(Landroid/view/View;F)V

    :goto_0
    const/4 v0, 0x0

    .line 906
    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/views/GridCoverImageView;->setVisibility(I)V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p3

    move-object v3, p4

    move v4, p5

    .line 907
    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/activities/HomeActivity;->initCoverFooterArea(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/widget/ProgressBar;Landroid/view/View;ZLde/telekom/epub/ui/activities/HomeActivity$DeliverableClickListener;)V

    return-void
.end method

.method private initLibraryCovers(Ljava/util/List;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    .line 977
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 978
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaCovers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_5

    if-nez v3, :cond_0

    const/4 v4, 0x1

    const/4 v10, 0x1

    goto :goto_1

    :cond_0
    const/4 v10, 0x0

    .line 982
    :goto_1
    iget-object v4, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaCovers:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Lde/telekom/epub/ui/views/GridCoverImageView;

    .line 983
    iget-object v4, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaProgressBar:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v8, v4

    check-cast v8, Landroid/widget/ProgressBar;

    .line 984
    iget-object v4, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaFinishedMark:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v9, v4

    check-cast v9, Landroid/view/View;

    if-ge v3, v0, :cond_1

    .line 988
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/business/beans/BeanDeliverable;

    goto :goto_2

    :cond_1
    const/4 v4, 0x0

    :goto_2
    move-object v6, v4

    if-eqz v6, :cond_2

    move-object v5, p0

    .line 993
    invoke-direct/range {v5 .. v10}, Lde/telekom/epub/ui/activities/HomeActivity;->initLibraryCoverSlot(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/views/GridCoverImageView;Landroid/widget/ProgressBar;Landroid/view/View;Z)V

    goto :goto_3

    .line 995
    :cond_2
    invoke-virtual {v7}, Lde/telekom/epub/ui/views/GridCoverImageView;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 996
    invoke-virtual {v7}, Lde/telekom/epub/ui/views/GridCoverImageView;->clearAnimation()V

    :cond_3
    const/4 v4, 0x4

    .line 998
    invoke-virtual {v7, v4}, Lde/telekom/epub/ui/views/GridCoverImageView;->setVisibility(I)V

    const/16 v4, 0x8

    .line 999
    invoke-virtual {v8, v4}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1000
    invoke-virtual {v9, v4}, Landroid/view/View;->setVisibility(I)V

    if-eqz v10, :cond_4

    .line 1002
    iget-object v5, p0, Lde/telekom/epub/ui/activities/HomeActivity;->lastReadPageCountArea:Landroid/view/ViewGroup;

    invoke-virtual {v5, v4}, Landroid/view/ViewGroup;->setVisibility(I)V

    :cond_4
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_5
    return-void
.end method

.method private initMenuViews()V
    .locals 3

    .line 1010
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->loginButton:Landroid/widget/Button;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->buttonClickListener:Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1011
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->menuButton:Landroid/view/View;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->buttonClickListener:Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1012
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->searchButton:Landroid/view/View;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->buttonClickListener:Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1013
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->searchButton:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/ui/activities/HomeActivity$7;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/HomeActivity$7;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 1024
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->initializeLightButtonOnHomescreen()V

    .line 1025
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->isActive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1026
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->initFamilySharingButton()V

    .line 1029
    :cond_0
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->isConfigLoaded:Z

    if-nez v0, :cond_1

    goto :goto_0

    .line 1033
    :cond_1
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->initShopTextView()V

    .line 1034
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isAResellerBrandedDevice()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1035
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->loginButton:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    const/4 v0, 0x1

    .line 1036
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->promptLogin:Z

    .line 1037
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->shopTextView:Landroid/widget/TextView;

    const v1, 0x7f0e00bd

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_1

    .line 1039
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->loginButton:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 1040
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/HomeActivity;->promptLogin:Z

    .line 1041
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->shopTextView:Landroid/widget/TextView;

    const v1, 0x7f0e02d9

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_1

    .line 1030
    :cond_3
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->loginButton:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 1031
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/HomeActivity;->promptLogin:Z

    :goto_1
    return-void
.end method

.method private initProgressBar(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/widget/ProgressBar;)V
    .locals 6

    .line 951
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getProgress()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-nez v1, :cond_2

    .line 953
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPageCount()I

    move-result v0

    .line 954
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result v1

    if-eqz v1, :cond_1

    const/4 v2, -0x1

    if-eq v0, v2, :cond_1

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    int-to-double v4, v0

    int-to-double v0, v1

    .line 958
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v4, v0

    div-double/2addr v2, v4

    goto :goto_1

    :cond_1
    :goto_0
    const-wide/16 v2, 0x0

    goto :goto_1

    :cond_2
    const/high16 v1, 0x42c80000    # 100.0f

    mul-float v0, v0, v1

    float-to-double v2, v0

    .line 963
    :goto_1
    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v1, v0

    invoke-virtual {p2, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 965
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isFinishedReading()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    const/4 p1, 0x0

    goto :goto_2

    :cond_3
    iget p1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->progressBarMarginRightWithoutHook:I

    .line 966
    :goto_2
    invoke-virtual {p2}, Landroid/widget/ProgressBar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 967
    iget v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {v1, v2, v3, p1, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 968
    invoke-virtual {p2, v1}, Landroid/widget/ProgressBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 969
    invoke-virtual {p2, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method

.method private initRecommendationAreaAsync()V
    .locals 2

    .line 1080
    new-instance v0, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationAreaAsyncTask;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationAreaAsyncTask;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;Lde/telekom/epub/ui/activities/HomeActivity$1;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationAreaAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private initShopTextView()V
    .locals 3

    .line 1047
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->shopTextView:Landroid/widget/TextView;

    if-nez v0, :cond_0

    const v0, 0x7f080388

    .line 1048
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->shopTextView:Landroid/widget/TextView;

    .line 1049
    sget-object v1, Lde/telekom/epub/ui/activities/HomeActivity;->bariolTypeFace:Landroid/graphics/Typeface;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :cond_0
    return-void
.end method

.method private initializeLightButtonOnHomescreen()V
    .locals 2

    const v0, 0x7f0803b1

    .line 1065
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 1066
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_FRONTLIGHT_DEVICE()Z

    move-result v1

    if-nez v1, :cond_0

    const/16 v1, 0x8

    .line 1067
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 1069
    :cond_0
    new-instance v1, Lde/telekom/epub/ui/activities/HomeActivity$9;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/HomeActivity$9;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_0
    return-void
.end method

.method private previousResetTimedOut()Z
    .locals 5

    .line 1220
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lde/telekom/epub/ui/activities/HomeActivity;->lastResetCallMillis:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x249f00

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private printVersionDebugInfo()V
    .locals 2

    const v0, 0x7f080160

    .line 1094
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 1095
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isHomeScreenDebugStringEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    .line 1096
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1097
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->updateVersionDebugString(Landroid/widget/TextView;)V

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    .line 1099
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private recommendationsNavigateTo(Z)V
    .locals 3

    .line 553
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationAreaCovers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 554
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->shopRecommendations:Ljava/util/List;

    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-le v1, v0, :cond_3

    .line 555
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->shopRecommendations:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eqz p1, :cond_1

    .line 557
    iget p1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->indexStartDisplayRecommendations:I

    add-int v2, p1, v0

    if-ge v2, v1, :cond_0

    add-int/2addr p1, v0

    .line 558
    iput p1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->indexStartDisplayRecommendations:I

    goto :goto_0

    :cond_0
    add-int/2addr p1, v0

    .line 561
    rem-int/2addr p1, v1

    iput p1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->indexStartDisplayRecommendations:I

    goto :goto_0

    .line 565
    :cond_1
    iget p1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->indexStartDisplayRecommendations:I

    sub-int v2, p1, v0

    if-ltz v2, :cond_2

    sub-int/2addr p1, v0

    .line 566
    iput p1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->indexStartDisplayRecommendations:I

    goto :goto_0

    :cond_2
    sub-int/2addr v1, v0

    add-int/2addr v1, p1

    .line 569
    iput v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->indexStartDisplayRecommendations:I

    .line 573
    :goto_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->showRecommendations()V

    :cond_3
    return-void
.end method

.method private refreshRecosPagination(I)V
    .locals 2

    .line 586
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationAreaCovers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 587
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->shopRecommendations:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    div-int/2addr v1, v0

    .line 588
    div-int/2addr p1, v0

    add-int/lit8 p1, p1, 0x1

    .line 589
    invoke-direct {p0, p1, v1}, Lde/telekom/epub/ui/activities/HomeActivity;->drawDotPagination(II)V

    return-void
.end method

.method private setMargins(Landroid/view/View;IIII)V
    .locals 1

    .line 578
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_0

    .line 579
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 580
    invoke-virtual {v0, p2, p3, p4, p5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 581
    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    :cond_0
    return-void
.end method

.method private showGridCoverImageViewsAfterAppInitialization()V
    .locals 3

    .line 1243
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaCovers:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 1244
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/GridCoverImageView;

    .line 1245
    invoke-virtual {v1}, Lde/telekom/epub/ui/views/GridCoverImageView;->invalidateCoverBitmap()V

    goto :goto_0

    .line 1248
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->isConfigLoaded:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationAreaCovers:Ljava/util/List;

    if-eqz v0, :cond_2

    .line 1249
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/GridCoverImageView;

    .line 1250
    invoke-virtual {v1}, Lde/telekom/epub/ui/views/GridCoverImageView;->invalidateCoverBitmap()V

    goto :goto_1

    .line 1252
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationAreaResellerLogo:Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    .line 1253
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlResellerLogo()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1254
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 1255
    new-instance v1, Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/HomeActivity$LogoImageListener;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;Lde/telekom/epub/ui/activities/HomeActivity$1;)V

    invoke-static {v1, v0}, Lde/telekom/epub/business/ContentFacade;->getBitmapAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;Ljava/lang/String;)Lde/telekom/epub/business/CommandCallBean;

    :cond_2
    return-void
.end method

.method private showNewFeatureDialog()V
    .locals 0

    return-void
.end method

.method private showRecommendations()V
    .locals 21

    move-object/from16 v0, p0

    .line 288
    sget-object v10, Lde/telekom/epub/business/types/PublishingType;->BOOK:Lde/telekom/epub/business/types/PublishingType;

    .line 290
    iget-object v1, v0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationAreaCovers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget-object v2, v0, Lde/telekom/epub/ui/activities/HomeActivity;->shopRecommendations:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-lt v1, v2, :cond_0

    .line 292
    iput v12, v0, Lde/telekom/epub/ui/activities/HomeActivity;->indexStartDisplayRecommendations:I

    const/4 v13, 0x0

    goto :goto_0

    :cond_0
    const/4 v13, 0x1

    .line 294
    :goto_0
    iget v1, v0, Lde/telekom/epub/ui/activities/HomeActivity;->indexStartDisplayRecommendations:I

    const/4 v14, 0x0

    .line 295
    :goto_1
    iget-object v2, v0, Lde/telekom/epub/ui/activities/HomeActivity;->shopRecommendations:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v14, v2, :cond_3

    iget-object v2, v0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationAreaCovers:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v14, v2, :cond_3

    if-eqz v13, :cond_1

    .line 296
    iget-object v2, v0, Lde/telekom/epub/ui/activities/HomeActivity;->shopRecommendations:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v1, v2, :cond_1

    const/4 v15, 0x0

    goto :goto_2

    :cond_1
    move v15, v1

    .line 299
    :goto_2
    iget-object v1, v0, Lde/telekom/epub/ui/activities/HomeActivity;->shopRecommendations:Ljava/util/List;

    invoke-interface {v1, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lde/telekom/epub/business/beans/BeanRecommendation;

    .line 300
    iget-object v1, v0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationAreaCovers:Ljava/util/List;

    invoke-interface {v1, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Lde/telekom/epub/ui/views/GridCoverImageView;

    if-eqz v9, :cond_2

    .line 303
    invoke-virtual {v9}, Lde/telekom/epub/business/beans/BeanRecommendation;->getCoverUrl()Ljava/lang/String;

    move-result-object v16

    .line 304
    invoke-virtual {v9}, Lde/telekom/epub/business/beans/BeanRecommendation;->getTitle()Ljava/lang/String;

    move-result-object v6

    .line 305
    invoke-virtual {v9}, Lde/telekom/epub/business/beans/BeanRecommendation;->getAuthor()Ljava/lang/String;

    move-result-object v7

    .line 306
    iget-object v2, v0, Lde/telekom/epub/ui/activities/HomeActivity;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    const/4 v5, 0x1

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object v1, v8

    move-object/from16 v3, v16

    move-object v4, v10

    move-object/from16 v19, v8

    move-object/from16 v8, v17

    move-object/from16 v20, v9

    move/from16 v9, v18

    invoke-virtual/range {v1 .. v9}, Lde/telekom/epub/ui/views/GridCoverImageView;->initialize(Lde/telekom/epub/provider/CoverImageProvider;Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    .line 308
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v12

    aput-object v16, v1, v11

    const-string v2, "RECO showRecommendations %d (%s)"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 310
    new-instance v1, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener;

    move-object/from16 v2, v20

    invoke-direct {v1, v0, v2}, Lde/telekom/epub/ui/activities/HomeActivity$RecommendationClickListener;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;Lde/telekom/epub/business/beans/BeanRecommendation;)V

    move-object/from16 v2, v19

    invoke-virtual {v2, v1}, Lde/telekom/epub/ui/views/GridCoverImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 311
    invoke-virtual {v2, v12}, Lde/telekom/epub/ui/views/GridCoverImageView;->setVisibility(I)V

    goto :goto_3

    :cond_2
    move-object v2, v8

    const/4 v1, 0x4

    .line 313
    invoke-virtual {v2, v1}, Lde/telekom/epub/ui/views/GridCoverImageView;->setVisibility(I)V

    :goto_3
    add-int/lit8 v14, v14, 0x1

    add-int/lit8 v1, v15, 0x1

    goto :goto_1

    .line 317
    :cond_3
    iget v1, v0, Lde/telekom/epub/ui/activities/HomeActivity;->indexStartDisplayRecommendations:I

    invoke-direct {v0, v1}, Lde/telekom/epub/ui/activities/HomeActivity;->refreshRecosPagination(I)V

    return-void
.end method

.method private showShopLogo(Landroid/graphics/Bitmap;)V
    .locals 8

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 1319
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_0

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    .line 1320
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v1

    const/4 v3, 0x1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result v4

    int-to-double v4, v4

    const-wide v6, 0x408f400000000000L    # 1000.0

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v2, v3

    const-string v3, "Shop/Logo Logo size of Reseller logo is: %s x %s %s kb"

    invoke-static {v3, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1321
    iget-object v2, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationAreaResellerName:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1322
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationAreaResellerLogo:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1323
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationAreaResellerLogo:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 1325
    :cond_0
    iget-object v2, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationAreaResellerName:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1326
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->recommendationAreaResellerLogo:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1328
    :goto_0
    sput-object p1, Lde/telekom/epub/ui/activities/HomeActivity;->mLogoImageFailover:Landroid/graphics/Bitmap;

    return-void
.end method

.method private startAutoImportFromLocalFiles()V
    .locals 2

    const/4 v0, 0x1

    .line 1332
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->isSwitchedToAddLocalFilesActivity:Z

    .line 1333
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10000000

    .line 1334
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 1335
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private startLibraryCollection()V
    .locals 3

    .line 485
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLibraryTab()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    .line 488
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_0

    .line 494
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/CollectionsOverviewActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_0

    .line 491
    :cond_1
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/AuthorsActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 497
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->appAreaEmptyView:Landroid/widget/RelativeLayout;

    invoke-virtual {v1}, Landroid/widget/RelativeLayout;->isShown()Z

    move-result v1

    const-string v2, "de.telekom.epub.intent.EXTRA_IS_LIBRARY_EMPTY"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 498
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private startLogin()V
    .locals 3

    .line 1340
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.telekom.epub.application.EXTRA_START_HOME_ACTIVITY_AFTER_LOGIN"

    const/4 v2, 0x0

    .line 1341
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1342
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private startViewInitialization()V
    .locals 0

    .line 1262
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->initAllViews()V

    .line 1263
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->doCyclicalChecks()V

    return-void
.end method

.method private syncTimestampCheck()Z
    .locals 7

    .line 1348
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1349
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefHomescreenSyncTimestamp()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-eqz v6, :cond_1

    const-wide/32 v4, 0x36ee80

    add-long/2addr v2, v4

    cmp-long v4, v2, v0

    if-gez v4, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method private triggerLockedUsbConnection()Z
    .locals 2

    .line 1363
    sget-boolean v0, Lde/telekom/epub/application/EPubApplication;->activateUmsConnectedEventWhenInitReady:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-boolean v0, Lde/telekom/epub/application/EPubApplication;->isAppCompletelyInitialized:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->isHomeScreen:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->isSwitchedToAddLocalFilesActivity:Z

    if-nez v0, :cond_0

    .line 1364
    invoke-static {v1}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1365
    sput-boolean v1, Lde/telekom/epub/application/EPubApplication;->activateUmsConnectedEventWhenInitReady:Z

    .line 1366
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/UsbStorageActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10000000

    .line 1367
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 1368
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    const/4 v0, 0x1

    return v0

    :cond_0
    return v1
.end method

.method private updateVersionDebugString(Landroid/widget/TextView;)V
    .locals 4

    .line 1104
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    .line 1105
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Lites:"

    .line 1106
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "5.2.2"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " | "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "App:"

    .line 1107
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "16.2.2"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "rev:"

    .line 1108
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getAppRevision()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "OS:"

    .line 1109
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Landroid/os/Build$VERSION;->INCREMENTAL:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "Build-Date:"

    .line 1110
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getAppRevisionDate()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "Branch:"

    .line 1111
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getAppBranch()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "Env.:"

    .line 1112
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getEnvironmentName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "Engine: "

    .line 1113
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getCurrentEngineName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "SyncMode: "

    .line 1114
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getCloudSyncState()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1115
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private uuidMigrationFullInventorySync()V
    .locals 3

    .line 1224
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isForcedSyncFinished()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->previousResetTimedOut()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1225
    invoke-static {}, Lde/telekom/epub/business/rxnet/RxManager;->invokeConnAuth()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 1226
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/-$$Lambda$HomeActivity$Ah1dyjO1iYK32yGub7TJnV6QIc4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$HomeActivity$Ah1dyjO1iYK32yGub7TJnV6QIc4;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;)V

    sget-object v2, Lde/telekom/epub/ui/activities/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/ui/activities/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 1227
    invoke-virtual {v0, v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    .line 1234
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected deselectAllItems(Z)V
    .locals 0

    return-void
.end method

.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f080358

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

    const/4 v0, 0x0

    return-object v0
.end method

.method public synthetic lambda$uuidMigrationFullInventorySync$0$HomeActivity(Ljava/lang/Boolean;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p1, 0x0

    new-array v0, p1, [Ljava/lang/Object;

    const-string/jumbo v1, "uuid migration: full inventory syncing.."

    .line 1228
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1229
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->lastResetCallMillis:J

    .line 1230
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DbHelper;->deleteNotDirtyCollections()V

    .line 1231
    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->resetBookshelfRevision()V

    const/4 v0, 0x0

    .line 1232
    invoke-static {v0, p1}, Lde/telekom/epub/business/DataFacade;->synchronizeAllMetaData(Lde/telekom/epub/business/listener/BusinessServiceListener;Z)Lde/telekom/epub/business/BusinessCall;

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 1087
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 1088
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefFirstTimeUsage()Z

    move-result p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity;->init(Z)V

    .line 1089
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity;->handleIntent(Landroid/content/Intent;)V

    .line 1090
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->shopButton:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->libraryButton:Landroid/widget/LinearLayout;

    invoke-static {p1, v0}, Lde/telekom/epub/utils/Utils;->refreshMaxCommonWidth(Landroid/view/View;Landroid/view/View;)V

    return-void
.end method

.method protected onDataChanged()V
    .locals 1

    .line 1124
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->isHomeScreen:Z

    if-eqz v0, :cond_0

    .line 1125
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->initAppAreaAsync()V

    .line 1132
    :cond_0
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onDataChanged()V

    return-void
.end method

.method protected onPause()V
    .locals 0

    .line 1151
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onPause()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 4

    .line 1167
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onResume()V

    .line 1168
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 1170
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1171
    invoke-static {v1}, Lde/telekom/epub/utils/ScreenHelper;->setEpubDialogOpened(Z)V

    .line 1172
    invoke-static {p0}, Lde/telekom/epub/utils/ScreenHelper;->disable2Stepssuspend(Landroid/content/Context;)V

    .line 1173
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    .line 1175
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->isHandleUpdateActive()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1177
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1178
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 1180
    :cond_1
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->isHomeScreen:Z

    if-eqz v0, :cond_3

    .line 1181
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    .line 1182
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLibraryShowFinishedReadings()Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->currentShowFinishedReadings:Z

    .line 1183
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->enableHomeButton()V

    .line 1184
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->isSwitchedToAddLocalFilesActivity:Z

    .line 1185
    sget-boolean v0, Lde/telekom/epub/application/EPubApplication;->isAppCompletelyInitialized:Z

    if-nez v0, :cond_2

    .line 1186
    new-instance v0, Lde/telekom/epub/ui/activities/HomeActivity$10;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/HomeActivity$10;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->initializeListener:Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;

    .line 1201
    invoke-static {}, Lde/telekom/epub/application/EpubApplicationInitializer;->getInstance()Lde/telekom/epub/application/EpubApplicationInitializer;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/activities/HomeActivity;->initializeListener:Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;

    invoke-virtual {v0, v2}, Lde/telekom/epub/application/EpubApplicationInitializer;->addListener(Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;)V

    .line 1203
    :cond_2
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->startViewInitialization()V

    .line 1204
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->LOG_TAG:Ljava/lang/String;

    const-string v2, "finished loading HomeScreen"

    invoke-static {v0, v2}, Lde/telekom/epub/utils/wifi/PerformanceLoggerUtil;->logEnd(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 v2, 0x3e8

    .line 1206
    invoke-static {v2, v3}, Lde/telekom/epub/utils/ScreenHelper;->fullRefreshDelay(J)V

    .line 1209
    :cond_3
    :goto_0
    invoke-static {v1}, Lde/telekom/epub/business/AutoSyncManager;->triggerAutoSync(Z)V

    .line 1210
    invoke-static {p0}, Lde/telekom/epub/utils/service/RecoveryUtils;->triggerDataRecoveryService(Landroid/content/Context;)V

    .line 1211
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->uuidMigrationFullInventorySync()V

    .line 1213
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->printVersionDebugInfo()V

    return-void
.end method

.method protected onShowFinishedReadingsChanged(Z)V
    .locals 0

    .line 1403
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/HomeActivity;->currentShowFinishedReadings:Z

    .line 1404
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->refreshContentList()V

    return-void
.end method

.method public onSortationChanged(Lde/telekom/epub/utils/OrderBy;)V
    .locals 0

    return-void
.end method

.method protected onViewModeChanged(I)V
    .locals 0

    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 1

    .line 1298
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->controllerAppSetup:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    if-eqz v0, :cond_0

    .line 1299
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->resetWifiProcessStateForAppSetup()V

    const/4 v0, 0x0

    .line 1300
    iput-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->controllerAppSetup:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    :cond_0
    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 1

    .line 1310
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->onWifiRequestSuccessful()V

    .line 1311
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->controllerAppSetup:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->isWifiStartedForAppSetup()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1312
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->controllerAppSetup:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->startAppSetupWithEstablishedConnection()V

    .line 1313
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->controllerAppSetup:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->resetWifiProcessStateForAppSetup()V

    :cond_0
    return-void
.end method

.method protected refreshContentList()V
    .locals 1

    .line 1380
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;->isHomeScreen:Z

    if-eqz v0, :cond_0

    .line 1381
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/HomeActivity;->initAppAreaAsync()V

    :cond_0
    return-void
.end method

.method protected selectAllItems()V
    .locals 0

    return-void
.end method

.method protected updateSelectionToResumeBulkAction()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
