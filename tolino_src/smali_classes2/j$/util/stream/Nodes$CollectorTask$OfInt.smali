.class final Lj$/util/stream/Nodes$CollectorTask$OfInt;
.super Lj$/util/stream/Nodes$CollectorTask;
.source ""


# direct methods
.method constructor <init>(Lj$/util/stream/PipelineHelper;Lj$/util/Spliterator;)V
    .locals 2

    .line 2207
    .local p0, "this":Lj$/util/stream/Nodes$CollectorTask$OfInt;, "Ljava/util/stream/Nodes$CollectorTask$OfInt<TP_IN;>;"
    .local p1, "helper":Lj$/util/stream/PipelineHelper;, "Ljava/util/stream/PipelineHelper<Ljava/lang/Integer;>;"
    .local p2, "spliterator":Lj$/util/Spliterator;, "Ljava/util/Spliterator<TP_IN;>;"
    sget-object v0, Lj$/util/stream/-$$Lambda$B6rBjxAejI5kqKK9J3AHwY_L9ag;->INSTANCE:Lj$/util/stream/-$$Lambda$B6rBjxAejI5kqKK9J3AHwY_L9ag;

    sget-object v1, Lj$/util/stream/-$$Lambda$O4iFzVwtlyKFZkWcnfXHIHbxaTY;->INSTANCE:Lj$/util/stream/-$$Lambda$O4iFzVwtlyKFZkWcnfXHIHbxaTY;

    invoke-direct {p0, p1, p2, v0, v1}, Lj$/util/stream/Nodes$CollectorTask;-><init>(Lj$/util/stream/PipelineHelper;Lj$/util/Spliterator;Lj$/util/function/LongFunction;Lj$/util/function/BinaryOperator;)V

    .line 2208
    return-void
.end method
