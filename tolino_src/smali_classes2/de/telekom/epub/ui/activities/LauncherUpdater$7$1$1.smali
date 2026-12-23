.class Lde/telekom/epub/ui/activities/LauncherUpdater$7$1$1;
.super Ljava/lang/Object;
.source "LauncherUpdater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/LauncherUpdater$7$1;->onProgress(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/LauncherUpdater$7$1;

.field final synthetic val$percent:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/LauncherUpdater$7$1;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 384
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$7$1$1;->this$1:Lde/telekom/epub/ui/activities/LauncherUpdater$7$1;

    iput p2, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$7$1$1;->val$percent:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 388
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$7$1$1;->this$1:Lde/telekom/epub/ui/activities/LauncherUpdater$7$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/LauncherUpdater$7$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$7;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/LauncherUpdater$7;->val$progress:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$7$1$1;->this$1:Lde/telekom/epub/ui/activities/LauncherUpdater$7$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/LauncherUpdater$7$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$7;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/LauncherUpdater$7;->val$progress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 389
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$7$1$1;->this$1:Lde/telekom/epub/ui/activities/LauncherUpdater$7$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/LauncherUpdater$7$1;->this$0:Lde/telekom/epub/ui/activities/LauncherUpdater$7;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/LauncherUpdater$7;->val$progress:Landroid/app/ProgressDialog;

    iget v1, p0, Lde/telekom/epub/ui/activities/LauncherUpdater$7$1$1;->val$percent:I

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgress(I)V
    :try_end_1f
    .catchall {:try_start_0 .. :try_end_1f} :catchall_20

    .line 392
    :cond_1f
    goto :goto_21

    .line 391
    :catchall_20
    move-exception v0

    .line 393
    :goto_21
    return-void
.end method
