.class Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;
.super Ljava/lang/Object;
.source "LoginActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/LoginActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ScreenController"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/LoginActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity;)V
    .locals 0

    .line 362
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity;Lde/telekom/epub/ui/activities/LoginActivity$1;)V
    .locals 0

    .line 362
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;)V

    return-void
.end method


# virtual methods
.method public hideNavigationHeader()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 407
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController$4;-><init>(Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/LoginActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public hideProgressDialog()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 367
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController$1;-><init>(Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/LoginActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public refreshScreen()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 380
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "refreshScreen called from Shop"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 381
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController$2;-><init>(Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/LoginActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public showNavigationHeader()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 422
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController$5;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController$5;-><init>(Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/LoginActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public showProgressDialog()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 394
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController$3;-><init>(Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/LoginActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
