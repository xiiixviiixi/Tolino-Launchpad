.class Lde/telekom/epub/ui/activities/LoginActivity$ScreenController$4;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;->hideNavigationHeader()V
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

    .line 407
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController$4;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 411
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController$4;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/LoginActivity;->access$1000(Lde/telekom/epub/ui/activities/LoginActivity;)Landroid/view/ViewGroup;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 412
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController$4;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/LoginActivity$ScreenController;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/LoginActivity;->access$1000(Lde/telekom/epub/ui/activities/LoginActivity;)Landroid/view/ViewGroup;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    :cond_0
    return-void
.end method
