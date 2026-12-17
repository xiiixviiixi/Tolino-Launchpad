.class final Lde/telekom/epub/ui/activities/BaseActivity$FrontLightReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BaseActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BaseActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "FrontLightReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BaseActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;)V
    .locals 0

    .line 184
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$FrontLightReceiver;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/activities/BaseActivity$1;)V
    .locals 0

    .line 184
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity$FrontLightReceiver;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    const-string v0, "FL_NO_DIALOG"

    .line 188
    invoke-virtual {p2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 192
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$FrontLightReceiver;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->stopSuspendLeavePreloading(Landroid/app/Activity;)V

    .line 194
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.FL_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "FL_STATE"

    .line 195
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "ON"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    .line 196
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$FrontLightReceiver;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/ui/activities/BaseActivity;->showLightToggleDialog(Landroid/content/Context;Z)V

    :cond_1
    return-void
.end method
