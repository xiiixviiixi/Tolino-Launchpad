.class public Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "ShopSelectionWebViewActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ShopSelectionWebViewClient;,
        Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;,
        Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$NetworkConnectionCheckListener;
    }
.end annotation


# static fields
.field private static SALT:Ljava/lang/String;

.field private static final TAG:Ljava/lang/String;

.field private static URL_PARAMETER_DEVICE:Ljava/lang/String;

.field private static URL_PARAMETER_RESET:Ljava/lang/String;

.field private static URL_PARAMETER_TOKEN:Ljava/lang/String;


# instance fields
.field private startUrl:Ljava/lang/String;

.field private tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

.field private webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 185
    const-class v0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->TAG:Ljava/lang/String;

    const-string v0, "Z7tW5k2PmxLATEPFHAZNbpUS83WS8cjY"

    .line 191
    sput-object v0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->SALT:Ljava/lang/String;

    const-string v0, "deviceserial"

    .line 193
    sput-object v0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->URL_PARAMETER_DEVICE:Ljava/lang/String;

    const-string v0, "token"

    .line 195
    sput-object v0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->URL_PARAMETER_TOKEN:Ljava/lang/String;

    const-string v0, "resetcode"

    .line 196
    sput-object v0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->URL_PARAMETER_RESET:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;
    .locals 0

    .line 39
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    return-object p0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 39
    sget-object v0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 39
    sget-object v0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->URL_PARAMETER_RESET:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300()Ljava/lang/String;
    .locals 1

    .line 39
    sget-object v0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->SALT:Ljava/lang/String;

    return-object v0
.end method

.method private buildStartUrl()Ljava/lang/String;
    .locals 5

    .line 200
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    .line 201
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlShop()Ljava/lang/String;

    move-result-object v0

    const-string v1, "#"

    .line 203
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 204
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    const/4 v2, 0x0

    .line 205
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    const-string v2, "?"

    .line 208
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v4, "&"

    if-nez v3, :cond_1

    .line 209
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 211
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 214
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->URL_PARAMETER_DEVICE:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getSerialNumber()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 215
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->URL_PARAMETER_TOKEN:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getMigrationToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 216
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private initShopWebView()V
    .locals 5

    const v0, 0x7f08060b

    .line 231
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    .line 233
    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 234
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 235
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 236
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setAppCacheEnabled(Z)V

    .line 237
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    new-array v0, v1, [Ljava/lang/Object;

    .line 239
    iget-object v3, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v3}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v3

    invoke-virtual {v3}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    const-string v3, "User Agent: %s"

    invoke-static {v3, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 240
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setFocusable(Z)V

    .line 241
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setFocusableInTouchMode(Z)V

    .line 242
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->requestFocus()Z

    .line 243
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setLongClickable(Z)V

    .line 244
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    new-instance v3, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ShopSelectionWebViewClient;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ShopSelectionWebViewClient;-><init>(Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$1;)V

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 245
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    new-instance v3, Lde/telekom/epub/ui/utils/TelekomLogWebChromeClient;

    invoke-direct {v3}, Lde/telekom/epub/ui/utils/TelekomLogWebChromeClient;-><init>()V

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 246
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    new-instance v3, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;

    invoke-direct {v3, p0, v4}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;-><init>(Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$1;)V

    const-string v4, "screenController"

    invoke-virtual {v0, v3, v4}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 247
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->clearCache(Z)V

    .line 248
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->clearHistory()V

    .line 249
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->clearFormData()V

    .line 250
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setScrollingEnabled(Z)V

    .line 251
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    new-instance v1, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$LightButtonListener;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$LightButtonListener;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 252
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setSaveFormData(Z)V

    .line 253
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setSavePassword(Z)V

    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f08060c

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 262
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 263
    new-instance p1, Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-direct {p1, p0}, Lde/telekom/epub/utils/TolinoCookieManager;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    const p1, 0x7f0b0130

    .line 264
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->setContentView(I)V

    .line 265
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->buildStartUrl()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->startUrl:Ljava/lang/String;

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 303
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v0}, Lde/telekom/epub/utils/TolinoCookieManager;->handlePause()V

    .line 304
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 1

    .line 274
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    if-eqz v0, :cond_0

    .line 275
    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->stopLoading()V

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 8

    .line 285
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 286
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v0}, Lde/telekom/epub/utils/TolinoCookieManager;->handleResume()V

    .line 287
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsWifiActive()Z

    move-result v0

    if-nez v0, :cond_0

    .line 288
    new-instance v0, Lde/telekom/epub/business/exceptions/network/WifiIsOffException;

    invoke-direct {v0}, Lde/telekom/epub/business/exceptions/network/WifiIsOffException;-><init>()V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 290
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->initShopWebView()V

    .line 291
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->clearView()V

    .line 292
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setVisibility(I)V

    const/4 v0, 0x1

    .line 293
    invoke-virtual {p0, v0, v0}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->showProgressDialog(ZZ)V

    .line 295
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v3

    const/4 v4, 0x0

    .line 296
    new-instance v5, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$NetworkConnectionCheckListener;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->startUrl:Ljava/lang/String;

    invoke-direct {v5, p0, v0}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$NetworkConnectionCheckListener;-><init>(Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;Ljava/lang/String;)V

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v1, p0

    move v2, v3

    invoke-virtual/range {v1 .. v7}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    :goto_0
    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    .line 312
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->finish()V

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 8

    .line 321
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v3

    .line 322
    new-instance v5, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$NetworkConnectionCheckListener;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->startUrl:Ljava/lang/String;

    invoke-direct {v5, p0, v0}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$NetworkConnectionCheckListener;-><init>(Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x1

    move-object v1, p0

    move v2, v3

    invoke-virtual/range {v1 .. v7}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    return-void
.end method
