.class Lde/telekom/epub/ui/activities/LoginActivity$3;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/LoginActivity;->initWebView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/LoginActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity;)V
    .locals 0

    .line 759
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 6

    .line 763
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 764
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getAuthorizationUrl()Ljava/lang/String;

    move-result-object v0

    .line 766
    iget-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$800(Lde/telekom/epub/ui/activities/LoginActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    .line 767
    iget-object v2, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/LoginActivity;->access$800(Lde/telekom/epub/ui/activities/LoginActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lde/telekom/epub/application/Globals;->getWebViewUserAgent(Landroid/webkit/WebView;Z)Ljava/lang/String;

    move-result-object v2

    .line 768
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    .line 769
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "User Agent: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v5}, Lde/telekom/epub/ui/activities/LoginActivity;->access$800(Lde/telekom/epub/ui/activities/LoginActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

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

    .line 772
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 774
    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 775
    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    const/4 v4, 0x2

    .line 777
    invoke-virtual {v1, v4}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 778
    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setSavePassword(Z)V

    .line 779
    iget-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$800(Lde/telekom/epub/ui/activities/LoginActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v1

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setScrollingEnabled(Z)V

    .line 781
    iget-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$800(Lde/telekom/epub/ui/activities/LoginActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v1

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->clearCache(Z)V

    .line 782
    iget-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$800(Lde/telekom/epub/ui/activities/LoginActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->clearHistory()V

    .line 783
    iget-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$800(Lde/telekom/epub/ui/activities/LoginActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->clearFormData()V

    .line 785
    iget-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    new-instance v4, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$LightButtonListener;

    invoke-direct {v4, v1}, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$LightButtonListener;-><init>(Landroid/app/Activity;)V

    iput-object v4, v1, Lde/telekom/epub/ui/activities/LoginActivity;->lightListener:Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$LightButtonListener;

    .line 786
    iget-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$800(Lde/telekom/epub/ui/activities/LoginActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v1

    iget-object v4, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/LoginActivity;->lightListener:Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity$LightButtonListener;

    invoke-virtual {v1, v4}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 788
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isMagnModeEnabled()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 789
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string v4, "VIMS"

    const-string v5, "1"

    .line 790
    invoke-virtual {v1, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 791
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/Uri;->getQuery()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    const-string v5, ""

    .line 792
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    .line 795
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&vims=1"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 793
    :cond_1
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "?vims=1"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 797
    :goto_1
    iget-object v4, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v4}, Lde/telekom/epub/ui/activities/LoginActivity;->access$800(Lde/telekom/epub/ui/activities/LoginActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v4

    invoke-virtual {v4, v0, v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->loadUrl(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_2

    .line 799
    :cond_2
    iget-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$800(Lde/telekom/epub/ui/activities/LoginActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v1

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->loadUrl(Ljava/lang/String;)V

    .line 801
    :goto_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/LoginActivity;->access$800(Lde/telekom/epub/ui/activities/LoginActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v0

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setVisibility(I)V

    .line 802
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/LoginActivity;->access$800(Lde/telekom/epub/ui/activities/LoginActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v0

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setFocusable(Z)V

    .line 803
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/LoginActivity;->access$800(Lde/telekom/epub/ui/activities/LoginActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v0

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setFocusableInTouchMode(Z)V

    .line 804
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/LoginActivity;->access$800(Lde/telekom/epub/ui/activities/LoginActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->requestFocus()Z

    .line 805
    new-instance v0, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;Lde/telekom/epub/ui/activities/LoginActivity$1;)V

    .line 807
    iget-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$800(Lde/telekom/epub/ui/activities/LoginActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v1

    new-instance v3, Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-direct {v3, v4, v2}, Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;Lde/telekom/epub/ui/activities/LoginActivity$1;)V

    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 808
    iget-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$800(Lde/telekom/epub/ui/activities/LoginActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/utils/ProgressChromeClient;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v3}, Lde/telekom/epub/ui/activities/LoginActivity;->access$2100(Lde/telekom/epub/ui/activities/LoginActivity;)Landroid/widget/ProgressBar;

    move-result-object v3

    invoke-direct {v2, v3}, Lde/telekom/epub/ui/utils/ProgressChromeClient;-><init>(Landroid/widget/ProgressBar;)V

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 809
    iget-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$800(Lde/telekom/epub/ui/activities/LoginActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v1

    const-string v2, "screenController"

    invoke-virtual {v1, v0, v2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_3

    .line 811
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/LoginActivity;->finish()V

    :goto_3
    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 1

    .line 818
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$3;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$100(Lde/telekom/epub/ui/activities/LoginActivity;Ljava/lang/Throwable;)V

    return-void
.end method
