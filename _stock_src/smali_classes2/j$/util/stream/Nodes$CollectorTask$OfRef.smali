.class final Lj$/util/stream/Nodes$CollectorTask$OfRef;
.super Lj$/util/stream/Nodes$CollectorTask;
.source ""


# direct methods
.method constructor <init>(Lj$/util/stream/PipelineHelper;Lj$/util/function/IntFunction;Lj$/util/Spliterator;)V
    .locals 2

    .line 2199
    .local p0, "this":Lj$/util/stream/Nodes$CollectorTask$OfRef;, "Ljava/util/stream/Nodes$CollectorTask$OfRef<TP_IN;TP_OUT;>;"
    .local p1, "helper":Lj$/util/stream/PipelineHelper;, "Ljava/util/stream/PipelineHelper<TP_OUT;>;"
    .local p2, "generator":Lj$/util/function/IntFunction;, "Ljava/util/function/IntFunction<[TP_OUT;>;"
    .local p3, "spliterator":Lj$/util/Spliterator;, "Ljava/util/Spliterator<TP_IN;>;"
    new-instance v0, Lj$/util/stream/-$$Lambda$Nodes$CollectorTask$OfRef$Zd2fdoB-mZW0DbPHybIpYjf-Pyo;

    invoke-direct {v0, p2}, Lj$/util/stream/-$$Lambda$Nodes$CollectorTask$OfRef$Zd2fdoB-mZW0DbPHybIpYjf-Pyo;-><init>(Lj$/util/function/IntFunction;)V

    sget-object v1, Lj$/util/stream/-$$Lambda$Mo9-ryI3XUGyoHfpnRL3BoFhaqY;->INSTANCE:Lj$/util/stream/-$$Lambda$Mo9-ryI3XUGyoHfpnRL3BoFhaqY;

    invoke-direct {p0, p1, p3, v0, v1}, Lj$/util/stream/Nodes$CollectorTask;-><init>(Lj$/util/stream/PipelineHelper;Lj$/util/Spliterator;Lj$/util/function/LongFunction;Lj$/util/function/BinaryOperator;)V

    .line 2200
    return-void
.end method

.method static synthetic lambda$new$0(Lj$/util/function/IntFunction;J)Lj$/util/stream/Node$Builder;
    .locals 1
    .param p0, "generator"    # Lj$/util/function/IntFunction;
    .param p1, "s"    # J

    .line 2199
    invoke-static {p1, p2, p0}, Lj$/util/stream/Nodes;->builder(JLj$/util/function/IntFunction;)Lj$/util/stream/Node$Builder;

    move-result-object v0

    return-object v0
.end method
