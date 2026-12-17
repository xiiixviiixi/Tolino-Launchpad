.class Lde/telekom/epub/ui/activities/AuthorizationActivity$LoginWebViewClient;
.super Lde/telekom/epub/ui/utils/TelekomLogWebViewClient;
.source "AuthorizationActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/AuthorizationActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LoginWebViewClient"
.end annotation


# instance fields
.field private isPaused:Z

.field final synthetic this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/AuthorizationActivity;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$LoginWebViewClient;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-direct {p0}, Lde/telekom/epub/ui/utils/TelekomLogWebViewClient;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/AuthorizationActivity;Lde/telekom/epub/ui/activities/AuthorizationActivity$1;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AuthorizationActivity$LoginWebViewClient;-><init>(Lde/telekom/epub/ui/activities/AuthorizationActivity;)V

    return-void
.end method

.method private getAuthenticationCodeFromUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 43
    invoke-static {}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$000()Ljava/lang/String;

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

    .line 44
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-le v1, v3, :cond_1

    .line 46
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "&"

    .line 47
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 48
    array-length v0, p1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v0, :cond_1

    aget-object v5, p1, v4

    const-string v6, "="

    .line 49
    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 50
    aget-object v6, v5, v3

    const-string v7, "code"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 52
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

    .line 63
    invoke-static {}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$000()Ljava/lang/String;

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

    .line 64
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-le v1, v3, :cond_1

    .line 66
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "&"

    .line 67
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 68
    array-length v0, p1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v0, :cond_1

    aget-object v5, p1, v4

    const-string v6, "="

    .line 69
    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 70
    aget-object v6, v5, v3

    const-string v7, "error"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 72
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

    .line 83
    invoke-static {}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$000()Ljava/lang/String;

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

    .line 84
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 85
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getAuthorizationUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 86
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AuthorizationActivity$LoginWebViewClient;->getAuthenticationCodeFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 88
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v2, "AUTHORIZATION_CODE"

    .line 89
    invoke-virtual {p1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 90
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$LoginWebViewClient;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    const/4 v2, -0x1

    invoke-virtual {v0, v2, p1}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->setResult(ILandroid/content/Intent;)V

    .line 91
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$LoginWebViewClient;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->finish()V

    return v1

    .line 94
    :cond_0
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AuthorizationActivity$LoginWebViewClient;->getErrorFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    const-string v2, "server_error"

    .line 96
    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 97
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$LoginWebViewClient;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    new-instance v2, Lde/telekom/epub/business/exceptions/BackendServerException;

    invoke-direct {v2, v0}, Lde/telekom/epub/business/exceptions/BackendServerException;-><init>(Ljava/lang/String;)V

    invoke-static {p1, v2}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$100(Lde/telekom/epub/ui/activities/AuthorizationActivity;Ljava/lang/Throwable;)V

    goto :goto_0

    .line 99
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$LoginWebViewClient;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    new-instance v2, Lde/telekom/epub/business/exceptions/BackendServerException;

    invoke-direct {v2, p1}, Lde/telekom/epub/business/exceptions/BackendServerException;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v2}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$100(Lde/telekom/epub/ui/activities/AuthorizationActivity;Ljava/lang/Throwable;)V

    .line 101
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$LoginWebViewClient;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$200(Lde/telekom/epub/ui/activities/AuthorizationActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->stopLoading()V

    return v1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    .line 112
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/utils/TelekomLogWebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 113
    invoke-static {}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "LoginWebViewClient::onPageFinished url="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$LoginWebViewClient;->isPaused:Z

    if-nez p1, :cond_0

    .line 115
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$LoginWebViewClient;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->hideProgressDialog()V

    :cond_0
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 3

    .line 121
    invoke-static {}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "LoginWebViewClient::onPageStarted url="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/activities/AuthorizationActivity$LoginWebViewClient;->isAuthorizationURLAndHandleURL(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 124
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$LoginWebViewClient;->isPaused:Z

    .line 125
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/utils/TelekomLogWebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    .line 127
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$LoginWebViewClient;->isPaused:Z

    :goto_0
    return-void
.end method

.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 1

    .line 133
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isUseSSL()Z

    move-result v0

    if-nez v0, :cond_0

    .line 134
    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->proceed()V

    .line 135
    invoke-static {}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$000()Ljava/lang/String;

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

    .line 137
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/utils/TelekomLogWebViewClient;->onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V

    :goto_0
    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 3

    .line 143
    invoke-static {}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "LoginWebViewClient::shouldOverrideUrlLoading url="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0, p2}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->canHandleUrl(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 147
    :cond_0
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/activities/AuthorizationActivity$LoginWebViewClient;->isAuthorizationURLAndHandleURL(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p2, 0x1

    .line 148
    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$LoginWebViewClient;->isPaused:Z

    .line 149
    invoke-virtual {p1}, Landroid/webkit/WebView;->stopLoading()V

    return p2

    .line 152
    :cond_1
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/utils/TelekomLogWebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
