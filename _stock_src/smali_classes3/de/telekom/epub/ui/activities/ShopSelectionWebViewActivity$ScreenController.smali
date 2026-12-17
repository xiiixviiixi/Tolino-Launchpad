.class Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;
.super Ljava/lang/Object;
.source "ShopSelectionWebViewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ScreenController"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$1;)V
    .locals 0

    .line 68
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;-><init>(Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;)V

    return-void
.end method


# virtual methods
.method public hideProgressDialog()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 73
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController$1;-><init>(Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public refreshScreen()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 86
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 87
    invoke-static {}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v1, "refreshScreen called from Shop"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController$2;-><init>(Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public showProgressDialog()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 102
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController$3;-><init>(Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public showUncancelableProgressDialog()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 115
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController$4;-><init>(Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$ScreenController;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
