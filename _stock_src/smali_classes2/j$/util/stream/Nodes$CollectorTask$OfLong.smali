.class final Lj$/util/stream/Nodes$CollectorTask$OfLong;
.super Lj$/util/stream/Nodes$CollectorTask;
.source ""


# direct methods
.method constructor <init>(Lj$/util/stream/PipelineHelper;Lj$/util/Spliterator;)V
    .locals 2

    .line 2215
    .local p0, "this":Lj$/util/stream/Nodes$CollectorTask$OfLong;, "Ljava/util/stream/Nodes$CollectorTask$OfLong<TP_IN;>;"
    .local p1, "helper":Lj$/util/stream/PipelineHelper;, "Ljava/util/stream/PipelineHelper<Ljava/lang/Long;>;"
    .local p2, "spliterator":Lj$/util/Spliterator;, "Ljava/util/Spliterator<TP_IN;>;"
    sget-object v0, Lj$/util/stream/-$$Lambda$8ABiL5PN53c8rr14_yI2_4o5Zlo;->INSTANCE:Lj$/util/stream/-$$Lambda$8ABiL5PN53c8rr14_yI2_4o5Zlo;

    sget-object v1, Lj$/util/stream/-$$Lambda$eeRvX3cGN3C3qCAoKtOxCHIW8Lo;->INSTANCE:Lj$/util/stream/-$$Lambda$eeRvX3cGN3C3qCAoKtOxCHIW8Lo;

    invoke-direct {p0, p1, p2, v0, v1}, Lj$/util/stream/Nodes$CollectorTask;-><init>(Lj$/util/stream/PipelineHelper;Lj$/util/Spliterator;Lj$/util/function/LongFunction;Lj$/util/function/BinaryOperator;)V

    .line 2216
    return-void
.end method
