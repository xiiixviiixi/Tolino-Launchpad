.class Lde/telekom/epub/ui/activities/LoginActivity$4;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/LoginActivity;->showCancelLoginScreenDialog(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/LoginActivity;

.field final synthetic val$isTriggeredByBackNavigation:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity;Z)V
    .locals 0

    .line 994
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$4;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/LoginActivity$4;->val$isTriggeredByBackNavigation:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 998
    iget-object p2, p0, Lde/telekom/epub/ui/activities/LoginActivity$4;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-virtual {p2}, Lde/telekom/epub/ui/activities/LoginActivity;->isFinishing()Z

    move-result p2

    if-nez p2, :cond_2

    .line 999
    iget-object p2, p0, Lde/telekom/epub/ui/activities/LoginActivity$4;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lde/telekom/epub/ui/activities/LoginActivity;->access$2202(Lde/telekom/epub/ui/activities/LoginActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 1000
    iget-boolean p2, p0, Lde/telekom/epub/ui/activities/LoginActivity$4;->val$isTriggeredByBackNavigation:Z

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    .line 1001
    sput-boolean p2, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->isAppActivated:Z

    .line 1002
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1003
    iget-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$4;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/LoginActivity;->finish()V

    goto :goto_0

    .line 1005
    :cond_0
    iget-object p2, p0, Lde/telekom/epub/ui/activities/LoginActivity$4;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/LoginActivity;->access$2300(Lde/telekom/epub/ui/activities/LoginActivity;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 1007
    iget-object p2, p0, Lde/telekom/epub/ui/activities/LoginActivity$4;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    const/4 v0, 0x1

    invoke-static {p2, v0}, Lde/telekom/epub/ui/activities/LoginActivity;->access$2402(Lde/telekom/epub/ui/activities/LoginActivity;Z)Z

    .line 1009
    :cond_1
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1010
    iget-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$4;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$2500(Lde/telekom/epub/ui/activities/LoginActivity;)V

    :cond_2
    :goto_0
    return-void
.end method
