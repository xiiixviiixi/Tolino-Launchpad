.class final Lj$/util/stream/Nodes$CollectorTask$OfDouble;
.super Lj$/util/stream/Nodes$CollectorTask;
.source ""


# direct methods
.method constructor <init>(Lj$/util/stream/PipelineHelper;Lj$/util/Spliterator;)V
    .locals 2

    .line 2223
    .local p0, "this":Lj$/util/stream/Nodes$CollectorTask$OfDouble;, "Ljava/util/stream/Nodes$CollectorTask$OfDouble<TP_IN;>;"
    .local p1, "helper":Lj$/util/stream/PipelineHelper;, "Ljava/util/stream/PipelineHelper<Ljava/lang/Double;>;"
    .local p2, "spliterator":Lj$/util/Spliterator;, "Ljava/util/Spliterator<TP_IN;>;"
    sget-object v0, Lj$/util/stream/-$$Lambda$LfPL0444L8HcP6gPtdKqQiCTSfM;->INSTANCE:Lj$/util/stream/-$$Lambda$LfPL0444L8HcP6gPtdKqQiCTSfM;

    sget-object v1, Lj$/util/stream/-$$Lambda$KTexUmxMdHIv08L4oU8j9HXK_go;->INSTANCE:Lj$/util/stream/-$$Lambda$KTexUmxMdHIv08L4oU8j9HXK_go;

    invoke-direct {p0, p1, p2, v0, v1}, Lj$/util/stream/Nodes$CollectorTask;-><init>(Lj$/util/stream/PipelineHelper;Lj$/util/Spliterator;Lj$/util/function/LongFunction;Lj$/util/function/BinaryOperator;)V

    .line 2224
    return-void
.end method
