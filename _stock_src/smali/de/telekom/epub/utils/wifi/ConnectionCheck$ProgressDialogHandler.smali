.class Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;
.super Ljava/lang/Object;
.source "ConnectionCheck.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/utils/wifi/ConnectionCheck;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ProgressDialogHandler"
.end annotation


# instance fields
.field isCanceled:Z

.field progressDialog:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Dialog;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;)V"
        }
    .end annotation

    .line 198
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 195
    iput-boolean v0, p0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;->isCanceled:Z

    .line 199
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ProgressDialogHandler$w-4ZfaqSozUw5QGixFHFiKtAMEY;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ProgressDialogHandler$w-4ZfaqSozUw5QGixFHFiKtAMEY;-><init>(Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;Ljava/lang/ref/WeakReference;)V

    .line 200
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private setDialogCanceled()V
    .locals 1

    const/4 v0, 0x1

    .line 204
    iput-boolean v0, p0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;->isCanceled:Z

    return-void
.end method


# virtual methods
.method public getDialog()Landroid/app/Dialog;
    .locals 1

    .line 212
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;->progressDialog:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Dialog;

    return-object v0
.end method

.method public isDialogCanceled()Z
    .locals 1

    .line 208
    iget-boolean v0, p0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;->isCanceled:Z

    return v0
.end method

.method public synthetic lambda$new$1$ConnectionCheck$ProgressDialogHandler(Ljava/lang/ref/WeakReference;)V
    .locals 1

    .line 200
    new-instance v0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ProgressDialogHandler$S3a3EtO501QcllYFElo00vIj24g;

    invoke-direct {v0, p0}, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ProgressDialogHandler$S3a3EtO501QcllYFElo00vIj24g;-><init>(Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;)V

    invoke-static {p1, v0}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->access$000(Ljava/lang/ref/WeakReference;Landroid/content/DialogInterface$OnCancelListener;)Ljava/lang/ref/WeakReference;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;->progressDialog:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public synthetic lambda$null$0$ConnectionCheck$ProgressDialogHandler(Landroid/content/DialogInterface;)V
    .locals 0

    .line 200
    invoke-direct {p0}, Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;->setDialogCanceled()V

    return-void
.end method
