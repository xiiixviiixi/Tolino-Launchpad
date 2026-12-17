.class Lde/telekom/epub/ui/activities/AuthorizationActivity$3;
.super Ljava/lang/Object;
.source "AuthorizationActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/AuthorizationActivity;->initWebView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/AuthorizationActivity;)V
    .locals 0

    .line 219
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 6

    .line 223
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 224
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "AUTHORIZATION_URL"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 228
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$200(Lde/telekom/epub/ui/activities/AuthorizationActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    .line 229
    iget-object v2, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$200(Lde/telekom/epub/ui/activities/AuthorizationActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lde/telekom/epub/application/Globals;->getWebViewUserAgent(Landroid/webkit/WebView;Z)Ljava/lang/String;

    move-result-object v2

    .line 230
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    .line 231
    invoke-static {}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$000()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "User Agent: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-static {v5}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$200(Lde/telekom/epub/ui/activities/AuthorizationActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v5

    invoke-virtual {v5}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v5

    invoke-virtual {v5}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    .line 234
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 236
    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 237
    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    const/4 v4, 0x2

    .line 239
    invoke-virtual {v1, v4}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 240
    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setSavePassword(Z)V

    .line 241
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$200(Lde/telekom/epub/ui/activities/AuthorizationActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v1

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setScrollingEnabled(Z)V

    .line 243
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$200(Lde/telekom/epub/ui/activities/AuthorizationActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v1

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->clearCache(Z)V

    .line 244
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$200(Lde/telekom/epub/ui/activities/AuthorizationActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->clearHistory()V

    .line 245
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$200(Lde/telekom/epub/ui/activities/AuthorizationActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->clearFormData()V

    .line 246
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$200(Lde/telekom/epub/ui/activities/AuthorizationActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v1

    new-instance v4, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$LightButtonListener;

    iget-object v5, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-direct {v4, v5}, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$LightButtonListener;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v4}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 247
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isMagnModeEnabled()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 248
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string v4, "VIMS"

    const-string v5, "1"

    .line 249
    invoke-virtual {v1, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 250
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/Uri;->getQuery()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_2

    const-string v5, ""

    .line 251
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    .line 254
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&vims=1"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 252
    :cond_2
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "?vims=1"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 256
    :goto_1
    iget-object v4, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-static {v4}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$200(Lde/telekom/epub/ui/activities/AuthorizationActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v4

    invoke-virtual {v4, v0, v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->loadUrl(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_2

    .line 258
    :cond_3
    iget-object v1, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$200(Lde/telekom/epub/ui/activities/AuthorizationActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v1

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->loadUrl(Ljava/lang/String;)V

    .line 260
    :goto_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$200(Lde/telekom/epub/ui/activities/AuthorizationActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v0

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setVisibility(I)V

    .line 261
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$200(Lde/telekom/epub/ui/activities/AuthorizationActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v0

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setFocusable(Z)V

    .line 262
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$200(Lde/telekom/epub/ui/activities/AuthorizationActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v0

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setFocusableInTouchMode(Z)V

    .line 263
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$200(Lde/telekom/epub/ui/activities/AuthorizationActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->requestFocus()Z

    .line 264
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$200(Lde/telekom/epub/ui/activities/AuthorizationActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/AuthorizationActivity$LoginWebViewClient;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lde/telekom/epub/ui/activities/AuthorizationActivity$LoginWebViewClient;-><init>(Lde/telekom/epub/ui/activities/AuthorizationActivity;Lde/telekom/epub/ui/activities/AuthorizationActivity$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    goto :goto_3

    .line 266
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->finish()V

    :goto_3
    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 1

    .line 273
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$3;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$100(Lde/telekom/epub/ui/activities/AuthorizationActivity;Ljava/lang/Throwable;)V

    return-void
.end method
