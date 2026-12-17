.class public Lde/telekom/epub/ui/activities/DeviceManagementActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "DeviceManagementActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/DeviceManagementActivity$MenuBackButtonListener;,
        Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController;,
        Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener;,
        Lde/telekom/epub/ui/activities/DeviceManagementActivity$HandshakeWebViewClient;,
        Lde/telekom/epub/ui/activities/DeviceManagementActivity$FinishConnectAndCheckNetworkConnectionListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private deviceManagementWebview:Landroid/webkit/WebView;

.field private isFirstPageCompleteLoaded:Z

.field private isFirstTimeUsage:Z

.field private menuBackButton:Landroid/view/View;

.field private sufficientLoggedOffDevices:Z

.field private tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 387
    const-class v0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 45
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 386
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->isFirstPageCompleteLoaded:Z

    .line 392
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->sufficientLoggedOffDevices:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/DeviceManagementActivity;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->getNewAccessTokenAndCallHandshakeUrl()V

    return-void
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 45
    sget-object v0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/DeviceManagementActivity;)Z
    .locals 0

    .line 45
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->isFirstPageCompleteLoaded:Z

    return p0
.end method

.method static synthetic access$202(Lde/telekom/epub/ui/activities/DeviceManagementActivity;Z)Z
    .locals 0

    .line 45
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->isFirstPageCompleteLoaded:Z

    return p1
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/DeviceManagementActivity;)Z
    .locals 0

    .line 45
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->sufficientLoggedOffDevices:Z

    return p0
.end method

.method static synthetic access$302(Lde/telekom/epub/ui/activities/DeviceManagementActivity;Z)Z
    .locals 0

    .line 45
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->sufficientLoggedOffDevices:Z

    return p1
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/DeviceManagementActivity;)Landroid/webkit/WebView;
    .locals 0

    .line 45
    iget-object p0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/DeviceManagementActivity;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->callHandshakeUrl()V

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/DeviceManagementActivity;)Landroid/view/View;
    .locals 0

    .line 45
    iget-object p0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->menuBackButton:Landroid/view/View;

    return-object p0
.end method

.method private callHandshakeUrl()V
    .locals 3

    const/4 v0, 0x1

    .line 401
    invoke-virtual {p0, v0, v0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->showProgressDialog(ZZ)V

    const/4 v0, 0x0

    .line 402
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->isFirstPageCompleteLoaded:Z

    .line 403
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlHandshake()Ljava/lang/String;

    move-result-object v0

    const-string v1, "?"

    .line 404
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 405
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 407
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 409
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "action=logindevicelimit"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 410
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&lang="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 411
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "#devices"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 412
    iget-object v1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->clearView()V

    .line 413
    iget-object v1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 414
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->requestFocus()Z

    return-void
.end method

.method private getNewAccessTokenAndCallHandshakeUrl()V
    .locals 2

    const/4 v0, 0x1

    .line 419
    invoke-virtual {p0, v0, v0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->showProgressDialog(ZZ)V

    .line 420
    new-instance v0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity$RefreshAccessTokenIsFinishListener;-><init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity;Lde/telekom/epub/ui/activities/DeviceManagementActivity$1;)V

    invoke-static {v0}, Lde/telekom/epub/business/LoginFacade;->reLoginWithRefreshToken(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    return-void
.end method

.method private initCommenViews()V
    .locals 3

    const v0, 0x7f0800b9

    .line 434
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0e0178

    .line 435
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 436
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->initWebview()V

    const v0, 0x7f0800ba

    .line 437
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->menuBackButton:Landroid/view/View;

    .line 438
    new-instance v1, Lde/telekom/epub/ui/activities/DeviceManagementActivity$MenuBackButtonListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/DeviceManagementActivity$MenuBackButtonListener;-><init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity;Lde/telekom/epub/ui/activities/DeviceManagementActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initWebview()V
    .locals 5

    const v0, 0x7f08024d

    .line 443
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    .line 444
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    .line 446
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 449
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    const/4 v2, 0x0

    .line 450
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setSaveFormData(Z)V

    .line 451
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setSavePassword(Z)V

    .line 453
    iget-object v3, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    invoke-static {v3, v2}, Lde/telekom/epub/application/Globals;->getWebViewUserAgent(Landroid/webkit/WebView;Z)Ljava/lang/String;

    move-result-object v2

    .line 454
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    .line 455
    sget-object v0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "User Agent: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 457
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->requestFocus()Z

    .line 458
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearView()V

    .line 459
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearHistory()V

    .line 460
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->clearCache(Z)V

    .line 462
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    new-instance v1, Lde/telekom/epub/ui/activities/DeviceManagementActivity$HandshakeWebViewClient;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/DeviceManagementActivity$HandshakeWebViewClient;-><init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity;Lde/telekom/epub/ui/activities/DeviceManagementActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 463
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    new-instance v1, Lde/telekom/epub/ui/utils/TelekomLogWebChromeClient;

    invoke-direct {v1}, Lde/telekom/epub/ui/utils/TelekomLogWebChromeClient;-><init>()V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 464
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    new-instance v1, Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/DeviceManagementActivity$ScreenController;-><init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity;Lde/telekom/epub/ui/activities/DeviceManagementActivity$1;)V

    const-string v2, "screenController"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f08024c

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 473
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 474
    new-instance p1, Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-direct {p1, p0}, Lde/telekom/epub/utils/TolinoCookieManager;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    const p1, 0x7f0b005f

    .line 475
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->setContentView(I)V

    .line 476
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefFirstTimeUsage()Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->isFirstTimeUsage:Z

    .line 477
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->initCommenViews()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 500
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onDestroy()V

    .line 501
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 502
    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    :cond_0
    return-void
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_2

    .line 514
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->isHomeButtonDisabled()Z

    move-result v0

    if-nez v0, :cond_2

    .line 515
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->sufficientLoggedOffDevices:Z

    if-nez v0, :cond_0

    .line 517
    :try_start_0
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->deleteOAuthTokensOnly()V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 519
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 522
    :cond_0
    :goto_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->isFirstTimeUsage:Z

    if-eqz v0, :cond_2

    .line 523
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->sufficientLoggedOffDevices:Z

    if-eqz v0, :cond_1

    const/4 v0, -0x1

    .line 524
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->setResult(I)V

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 526
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->setResult(I)V

    .line 528
    :goto_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->finish()V

    .line 531
    :cond_2
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/activities/BaseActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onPause()V
    .locals 1

    .line 494
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v0}, Lde/telekom/epub/utils/TolinoCookieManager;->handlePause()V

    .line 495
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 8

    .line 486
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 487
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v0}, Lde/telekom/epub/utils/TolinoCookieManager;->handleResume()V

    .line 488
    new-instance v5, Lde/telekom/epub/ui/activities/DeviceManagementActivity$FinishConnectAndCheckNetworkConnectionListener;

    const/4 v0, 0x0

    invoke-direct {v5, p0, v0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity$FinishConnectAndCheckNetworkConnectionListener;-><init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity;Lde/telekom/epub/ui/activities/DeviceManagementActivity$1;)V

    const/4 v2, 0x1

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 1

    const/4 v0, 0x1

    .line 557
    invoke-virtual {p0, v0, v0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->showProgressDialog(ZZ)V

    .line 558
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->getNewAccessTokenAndCallHandshakeUrl()V

    return-void
.end method
