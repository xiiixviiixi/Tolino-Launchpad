.class Lde/telekom/epub/ui/dialog/TelekomAlertDialog$4;
.super Ljava/util/TimerTask;
.source "TelekomAlertDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/TelekomAlertDialog;)V
    .locals 0

    .line 459
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$4;->this$0:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 464
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$4;->this$0:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->cancel()V

    .line 465
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$4;->this$0:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    iget-boolean v0, v0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->shouldFinishActivityAfterAutoClose:Z

    if-eqz v0, :cond_0

    .line 466
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog$4;->this$0:Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->getOwnerActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void
.end method
