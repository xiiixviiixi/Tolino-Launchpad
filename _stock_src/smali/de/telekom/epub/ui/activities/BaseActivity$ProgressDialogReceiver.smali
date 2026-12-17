.class final Lde/telekom/epub/ui/activities/BaseActivity$ProgressDialogReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BaseActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BaseActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ProgressDialogReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BaseActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;)V
    .locals 0

    .line 302
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$ProgressDialogReceiver;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/activities/BaseActivity$1;)V
    .locals 0

    .line 302
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity$ProgressDialogReceiver;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 306
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "de.telekom.epub.intent.BROADCAST_ACTION_PROGRESS_DIALOG"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "de.telekom.epub.intent.EXTRA_BOOLEAN_SHOW_PROGRESS_DIALOG"

    const/4 v0, 0x0

    .line 307
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 310
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$ProgressDialogReceiver;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressDialog(Z)V

    goto :goto_0

    .line 312
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$ProgressDialogReceiver;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BaseActivity;->hideProgressDialog()V

    :cond_1
    :goto_0
    return-void
.end method
