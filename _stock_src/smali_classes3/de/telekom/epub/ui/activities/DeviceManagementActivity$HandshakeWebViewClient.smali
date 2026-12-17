.class Lde/telekom/epub/ui/activities/DeviceManagementActivity$HandshakeWebViewClient;
.super Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;
.source "DeviceManagementActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/DeviceManagementActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "HandshakeWebViewClient"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-direct {p0}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity;Lde/telekom/epub/ui/activities/DeviceManagementActivity$1;)V
    .locals 0

    .line 62
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity$HandshakeWebViewClient;-><init>(Lde/telekom/epub/ui/activities/DeviceManagementActivity;)V

    return-void
.end method


# virtual methods
.method public doUpdateVisitedHistory(Landroid/webkit/WebView;Ljava/lang/String;Z)V
    .locals 3

    .line 71
    invoke-static {}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "doUpdateVisitedHistory() url: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " - isReload: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->doUpdateVisitedHistory(Landroid/webkit/WebView;Ljava/lang/String;Z)V

    return-void
.end method

.method public onFormResubmission(Landroid/webkit/WebView;Landroid/os/Message;Landroid/os/Message;)V
    .locals 2

    .line 84
    invoke-static {}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onFormResubmission"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onFormResubmission(Landroid/webkit/WebView;Landroid/os/Message;Landroid/os/Message;)V

    return-void
.end method

.method public onLoadResource(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 3

    .line 96
    invoke-static {}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onLoadResource url: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onLoadResource(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 3

    .line 108
    invoke-static {}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPageFinished url "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 110
    iget-object p2, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$200(Lde/telekom/epub/ui/activities/DeviceManagementActivity;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 111
    iget-object p2, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    const/4 v0, 0x1

    invoke-static {p2, v0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$202(Lde/telekom/epub/ui/activities/DeviceManagementActivity;Z)Z

    .line 112
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "javascript:((function(){window.handshake_config={token:\""

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->getAccessToken()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\",wdycf:\""

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "epublishing://handshakeCancel"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\",libjump:\""

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "epublishing://handshakeFinish"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\",deviceid:\""

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    invoke-static {}, Lde/telekom/epub/application/Globals;->getUniqueDeviceId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\"}})())"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 119
    invoke-static {}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_0

    .line 122
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->hideProgressDialog()V

    :goto_0
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 3

    .line 137
    invoke-static {}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPageStarted url "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->isFinishing()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 139
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-virtual {v0, v1, v1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->showProgressDialog(ZZ)V

    :cond_0
    const-string v0, "epublishing://handshakeFinish"

    .line 141
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/16 v2, 0x8

    if-eqz v0, :cond_1

    .line 142
    iget-object p2, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-static {p2, v1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$302(Lde/telekom/epub/ui/activities/DeviceManagementActivity;Z)Z

    .line 143
    invoke-virtual {p1}, Landroid/webkit/WebView;->stopLoading()V

    .line 144
    invoke-virtual {p1}, Landroid/webkit/WebView;->clearView()V

    .line 145
    iget-object p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$400(Lde/telekom/epub/ui/activities/DeviceManagementActivity;)Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 146
    iget-object p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->setResult(I)V

    .line 147
    iget-object p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->progressDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 148
    iget-object p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->finish()V

    goto :goto_0

    :cond_1
    const-string v0, "epublishing://handshakeCancel"

    .line 149
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 150
    iget-object p2, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->setResult(I)V

    .line 151
    invoke-virtual {p1}, Landroid/webkit/WebView;->stopLoading()V

    .line 152
    iget-object p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$400(Lde/telekom/epub/ui/activities/DeviceManagementActivity;)Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 153
    iget-object p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->progressDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 154
    iget-object p1, p0, Lde/telekom/epub/ui/activities/DeviceManagementActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/DeviceManagementActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->finish()V

    goto :goto_0

    .line 156
    :cond_2
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    :goto_0
    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 169
    invoke-static {}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReceivedError failingUrl "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " - errorCode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " - description: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    invoke-super {p0, p1, p2, p3, p4}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onReceivedHttpAuthRequest(Landroid/webkit/WebView;Landroid/webkit/HttpAuthHandler;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 183
    invoke-static {}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onReceivedHttpAuthRequest"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    invoke-super {p0, p1, p2, p3, p4}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onReceivedHttpAuthRequest(Landroid/webkit/WebView;Landroid/webkit/HttpAuthHandler;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 2

    .line 196
    invoke-static {}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onReceivedSslError"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isUseSSL()Z

    move-result v0

    if-nez v0, :cond_0

    .line 198
    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->proceed()V

    .line 200
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V

    return-void
.end method

.method public onScaleChanged(Landroid/webkit/WebView;FF)V
    .locals 2

    .line 211
    invoke-static {}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onScaleChanged"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 212
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onScaleChanged(Landroid/webkit/WebView;FF)V

    return-void
.end method

.method public onTooManyRedirects(Landroid/webkit/WebView;Landroid/os/Message;Landroid/os/Message;)V
    .locals 2

    .line 224
    invoke-static {}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onTooManyRedirects"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 225
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onTooManyRedirects(Landroid/webkit/WebView;Landroid/os/Message;Landroid/os/Message;)V

    return-void
.end method

.method public onUnhandledKeyEvent(Landroid/webkit/WebView;Landroid/view/KeyEvent;)V
    .locals 2

    .line 236
    invoke-static {}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onUnhandledKeyEvent"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 237
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onUnhandledKeyEvent(Landroid/webkit/WebView;Landroid/view/KeyEvent;)V

    return-void
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public shouldOverrideKeyEvent(Landroid/webkit/WebView;Landroid/view/KeyEvent;)Z
    .locals 2

    .line 248
    invoke-static {}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "shouldOverrideKeyEvent"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 249
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->shouldOverrideKeyEvent(Landroid/webkit/WebView;Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 3

    .line 260
    invoke-static {}, Lde/telekom/epub/ui/activities/DeviceManagementActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "shouldOverrideUrlLoading url: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
