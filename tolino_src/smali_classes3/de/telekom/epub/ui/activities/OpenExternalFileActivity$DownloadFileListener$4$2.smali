.class Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4$2;
.super Ljava/lang/Object;
.source "OpenExternalFileActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;)V
    .locals 0

    .line 429
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4$2;->this$2:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 433
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 434
    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4$2;->this$2:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->access$1200(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;)V

    .line 435
    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4$2;->this$2:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4$2;->this$2:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->launchReader(Landroid/content/Context;J)V

    .line 436
    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4$2;->this$2:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    const/16 p2, 0xb

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->setResult(I)V

    .line 437
    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4$2;->this$2:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->finish()V

    return-void
.end method
