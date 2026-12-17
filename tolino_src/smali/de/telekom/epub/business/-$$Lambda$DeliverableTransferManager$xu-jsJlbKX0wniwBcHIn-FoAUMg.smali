.class public final synthetic Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$xu-jsJlbKX0wniwBcHIn-FoAUMg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Action;


# instance fields
.field public final synthetic f$0:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/CountDownLatch;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$xu-jsJlbKX0wniwBcHIn-FoAUMg;->f$0:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$xu-jsJlbKX0wniwBcHIn-FoAUMg;->f$0:Ljava/util/concurrent/CountDownLatch;

    invoke-static {v0}, Lde/telekom/epub/business/DeliverableTransferManager;->lambda$xu-jsJlbKX0wniwBcHIn-FoAUMg(Ljava/util/concurrent/CountDownLatch;)V

    return-void
.end method
