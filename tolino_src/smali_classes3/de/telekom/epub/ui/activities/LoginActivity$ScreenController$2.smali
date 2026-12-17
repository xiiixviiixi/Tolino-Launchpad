.class Lde/telekom/epub/ui/activities/LoginActivity$ScreenController$2;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;->refreshScreen()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;)V
    .locals 0

    .line 381
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController$2;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 385
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController$2;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController$2;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/LoginActivity;->getRootViewId()I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/utils/ScreenHelper;->fullRefreshPartial(Landroid/view/View;Z)V

    return-void
.end method
