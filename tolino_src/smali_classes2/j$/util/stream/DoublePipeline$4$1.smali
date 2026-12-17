.class Lj$/util/stream/DoublePipeline$4$1;
.super Lj$/util/stream/Sink$ChainedDouble;
.source ""


# instance fields
.field final synthetic this$1:Lj$/util/stream/DoublePipeline$4;


# direct methods
.method constructor <init>(Lj$/util/stream/DoublePipeline$4;Lj$/util/stream/Sink;)V
    .locals 0
    .param p1, "this$1"    # Lj$/util/stream/DoublePipeline$4;

    .line 245
    .local p0, "this":Lj$/util/stream/DoublePipeline$4$1;, "Ljava/util/stream/DoublePipeline$4$1;"
    .local p2, "downstream":Lj$/util/stream/Sink;, "Ljava/util/stream/Sink<-Ljava/lang/Long;>;"
    iput-object p1, p0, Lj$/util/stream/DoublePipeline$4$1;->this$1:Lj$/util/stream/DoublePipeline$4;

    invoke-direct {p0, p2}, Lj$/util/stream/Sink$ChainedDouble;-><init>(Lj$/util/stream/Sink;)V

    return-void
.end method


# virtual methods
.method public accept(D)V
    .locals 3
    .param p1, "t"    # D

    .line 248
    .local p0, "this":Lj$/util/stream/DoublePipeline$4$1;, "Ljava/util/stream/DoublePipeline$4$1;"
    iget-object v0, p0, Lj$/util/stream/Sink$ChainedDouble;->downstream:Lj$/util/stream/Sink;

    iget-object v1, p0, Lj$/util/stream/DoublePipeline$4$1;->this$1:Lj$/util/stream/DoublePipeline$4;

    iget-object v1, v1, Lj$/util/stream/DoublePipeline$4;->val$mapper:Lj$/util/function/DoubleToLongFunction;

    invoke-interface {v1, p1, p2}, Lj$/util/function/DoubleToLongFunction;->applyAsLong(D)J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Lj$/util/stream/Sink;->accept(J)V

    .line 249
    return-void
.end method
