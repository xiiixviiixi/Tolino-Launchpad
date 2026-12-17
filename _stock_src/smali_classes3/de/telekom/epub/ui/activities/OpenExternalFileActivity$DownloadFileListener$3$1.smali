.class Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3$1;
.super Ljava/lang/Object;
.source "OpenExternalFileActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3;->onCallFinished(Lde/telekom/epub/business/beans/BeanDeliverable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3;

.field final synthetic val$handle:Lde/telekom/epub/business/TransferHandle;

.field final synthetic val$result:Lde/telekom/epub/business/beans/BeanDeliverable;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3;Lde/telekom/epub/business/TransferHandle;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    .line 390
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3$1;->this$2:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3$1;->val$handle:Lde/telekom/epub/business/TransferHandle;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3$1;->val$result:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$run$0(Lde/telekom/epub/business/DeliverableTransferProgress;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    return-void
.end method


# virtual methods
.method public synthetic lambda$run$1$OpenExternalFileActivity$DownloadFileListener$3$1(Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 396
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3$1;->this$2:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->access$1500(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;Ljava/lang/Throwable;)V

    return-void
.end method

.method public synthetic lambda$run$2$OpenExternalFileActivity$DownloadFileListener$3$1(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 398
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3$1;->this$2:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->access$1400(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method public run()V
    .locals 6

    .line 393
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3$1;->this$2:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3$1;->this$2:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3$1;->val$handle:Lde/telekom/epub/business/TransferHandle;

    invoke-static {v1, v2}, Lde/telekom/epub/ui/utils/TransferUI;->showDialog(Landroid/content/Context;Lde/telekom/epub/business/TransferHandle;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->access$1300(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;Lio/reactivex/rxjava3/disposables/Disposable;)V

    .line 394
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3$1;->this$2:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3$1;->val$handle:Lde/telekom/epub/business/TransferHandle;

    invoke-virtual {v1}, Lde/telekom/epub/business/TransferHandle;->getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/ui/activities/-$$Lambda$OpenExternalFileActivity$DownloadFileListener$3$1$oKyGwywz1SBnz87Bzw6j9HA_4WY;->INSTANCE:Lde/telekom/epub/ui/activities/-$$Lambda$OpenExternalFileActivity$DownloadFileListener$3$1$oKyGwywz1SBnz87Bzw6j9HA_4WY;

    new-instance v3, Lde/telekom/epub/ui/activities/-$$Lambda$OpenExternalFileActivity$DownloadFileListener$3$1$7DY5qhiIYAX-uMu23No3J-HRNGA;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$OpenExternalFileActivity$DownloadFileListener$3$1$7DY5qhiIYAX-uMu23No3J-HRNGA;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3$1;)V

    iget-object v4, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3$1;->val$result:Lde/telekom/epub/business/beans/BeanDeliverable;

    new-instance v5, Lde/telekom/epub/ui/activities/-$$Lambda$OpenExternalFileActivity$DownloadFileListener$3$1$RPJc0LdcH9Q_K9LIFdK2H6tgHSk;

    invoke-direct {v5, p0, v4}, Lde/telekom/epub/ui/activities/-$$Lambda$OpenExternalFileActivity$DownloadFileListener$3$1$RPJc0LdcH9Q_K9LIFdK2H6tgHSk;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3$1;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-virtual {v1, v2, v3, v5}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->access$1300(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method
