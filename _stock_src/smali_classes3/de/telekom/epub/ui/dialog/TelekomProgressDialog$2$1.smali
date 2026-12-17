.class Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2$1;
.super Ljava/lang/Object;
.source "TelekomProgressDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2;)V
    .locals 0

    .line 590
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2$1;->this$1:Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 593
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2$1;->this$1:Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2;

    iget-object v0, v0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2;->this$0:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->hideOverlay()V

    .line 594
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2$1;->this$1:Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2;

    iget-object v0, v0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2;->this$0:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->access$000(Lde/telekom/epub/ui/dialog/TelekomProgressDialog;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog$BooleanHolder;

    move-result-object v0

    monitor-enter v0

    .line 595
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2$1;->this$1:Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2;

    iget-object v1, v1, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2;->this$0:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->access$000(Lde/telekom/epub/ui/dialog/TelekomProgressDialog;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog$BooleanHolder;

    move-result-object v1

    iget-boolean v1, v1, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$BooleanHolder;->value:Z

    if-nez v1, :cond_0

    .line 596
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2$1;->this$1:Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2;

    iget-object v1, v1, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "TelekomProgressDialog: created from %s -> runOnUiThread.run() Thread: %s"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 597
    iget-object v4, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2$1;->this$1:Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2;

    iget-object v4, v4, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2;->this$0:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    invoke-static {v4}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->access$100(Lde/telekom/epub/ui/dialog/TelekomProgressDialog;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 598
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2$1;->this$1:Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2;

    iget-object v1, v1, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$2;->this$0:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->access$201(Lde/telekom/epub/ui/dialog/TelekomProgressDialog;)V

    .line 601
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
