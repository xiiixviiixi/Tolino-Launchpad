.class Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;
.super Ljava/lang/Object;
.source "OpenExternalFileActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->onDownloadAcsmProgress(Ljava/lang/String;DD)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

.field final synthetic val$progress:D

.field final synthetic val$progressMax:D

.field final synthetic val$workflow:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;DDLjava/lang/String;)V
    .locals 0

    .line 174
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    iput-wide p2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->val$progressMax:D

    iput-wide p4, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->val$progress:D

    iput-object p6, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->val$workflow:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 178
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->access$100(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 179
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->access$100(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v0

    iget-wide v1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->val$progressMax:D

    double-to-int v1, v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setMax(I)V

    .line 180
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->access$100(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v0

    iget-wide v1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->val$progress:D

    double-to-int v1, v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setProgress(I)V

    .line 182
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->access$400(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->access$400(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->val$workflow:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 183
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->val$workflow:Ljava/lang/String;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->access$402(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;Ljava/lang/String;)Ljava/lang/String;

    .line 186
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->access$400(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "DWS_WRITE_WITH_LICENSE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 187
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    const v1, 0x7f0e0363

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 188
    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    const v2, 0x7f0e0364

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 189
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->access$400(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "DWS_DOWNLOAD"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    .line 190
    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->access$400(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "DW_DOWNLOAD"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 194
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    const v1, 0x7f0e0367

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 195
    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    const v2, 0x7f0e0368

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 191
    :cond_3
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    const v1, 0x7f0e0365

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 192
    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    const v2, 0x7f0e0366

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 197
    :goto_1
    iget-object v2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->access$100(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v2

    invoke-virtual {v2, v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 198
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$5;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->access$100(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    move-result-object v0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setDeterminateMessage(Ljava/lang/String;)V

    :cond_4
    return-void
.end method
