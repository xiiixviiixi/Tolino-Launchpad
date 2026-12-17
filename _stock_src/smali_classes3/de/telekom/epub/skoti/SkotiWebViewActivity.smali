.class public Lde/telekom/epub/skoti/SkotiWebViewActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "SkotiWebViewActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/skoti/SkotiWebViewActivity$SynchronizeMetadataListener;
    }
.end annotation


# static fields
.field private static compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;


# instance fields
.field private firstProgress:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

.field private mHorizontalProgress:Landroid/widget/ProgressBar;

.field private mLlHeaderNavigation:Landroid/widget/LinearLayout;

.field private mNavigationTextView:Landroid/widget/TextView;

.field private screenController:Lde/telekom/epub/skoti/webview/SkotiScreenController;

.field private skotiWebViewClient:Lde/telekom/epub/skoti/webview/SkotiWebViewClient;

.field private tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

.field private webView:Lde/telekom/epub/skoti/webview/SkotiWebView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 44
    iput-object v0, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->screenController:Lde/telekom/epub/skoti/webview/SkotiScreenController;

    .line 45
    iput-object v0, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->skotiWebViewClient:Lde/telekom/epub/skoti/webview/SkotiWebViewClient;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/skoti/SkotiWebViewActivity;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->startHome()V

    return-void
.end method

.method private static addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 220
    sget-object v0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 221
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    sput-object v0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 223
    :cond_1
    sget-object v0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method public static disposeAll()V
    .locals 1

    .line 227
    sget-object v0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 228
    sget-object v0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    :cond_0
    return-void
.end method

.method private findCommonViews()V
    .locals 1

    const v0, 0x7f0804ba

    .line 68
    invoke-virtual {p0, v0}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->mHorizontalProgress:Landroid/widget/ProgressBar;

    const v0, 0x7f080620

    .line 69
    invoke-virtual {p0, v0}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->mLlHeaderNavigation:Landroid/widget/LinearLayout;

    const v0, 0x7f0800b9

    .line 70
    invoke-virtual {p0, v0}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->mNavigationTextView:Landroid/widget/TextView;

    return-void
.end method

.method public static getSkotiShopUrlWithToken()Ljava/lang/String;
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 63
    invoke-static {}, Lde/telekom/epub/business/rxnet/ApiClient;->getSkotiShopUrl()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 64
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/TokenManager;->getAccessToken()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "%s?token=%s&client=true"

    .line 63
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private initFirstProgress()V
    .locals 9

    const v0, 0x7f0e01b6

    .line 103
    invoke-virtual {p0, v0}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v0, 0x7f0e058f

    .line 104
    invoke-virtual {p0, v0}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 105
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "${PRODUCT_NAME}"

    .line 104
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    .line 106
    new-instance v8, Lde/telekom/epub/skoti/-$$Lambda$SkotiWebViewActivity$LwcGCH1NGy-8o8xLa207ZBLEij4;

    invoke-direct {v8, p0}, Lde/telekom/epub/skoti/-$$Lambda$SkotiWebViewActivity$LwcGCH1NGy-8o8xLa207ZBLEij4;-><init>(Lde/telekom/epub/skoti/SkotiWebViewActivity;)V

    const/4 v1, 0x1

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, p0

    invoke-static/range {v1 .. v8}, Lde/telekom/epub/ui/dialog/DialogFactory;->createNoButtonDialog(ZLandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    iput-object v0, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->firstProgress:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    return-void
.end method

.method private initSkotiWebView()V
    .locals 12

    const v0, 0x7f08061e

    .line 74
    invoke-virtual {p0, v0}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/skoti/webview/SkotiWebView;

    iput-object v0, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    .line 75
    invoke-virtual {v0}, Lde/telekom/epub/skoti/webview/SkotiWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lde/telekom/epub/application/Globals;->getWebViewUserAgent(Landroid/webkit/WebView;Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 76
    iget-object v3, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    invoke-virtual {v3}, Lde/telekom/epub/skoti/webview/SkotiWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v3

    invoke-virtual {v3}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const-string v3, "skoti -> User Agent: %s"

    invoke-static {v3, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v1, v0, [Ljava/lang/Object;

    .line 77
    invoke-static {}, Lde/telekom/epub/application/Globals;->getFontSizeScaleFactor()D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    aput-object v3, v1, v2

    const-string v3, "skoti -> getFontSizeScaleFactor() : %s"

    invoke-static {v3, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 78
    iget-object v1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/skoti/webview/SkotiWebView;->setFocusable(Z)V

    .line 79
    iget-object v1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/skoti/webview/SkotiWebView;->setFocusableInTouchMode(Z)V

    .line 80
    iget-object v1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    invoke-virtual {v1}, Lde/telekom/epub/skoti/webview/SkotiWebView;->requestFocus()Z

    .line 81
    iget-object v1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    invoke-virtual {v1, v2}, Lde/telekom/epub/skoti/webview/SkotiWebView;->setLongClickable(Z)V

    .line 84
    new-instance v1, Lde/telekom/epub/skoti/webview/SkotiScreenController;

    iget-object v3, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->mLlHeaderNavigation:Landroid/widget/LinearLayout;

    invoke-direct {v1, p0, v3}, Lde/telekom/epub/skoti/webview/SkotiScreenController;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    iput-object v1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->screenController:Lde/telekom/epub/skoti/webview/SkotiScreenController;

    const-string v3, "screenController"

    .line 85
    invoke-virtual {v1, v3}, Lde/telekom/epub/skoti/webview/SkotiScreenController;->setJsInterfaceName(Ljava/lang/String;)V

    .line 86
    new-instance v1, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;

    iget-object v5, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->screenController:Lde/telekom/epub/skoti/webview/SkotiScreenController;

    iget-object v7, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    iget-object v8, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->firstProgress:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    iget-object v9, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->mNavigationTextView:Landroid/widget/TextView;

    iget-object v10, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->mLlHeaderNavigation:Landroid/widget/LinearLayout;

    iget-object v11, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    move-object v4, v1

    move-object v6, p0

    invoke-direct/range {v4 .. v11}, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;-><init>(Ljava/lang/Object;Lde/telekom/epub/skoti/SkotiWebViewActivity;Lde/telekom/epub/skoti/webview/SkotiWebView;Lde/telekom/epub/ui/dialog/TelekomAlertDialog;Landroid/widget/TextView;Landroid/widget/LinearLayout;Lde/telekom/epub/utils/TolinoCookieManager;)V

    iput-object v1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->skotiWebViewClient:Lde/telekom/epub/skoti/webview/SkotiWebViewClient;

    .line 87
    iget-object v4, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    invoke-virtual {v4, v1}, Lde/telekom/epub/skoti/webview/SkotiWebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 88
    iget-object v1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    new-instance v4, Lde/telekom/epub/ui/utils/ProgressChromeClient;

    iget-object v5, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->mHorizontalProgress:Landroid/widget/ProgressBar;

    invoke-direct {v4, v5}, Lde/telekom/epub/ui/utils/ProgressChromeClient;-><init>(Landroid/widget/ProgressBar;)V

    invoke-virtual {v1, v4}, Lde/telekom/epub/skoti/webview/SkotiWebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 89
    iget-object v1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    iget-object v4, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->screenController:Lde/telekom/epub/skoti/webview/SkotiScreenController;

    invoke-virtual {v1, v4, v3}, Lde/telekom/epub/skoti/webview/SkotiWebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 91
    iget-object v1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    invoke-virtual {v1}, Lde/telekom/epub/skoti/webview/SkotiWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setAppCacheEnabled(Z)V

    .line 92
    iget-object v1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    invoke-virtual {v1}, Lde/telekom/epub/skoti/webview/SkotiWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 93
    iget-object v1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/skoti/webview/SkotiWebView;->clearCache(Z)V

    .line 94
    iget-object v1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    invoke-virtual {v1}, Lde/telekom/epub/skoti/webview/SkotiWebView;->clearHistory()V

    .line 95
    iget-object v1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    invoke-virtual {v1}, Lde/telekom/epub/skoti/webview/SkotiWebView;->clearFormData()V

    .line 97
    iget-object v1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    new-instance v2, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$LightButtonListener;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$LightButtonListener;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v2}, Lde/telekom/epub/skoti/webview/SkotiWebView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 98
    iget-object v1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    invoke-virtual {v1}, Lde/telekom/epub/skoti/webview/SkotiWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 99
    iget-object v1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    invoke-virtual {v1}, Lde/telekom/epub/skoti/webview/SkotiWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    return-void
.end method

.method private openSkotiBook()V
    .locals 1

    .line 163
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->skotiWebViewClient:Lde/telekom/epub/skoti/webview/SkotiWebViewClient;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->getBookToOpen()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 164
    :goto_0
    invoke-static {p0, v0}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->startSkotiLibrary(Landroid/content/Context;Ljava/lang/String;)V

    .line 165
    invoke-virtual {p0}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->finish()V

    return-void
.end method

.method private reloadWebshopOnWakeUp(Z)V
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 186
    invoke-static {p0, v0, v1, v0, v0}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionState(Landroid/app/Activity;ZZZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 187
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 188
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/skoti/-$$Lambda$SkotiWebViewActivity$kcGHgE-qFePhfhby2sOYWbnzfU0;

    invoke-direct {v1, p0}, Lde/telekom/epub/skoti/-$$Lambda$SkotiWebViewActivity$kcGHgE-qFePhfhby2sOYWbnzfU0;-><init>(Lde/telekom/epub/skoti/SkotiWebViewActivity;)V

    new-instance v2, Lde/telekom/epub/skoti/-$$Lambda$SkotiWebViewActivity$IT7TCkiFIhEXPKC66wu7CFWQrWo;

    invoke-direct {v2, p0, p1}, Lde/telekom/epub/skoti/-$$Lambda$SkotiWebViewActivity$IT7TCkiFIhEXPKC66wu7CFWQrWo;-><init>(Lde/telekom/epub/skoti/SkotiWebViewActivity;Z)V

    .line 189
    invoke-virtual {v0, v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 204
    invoke-static {p1}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method private startHome()V
    .locals 2

    .line 152
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 153
    invoke-virtual {p0, v0}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->startActivity(Landroid/content/Intent;)V

    .line 154
    invoke-virtual {p0}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->finish()V

    return-void
.end method

.method private startLibrary()V
    .locals 1

    const/4 v0, 0x0

    .line 158
    invoke-static {p0, v0}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->startSkotiLibrary(Landroid/content/Context;Ljava/lang/String;)V

    .line 159
    invoke-virtual {p0}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->finish()V

    return-void
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    .line 234
    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->detectLightGesture(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 235
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->startActivity(Landroid/content/Intent;)V

    const/4 p1, 0x1

    return p1

    .line 238
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public synthetic lambda$initFirstProgress$0$SkotiWebViewActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 107
    iget-object p1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->firstProgress:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    if-eqz p1, :cond_0

    .line 108
    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->dismiss()V

    .line 110
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->finish()V

    return-void
.end method

.method public synthetic lambda$reloadWebshopOnWakeUp$1$SkotiWebViewActivity(Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 190
    sget-object v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->CANCELED:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    if-ne p1, v0, :cond_0

    .line 191
    iget-object p1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lde/telekom/epub/skoti/webview/SkotiWebView;->setVisibility(I)V

    .line 192
    invoke-virtual {p0}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->finish()V

    goto :goto_0

    .line 195
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/skoti/webview/SkotiWebView;->setVisibility(I)V

    .line 196
    iget-object p1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    invoke-static {}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->getSkotiShopUrlWithToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/skoti/webview/SkotiWebView;->loadUrl(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public synthetic lambda$reloadWebshopOnWakeUp$2$SkotiWebViewActivity(ZLjava/lang/Throwable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 199
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/skoti/webview/SkotiWebView;->setVisibility(I)V

    if-nez p1, :cond_0

    .line 201
    invoke-static {p0, p2}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->showClosingErrorMsg(Landroid/content/Context;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public loadMetaDataAndStartApp(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string v2, "skoti -> load metadata and start app, action: %s"

    .line 115
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 116
    iget-object v1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    if-eqz v1, :cond_0

    const/16 v2, 0x8

    .line 117
    invoke-virtual {v1, v2}, Lde/telekom/epub/skoti/webview/SkotiWebView;->setVisibility(I)V

    .line 119
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->skotiWebViewClient:Lde/telekom/epub/skoti/webview/SkotiWebViewClient;

    if-eqz v1, :cond_1

    invoke-virtual {v1, v0}, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->setmLeaveShop(Z)V

    :cond_1
    const-string v0, "epublishing://library_skoti"

    .line 121
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 122
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->startLibrary()V

    goto :goto_0

    :cond_2
    const-string v0, "epublishing://openbook_skoti"

    .line 123
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 124
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->openSkotiBook()V

    goto :goto_0

    .line 126
    :cond_3
    new-instance v0, Lde/telekom/epub/skoti/SkotiWebViewActivity$SynchronizeMetadataListener;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/skoti/SkotiWebViewActivity$SynchronizeMetadataListener;-><init>(Lde/telekom/epub/skoti/SkotiWebViewActivity;Ljava/lang/String;)V

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->synchronizeAllMetaData(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 55
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 56
    new-instance p1, Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-direct {p1, p0}, Lde/telekom/epub/utils/TolinoCookieManager;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    const p1, 0x7f0b0136

    .line 57
    invoke-virtual {p0, p1}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->setContentView(I)V

    .line 58
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->initFirstProgress()V

    .line 59
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->findCommonViews()V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 215
    invoke-static {}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->disposeAll()V

    .line 216
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 209
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v0}, Lde/telekom/epub/utils/TolinoCookieManager;->handlePause()V

    .line 210
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 170
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 171
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v0}, Lde/telekom/epub/utils/TolinoCookieManager;->handleResume()V

    .line 173
    invoke-static {}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->isRegistrationStillValid()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    new-array v0, v1, [Ljava/lang/Object;

    const-string v2, "skoti -> onResumeWebShop, invalid registration!"

    .line 174
    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 175
    invoke-static {p0, v1, v0}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->registerDevicePerformAction(Landroid/content/Context;ZLjava/lang/String;)V

    const/4 v1, 0x1

    .line 178
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->initSkotiWebView()V

    .line 179
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    invoke-virtual {v0}, Lde/telekom/epub/skoti/webview/SkotiWebView;->clearView()V

    .line 180
    invoke-direct {p0, v1}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->reloadWebshopOnWakeUp(Z)V

    .line 181
    invoke-static {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->portraitRotationListener(Landroid/app/Activity;)V

    return-void
.end method
