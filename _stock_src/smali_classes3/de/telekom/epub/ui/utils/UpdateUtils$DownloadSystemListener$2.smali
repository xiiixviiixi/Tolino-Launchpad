.class Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$2;
.super Ljava/lang/Object;
.source "UpdateUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;->onCallFailed(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;

.field final synthetic val$fail:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;Ljava/lang/Throwable;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$2;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;

    iput-object p2, p0, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$2;->val$fail:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 104
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$2;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;->access$100(Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->hideProgressDialog()V

    .line 106
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$2;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;->access$100(Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$2;->val$fail:Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    .line 108
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$2;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;->access$100(Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    instance-of v0, v0, Lde/telekom/epub/ui/activities/UpdateActivity;

    if-eqz v0, :cond_0

    .line 109
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$2;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;->access$100(Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/UpdateActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/UpdateActivity;->updatePositiveButton()V

    :cond_0
    return-void
.end method
