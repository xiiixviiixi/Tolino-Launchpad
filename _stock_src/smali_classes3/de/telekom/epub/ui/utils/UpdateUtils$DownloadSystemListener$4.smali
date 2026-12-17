.class Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$4;
.super Ljava/lang/Object;
.source "UpdateUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;->onProgressChanged()V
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

    .line 140
    iput-object p1, p0, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$4;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 144
    iget-object v0, p0, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$4;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;

    invoke-static {v0}, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;->access$100(Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$4;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;

    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;->getTotalLength()J

    move-result-wide v1

    iget-object v3, p0, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener$4;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;

    invoke-virtual {v3}, Lde/telekom/epub/ui/utils/UpdateUtils$DownloadSystemListener;->getProgress()J

    move-result-wide v3

    invoke-virtual {v0, v1, v2, v3, v4}, Lde/telekom/epub/ui/activities/BaseActivity;->updateProgressDialog(JJ)V

    return-void
.end method
