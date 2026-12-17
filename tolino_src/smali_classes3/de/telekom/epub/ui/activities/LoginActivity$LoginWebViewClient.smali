.class Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;
.super Lde/telekom/epub/ui/utils/TelekomLogWebViewClient;
.source "LoginActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/LoginActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LoginWebViewClient"
.end annotation


# instance fields
.field private countLogin:I

.field private isPaused:Z

.field final synthetic this$0:Lde/telekom/epub/ui/activities/LoginActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity;)V
    .locals 0

    .line 234
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-direct {p0}, Lde/telekom/epub/ui/utils/TelekomLogWebViewClient;-><init>()V

    const/4 p1, 0x0

    .line 236
    iput p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;->countLogin:I

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity;Lde/telekom/epub/ui/activities/LoginActivity$1;)V
    .locals 0

    .line 234
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;)V

    return-void
.end method

.method private getAuthenticationCodeFromUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 241
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "LoginWebViewClient::getAuthenticationCodeFromUrl url="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "?"

    .line 242
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-le v1, v3, :cond_1

    .line 244
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "&"

    .line 245
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 246
    array-length v0, p1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v0, :cond_1

    aget-object v5, p1, v4

    const-string v6, "="

    .line 247
    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 248
    aget-object v6, v5, v3

    const-string v7, "code"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 250
    aget-object p1, v5, v1

    return-object p1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return-object v2
.end method

.method private getErrorFromUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 262
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "LoginWebViewClient::getErrorFromUrl url="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "?"

    .line 263
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-le v1, v3, :cond_1

    .line 265
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "&"

    .line 266
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 267
    array-length v0, p1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v0, :cond_1

    aget-object v5, p1, v4

    const-string v6, "="

    .line 268
    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 269
    aget-object v6, v5, v3

    const-string v7, "error"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 271
    aget-object p1, v5, v1

    return-object p1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return-object v2
.end method

.method private isAuthorizationURLAndHandleURL(Ljava/lang/String;)Z
    .locals 3

    .line 283
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "LoginWebViewClient::isAuthorizationURLAndHandleURL url="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "epublishing://login"

    .line 284
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 285
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getAuthorizationUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 286
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;->getAuthenticationCodeFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 288
    iget-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$800(Lde/telekom/epub/ui/activities/LoginActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object p1

    const/16 v2, 0x8

    invoke-virtual {p1, v2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setVisibility(I)V

    .line 289
    iget p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;->countLogin:I

    if-ge p1, v1, :cond_0

    add-int/2addr p1, v1

    .line 290
    iput p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;->countLogin:I

    .line 291
    iget-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/LoginActivity;->access$900(Lde/telekom/epub/ui/activities/LoginActivity;Ljava/lang/String;)V

    .line 293
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$800(Lde/telekom/epub/ui/activities/LoginActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->stopLoading()V

    return v1

    .line 296
    :cond_1
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;->getErrorFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    const-string v2, "server_error"

    .line 298
    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 299
    iget-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    new-instance v2, Lde/telekom/epub/business/exceptions/BackendServerException;

    invoke-direct {v2, v0}, Lde/telekom/epub/business/exceptions/BackendServerException;-><init>(Ljava/lang/String;)V

    invoke-static {p1, v2}, Lde/telekom/epub/ui/activities/LoginActivity;->access$100(Lde/telekom/epub/ui/activities/LoginActivity;Ljava/lang/Throwable;)V

    goto :goto_0

    .line 301
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    new-instance v2, Lde/telekom/epub/business/exceptions/BackendServerException;

    invoke-direct {v2, p1}, Lde/telekom/epub/business/exceptions/BackendServerException;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v2}, Lde/telekom/epub/ui/activities/LoginActivity;->access$100(Lde/telekom/epub/ui/activities/LoginActivity;Ljava/lang/Throwable;)V

    .line 303
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$800(Lde/telekom/epub/ui/activities/LoginActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->stopLoading()V

    return v1

    :cond_3
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    .line 314
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/utils/TelekomLogWebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 315
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "LoginWebViewClient::onPageFinished url="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 316
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;->isPaused:Z

    if-nez p1, :cond_0

    .line 317
    iget-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/LoginActivity;->hideProgressDialog()V

    :cond_0
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 3

    .line 324
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "LoginWebViewClient::onPageStarted url="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 325
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;->isAuthorizationURLAndHandleURL(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 327
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-virtual {v0, v1, v1}, Lde/telekom/epub/ui/activities/LoginActivity;->showProgressDialog(ZZ)V

    const/4 v0, 0x0

    .line 328
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;->isPaused:Z

    .line 329
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/utils/TelekomLogWebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 331
    :cond_0
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;->isPaused:Z

    :goto_0
    return-void
.end method

.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 1

    .line 338
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isUseSSL()Z

    move-result v0

    if-nez v0, :cond_0

    .line 339
    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->proceed()V

    .line 340
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "ssl error: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 342
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/utils/TelekomLogWebViewClient;->onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V

    :goto_0
    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 3

    .line 349
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "LoginWebViewClient::shouldOverrideUrlLoading url="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 350
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0, p2}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->canHandleUrl(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 353
    :cond_0
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;->isAuthorizationURLAndHandleURL(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p2, 0x1

    .line 354
    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/LoginActivity$LoginWebViewClient;->isPaused:Z

    .line 355
    invoke-virtual {p1}, Landroid/webkit/WebView;->stopLoading()V

    return p2

    .line 358
    :cond_1
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/utils/TelekomLogWebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
