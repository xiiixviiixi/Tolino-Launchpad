.class public final synthetic Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$5guyDeR7wwS5snYc3bbQGC5huGY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Consumer;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/internal/Ref$ObjectRef;

.field public final synthetic f$1:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$5guyDeR7wwS5snYc3bbQGC5huGY;->f$0:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p2, p0, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$5guyDeR7wwS5snYc3bbQGC5huGY;->f$1:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$5guyDeR7wwS5snYc3bbQGC5huGY;->f$0:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v1, p0, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$5guyDeR7wwS5snYc3bbQGC5huGY;->f$1:Ljava/util/concurrent/CountDownLatch;

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v0, v1, p1}, Lde/telekom/epub/business/DeliverableTransferManager;->lambda$5guyDeR7wwS5snYc3bbQGC5huGY(Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/concurrent/CountDownLatch;Ljava/lang/Throwable;)V

    return-void
.end method
