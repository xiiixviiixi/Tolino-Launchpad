.class Lde/telekom/epub/ui/activities/LauncherUpdater$6$2;
.super Ljava/lang/Object;
.source "LauncherUpdater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/LauncherUpdater$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$6;

.field final synthetic val$fApk:Ljava/io/File;

.field final synthetic val$fError:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/LauncherUpdater$6;Ljava/lang/String;Ljava/io/File;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 386
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$6$2;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$6;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$6$2;->val$fError:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$6$2;->val$fApk:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 390
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$6$2;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$6;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/LauncherUpdater$6;->val$progress:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_d

    .line 391
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$6$2;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$6;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/LauncherUpdater$6;->val$progress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_e

    .line 394
    :cond_d
    goto :goto_f

    .line 393
    :catchall_e
    move-exception v0

    .line 395
    :goto_f
    const/4 v0, 0x0

    # setter for: Lde/telekom/epub/ui/activities/LauncherUpdater;->sBusy:Z
    invoke-static {v0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$102(Z)Z

    .line 396
    iget-object v1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$6$2;->val$fError:Ljava/lang/String;

    if-eqz v1, :cond_2f

    .line 397
    iget-object v1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$6$2;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$6;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/LauncherUpdater$6;->val$activity:Landroid/app/Activity;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$6$2;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$6;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/LauncherUpdater$6;->val$activity:Landroid/app/Activity;

    new-array v0, v0, [Ljava/lang/Object;

    .line 398
    const-string v3, "launcher_update_failed_title"

    const-string v4, "Update failed"

    # invokes: Lde/telekom/epub/ui/activities/LauncherUpdater;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    invoke-static {v2, v3, v4, v0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$200(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$6$2;->val$fError:Ljava/lang/String;

    .line 397
    # invokes: Lde/telekom/epub/ui/activities/LauncherUpdater;->showSimpleDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v1, v0, v2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$300(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 400
    return-void

    .line 402
    :cond_2f
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$6$2;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$6;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/LauncherUpdater$6;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$6$2;->val$fApk:Ljava/io/File;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$6$2;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$6;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/LauncherUpdater$6;->val$remoteVersion:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/activities/LauncherUpdater;->launchInstaller(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/activities/LauncherUpdater;->access$1200(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V

    .line 403
    return-void
.end method
