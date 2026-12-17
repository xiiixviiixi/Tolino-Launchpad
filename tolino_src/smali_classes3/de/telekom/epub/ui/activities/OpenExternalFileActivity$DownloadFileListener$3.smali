.class Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3;
.super Ljava/lang/Object;
.source "OpenExternalFileActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessBaseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->downloadEpubOfLcplLicense(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/business/listener/BusinessBaseListener<",
        "Lde/telekom/epub/business/beans/BeanDeliverable;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;)V
    .locals 0

    .line 375
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallCanceled()V
    .locals 1

    .line 378
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->access$1200(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;)V

    return-void
.end method

.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 0

    .line 383
    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->access$1200(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;)V

    return-void
.end method

.method public onCallFinished(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 3

    .line 388
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    iget-object v0, v0, Lde/telekom/epub/application/EPubApplication;->deliverableTransferManager:Lde/telekom/epub/business/DeliverableTransferManager;

    const/4 v1, 0x1

    .line 389
    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/business/DeliverableTransferManager;->addDownload(Lde/telekom/epub/business/beans/BeanDeliverable;Z)Lde/telekom/epub/business/TransferHandle;

    move-result-object v0

    .line 390
    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    new-instance v2, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3$1;

    invoke-direct {v2, p0, v0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3$1;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3;Lde/telekom/epub/business/TransferHandle;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public bridge synthetic onCallFinished(Ljava/lang/Object;)V
    .locals 0

    .line 375
    check-cast p1, Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3;->onCallFinished(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method
