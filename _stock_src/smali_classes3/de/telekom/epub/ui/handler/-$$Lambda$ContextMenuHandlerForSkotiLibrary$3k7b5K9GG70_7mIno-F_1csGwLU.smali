.class public final synthetic Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$3k7b5K9GG70_7mIno-F_1csGwLU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$2:Lde/telekom/epub/business/TransferHandle;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;Ljava/util/concurrent/atomic/AtomicBoolean;Lde/telekom/epub/business/TransferHandle;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$3k7b5K9GG70_7mIno-F_1csGwLU;->f$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;

    iput-object p2, p0, Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$3k7b5K9GG70_7mIno-F_1csGwLU;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p3, p0, Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$3k7b5K9GG70_7mIno-F_1csGwLU;->f$2:Lde/telekom/epub/business/TransferHandle;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    iget-object v0, p0, Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$3k7b5K9GG70_7mIno-F_1csGwLU;->f$0:Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;

    iget-object v1, p0, Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$3k7b5K9GG70_7mIno-F_1csGwLU;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v2, p0, Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$3k7b5K9GG70_7mIno-F_1csGwLU;->f$2:Lde/telekom/epub/business/TransferHandle;

    check-cast p1, Lde/telekom/epub/business/DeliverableTransferProgress;

    invoke-virtual {v0, v1, v2, p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->lambda$downloadProcess$0$ContextMenuHandlerForSkotiLibrary(Ljava/util/concurrent/atomic/AtomicBoolean;Lde/telekom/epub/business/TransferHandle;Lde/telekom/epub/business/DeliverableTransferProgress;)V

    return-void
.end method
