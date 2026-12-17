.class Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;
.super Lde/telekom/epub/business/listener/BusinessBaseProgressListener;
.source "OpenExternalFileActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/OpenExternalFileActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DownloadFileListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lde/telekom/epub/business/listener/BusinessBaseProgressListener<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field private compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field private final isACSMFile:Z

.field private final pathToLocalFile:Ljava/lang/String;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 265
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-direct {p0}, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;-><init>()V

    .line 266
    iput-object p2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->pathToLocalFile:Ljava/lang/String;

    .line 267
    invoke-static {p1, p2, p3}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->access$500(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->isACSMFile:Z

    return-void
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;Ljava/lang/String;)V
    .locals 0

    .line 253
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->downloadEpubOfLcplLicense(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;)V
    .locals 0

    .line 253
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->dispose()V

    return-void
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 0

    .line 253
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    .line 253
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->showContinueBrowsingOrOpenDialog(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;Ljava/lang/Throwable;)V
    .locals 0

    .line 253
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->showDownloadFailedDialog(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;)Z
    .locals 0

    .line 253
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->isACSMFile:Z

    return p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;)Ljava/lang/String;
    .locals 0

    .line 253
    iget-object p0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->pathToLocalFile:Ljava/lang/String;

    return-object p0
.end method

.method private addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 467
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 468
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 470
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method private dispose()V
    .locals 1

    .line 461
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 462
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    :cond_0
    return-void
.end method

.method private downloadEpubOfLcplLicense(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string v2, "Download epub of lcpl: %s"

    .line 370
    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 371
    new-instance v0, Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;-><init>()V

    .line 372
    invoke-virtual {v0, p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setContentPath(Ljava/lang/String;)V

    .line 373
    sget-object v2, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v0, v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->setType(Lde/telekom/epub/business/types/DocumentType;)V

    .line 375
    new-instance v2, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$3;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;)V

    invoke-static {p1, v1, v0, v2}, Lde/telekom/epub/business/ContentFacade;->addEdataLocallyAsync(Ljava/lang/String;ZLde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/listener/BusinessBaseListener;)Lde/telekom/epub/business/CommandCallBean;

    return-void
.end method

.method private showContinueBrowsingOrOpenDialog(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 2

    .line 408
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$4;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private showDownloadFailedDialog(Ljava/lang/Throwable;)V
    .locals 2

    .line 452
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$5;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$5;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public onCallCanceled()V
    .locals 0

    return-void
.end method

.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 279
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$1;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished(Ljava/lang/Boolean;)V
    .locals 2

    .line 293
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$2;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;Ljava/lang/Boolean;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public bridge synthetic onCallFinished(Ljava/lang/Object;)V
    .locals 0

    .line 253
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->onCallFinished(Ljava/lang/Boolean;)V

    return-void
.end method

.method public onProgressChanged()V
    .locals 2

    .line 476
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$6;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener$6;-><init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadFileListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
