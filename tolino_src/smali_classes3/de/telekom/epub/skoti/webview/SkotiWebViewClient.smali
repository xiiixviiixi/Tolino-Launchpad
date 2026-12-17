.class public Lde/telekom/epub/skoti/webview/SkotiWebViewClient;
.super Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;
.source "SkotiWebViewClient.java"


# instance fields
.field private bookToOpen:Ljava/lang/String;

.field private errorCount:I

.field private firstProgress:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

.field private lastUrlLoadedWithError:Ljava/lang/String;

.field private mLeaveShop:Z

.field private final mLlHeaderNavigation:Landroid/widget/LinearLayout;

.field private final mNavigationTextView:Landroid/widget/TextView;

.field private final screenController:Lde/telekom/epub/skoti/webview/SkotiScreenController;

.field private final skotiWebViewActivity:Lde/telekom/epub/skoti/SkotiWebViewActivity;

.field private final tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

.field private final webView:Lde/telekom/epub/skoti/webview/SkotiWebView;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Lde/telekom/epub/skoti/SkotiWebViewActivity;Lde/telekom/epub/skoti/webview/SkotiWebView;Lde/telekom/epub/ui/dialog/TelekomAlertDialog;Landroid/widget/TextView;Landroid/widget/LinearLayout;Lde/telekom/epub/utils/TolinoCookieManager;)V
    .locals 1

    .line 50
    invoke-direct {p0}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;-><init>()V

    const/4 v0, 0x0

    .line 42
    iput-object v0, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->bookToOpen:Ljava/lang/String;

    const/4 v0, 0x0

    .line 43
    iput-boolean v0, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->mLeaveShop:Z

    .line 44
    iput v0, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->errorCount:I

    const-string v0, ""

    .line 45
    iput-object v0, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->lastUrlLoadedWithError:Ljava/lang/String;

    .line 51
    iput-object p7, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    .line 52
    iput-object p2, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->skotiWebViewActivity:Lde/telekom/epub/skoti/SkotiWebViewActivity;

    .line 53
    iput-object p3, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    .line 54
    check-cast p1, Lde/telekom/epub/skoti/webview/SkotiScreenController;

    iput-object p1, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->screenController:Lde/telekom/epub/skoti/webview/SkotiScreenController;

    .line 55
    iput-object p4, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->firstProgress:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    .line 56
    iput-object p5, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->mNavigationTextView:Landroid/widget/TextView;

    .line 57
    iput-object p6, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->mLlHeaderNavigation:Landroid/widget/LinearLayout;

    return-void
.end method

.method private handleSpecialUrl(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 v1, 0x1

    aput-object p2, v0, v1

    const-string v1, "skoti -> handleSpecialUrl(%s, %s)"

    .line 67
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 68
    iget-object v0, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->webView:Lde/telekom/epub/skoti/webview/SkotiWebView;

    invoke-virtual {v0}, Lde/telekom/epub/skoti/webview/SkotiWebView;->stopLoading()V

    const-string v0, "epublishing://openbook_skoti"

    .line 70
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 72
    invoke-static {p1}, Lde/telekom/epub/utils/Utils;->extractGetParametersFromUrl(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    .line 75
    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "deliverableid"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 76
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->bookToOpen:Ljava/lang/String;

    .line 80
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->skotiWebViewActivity:Lde/telekom/epub/skoti/SkotiWebViewActivity;

    invoke-virtual {p1, p2}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->loadMetaDataAndStartApp(Ljava/lang/String;)V

    return-void
.end method

.method private hideKeyboard()V
    .locals 3

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "skoti -> Hide keyboard..."

    .line 84
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 85
    iget-object v0, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->skotiWebViewActivity:Lde/telekom/epub/skoti/SkotiWebViewActivity;

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 86
    iget-object v1, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->skotiWebViewActivity:Lde/telekom/epub/skoti/SkotiWebViewActivity;

    const v2, 0x7f08061f

    invoke-virtual {v1, v2}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 88
    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_0
    return-void
.end method


# virtual methods
.method public doUpdateVisitedHistory(Landroid/webkit/WebView;Ljava/lang/String;Z)V
    .locals 0

    .line 62
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->doUpdateVisitedHistory(Landroid/webkit/WebView;Ljava/lang/String;Z)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string p2, "skoti -> doUpdateVisitedHistory begin"

    .line 63
    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public getBookToOpen()Ljava/lang/String;
    .locals 1

    .line 240
    iget-object v0, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->bookToOpen:Ljava/lang/String;

    return-object v0
.end method

.method public synthetic lambda$onReceivedSslError$0$SkotiWebViewClient(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 217
    iget-object p1, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->skotiWebViewActivity:Lde/telekom/epub/skoti/SkotiWebViewActivity;

    invoke-virtual {p1}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->finish()V

    return-void
.end method

.method public onFormResubmission(Landroid/webkit/WebView;Landroid/os/Message;Landroid/os/Message;)V
    .locals 0

    .line 94
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onFormResubmission(Landroid/webkit/WebView;Landroid/os/Message;Landroid/os/Message;)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string p2, "skoti -> onFormResubmission begin"

    .line 95
    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public onLoadResource(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 1

    .line 100
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onLoadResource(Landroid/webkit/WebView;Ljava/lang/String;)V

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p2, p1, v0

    const-string p2, "skoti -> onLoadResource begin: %s"

    .line 101
    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 6

    .line 109
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const-string v3, "skoti -> loaded page: %s"

    .line 110
    invoke-static {v3, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 112
    iget-object v1, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->firstProgress:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    .line 114
    :try_start_0
    invoke-virtual {v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 115
    iget-object v1, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->firstProgress:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    invoke-virtual {v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    new-array v4, v2, [Ljava/lang/Object;

    const-string v5, "skoti -> Unable to dismiss dialog, activity already destroyed?"

    .line 118
    invoke-static {v5, v4}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 119
    invoke-static {v1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    .line 121
    :cond_0
    :goto_0
    iput-object v3, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->firstProgress:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    .line 126
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->screenController:Lde/telekom/epub/skoti/webview/SkotiScreenController;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lde/telekom/epub/skoti/webview/SkotiScreenController;->getNavigationHeaderTitle()Ljava/lang/String;

    move-result-object v3

    :cond_2
    if-eqz v3, :cond_3

    .line 127
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3

    .line 128
    iget-object p1, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->mNavigationTextView:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 130
    :cond_3
    iget-object v1, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->mNavigationTextView:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getTitle()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    new-array p1, v0, [Ljava/lang/Object;

    .line 133
    iget-object v1, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v1, p2}, Lde/telekom/epub/utils/TolinoCookieManager;->getCookieForUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v2

    const-string v1, "skoti -> cookie %s"

    invoke-static {v1, p1}, Ltimber/log/Timber;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array p1, v0, [Ljava/lang/Object;

    aput-object p2, p1, v2

    const-string p2, "skoti -> onPageFinished: %s"

    .line 134
    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 135
    iget-object p1, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->screenController:Lde/telekom/epub/skoti/webview/SkotiScreenController;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lde/telekom/epub/skoti/webview/SkotiScreenController;->shouldShowHeader()Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_2

    :cond_4
    const/4 v0, 0x0

    .line 136
    :goto_2
    iget-object p1, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->mLlHeaderNavigation:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_5

    goto :goto_3

    :cond_5
    const/16 v2, 0x8

    :goto_3
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 4

    .line 144
    invoke-direct {p0}, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->hideKeyboard()V

    .line 145
    iget-boolean v0, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->mLeaveShop:Z

    if-nez v0, :cond_3

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const-string v3, "skoti -> onPageStarted: %s"

    .line 146
    invoke-static {v3, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v0, v0, [Ljava/lang/Object;

    .line 147
    iget-object v1, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v1, p2}, Lde/telekom/epub/utils/TolinoCookieManager;->getCookieForUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    const-string v1, "skoti -> cookie %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v0, "epublishing://openbook_skoti"

    .line 150
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 151
    invoke-direct {p0, p2, v0}, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->handleSpecialUrl(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, "epublishing://library_skoti"

    .line 153
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 154
    invoke-direct {p0, p2, v0}, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->handleSpecialUrl(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    const-string v0, "epublishing://closeshop_skoti"

    .line 156
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/16 p2, 0x8

    .line 157
    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 158
    iget-object p1, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->skotiWebViewActivity:Lde/telekom/epub/skoti/SkotiWebViewActivity;

    invoke-virtual {p1}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->finish()V

    return-void

    .line 161
    :cond_2
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    :cond_3
    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 171
    invoke-super {p0, p1, p2, p3, p4}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V

    const/4 p3, 0x1

    new-array v0, p3, [Ljava/lang/Object;

    .line 172
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "skoti -> onReceivedError, errorCode = %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, -0x6

    if-eq p2, v0, :cond_0

    const/4 v0, -0x7

    if-eq p2, v0, :cond_0

    .line 173
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isWifiConnected()Z

    move-result p2

    if-nez p2, :cond_3

    .line 174
    :cond_0
    iget p2, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->errorCount:I

    if-ge p2, p3, :cond_2

    if-nez p2, :cond_1

    .line 176
    iput-object p4, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->lastUrlLoadedWithError:Ljava/lang/String;

    .line 178
    :cond_1
    iget p1, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->errorCount:I

    add-int/2addr p1, p3

    iput p1, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->errorCount:I

    new-array p1, p3, [Ljava/lang/Object;

    aput-object p4, p1, v2

    const-string p2, "skoti -> onReceivedError() urlToCallAfterReStart = %s"

    .line 179
    invoke-static {p2, p1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 181
    :cond_2
    iget-object p2, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->lastUrlLoadedWithError:Ljava/lang/String;

    invoke-virtual {p2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 182
    iput v2, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->errorCount:I

    const-string p2, ""

    .line 183
    iput-object p2, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->lastUrlLoadedWithError:Ljava/lang/String;

    .line 184
    invoke-virtual {p1}, Landroid/webkit/WebView;->stopLoading()V

    :cond_3
    :goto_0
    return-void
.end method

.method public onReceivedHttpAuthRequest(Landroid/webkit/WebView;Landroid/webkit/HttpAuthHandler;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "skoti -> onReceivedHttpAuthRequest begin"

    .line 192
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 193
    invoke-super {p0, p1, p2, p3, p4}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->onReceivedHttpAuthRequest(Landroid/webkit/WebView;Landroid/webkit/HttpAuthHandler;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 2

    .line 199
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "%"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x5

    :goto_0
    if-ltz v0, :cond_1

    .line 201
    invoke-virtual {p3, v0}, Landroid/net/http/SslError;->hasError(I)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "1"

    .line 202
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_0
    const-string v1, "0"

    .line 204
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p3, v0, v1

    const/4 v1, 0x1

    .line 207
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    const-string p1, "skoti -> ssl error: %s = %s"

    invoke-static {p1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 209
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isUseSSL()Z

    move-result p1

    if-nez p1, :cond_2

    .line 210
    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->proceed()V

    goto :goto_2

    .line 212
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->skotiWebViewActivity:Lde/telekom/epub/skoti/SkotiWebViewActivity;

    invoke-virtual {p1}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_3

    .line 213
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->skotiWebViewActivity:Lde/telekom/epub/skoti/SkotiWebViewActivity;

    invoke-static {p3}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->sslErrorToString(Landroid/net/http/SslError;)I

    move-result v0

    invoke-virtual {p2, v0}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->getText(I)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->skotiWebViewActivity:Lde/telekom/epub/skoti/SkotiWebViewActivity;

    const v0, 0x7f0e05b2

    .line 214
    invoke-virtual {p2, v0}, Lde/telekom/epub/skoti/SkotiWebViewActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 215
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " (URL: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Landroid/net/http/SslError;->getUrl()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 216
    new-instance p2, Ljavax/net/ssl/SSLException;

    invoke-direct {p2, p1}, Ljavax/net/ssl/SSLException;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->skotiWebViewActivity:Lde/telekom/epub/skoti/SkotiWebViewActivity;

    new-instance p3, Lde/telekom/epub/skoti/webview/-$$Lambda$SkotiWebViewClient$U6wD9i4fjZqqwmpMhgcwRM5YciU;

    invoke-direct {p3, p0}, Lde/telekom/epub/skoti/webview/-$$Lambda$SkotiWebViewClient$U6wD9i4fjZqqwmpMhgcwRM5YciU;-><init>(Lde/telekom/epub/skoti/webview/SkotiWebViewClient;)V

    invoke-static {p2, p1, p3}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    .line 217
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :cond_3
    :goto_2
    return-void
.end method

.method public setBookToOpen(Ljava/lang/String;)V
    .locals 0

    .line 244
    iput-object p1, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->bookToOpen:Ljava/lang/String;

    return-void
.end method

.method public setmLeaveShop(Z)V
    .locals 0

    .line 248
    iput-boolean p1, p0, Lde/telekom/epub/skoti/webview/SkotiWebViewClient;->mLeaveShop:Z

    return-void
.end method

.method public shouldOverrideKeyEvent(Landroid/webkit/WebView;Landroid/view/KeyEvent;)Z
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "skoti -> shouldOverrideKeyEvent begin"

    .line 224
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 225
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/views/TolinoWebView$TolinoWebViewClient;->shouldOverrideKeyEvent(Landroid/webkit/WebView;Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const-string v3, "skoti -> shouldOverrideUrlLoading with url: %s"

    .line 230
    invoke-static {v3, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 231
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1, p2}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->canHandleUrl(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    return v2

    :cond_0
    new-array v1, v2, [Ljava/lang/Object;

    const-string v2, " skoti -> load url explicitly with header"

    .line 234
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 235
    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return v0
.end method
