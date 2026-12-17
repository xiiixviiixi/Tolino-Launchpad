.class public final synthetic Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ProgressDialogHandler$w-4ZfaqSozUw5QGixFHFiKtAMEY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;

.field public final synthetic f$1:Ljava/lang/ref/WeakReference;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;Ljava/lang/ref/WeakReference;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ProgressDialogHandler$w-4ZfaqSozUw5QGixFHFiKtAMEY;->f$0:Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;

    iput-object p2, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ProgressDialogHandler$w-4ZfaqSozUw5QGixFHFiKtAMEY;->f$1:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ProgressDialogHandler$w-4ZfaqSozUw5QGixFHFiKtAMEY;->f$0:Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;

    iget-object v1, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ProgressDialogHandler$w-4ZfaqSozUw5QGixFHFiKtAMEY;->f$1:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0, v1}, Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;->lambda$new$1$ConnectionCheck$ProgressDialogHandler(Ljava/lang/ref/WeakReference;)V

    return-void
.end method
