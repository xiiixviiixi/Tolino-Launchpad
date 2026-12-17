.class public Lde/telekom/epub/skoti/webview/SkotiScreenController;
.super Ljava/lang/Object;
.source "SkotiScreenController.java"


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final headerNavigation:Landroid/widget/LinearLayout;

.field private jsInterfaceName:Ljava/lang/String;

.field private lastRefresh:J

.field private mHeaderShouldShow:Z

.field private mHeaderTitleFromShop:Ljava/lang/String;

.field private mHeaderUrlFromShop:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 2

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->lastRefresh:J

    const/4 v0, 0x0

    .line 20
    iput-boolean v0, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->mHeaderShouldShow:Z

    .line 26
    iput-object p1, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->activity:Landroid/app/Activity;

    .line 27
    iput-object p2, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->headerNavigation:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public getJsInterfaceName()Ljava/lang/String;
    .locals 1

    .line 136
    iget-object v0, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->jsInterfaceName:Ljava/lang/String;

    return-object v0
.end method

.method public getNavigationHeaderTitle()Ljava/lang/String;
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 93
    iget-object v1, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->mHeaderTitleFromShop:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "getNavigationHeaderTitle() => %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 94
    iget-object v0, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->mHeaderTitleFromShop:Ljava/lang/String;

    return-object v0
.end method

.method public getNavigationHeaderUrl()Ljava/lang/String;
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 105
    iget-object v1, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->mHeaderUrlFromShop:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "getNavigationHeaderUrl() => %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 106
    iget-object v0, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->mHeaderUrlFromShop:Ljava/lang/String;

    return-object v0
.end method

.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f08061f

    return v0
.end method

.method public hideNavigationHeader()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const/4 v0, 0x0

    .line 33
    iput-object v0, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->mHeaderTitleFromShop:Ljava/lang/String;

    .line 34
    iput-object v0, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->mHeaderUrlFromShop:Ljava/lang/String;

    const/4 v0, 0x0

    .line 35
    iput-boolean v0, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->mHeaderShouldShow:Z

    .line 36
    iget-object v0, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->activity:Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/skoti/webview/-$$Lambda$SkotiScreenController$rsRf6V_tMf2gm5F88nTiBQUUgLU;

    invoke-direct {v1, p0}, Lde/telekom/epub/skoti/webview/-$$Lambda$SkotiScreenController$rsRf6V_tMf2gm5F88nTiBQUUgLU;-><init>(Lde/telekom/epub/skoti/webview/SkotiScreenController;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public hideProgressDialog()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "hideProgressDialog()"

    .line 45
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public synthetic lambda$hideNavigationHeader$0$SkotiScreenController()V
    .locals 2

    .line 37
    iget-object v0, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->headerNavigation:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public synthetic lambda$refreshScreen$1$SkotiScreenController()V
    .locals 5

    .line 53
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->lastRefresh:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 54
    iget-object v0, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->activity:Landroid/app/Activity;

    invoke-virtual {p0}, Lde/telekom/epub/skoti/webview/SkotiScreenController;->getRootViewId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/utils/ScreenHelper;->fullRefreshPartial(Landroid/view/View;Z)V

    .line 55
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->lastRefresh:J

    :cond_0
    return-void
.end method

.method public synthetic lambda$syncInventorySkoti$2$SkotiScreenController()V
    .locals 1

    .line 63
    new-instance v0, Lde/telekom/epub/skoti/webview/SkotiScreenController$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/skoti/webview/SkotiScreenController$1;-><init>(Lde/telekom/epub/skoti/webview/SkotiScreenController;)V

    invoke-static {v0}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->startSync(Lde/telekom/epub/business/listener/BusinessServiceListener;)V

    return-void
.end method

.method public processHTML(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "html content: %s"

    .line 127
    invoke-static {p1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public refreshScreen()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "refreshScreen called from Shop"

    .line 51
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 52
    iget-object v0, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->activity:Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/skoti/webview/-$$Lambda$SkotiScreenController$wSqDlHS4UTuV2tdi6DV4jRa8jEU;

    invoke-direct {v1, p0}, Lde/telekom/epub/skoti/webview/-$$Lambda$SkotiScreenController$wSqDlHS4UTuV2tdi6DV4jRa8jEU;-><init>(Lde/telekom/epub/skoti/webview/SkotiScreenController;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setJsInterfaceName(Ljava/lang/String;)V
    .locals 0

    .line 140
    iput-object p1, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->jsInterfaceName:Ljava/lang/String;

    return-void
.end method

.method public setNavigationHeaderTitle(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string v1, "setNavigationHeaderTitle(%s)"

    .line 88
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 89
    iput-object p1, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->mHeaderTitleFromShop:Ljava/lang/String;

    return-void
.end method

.method public setNavigationHeaderUrl(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string v1, "setNavigationHeaderUrl(%s)"

    .line 100
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 101
    iput-object p1, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->mHeaderUrlFromShop:Ljava/lang/String;

    return-void
.end method

.method public shouldShowHeader()Z
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 131
    iget-boolean v1, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->mHeaderShouldShow:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "shouldShowHeader() => %b"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 132
    iget-boolean v0, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->mHeaderShouldShow:Z

    return v0
.end method

.method public showNavigationHeader(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string v2, "showNavigationHeader(%s)"

    .line 112
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 113
    iput-object p1, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->mHeaderTitleFromShop:Ljava/lang/String;

    .line 114
    iput-boolean v0, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->mHeaderShouldShow:Z

    return-void
.end method

.method public showProgressDialog()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "showProgressDialog()"

    .line 120
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public syncInventorySkoti()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "syncInventorySkoti called from Shop"

    .line 62
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 63
    iget-object v0, p0, Lde/telekom/epub/skoti/webview/SkotiScreenController;->activity:Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/skoti/webview/-$$Lambda$SkotiScreenController$5zEq-xE5iYFs8wC3bKwAdmV0zxY;

    invoke-direct {v1, p0}, Lde/telekom/epub/skoti/webview/-$$Lambda$SkotiScreenController$5zEq-xE5iYFs8wC3bKwAdmV0zxY;-><init>(Lde/telekom/epub/skoti/webview/SkotiScreenController;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
