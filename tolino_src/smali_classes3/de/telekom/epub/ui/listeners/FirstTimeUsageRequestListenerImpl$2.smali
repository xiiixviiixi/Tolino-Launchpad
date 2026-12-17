.class Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl$2;
.super Ljava/lang/Object;
.source "FirstTimeUsageRequestListenerImpl.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->showErrorDialog(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl$2;->this$0:Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 113
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 115
    iget-object p1, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl$2;->this$0:Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;

    invoke-static {p1}, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->access$100(Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 116
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl$2;->this$0:Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;

    invoke-static {p2}, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->access$200(Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object p2

    const-class v0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 117
    iget-object p2, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl$2;->this$0:Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;

    invoke-static {p2}, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->access$200(Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object p2

    instance-of p2, p2, Lde/telekom/epub/ui/activities/first_time_usage/FirstTimeUsageLanguageSelectionActivity;

    if-eqz p2, :cond_1

    const/4 p2, 0x1

    const-string v0, "guided.tour.activity.intent.extra.user.clicked.back"

    .line 119
    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    goto :goto_0

    .line 123
    :cond_0
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl$2;->this$0:Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;

    invoke-static {p2}, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->access$200(Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object p2

    const-class v0, Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 125
    :cond_1
    :goto_0
    iget-object p2, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl$2;->this$0:Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;

    invoke-static {p2}, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->access$200(Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object p2

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->startActivity(Landroid/content/Intent;)V

    .line 126
    iget-object p1, p0, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl$2;->this$0:Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;

    invoke-static {p1}, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;->access$200(Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BaseActivity;->finish()V

    return-void
.end method
