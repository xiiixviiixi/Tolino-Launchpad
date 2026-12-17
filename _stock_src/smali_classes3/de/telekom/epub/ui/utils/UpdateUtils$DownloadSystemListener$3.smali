.class Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$3;
.super Ljava/lang/Object;
.source "UpdateUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;->onCallFinished(Ljava/lang/Boolean;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$3;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 128
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$3;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;->access$100(Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity;->hideProgressDialog()V

    .line 130
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$3;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;->access$100(Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/UpdateActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UsbUtils;->checkBatteryBeforeUpdate(Lde/telekom/epub/ui/activities/UpdateActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 131
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$3;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;->access$100(Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UpdateUtils;->reboot(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method
