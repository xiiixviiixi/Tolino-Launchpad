.class Lj$/util/stream/IntPipeline$1$1;
.super Lj$/util/stream/Sink$ChainedInt;
.source ""


# direct methods
.method constructor <init>(Lj$/util/stream/IntPipeline$1;Lj$/util/stream/Sink;)V
    .locals 0
    .param p1, "this$1"    # Lj$/util/stream/IntPipeline$1;

    .line 192
    .local p0, "this":Lj$/util/stream/IntPipeline$1$1;, "Ljava/util/stream/IntPipeline$1$1;"
    .local p2, "downstream":Lj$/util/stream/Sink;, "Ljava/util/stream/Sink<-Ljava/lang/Long;>;"
    invoke-direct {p0, p2}, Lj$/util/stream/Sink$ChainedInt;-><init>(Lj$/util/stream/Sink;)V

    return-void
.end method


# virtual methods
.method public accept(I)V
    .locals 3
    .param p1, "t"    # I

    .line 195
    .local p0, "this":Lj$/util/stream/IntPipeline$1$1;, "Ljava/util/stream/IntPipeline$1$1;"
    iget-object v0, p0, Lj$/util/stream/Sink$ChainedInt;->downstream:Lj$/util/stream/Sink;

    int-to-long v1, p1

    invoke-interface {v0, v1, v2}, Lj$/util/stream/Sink;->accept(J)V

    .line 196
    return-void
.end method
