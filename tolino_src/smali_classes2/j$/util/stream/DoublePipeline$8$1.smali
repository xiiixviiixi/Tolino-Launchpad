.class Lj$/util/stream/DoublePipeline$8$1;
.super Lj$/util/stream/Sink$ChainedDouble;
.source ""


# instance fields
.field final synthetic this$1:Lj$/util/stream/DoublePipeline$8;


# direct methods
.method constructor <init>(Lj$/util/stream/DoublePipeline$8;Lj$/util/stream/Sink;)V
    .locals 0
    .param p1, "this$1"    # Lj$/util/stream/DoublePipeline$8;

    .line 322
    .local p0, "this":Lj$/util/stream/DoublePipeline$8$1;, "Ljava/util/stream/DoublePipeline$8$1;"
    .local p2, "downstream":Lj$/util/stream/Sink;, "Ljava/util/stream/Sink<-Ljava/lang/Double;>;"
    iput-object p1, p0, Lj$/util/stream/DoublePipeline$8$1;->this$1:Lj$/util/stream/DoublePipeline$8;

    invoke-direct {p0, p2}, Lj$/util/stream/Sink$ChainedDouble;-><init>(Lj$/util/stream/Sink;)V

    return-void
.end method


# virtual methods
.method public accept(D)V
    .locals 1
    .param p1, "t"    # D

    .line 325
    .local p0, "this":Lj$/util/stream/DoublePipeline$8$1;, "Ljava/util/stream/DoublePipeline$8$1;"
    iget-object v0, p0, Lj$/util/stream/DoublePipeline$8$1;->this$1:Lj$/util/stream/DoublePipeline$8;

    iget-object v0, v0, Lj$/util/stream/DoublePipeline$8;->val$action:Lj$/util/function/DoubleConsumer;

    invoke-interface {v0, p1, p2}, Lj$/util/function/DoubleConsumer;->accept(D)V

    .line 326
    iget-object v0, p0, Lj$/util/stream/Sink$ChainedDouble;->downstream:Lj$/util/stream/Sink;

    invoke-interface {v0, p1, p2}, Lj$/util/stream/Sink;->accept(D)V

    .line 327
    return-void
.end method
