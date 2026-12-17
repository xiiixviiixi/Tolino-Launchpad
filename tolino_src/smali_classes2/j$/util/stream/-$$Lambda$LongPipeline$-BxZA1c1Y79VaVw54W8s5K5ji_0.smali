.class public final synthetic Lj$/util/stream/-$$Lambda$LongPipeline$-BxZA1c1Y79VaVw54W8s5K5ji_0;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/function/BinaryOperator;


# instance fields
.field public final synthetic f$0:Lj$/util/function/BiConsumer;


# direct methods
.method public synthetic constructor <init>(Lj$/util/function/BiConsumer;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/util/stream/-$$Lambda$LongPipeline$-BxZA1c1Y79VaVw54W8s5K5ji_0;->f$0:Lj$/util/function/BiConsumer;

    return-void
.end method


# virtual methods
.method public synthetic andThen(Lj$/util/function/Function;)Lj$/util/function/BiFunction;
    .locals 0

    invoke-static {p0, p1}, Lj$/util/function/BiFunction$-CC;->$default$andThen(Lj$/util/function/BiFunction;Lj$/util/function/Function;)Lj$/util/function/BiFunction;

    move-result-object p1

    return-object p1
.end method

.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lj$/util/stream/-$$Lambda$LongPipeline$-BxZA1c1Y79VaVw54W8s5K5ji_0;->f$0:Lj$/util/function/BiConsumer;

    invoke-static {v0, p1, p2}, Lj$/util/stream/LongPipeline;->lambda$collect$5(Lj$/util/function/BiConsumer;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method
