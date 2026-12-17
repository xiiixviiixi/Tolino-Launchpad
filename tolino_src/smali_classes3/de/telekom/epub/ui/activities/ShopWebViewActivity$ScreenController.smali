.class Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;
.super Ljava/lang/Object;
.source "ShopWebViewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ShopWebViewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ScreenController"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Lde/telekom/epub/ui/activities/ShopWebViewActivity$1;)V
    .locals 0

    .line 145
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;-><init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)V

    return-void
.end method


# virtual methods
.method public hideNavigationHeader()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 150
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$702(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 151
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$802(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 152
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$902(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Z)Z

    .line 153
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController$1;-><init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->runOnUiThread(Ljava/lang/Runnable;)V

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

    .line 222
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

    .line 165
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 166
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController$2;-><init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->runOnUiThread(Ljava/lang/Runnable;)V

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

    const-string v1, "setNavigationHeaderTitle( %s )"

    .line 180
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 181
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$702(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;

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

    const-string v1, "setNavigationHeaderUrl( %s )"

    .line 187
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 188
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$802(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public setTokens(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-eqz p1, :cond_0

    .line 196
    :try_start_0
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/business/TokenManager;->setAccessToken(Ljava/lang/String;)V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 198
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    if-eqz p2, :cond_1

    .line 203
    :try_start_1
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object p1

    invoke-virtual {p1, p2}, Lde/telekom/epub/business/TokenManager;->setRefreshToken(Ljava/lang/String;)V
    :try_end_1
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 205
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    :cond_1
    :goto_1
    return-void
.end method

.method public showNavigationHeader(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string v2, "showNavigationHeader( %s )"

    .line 213
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 214
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v1, p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$702(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 215
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$902(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Z)Z

    return-void
.end method
