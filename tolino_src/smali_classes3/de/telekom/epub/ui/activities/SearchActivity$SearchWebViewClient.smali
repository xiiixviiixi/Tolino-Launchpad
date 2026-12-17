.class Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;
.super Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;
.source "SearchActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/SearchActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SearchWebViewClient"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/SearchActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/SearchActivity;)V
    .locals 0

    .line 325
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-direct {p0}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/SearchActivity;Lde/telekom/epub/ui/activities/SearchActivity$1;)V
    .locals 0

    .line 325
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;-><init>(Lde/telekom/epub/ui/activities/SearchActivity;)V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 3

    .line 332
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 333
    invoke-static {}, Lde/telekom/epub/ui/activities/SearchActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPageFinished: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", had connection error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1100(Lde/telekom/epub/ui/activities/SearchActivity;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 335
    :cond_0
    invoke-static {}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1800()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1100(Lde/telekom/epub/ui/activities/SearchActivity;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 336
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 337
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1502(Lde/telekom/epub/ui/activities/SearchActivity;Z)Z

    .line 338
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1600(Lde/telekom/epub/ui/activities/SearchActivity;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1400(Lde/telekom/epub/ui/activities/SearchActivity;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 339
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->hideProgressDialog()V

    :cond_2
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 3

    .line 350
    invoke-static {}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1800()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1100(Lde/telekom/epub/ui/activities/SearchActivity;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 351
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 352
    invoke-static {}, Lde/telekom/epub/ui/activities/SearchActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPageStarted: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 356
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1400(Lde/telekom/epub/ui/activities/SearchActivity;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 357
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Lde/telekom/epub/ui/activities/SearchActivity;->showProgressDialog(ZZ)V

    .line 359
    :cond_1
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    :cond_2
    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 369
    invoke-static {}, Lde/telekom/epub/ui/activities/SearchActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "failed loading page: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " | "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x6

    if-ne p2, v0, :cond_0

    .line 371
    iget-object p2, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    const/4 p3, 0x1

    invoke-virtual {p2, p3, p3}, Lde/telekom/epub/ui/activities/SearchActivity;->showProgressDialog(ZZ)V

    .line 372
    invoke-virtual {p1}, Landroid/webkit/WebView;->clearView()V

    .line 373
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p1, p3}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1102(Lde/telekom/epub/ui/activities/SearchActivity;Z)Z

    .line 374
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v2

    .line 375
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    const/4 v3, 0x0

    new-instance v4, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListenerAfterDisconnect;

    invoke-direct {v4, v0, p4}, Lde/telekom/epub/ui/activities/SearchActivity$NetworkConnectionCheckListenerAfterDisconnect;-><init>(Lde/telekom/epub/ui/activities/SearchActivity;Ljava/lang/String;)V

    const/4 v5, 0x1

    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    .line 376
    invoke-static {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1400(Lde/telekom/epub/ui/activities/SearchActivity;)Z

    move-result v6

    move v1, v2

    .line 375
    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/ui/activities/SearchActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    goto :goto_0

    .line 378
    :cond_0
    invoke-super {p0, p1, p2, p3, p4}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onReceivedHttpAuthRequest(Landroid/webkit/WebView;Landroid/webkit/HttpAuthHandler;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 388
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 389
    invoke-static {}, Lde/telekom/epub/ui/activities/SearchActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "http auth request: host="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " | realm="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 391
    :cond_0
    invoke-super {p0, p1, p2, p3, p4}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onReceivedHttpAuthRequest(Landroid/webkit/WebView;Landroid/webkit/HttpAuthHandler;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 1

    .line 400
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isUseSSL()Z

    move-result p1

    if-nez p1, :cond_0

    .line 401
    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->proceed()V

    .line 402
    invoke-static {}, Lde/telekom/epub/ui/activities/SearchActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "ssl error: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 9

    .line 412
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 413
    invoke-static {}, Lde/telekom/epub/ui/activities/SearchActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "shouldOverrideUrlLoading: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 415
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0, p2}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->canHandleUrl(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return v1

    :cond_1
    const-string v0, "epublishing://opensearchresult"

    .line 420
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    .line 422
    invoke-static {p2}, Lde/telekom/epub/utils/Utils;->extractGetParametersFromUrl(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    .line 425
    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_2

    const-string p2, "targeturl"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 426
    invoke-static {v2}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1802(Z)Z

    .line 427
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 428
    iget-object p2, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p2, p1}, Lde/telekom/epub/ui/utils/ActivitySwitcher;->startShop(Landroid/content/Context;Ljava/lang/String;)V

    .line 429
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1200(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/WebView;->stopLoading()V

    :cond_2
    return v1

    :cond_3
    const-string v0, "epublishing://openextract"

    .line 434
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 436
    invoke-static {p2}, Lde/telekom/epub/utils/Utils;->extractGetParametersFromUrl(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    .line 439
    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_4

    const-string p2, "extractdownloadurl"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4

    const-string p2, "extractcoverurl"

    .line 440
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4

    const-string p2, "extractdeliverableid"

    .line 441
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4

    const-string p2, "extractpurchaseurl"

    .line 442
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 444
    invoke-static {v2}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1802(Z)Z

    .line 445
    iget-object p2, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/SearchActivity;->access$1200(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/webkit/WebView;

    move-result-object p2

    invoke-virtual {p2}, Landroid/webkit/WebView;->stopLoading()V

    .line 446
    iget-object p2, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-virtual {p2, v2, v2}, Lde/telekom/epub/ui/activities/SearchActivity;->showProgressDialog(ZZ)V

    .line 447
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v4

    .line 448
    iget-object v2, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    const/4 v5, 0x0

    new-instance v6, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient$1;

    invoke-direct {v6, p0, p1}, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient$1;-><init>(Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;Landroid/os/Bundle;)V

    const/4 v7, 0x1

    const/4 v8, 0x1

    move v3, v4

    invoke-virtual/range {v2 .. v8}, Lde/telekom/epub/ui/activities/SearchActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    :cond_4
    return v1

    .line 485
    :cond_5
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
