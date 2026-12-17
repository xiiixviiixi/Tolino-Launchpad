.class Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$6;
.super Ljava/lang/Object;
.source "OpenExternalFileActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->onProgressChanged()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;)V
    .locals 0

    .line 208
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$6;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 212
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$6;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->access$100(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 213
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$6;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->access$100(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$6;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->getTotalLength()J

    move-result-wide v1

    long-to-int v2, v1

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setMax(I)V

    .line 214
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$6;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->access$100(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$6;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->getProgress()J

    move-result-wide v1

    long-to-int v2, v1

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setProgress(I)V

    goto :goto_0

    .line 216
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$6;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$6;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->getTotalLength()J

    move-result-wide v1

    iget-object v3, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$6;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    invoke-virtual {v3}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->getProgress()J

    move-result-wide v3

    invoke-virtual {v0, v1, v2, v3, v4}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->updateProgressDialog(JJ)V

    :goto_0
    return-void
.end method
