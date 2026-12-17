.class public final synthetic Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$40EODZt0JpiQt-QuqRjyNcQBigQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lio/reactivex/rxjava3/subjects/ReplaySubject;

.field public final synthetic f$1:Lde/telekom/epub/business/TransferHandle;


# direct methods
.method public synthetic constructor <init>(Lio/reactivex/rxjava3/subjects/ReplaySubject;Lde/telekom/epub/business/TransferHandle;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$40EODZt0JpiQt-QuqRjyNcQBigQ;->f$0:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    iput-object p2, p0, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$40EODZt0JpiQt-QuqRjyNcQBigQ;->f$1:Lde/telekom/epub/business/TransferHandle;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$40EODZt0JpiQt-QuqRjyNcQBigQ;->f$0:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    iget-object v1, p0, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$40EODZt0JpiQt-QuqRjyNcQBigQ;->f$1:Lde/telekom/epub/business/TransferHandle;

    check-cast p1, Lde/telekom/epub/business/DeliverableTransferProgress;

    invoke-static {v0, v1, p1}, Lde/telekom/epub/business/DeliverableTransferManager;->lambda$40EODZt0JpiQt-QuqRjyNcQBigQ(Lio/reactivex/rxjava3/subjects/ReplaySubject;Lde/telekom/epub/business/TransferHandle;Lde/telekom/epub/business/DeliverableTransferProgress;)V

    return-void
.end method
