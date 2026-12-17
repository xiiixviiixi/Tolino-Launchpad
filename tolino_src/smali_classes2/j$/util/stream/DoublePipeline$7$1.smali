.class Lj$/util/stream/DoublePipeline$7$1;
.super Lj$/util/stream/Sink$ChainedDouble;
.source ""


# instance fields
.field final synthetic this$1:Lj$/util/stream/DoublePipeline$7;


# direct methods
.method constructor <init>(Lj$/util/stream/DoublePipeline$7;Lj$/util/stream/Sink;)V
    .locals 0
    .param p1, "this$1"    # Lj$/util/stream/DoublePipeline$7;

    .line 299
    .local p0, "this":Lj$/util/stream/DoublePipeline$7$1;, "Ljava/util/stream/DoublePipeline$7$1;"
    .local p2, "downstream":Lj$/util/stream/Sink;, "Ljava/util/stream/Sink<-Ljava/lang/Double;>;"
    iput-object p1, p0, Lj$/util/stream/DoublePipeline$7$1;->this$1:Lj$/util/stream/DoublePipeline$7;

    invoke-direct {p0, p2}, Lj$/util/stream/Sink$ChainedDouble;-><init>(Lj$/util/stream/Sink;)V

    return-void
.end method


# virtual methods
.method public accept(D)V
    .locals 1
    .param p1, "t"    # D

    .line 307
    .local p0, "this":Lj$/util/stream/DoublePipeline$7$1;, "Ljava/util/stream/DoublePipeline$7$1;"
    iget-object v0, p0, Lj$/util/stream/DoublePipeline$7$1;->this$1:Lj$/util/stream/DoublePipeline$7;

    iget-object v0, v0, Lj$/util/stream/DoublePipeline$7;->val$predicate:Lj$/util/function/DoublePredicate;

    invoke-interface {v0, p1, p2}, Lj$/util/function/DoublePredicate;->test(D)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 308
    iget-object v0, p0, Lj$/util/stream/Sink$ChainedDouble;->downstream:Lj$/util/stream/Sink;

    invoke-interface {v0, p1, p2}, Lj$/util/stream/Sink;->accept(D)V

    .line 309
    :cond_0
    return-void
.end method

.method public begin(J)V
    .locals 3
    .param p1, "size"    # J

    .line 302
    .local p0, "this":Lj$/util/stream/DoublePipeline$7$1;, "Ljava/util/stream/DoublePipeline$7$1;"
    iget-object v0, p0, Lj$/util/stream/Sink$ChainedDouble;->downstream:Lj$/util/stream/Sink;

    const-wide/16 v1, -0x1

    invoke-interface {v0, v1, v2}, Lj$/util/stream/Sink;->begin(J)V

    .line 303
    return-void
.end method
