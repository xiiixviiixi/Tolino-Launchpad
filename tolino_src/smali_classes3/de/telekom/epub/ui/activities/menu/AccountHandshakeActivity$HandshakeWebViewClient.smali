.class Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$HandshakeWebViewClient;
.super Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;
.source "AccountHandshakeActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "HandshakeWebViewClient"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-direct {p0}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$1;)V
    .locals 0

    .line 71
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$HandshakeWebViewClient;-><init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;)V

    return-void
.end method


# virtual methods
.method public doUpdateVisitedHistory(Landroid/webkit/WebView;Ljava/lang/String;Z)V
    .locals 3

    .line 80
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$100()Ljava/lang/String;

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

    .line 81
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->doUpdateVisitedHistory(Landroid/webkit/WebView;Ljava/lang/String;Z)V

    return-void
.end method

.method public onFormResubmission(Landroid/webkit/WebView;Landroid/os/Message;Landroid/os/Message;)V
    .locals 2

    .line 93
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onFormResubmission"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onFormResubmission(Landroid/webkit/WebView;Landroid/os/Message;Landroid/os/Message;)V

    return-void
.end method

.method public onLoadResource(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 3

    .line 105
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onLoadResource url: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onLoadResource(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 3

    .line 117
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPageFinished url "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 120
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$200(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 121
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    const/4 v0, 0x1

    invoke-static {p2, v0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$202(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;Z)Z

    .line 122
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "javascript:((function(){window.handshake_config={token:\""

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 123
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/TokenManager;->getAccessToken()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\",wdycf:\""

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "epublishing://handshakeCancel"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\",libjump:\""

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "epublishing://handshakeFinish"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\",deviceid:\""

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    invoke-static {}, Lde/telekom/epub/application/Globals;->getUniqueDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\"}})())"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 127
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$100()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 129
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$302(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;Z)Z

    goto :goto_0

    .line 131
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->hideProgressDialog()V

    :goto_0
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 3

    .line 146
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPageStarted url "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->isFinishing()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 148
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-virtual {v0, v1, v1}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->showProgressDialog(ZZ)V

    :cond_0
    const-string v0, "epublishing://handshakeFinish"

    .line 150
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 152
    invoke-virtual {p1}, Landroid/webkit/WebView;->stopLoading()V

    .line 153
    invoke-virtual {p1}, Landroid/webkit/WebView;->clearView()V

    const/16 p2, 0x8

    .line 154
    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 156
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$302(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;Z)Z

    .line 157
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    const-class p3, Lde/telekom/epub/ui/activities/ContentActivity;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "de.telekom.epub.intent.EXTRA_SHOULD_TRY_TO_SYNC"

    .line 158
    invoke-virtual {p1, p2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 159
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0xb

    if-lt p2, p3, :cond_1

    const p2, 0x14008000

    .line 160
    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_1
    const-string p2, "de.telekom.epub.intent.EXTRA_IS_ACTIVITY_STACK_EMPTY"

    .line 162
    invoke-virtual {p1, p2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 163
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-static {p2, v1}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$402(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;Z)Z

    .line 164
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->startActivity(Landroid/content/Intent;)V

    .line 165
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->finish()V

    goto :goto_0

    :cond_2
    const-string v0, "epublishing://handshakeCancel"

    .line 166
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 167
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$HandshakeWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$500(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;)V

    goto :goto_0

    .line 169
    :cond_3
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    :goto_0
    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 182
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$100()Ljava/lang/String;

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

    .line 184
    invoke-super {p0, p1, p2, p3, p4}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onReceivedHttpAuthRequest(Landroid/webkit/WebView;Landroid/webkit/HttpAuthHandler;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 196
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onReceivedHttpAuthRequest"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    invoke-super {p0, p1, p2, p3, p4}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onReceivedHttpAuthRequest(Landroid/webkit/WebView;Landroid/webkit/HttpAuthHandler;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 2

    .line 209
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onReceivedSslError"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isUseSSL()Z

    move-result v0

    if-nez v0, :cond_0

    .line 211
    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->proceed()V

    .line 213
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V

    return-void
.end method

.method public onScaleChanged(Landroid/webkit/WebView;FF)V
    .locals 2

    .line 224
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onScaleChanged"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 225
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onScaleChanged(Landroid/webkit/WebView;FF)V

    return-void
.end method

.method public onTooManyRedirects(Landroid/webkit/WebView;Landroid/os/Message;Landroid/os/Message;)V
    .locals 2

    .line 237
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onTooManyRedirects"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 238
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onTooManyRedirects(Landroid/webkit/WebView;Landroid/os/Message;Landroid/os/Message;)V

    return-void
.end method

.method public onUnhandledKeyEvent(Landroid/webkit/WebView;Landroid/view/KeyEvent;)V
    .locals 2

    .line 249
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onUnhandledKeyEvent"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 250
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onUnhandledKeyEvent(Landroid/webkit/WebView;Landroid/view/KeyEvent;)V

    return-void
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 2

    .line 280
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$100()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "shouldInterceptRequest url: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public shouldOverrideKeyEvent(Landroid/webkit/WebView;Landroid/view/KeyEvent;)Z
    .locals 2

    .line 261
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "shouldOverrideKeyEvent"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 262
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->shouldOverrideKeyEvent(Landroid/webkit/WebView;Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 3

    .line 273
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "shouldOverrideUrlLoading url: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 274
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
