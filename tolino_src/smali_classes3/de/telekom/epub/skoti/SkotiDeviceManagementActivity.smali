.class public Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "SkotiDeviceManagementActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$MenuBackButtonListener;,
        Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$ScreenController;,
        Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$HandshakeWebViewClient;
    }
.end annotation


# instance fields
.field private compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field private deviceManagementWebview:Landroid/webkit/WebView;

.field private menuBackButton:Landroid/view/View;

.field private progressDialog:Landroid/app/Dialog;

.field private tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->showProgressDialog()V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;)Landroid/view/View;
    .locals 0

    .line 41
    iget-object p0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->menuBackButton:Landroid/view/View;

    return-object p0
.end method

.method private callSkotiHandshakeUrl()V
    .locals 1

    .line 244
    new-instance v0, Lde/telekom/epub/skoti/-$$Lambda$SkotiDeviceManagementActivity$U_uM7SOIG5WQag7vR9KhF5YEYkA;

    invoke-direct {v0, p0}, Lde/telekom/epub/skoti/-$$Lambda$SkotiDeviceManagementActivity$U_uM7SOIG5WQag7vR9KhF5YEYkA;-><init>(Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private initCommenViews()V
    .locals 3

    const v0, 0x7f0800b9

    .line 253
    invoke-virtual {p0, v0}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0e0178

    .line 254
    invoke-virtual {p0, v1}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 255
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->initWebview()V

    const v0, 0x7f0800ba

    .line 256
    invoke-virtual {p0, v0}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->menuBackButton:Landroid/view/View;

    .line 257
    new-instance v1, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$MenuBackButtonListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$MenuBackButtonListener;-><init>(Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initWebview()V
    .locals 4

    const v0, 0x7f08024e

    .line 261
    invoke-virtual {p0, v0}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    iput-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    .line 262
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    .line 264
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 267
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    const/4 v2, 0x0

    .line 268
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setSaveFormData(Z)V

    .line 269
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setSavePassword(Z)V

    .line 271
    iget-object v3, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    invoke-static {v3, v2}, Lde/telekom/epub/application/Globals;->getWebViewUserAgent(Landroid/webkit/WebView;Z)Ljava/lang/String;

    move-result-object v3

    .line 272
    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    new-array v0, v1, [Ljava/lang/Object;

    aput-object v3, v0, v2

    const-string v2, "User Agent: %s"

    .line 273
    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 275
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->requestFocus()Z

    .line 276
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearView()V

    .line 277
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearHistory()V

    .line 278
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->clearCache(Z)V

    .line 280
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    new-instance v1, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$HandshakeWebViewClient;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$HandshakeWebViewClient;-><init>(Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$1;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 281
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    new-instance v1, Lde/telekom/epub/ui/utils/TelekomLogWebChromeClient;

    invoke-direct {v1}, Lde/telekom/epub/ui/utils/TelekomLogWebChromeClient;-><init>()V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 282
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    new-instance v1, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$ScreenController;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$ScreenController;-><init>(Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$1;)V

    const-string v2, "screenController"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method private showProgressDialog()V
    .locals 1

    .line 327
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->progressDialog:Landroid/app/Dialog;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 328
    invoke-static {p0, v0, v0}, Lde/telekom/epub/skoti/utils/SkotiUi;->createProgressDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnCancelListener;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->progressDialog:Landroid/app/Dialog;

    .line 330
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 331
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->progressDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_1
    return-void
.end method


# virtual methods
.method addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 342
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 343
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 345
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method public dismissProgressDialog()V
    .locals 1

    .line 336
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->progressDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 337
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->progressDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method

.method disposeAll()V
    .locals 1

    .line 349
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 350
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    .line 352
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    .line 353
    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    .line 355
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->progressDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 356
    iput-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->progressDialog:Landroid/app/Dialog;

    return-void
.end method

.method public synthetic lambda$callSkotiHandshakeUrl$0$SkotiDeviceManagementActivity()V
    .locals 2

    .line 245
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->showProgressDialog()V

    .line 246
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearView()V

    .line 247
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    invoke-static {}, Lde/telekom/epub/business/rxnet/ApiClient;->getSkotiDeviceManagementUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 248
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->deviceManagementWebview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->requestFocus()Z

    return-void
.end method

.method public synthetic lambda$onResume$1$SkotiDeviceManagementActivity(Ljava/lang/Boolean;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 306
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->callSkotiHandshakeUrl()V

    return-void
.end method

.method public synthetic lambda$onResume$2$SkotiDeviceManagementActivity(Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 308
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    .line 309
    invoke-virtual {p0}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->dismissProgressDialog()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 290
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 291
    new-instance p1, Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-direct {p1, p0}, Lde/telekom/epub/utils/TolinoCookieManager;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    const p1, 0x7f0b0060

    .line 292
    invoke-virtual {p0, p1}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->setContentView(I)V

    .line 293
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->initCommenViews()V

    .line 294
    new-instance p1, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 322
    invoke-virtual {p0}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->disposeAll()V

    .line 323
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 316
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v0}, Lde/telekom/epub/utils/TolinoCookieManager;->handlePause()V

    .line 317
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 302
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 303
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v0}, Lde/telekom/epub/utils/TolinoCookieManager;->handleResume()V

    const/4 v0, 0x1

    .line 304
    invoke-static {p0, v0}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnection(Landroid/app/Activity;Z)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/skoti/-$$Lambda$SkotiDeviceManagementActivity$tIOSNy38ORRUumo_YL-7IrikZXI;

    invoke-direct {v1, p0}, Lde/telekom/epub/skoti/-$$Lambda$SkotiDeviceManagementActivity$tIOSNy38ORRUumo_YL-7IrikZXI;-><init>(Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;)V

    new-instance v2, Lde/telekom/epub/skoti/-$$Lambda$SkotiDeviceManagementActivity$N-Z0Ly7KUOOJUrYLfdQXbv5U3JQ;

    invoke-direct {v2, p0}, Lde/telekom/epub/skoti/-$$Lambda$SkotiDeviceManagementActivity$N-Z0Ly7KUOOJUrYLfdQXbv5U3JQ;-><init>(Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;)V

    .line 305
    invoke-virtual {v0, v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    .line 311
    invoke-virtual {p0, v0}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method
