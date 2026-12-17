.class public Lde/telekom/epub/ui/activities/ShopWebViewActivity;
.super Lde/telekom/epub/reader/ReaderOpeningActivity;
.source "ShopWebViewActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;,
        Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;,
        Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;,
        Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;,
        Lde/telekom/epub/ui/activities/ShopWebViewActivity$NetworkConnectionCheckListener;
    }
.end annotation


# static fields
.field private static final LOGIN_REQUEST_CODE:I = 0x1


# instance fields
.field private bookToOpen:Ljava/lang/String;

.field private comingFromBrowser:Z

.field private extractCoverUrl:Ljava/lang/String;

.field private extractDeliverableId:Ljava/lang/String;

.field private extractDownloadUrl:Ljava/lang/String;

.field private extractPurchaseUrl:Ljava/lang/String;

.field private firstProgressDialog:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

.field private isLoadingInitialWebsite:Z

.field private lastRefresh:J

.field private loginFailUrl:Ljava/lang/String;

.field private mComeFromLoginPage:Ljava/lang/Boolean;

.field private mHeaderShouldShow:Z

.field private mHeaderTitleFromShop:Ljava/lang/String;

.field private mHeaderUrlFromShop:Ljava/lang/String;

.field private mHorizontalProgress:Landroid/widget/ProgressBar;

.field private mLeaveShop:Z

.field private mLlHeaderNavigation:Landroid/widget/LinearLayout;

.field private mNavigationTextView:Landroid/widget/TextView;

.field private searchRequest:Ljava/lang/String;

.field private tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

.field private urlToCallAfterReStart:Ljava/lang/String;

.field private urlToCallAtStart:Ljava/lang/String;

.field private wasMetadataSynchronized:Z

.field private webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 66
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;-><init>()V

    .line 68
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->lastRefresh:J

    const/4 v0, 0x0

    .line 500
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->mComeFromLoginPage:Ljava/lang/Boolean;

    .line 501
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->mHeaderShouldShow:Z

    const/4 v1, 0x0

    .line 510
    iput-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->bookToOpen:Ljava/lang/String;

    .line 512
    iput-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->searchRequest:Ljava/lang/String;

    .line 513
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->mLeaveShop:Z

    .line 516
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->wasMetadataSynchronized:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/util/HashMap;
    .locals 0

    .line 66
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->buildHeaderAuth()Ljava/util/HashMap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;
    .locals 0

    .line 66
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    return-object p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 66
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->mLlHeaderNavigation:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)J
    .locals 2

    .line 66
    iget-wide v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->lastRefresh:J

    return-wide v0
.end method

.method static synthetic access$1102(Lde/telekom/epub/ui/activities/ShopWebViewActivity;J)J
    .locals 0

    .line 66
    iput-wide p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->lastRefresh:J

    return-wide p1
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/lang/String;
    .locals 0

    .line 66
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->bookToOpen:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1202(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 66
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->bookToOpen:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1302(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 66
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->searchRequest:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1402(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 66
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->loginFailUrl:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1502(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 66
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->extractDownloadUrl:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1602(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 66
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->extractCoverUrl:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1702(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 66
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->extractDeliverableId:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1802(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 66
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->extractPurchaseUrl:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1900(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->loadMetaDataAndStartApp(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Z
    .locals 0

    .line 66
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->mLeaveShop:Z

    return p0
.end method

.method static synthetic access$2002(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Z)Z
    .locals 0

    .line 66
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->isLoadingInitialWebsite:Z

    return p1
.end method

.method static synthetic access$202(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Z)Z
    .locals 0

    .line 66
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->mLeaveShop:Z

    return p1
.end method

.method static synthetic access$2100(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->hideSpecialFirstProgressDialog()V

    return-void
.end method

.method static synthetic access$2200(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Landroid/widget/TextView;
    .locals 0

    .line 66
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->mNavigationTextView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$2300(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Lde/telekom/epub/utils/TolinoCookieManager;
    .locals 0

    .line 66
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    return-object p0
.end method

.method static synthetic access$2500(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->startHome()V

    return-void
.end method

.method static synthetic access$2600(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->startLibrary()V

    return-void
.end method

.method static synthetic access$2700(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->startSearch()V

    return-void
.end method

.method static synthetic access$2800(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/lang/String;
    .locals 0

    .line 66
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->urlToCallAtStart:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$302(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Z)Z
    .locals 0

    .line 66
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->wasMetadataSynchronized:Z

    return p1
.end method

.method static synthetic access$3100(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Lde/telekom/epub/ui/dialog/TelekomAlertDialog;
    .locals 0

    .line 66
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->firstProgressDialog:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/lang/String;
    .locals 0

    .line 66
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->urlToCallAfterReStart:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$402(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 66
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->urlToCallAfterReStart:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 0

    .line 66
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->buildUrlWithShopLogin(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->addUrlParams(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/lang/String;
    .locals 0

    .line 66
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->mHeaderTitleFromShop:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$702(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 66
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->mHeaderTitleFromShop:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/lang/String;
    .locals 0

    .line 66
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->mHeaderUrlFromShop:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$802(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 66
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->mHeaderUrlFromShop:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Z
    .locals 0

    .line 66
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->mHeaderShouldShow:Z

    return p0
.end method

.method static synthetic access$902(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Z)Z
    .locals 0

    .line 66
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->mHeaderShouldShow:Z

    return p1
.end method

.method private addUrlParams(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 442
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isMagnModeEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 443
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getQuery()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v1, ""

    .line 444
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 447
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&vims=1"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 445
    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "?vims=1"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_2
    :goto_1
    return-object p1
.end method

.method private buildHeaderAuth()Ljava/util/HashMap;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 526
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 527
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/TokenManager;->getAccessToken()Ljava/lang/String;

    move-result-object v1

    const-string v2, "X-Access-Token"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 528
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->mComeFromLoginPage:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 529
    invoke-virtual {v1}, Ljava/lang/Boolean;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "X-Force-Auth"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 531
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isMagnModeEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "VIMS"

    const-string v2, "1"

    .line 532
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v0
.end method

.method private buildUrlWithShopLogin(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 3

    .line 538
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    const-string v1, ""

    if-eqz p2, :cond_0

    .line 541
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getShopLoginUrl()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getShopLoginUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    .line 542
    invoke-static {p1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 543
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getShopLoginUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 546
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 547
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->loginFailUrl:Ljava/lang/String;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    .line 548
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&loginfailureurl="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->loginFailUrl:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    .line 550
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object v0, v1, p1

    const-string p1, "buildUrlWithShopLogin( %s, %s ) result = %s"

    invoke-static {p1, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0
.end method

.method private findCommonViews()V
    .locals 2

    const v0, 0x7f0804ba

    .line 556
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->mHorizontalProgress:Landroid/widget/ProgressBar;

    const v0, 0x7f08060f

    .line 557
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->mLlHeaderNavigation:Landroid/widget/LinearLayout;

    const v0, 0x7f0800b9

    .line 558
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->mNavigationTextView:Landroid/widget/TextView;

    const v0, 0x7f0800ba

    .line 559
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 560
    new-instance v1, Lde/telekom/epub/ui/activities/ShopWebViewActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$1;-><init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f060108

    .line 578
    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    return-void
.end method

.method private hideSpecialFirstProgressDialog()V
    .locals 1

    .line 837
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->firstProgressDialog:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 838
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->firstProgressDialog:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->dismiss()V

    :cond_0
    const/4 v0, 0x0

    .line 840
    iput-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->firstProgressDialog:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    return-void
.end method

.method private initShopWebView()V
    .locals 6

    const v0, 0x7f08060d

    .line 590
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    .line 592
    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 593
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x64

    .line 594
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    :cond_0
    const/4 v1, 0x1

    .line 596
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 597
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    const/4 v2, 0x0

    .line 598
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 599
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setAppCacheEnabled(Z)V

    const/4 v3, 0x2

    .line 600
    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 602
    iget-object v3, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v3}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-static {v4, v2}, Lde/telekom/epub/application/Globals;->getWebViewUserAgent(Landroid/webkit/WebView;Z)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    new-array v3, v1, [Ljava/lang/Object;

    .line 604
    iget-object v4, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v4}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v4

    invoke-virtual {v4}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v2

    const-string v4, "User Agent: %s"

    invoke-static {v4, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v3, v1, [Ljava/lang/Object;

    .line 605
    invoke-static {}, Lde/telekom/epub/application/Globals;->getFontSizeScaleFactor()D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    aput-object v4, v3, v2

    const-string v4, "getFontSizeScaleFactor():%s"

    invoke-static {v4, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 606
    iget-object v3, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v3, v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setFocusable(Z)V

    .line 607
    iget-object v3, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v3, v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setFocusableInTouchMode(Z)V

    .line 608
    iget-object v3, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v3}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->requestFocus()Z

    .line 609
    iget-object v3, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v3, v2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setLongClickable(Z)V

    .line 610
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    new-instance v3, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;-><init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Lde/telekom/epub/ui/activities/ShopWebViewActivity$1;)V

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 611
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    new-instance v3, Lde/telekom/epub/ui/utils/ProgressChromeClient;

    iget-object v5, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->mHorizontalProgress:Landroid/widget/ProgressBar;

    invoke-direct {v3, v5}, Lde/telekom/epub/ui/utils/ProgressChromeClient;-><init>(Landroid/widget/ProgressBar;)V

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 612
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    new-instance v3, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;

    invoke-direct {v3, p0, v4}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;-><init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Lde/telekom/epub/ui/activities/ShopWebViewActivity$1;)V

    const-string v4, "screenController"

    invoke-virtual {v2, v3, v4}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 613
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v2, v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->clearCache(Z)V

    .line 614
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->clearHistory()V

    .line 615
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->clearFormData()V

    .line 616
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v2, v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setScrollingEnabled(Z)V

    .line 617
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    new-instance v3, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$LightButtonListener;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$LightButtonListener;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 618
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 619
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    return-void
.end method

.method private loadMetaDataAndStartApp(Ljava/lang/String;)V
    .locals 5

    const/4 v0, 0x1

    .line 624
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->wasMetadataSynchronized:Z

    .line 625
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    if-eqz v1, :cond_0

    const/16 v2, 0x8

    .line 626
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setVisibility(I)V

    .line 628
    :cond_0
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->mLeaveShop:Z

    const/4 v1, -0x1

    .line 631
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const v3, 0xb41e22a

    const/4 v4, 0x2

    if-eq v2, v3, :cond_3

    const v3, 0x2d1af3b5    # 8.808E-12f

    if-eq v2, v3, :cond_2

    const v3, 0x2e6ef575

    if-eq v2, v3, :cond_1

    goto :goto_0

    :cond_1
    const-string v2, "epublishing://requestauth"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    const-string v2, "epublishing://openextract"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v1, 0x2

    goto :goto_0

    :cond_3
    const-string v2, "epublishing://search"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v1, 0x0

    :cond_4
    :goto_0
    if-eqz v1, :cond_7

    if-eq v1, v0, :cond_6

    if-eq v1, v4, :cond_5

    .line 642
    new-instance v0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$SynchronizeMetadataListener;-><init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)V

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->synchronizeAllMetaData(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    goto :goto_1

    .line 639
    :cond_5
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->startExtract()V

    goto :goto_1

    .line 636
    :cond_6
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->startLogin()V

    goto :goto_1

    .line 633
    :cond_7
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->startSearch()V

    :goto_1
    return-void
.end method

.method private loadNextUrlAfterBreak()V
    .locals 3

    .line 648
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    .line 649
    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->isAuthenticated()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 650
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->loginFailUrl:Ljava/lang/String;

    invoke-static {v0}, Lcom/hughes/util/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 651
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->loginFailUrl:Ljava/lang/String;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->urlToCallAfterReStart:Ljava/lang/String;

    goto :goto_0

    .line 654
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->urlToCallAfterReStart:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->buildUrlWithShopLogin(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->urlToCallAfterReStart:Ljava/lang/String;

    :cond_1
    :goto_0
    new-array v0, v1, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 656
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->urlToCallAfterReStart:Ljava/lang/String;

    aput-object v2, v0, v1

    const-string v1, "loadNextUrlAfterBreak() urlToCallAfterReStart = %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 657
    iput-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->loginFailUrl:Ljava/lang/String;

    return-void
.end method

.method private showSpecialFirstProgressDialog()V
    .locals 9

    const v0, 0x7f0e01b6

    .line 811
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v0, 0x7f0e058f

    .line 812
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 813
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "${PRODUCT_NAME}"

    .line 812
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    .line 814
    new-instance v8, Lde/telekom/epub/ui/activities/ShopWebViewActivity$4;

    invoke-direct {v8, p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$4;-><init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)V

    const/4 v1, 0x1

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, p0

    invoke-static/range {v1 .. v8}, Lde/telekom/epub/ui/dialog/DialogFactory;->createNoButtonDialog(ZLandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->firstProgressDialog:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const v1, 0x7f070147

    .line 828
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setDialogImage(I)V

    .line 829
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->firstProgressDialog:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setSubmessageGravity(I)V

    .line 830
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->firstProgressDialog:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->animateDialogImage(Z)V

    .line 831
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 832
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->firstProgressDialog:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->show()V

    :cond_0
    return-void
.end method

.method public static sslErrorToString(Landroid/net/http/SslError;)I
    .locals 1

    .line 71
    invoke-virtual {p0}, Landroid/net/http/SslError;->getPrimaryError()I

    move-result p0

    if-eqz p0, :cond_5

    const/4 v0, 0x1

    if-eq p0, v0, :cond_4

    const/4 v0, 0x2

    if-eq p0, v0, :cond_3

    const/4 v0, 0x3

    if-eq p0, v0, :cond_2

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1

    const/4 v0, 0x5

    if-eq p0, v0, :cond_0

    const p0, 0x7f0e05b3

    return p0

    :cond_0
    const p0, 0x7f0e05af

    return p0

    :cond_1
    const p0, 0x7f0e05ad

    return p0

    :cond_2
    const p0, 0x7f0e05b4

    return p0

    :cond_3
    const p0, 0x7f0e05b0

    return p0

    :cond_4
    const p0, 0x7f0e05ae

    return p0

    :cond_5
    const p0, 0x7f0e05b1

    return p0
.end method

.method private startExtract()V
    .locals 3

    .line 844
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "de.telekom.epub.intent.ACTION_OPEN_EXTRACT"

    .line 845
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 846
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->extractDownloadUrl:Ljava/lang/String;

    const-string v2, "de.telekom.epub.intent.EXTRA_EXTRACT_DOWNLOAD_URL"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 847
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->extractCoverUrl:Ljava/lang/String;

    const-string v2, "de.telekom.epub.intent.EXTRA_EXTRACT_COVER_URL"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 848
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->extractPurchaseUrl:Ljava/lang/String;

    const-string v2, "de.telekom.epub.intent.EXTRA_EXTRACT_PURCHASE_URL"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 849
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->extractDeliverableId:Ljava/lang/String;

    const-string v2, "de.telekom.epub.intent.EXTRA_EXTRACT_DELIVERABLE_ID"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 850
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private startHome()V
    .locals 2

    .line 854
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 855
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->startActivity(Landroid/content/Intent;)V

    .line 856
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->finish()V

    return-void
.end method

.method private startLibrary()V
    .locals 2

    .line 860
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 861
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->startActivity(Landroid/content/Intent;)V

    .line 862
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->finish()V

    return-void
.end method

.method private startLogin()V
    .locals 2

    const/4 v0, 0x0

    .line 866
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->mComeFromLoginPage:Ljava/lang/Boolean;

    .line 867
    new-instance v0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ReLoginWithRefreshTokenBusinessServiceListener;-><init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Lde/telekom/epub/ui/activities/ShopWebViewActivity$1;)V

    invoke-static {v0}, Lde/telekom/epub/business/LoginFacade;->reLoginWithRefreshToken(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    return-void
.end method

.method private startSearch()V
    .locals 4

    .line 871
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->urlToCallAfterReStart:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->buildUrlWithShopLogin(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->urlToCallAfterReStart:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    aput-object v0, v3, v1

    const-string v0, "startSearch() urlToCallAfterReStart = %s"

    .line 872
    invoke-static {v0, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 873
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    const-string v1, "about:blank"

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->loadUrl(Ljava/lang/String;)V

    .line 874
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "de.telekom.epub.ui.acitvities.searchActivity.openWebSearch"

    .line 875
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 876
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->searchRequest:Ljava/lang/String;

    if-eqz v1, :cond_0

    const-string v2, "de.telekom.epub.ui.acitvities.searchActivity.searchString"

    .line 877
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 879
    :cond_0
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f08060e

    return v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 666
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 p2, 0x1

    if-ne p2, p1, :cond_0

    .line 668
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->mComeFromLoginPage:Ljava/lang/Boolean;

    .line 669
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->loadNextUrlAfterBreak()V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 678
    invoke-super {p0, p1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onCreate(Landroid/os/Bundle;)V

    .line 679
    new-instance p1, Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-direct {p1, p0}, Lde/telekom/epub/utils/TolinoCookieManager;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    .line 681
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlShop()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->urlToCallAfterReStart:Ljava/lang/String;

    const/4 v0, 0x0

    .line 682
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->buildUrlWithShopLogin(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->urlToCallAfterReStart:Ljava/lang/String;

    .line 683
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->urlToCallAtStart:Ljava/lang/String;

    const p1, 0x7f0b0131

    .line 684
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->setContentView(I)V

    .line 686
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x1

    if-eq p1, v1, :cond_0

    .line 687
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->setRequestedOrientation(I)V

    .line 689
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->findCommonViews()V

    .line 690
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->isLoadingInitialWebsite:Z

    .line 692
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_2

    const-string v2, "de.telekom.epub.shop.extra_deep_link"

    .line 695
    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 697
    iput-object v2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->urlToCallAfterReStart:Ljava/lang/String;

    new-array v3, v1, [Ljava/lang/Object;

    aput-object v2, v3, v0

    const-string v2, "handleIntent() urlToCallAfterReStart = %s"

    .line 698
    invoke-static {v2, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    const-string v2, "de.telekom.epub.intent.EXTRA_BOOLEAN_COMMING_FROM_BROWSER"

    .line 700
    invoke-virtual {p1, v2, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->comingFromBrowser:Z

    :cond_2
    new-array p1, v1, [Ljava/lang/Object;

    .line 702
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->urlToCallAtStart:Ljava/lang/String;

    aput-object v1, p1, v0

    const-string v0, "onCreate() start URL =%s"

    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 3

    .line 710
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->wasMetadataSynchronized:Z

    if-nez v0, :cond_0

    .line 711
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefHomescreenSyncTimestamp(J)V

    .line 713
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->hideSpecialFirstProgressDialog()V

    .line 714
    invoke-super {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 746
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v0}, Lde/telekom/epub/utils/TolinoCookieManager;->handlePause()V

    .line 747
    invoke-super {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 8

    .line 722
    invoke-super {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onResume()V

    .line 723
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v0}, Lde/telekom/epub/utils/TolinoCookieManager;->handleResume()V

    .line 724
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsWifiActive()Z

    move-result v0

    if-nez v0, :cond_0

    .line 725
    new-instance v0, Lde/telekom/epub/business/exceptions/network/WifiIsOffException;

    invoke-direct {v0}, Lde/telekom/epub/business/exceptions/network/WifiIsOffException;-><init>()V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 727
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->initShopWebView()V

    const/4 v0, 0x0

    .line 728
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->mLeaveShop:Z

    .line 729
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->wasMetadataSynchronized:Z

    .line 730
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    const-string v2, "about:blank"

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->loadUrl(Ljava/lang/String;)V

    .line 731
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setVisibility(I)V

    .line 732
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->isLoadingInitialWebsite:Z

    if-eqz v0, :cond_1

    .line 733
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->comingFromBrowser:Z

    if-eqz v0, :cond_1

    .line 734
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->showSpecialFirstProgressDialog()V

    .line 738
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v3

    const/4 v4, 0x0

    .line 739
    new-instance v5, Lde/telekom/epub/ui/activities/ShopWebViewActivity$NetworkConnectionCheckListener;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->urlToCallAfterReStart:Ljava/lang/String;

    invoke-direct {v5, p0, v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$NetworkConnectionCheckListener;-><init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)V

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v1, p0

    move v2, v3

    invoke-virtual/range {v1 .. v7}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    :goto_0
    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    .line 755
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->finish()V

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 8

    .line 763
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v3

    .line 764
    new-instance v5, Lde/telekom/epub/ui/activities/ShopWebViewActivity$NetworkConnectionCheckListener;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->urlToCallAfterReStart:Ljava/lang/String;

    const/4 v1, 0x1

    .line 765
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->buildUrlWithShopLogin(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v5, p0, v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$NetworkConnectionCheckListener;-><init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v1, p0

    move v2, v3

    .line 764
    invoke-virtual/range {v1 .. v7}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    return-void
.end method

.method public showExceptionDialog(Ljava/lang/Throwable;)V
    .locals 2

    .line 775
    instance-of v0, p1, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;

    if-eqz v0, :cond_0

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsLoggedOutDevice()Z

    move-result v0

    if-nez v0, :cond_0

    .line 776
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v0, 0x0

    const-string v1, "com.telekom.epub.application.EXTRA_START_HOME_ACTIVITY_AFTER_LOGIN"

    .line 777
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 778
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 781
    :cond_0
    instance-of v0, p1, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    if-eqz v0, :cond_2

    .line 782
    new-instance v0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$2;-><init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)V

    const/4 v1, 0x0

    .line 790
    invoke-static {p1, p0, v1, v0}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionTwoButtonDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 804
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 805
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :cond_1
    :goto_0
    return-void

    .line 792
    :cond_2
    new-instance v0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$3;-><init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)V

    .line 801
    invoke-super {p0, p1, v0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->showExceptionDialog(Ljava/lang/Throwable;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method protected startHomeScreen()V
    .locals 3

    .line 887
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefHomescreenSyncTimestamp(J)V

    .line 888
    invoke-super {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->startHomeScreen()V

    return-void
.end method
