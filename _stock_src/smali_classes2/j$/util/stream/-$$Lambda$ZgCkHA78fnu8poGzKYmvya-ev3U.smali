.class public final synthetic Lj$/util/stream/-$$Lambda$ZgCkHA78fnu8poGzKYmvya-ev3U;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/stream/Sink$OfInt;


# instance fields
.field public final synthetic f$0:Lj$/util/stream/SpinedBuffer$OfInt;


# direct methods
.method public synthetic constructor <init>(Lj$/util/stream/SpinedBuffer$OfInt;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/util/stream/-$$Lambda$ZgCkHA78fnu8poGzKYmvya-ev3U;->f$0:Lj$/util/stream/SpinedBuffer$OfInt;

    return-void
.end method


# virtual methods
.method public synthetic accept(D)V
    .locals 0

    invoke-static {p0}, Lj$/util/stream/Sink$-CC;->$default$acceptb(Lj$/util/stream/Sink;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public final accept(I)V
    .locals 1

    iget-object v0, p0, Lj$/util/stream/-$$Lambda$ZgCkHA78fnu8poGzKYmvya-ev3U;->f$0:Lj$/util/stream/SpinedBuffer$OfInt;

    invoke-virtual {v0, p1}, Lj$/util/stream/SpinedBuffer$OfInt;->accept(I)V

    return-void
.end method

.method public synthetic accept(J)V
    .locals 0

    invoke-static {p0}, Lj$/util/stream/Sink$-CC;->$default$accepta(Lj$/util/stream/Sink;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public synthetic accept(Ljava/lang/Integer;)V
    .locals 0

    invoke-static {p0, p1}, Lj$/util/stream/Sink$OfInt$-CC;->$default$accept(Lj$/util/stream/Sink$OfInt;Ljava/lang/Integer;)V

    return-void
.end method

.method public bridge synthetic accept(Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1}, Lj$/util/stream/Sink$OfInt$-CC;->$default$accept(Lj$/util/stream/Sink$OfInt;Ljava/lang/Object;)V

    return-void
.end method

.method public synthetic andThen(Lj$/util/function/Consumer;)Lj$/util/function/Consumer;
    .locals 0

    invoke-static {p0, p1}, Lj$/util/function/Consumer$-CC;->$default$andThen(Lj$/util/function/Consumer;Lj$/util/function/Consumer;)Lj$/util/function/Consumer;

    move-result-object p1

    return-object p1
.end method

.method public synthetic andThen(Lj$/util/function/IntConsumer;)Lj$/util/function/IntConsumer;
    .locals 0

    invoke-static {p0, p1}, Lj$/util/function/IntConsumer$-CC;->$default$andThen(Lj$/util/function/IntConsumer;Lj$/util/function/IntConsumer;)Lj$/util/function/IntConsumer;

    move-result-object p1

    return-object p1
.end method

.method public synthetic begin(J)V
    .locals 0

    invoke-static {}, Lj$/util/stream/Sink$-CC;->$default$begin()V

    return-void
.end method

.method public synthetic cancellationRequested()Z
    .locals 1

    invoke-static {}, Lj$/util/stream/Sink$-CC;->$default$cancellationRequested()Z

    const/4 v0, 0x0

    return v0
.end method

.method public synthetic end()V
    .locals 0

    invoke-static {}, Lj$/util/stream/Sink$-CC;->$default$end()V

    return-void
.end method
