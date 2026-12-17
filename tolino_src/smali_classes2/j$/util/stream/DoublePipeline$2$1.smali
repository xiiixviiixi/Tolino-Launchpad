.class Lj$/util/stream/DoublePipeline$2$1;
.super Lj$/util/stream/Sink$ChainedDouble;
.source ""


# instance fields
.field final synthetic this$1:Lj$/util/stream/DoublePipeline$2;


# direct methods
.method constructor <init>(Lj$/util/stream/DoublePipeline$2;Lj$/util/stream/Sink;)V
    .locals 0
    .param p1, "this$1"    # Lj$/util/stream/DoublePipeline$2;

    .line 211
    .local p0, "this":Lj$/util/stream/DoublePipeline$2$1;, "Ljava/util/stream/DoublePipeline$2$1;"
    .local p2, "downstream":Lj$/util/stream/Sink;, "Ljava/util/stream/Sink<-TU;>;"
    iput-object p1, p0, Lj$/util/stream/DoublePipeline$2$1;->this$1:Lj$/util/stream/DoublePipeline$2;

    invoke-direct {p0, p2}, Lj$/util/stream/Sink$ChainedDouble;-><init>(Lj$/util/stream/Sink;)V

    return-void
.end method


# virtual methods
.method public accept(D)V
    .locals 2
    .param p1, "t"    # D

    .line 214
    .local p0, "this":Lj$/util/stream/DoublePipeline$2$1;, "Ljava/util/stream/DoublePipeline$2$1;"
    iget-object v0, p0, Lj$/util/stream/Sink$ChainedDouble;->downstream:Lj$/util/stream/Sink;

    iget-object v1, p0, Lj$/util/stream/DoublePipeline$2$1;->this$1:Lj$/util/stream/DoublePipeline$2;

    iget-object v1, v1, Lj$/util/stream/DoublePipeline$2;->val$mapper:Lj$/util/function/DoubleFunction;

    invoke-interface {v1, p1, p2}, Lj$/util/function/DoubleFunction;->apply(D)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Lj$/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 215
    return-void
.end method
