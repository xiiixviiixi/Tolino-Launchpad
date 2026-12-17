.class public Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "AccountHandshakeActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$SettingsMenuBackButtonListener;,
        Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController;,
        Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener;,
        Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$OnStartHandshakeClickListener;,
        Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$HandshakeWebViewClient;,
        Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$FinishConnectAndCheckNetworkConnectionListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private handshakeStartingPage:Landroid/widget/LinearLayout;

.field private handshakeWebview:Landroid/webkit/WebView;

.field private isFirstPageCompleteLoaded:Z

.field private settingsMenuBackButton:Landroid/view/View;

.field private shouldMakeSyncIfUserInterruptProcess:Z

.field private shouldStartHomeScreen:Z

.field private tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 405
    const-class v0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    .line 406
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 54
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 404
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->isFirstPageCompleteLoaded:Z

    .line 412
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->shouldMakeSyncIfUserInterruptProcess:Z

    .line 413
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->shouldStartHomeScreen:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;)V
    .locals 0

    .line 54
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->getNewAccessTokenAndCallHandshakeUrl()V

    return-void
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 54
    sget-object v0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;)Z
    .locals 0

    .line 54
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->isFirstPageCompleteLoaded:Z

    return p0
.end method

.method static synthetic access$202(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;Z)Z
    .locals 0

    .line 54
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->isFirstPageCompleteLoaded:Z

    return p1
.end method

.method static synthetic access$302(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;Z)Z
    .locals 0

    .line 54
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->shouldMakeSyncIfUserInterruptProcess:Z

    return p1
.end method

.method static synthetic access$402(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;Z)Z
    .locals 0

    .line 54
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->shouldStartHomeScreen:Z

    return p1
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;)V
    .locals 0

    .line 54
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->closeWebView()V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;)V
    .locals 0

    .line 54
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->callHandshakeUrl()V

    return-void
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;)Landroid/view/View;
    .locals 0

    .line 54
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->settingsMenuBackButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 54
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->handshakeStartingPage:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method private callHandshakeUrl()V
    .locals 4

    const/4 v0, 0x1

    .line 422
    invoke-virtual {p0, v0, v0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->showProgressDialog(ZZ)V

    const/4 v0, 0x0

    .line 423
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->isFirstPageCompleteLoaded:Z

    .line 424
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlHandshake()Ljava/lang/String;

    move-result-object v1

    const-string v2, "?"

    .line 425
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 426
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 428
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 430
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "action=handshakedevicelimit"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 431
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&lang="

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 432
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#handshake"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 433
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->handshakeWebview:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->clearView()V

    .line 434
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->handshakeWebview:Landroid/webkit/WebView;

    invoke-virtual {v2, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 435
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->handshakeStartingPage:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 436
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->handshakeWebview:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 437
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->handshakeWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->requestFocus()Z

    return-void
.end method

.method private closeWebView()V
    .locals 3

    .line 442
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->handshakeWebview:Landroid/webkit/WebView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 443
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->handshakeStartingPage:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 444
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->settingsMenuBackButton:Landroid/view/View;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    const-string v0, "input_method"

    .line 446
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 447
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->handshakeWebview:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 450
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->initCommenViews()V

    return-void
.end method

.method private getNewAccessTokenAndCallHandshakeUrl()V
    .locals 2

    const/4 v0, 0x1

    .line 455
    invoke-virtual {p0, v0, v0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->showProgressDialog(ZZ)V

    .line 456
    new-instance v0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener;-><init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$1;)V

    invoke-static {v0}, Lde/telekom/epub/business/LoginFacade;->reLoginWithRefreshToken(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    return-void
.end method

.method private initCommenViews()V
    .locals 0

    .line 479
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->initHeaderViews()V

    .line 480
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->initHandshakeInfoPage()V

    .line 481
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->initWebview()V

    return-void
.end method

.method private initHandshakeInfoPage()V
    .locals 4

    const v0, 0x7f080557

    .line 489
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0e0444

    .line 490
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 492
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringBrandName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "${BRAND_NAME}"

    .line 491
    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 493
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f080044

    .line 495
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->handshakeStartingPage:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    .line 496
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const v0, 0x7f080556

    .line 498
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 499
    new-instance v1, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$OnStartHandshakeClickListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$OnStartHandshakeClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initHeaderViews()V
    .locals 3

    const v0, 0x7f0800b9

    .line 470
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0e0446

    .line 471
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0800ba

    .line 472
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->settingsMenuBackButton:Landroid/view/View;

    .line 473
    new-instance v1, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$SettingsMenuBackButtonListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$SettingsMenuBackButtonListener;-><init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 474
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->settingsMenuBackButton:Landroid/view/View;

    const v1, 0x7f060108

    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    return-void
.end method

.method private initWebview()V
    .locals 5

    const v0, 0x7f080045

    .line 504
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->handshakeWebview:Landroid/webkit/WebView;

    const/16 v1, 0x8

    .line 505
    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 507
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->handshakeWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    .line 509
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 512
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    const/4 v2, 0x0

    .line 513
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setSaveFormData(Z)V

    .line 514
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setSavePassword(Z)V

    .line 516
    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->handshakeWebview:Landroid/webkit/WebView;

    invoke-static {v3, v2}, Lde/telekom/epub/application/Globals;->getWebViewUserAgent(Landroid/webkit/WebView;Z)Ljava/lang/String;

    move-result-object v2

    .line 517
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    .line 518
    sget-object v0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "User Agent: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 520
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->handshakeWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->requestFocus()Z

    .line 521
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->handshakeWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearView()V

    .line 522
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->handshakeWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearHistory()V

    .line 523
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->handshakeWebview:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->clearCache(Z)V

    .line 525
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->handshakeWebview:Landroid/webkit/WebView;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$HandshakeWebViewClient;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$HandshakeWebViewClient;-><init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 526
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->handshakeWebview:Landroid/webkit/WebView;

    new-instance v1, Lde/telekom/epub/ui/utils/TelekomLogWebChromeClient;

    invoke-direct {v1}, Lde/telekom/epub/ui/utils/TelekomLogWebChromeClient;-><init>()V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 527
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->handshakeWebview:Landroid/webkit/WebView;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$ScreenController;-><init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$1;)V

    const-string v2, "screenController"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f080043

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 536
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 537
    new-instance p1, Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-direct {p1, p0}, Lde/telekom/epub/utils/TolinoCookieManager;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    const p1, 0x7f0b001f

    .line 538
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->setContentView(I)V

    const/4 p1, 0x0

    .line 539
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->shouldStartHomeScreen:Z

    .line 540
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->initCommenViews()V

    return-void
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 3

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 554
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->isHomeButtonDisabled()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 555
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->shouldStartHomeScreen:Z

    .line 556
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->shouldMakeSyncIfUserInterruptProcess:Z

    if-eqz v0, :cond_0

    .line 557
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefHomescreenSyncTimestamp(J)V

    .line 560
    :cond_0
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/activities/BaseActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onPause()V
    .locals 1

    .line 569
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v0}, Lde/telekom/epub/utils/TolinoCookieManager;->handlePause()V

    .line 570
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    .line 571
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->shouldStartHomeScreen:Z

    if-nez v0, :cond_0

    .line 572
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->closeWebView()V

    :cond_0
    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 545
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 546
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v0}, Lde/telekom/epub/utils/TolinoCookieManager;->handleResume()V

    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 1

    const/4 v0, 0x1

    .line 599
    invoke-virtual {p0, v0, v0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->showProgressDialog(ZZ)V

    .line 600
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->getNewAccessTokenAndCallHandshakeUrl()V

    return-void
.end method
