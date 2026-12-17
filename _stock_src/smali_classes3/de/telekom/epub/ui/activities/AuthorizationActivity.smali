.class public Lde/telekom/epub/ui/activities/AuthorizationActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "AuthorizationActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/AuthorizationActivity$LoginWebViewClient;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field public static final RESULT:Ljava/lang/String; = "AUTHORIZATION_CODE"

.field public static final URL:Ljava/lang/String; = "AUTHORIZATION_URL"


# instance fields
.field private startGuidedTourAfterLoginOrCancel:Z

.field private tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

.field private webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 156
    const-class v0, Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/AuthorizationActivity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 157
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity;->startGuidedTourAfterLoginOrCancel:Z

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 31
    sget-object v0, Lde/telekom/epub/ui/activities/AuthorizationActivity;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/AuthorizationActivity;Ljava/lang/Throwable;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->handleErrors(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/AuthorizationActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    return-object p0
.end method

.method private continueApplication()V
    .locals 1

    const/4 v0, 0x1

    .line 161
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->setResult(I)V

    .line 162
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->finish()V

    return-void
.end method

.method private findCommonViews()V
    .locals 1

    .line 185
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->initHeaderViews()V

    const v0, 0x7f080104

    .line 186
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    return-void
.end method

.method private handleErrors(Ljava/lang/Throwable;)V
    .locals 3

    .line 209
    sget-object v0, Lde/telekom/epub/ui/activities/AuthorizationActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleErrors(): fail="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    new-instance p1, Lde/telekom/epub/ui/activities/AuthorizationActivity$2;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/activities/AuthorizationActivity$2;-><init>(Lde/telekom/epub/ui/activities/AuthorizationActivity;)V

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private init()V
    .locals 2

    .line 289
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->findCommonViews()V

    .line 290
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity;->webView:Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->setVisibility(I)V

    .line 291
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->initWebView()V

    return-void
.end method

.method private initHeaderViews()V
    .locals 2

    const v0, 0x7f0800ba

    .line 190
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f060108

    .line 191
    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 192
    new-instance v1, Lde/telekom/epub/ui/activities/AuthorizationActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/AuthorizationActivity$1;-><init>(Lde/telekom/epub/ui/activities/AuthorizationActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0800b9

    .line 199
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f0e038e

    .line 200
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(I)V

    return-void
.end method

.method private initWebView()V
    .locals 7

    .line 219
    new-instance v4, Lde/telekom/epub/ui/activities/AuthorizationActivity$3;

    invoke-direct {v4, p0}, Lde/telekom/epub/ui/activities/AuthorizationActivity$3;-><init>(Lde/telekom/epub/ui/activities/AuthorizationActivity;)V

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    return-void
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 170
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 180
    :cond_0
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 172
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->isHomeButtonDisabled()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    return v1

    .line 175
    :cond_2
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_3

    .line 176
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->finish()V

    :cond_3
    return v1
.end method

.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f080102

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 282
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 283
    new-instance p1, Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-direct {p1, p0}, Lde/telekom/epub/utils/TolinoCookieManager;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    const p1, 0x7f0b0035

    .line 284
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->setContentView(I)V

    .line 285
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->init()V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 314
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v0}, Lde/telekom/epub/utils/TolinoCookieManager;->handlePause()V

    .line 315
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    .line 299
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->finish()V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 308
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 309
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity;->tolinoCookieManager:Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-virtual {v0}, Lde/telekom/epub/utils/TolinoCookieManager;->handleResume()V

    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    .line 323
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->finish()V

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 0

    .line 331
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->initWebView()V

    return-void
.end method
