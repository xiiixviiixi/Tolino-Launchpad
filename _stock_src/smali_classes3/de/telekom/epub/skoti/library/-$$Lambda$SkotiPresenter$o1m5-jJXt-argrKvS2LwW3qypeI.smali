.class public final synthetic Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$o1m5-jJXt-argrKvS2LwW3qypeI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$2:Lde/telekom/epub/business/TransferHandle;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/skoti/library/SkotiPresenter;Ljava/util/concurrent/atomic/AtomicBoolean;Lde/telekom/epub/business/TransferHandle;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$o1m5-jJXt-argrKvS2LwW3qypeI;->f$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

    iput-object p2, p0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$o1m5-jJXt-argrKvS2LwW3qypeI;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p3, p0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$o1m5-jJXt-argrKvS2LwW3qypeI;->f$2:Lde/telekom/epub/business/TransferHandle;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 3

    iget-object v0, p0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$o1m5-jJXt-argrKvS2LwW3qypeI;->f$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

    iget-object v1, p0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$o1m5-jJXt-argrKvS2LwW3qypeI;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v2, p0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$o1m5-jJXt-argrKvS2LwW3qypeI;->f$2:Lde/telekom/epub/business/TransferHandle;

    check-cast p1, Lde/telekom/epub/business/DeliverableTransferProgress;

    invoke-virtual {v0, v1, v2, p1}, Lde/telekom/epub/skoti/library/SkotiPresenter;->lambda$null$8$SkotiPresenter(Ljava/util/concurrent/atomic/AtomicBoolean;Lde/telekom/epub/business/TransferHandle;Lde/telekom/epub/business/DeliverableTransferProgress;)V

    return-void
.end method
