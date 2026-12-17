.class public abstract synthetic Lj$/util/function/LongConsumer$-CC;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static $default$andThen(Lj$/util/function/LongConsumer;Lj$/util/function/LongConsumer;)Lj$/util/function/LongConsumer;
    .locals 1
    .param p0, "_this"    # Lj$/util/function/LongConsumer;
    .param p1, "after"    # Lj$/util/function/LongConsumer;

    .line 64
    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    new-instance v0, Lj$/util/function/-$$Lambda$LongConsumer$2wx0fq0YJI8kSCwhsFrV0qxRiZ4;

    invoke-direct {v0, p0, p1}, Lj$/util/function/-$$Lambda$LongConsumer$2wx0fq0YJI8kSCwhsFrV0qxRiZ4;-><init>(Lj$/util/function/LongConsumer;Lj$/util/function/LongConsumer;)V

    return-object v0
.end method

.method public static synthetic lambda$andThen$0(Lj$/util/function/LongConsumer;Lj$/util/function/LongConsumer;J)V
    .locals 0
    .param p0, "_this"    # Lj$/util/function/LongConsumer;
    .param p1, "after"    # Lj$/util/function/LongConsumer;
    .param p2, "t"    # J

    .line 65
    invoke-interface {p0, p2, p3}, Lj$/util/function/LongConsumer;->accept(J)V

    invoke-interface {p1, p2, p3}, Lj$/util/function/LongConsumer;->accept(J)V

    return-void
.end method
