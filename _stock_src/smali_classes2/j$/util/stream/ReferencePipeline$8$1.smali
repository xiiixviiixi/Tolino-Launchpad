.class Lj$/util/stream/ReferencePipeline$8$1;
.super Lj$/util/stream/Sink$ChainedReference;
.source ""


# instance fields
.field downstreamAsInt:Lj$/util/function/IntConsumer;

.field final synthetic this$1:Lj$/util/stream/ReferencePipeline$8;


# direct methods
.method constructor <init>(Lj$/util/stream/ReferencePipeline$8;Lj$/util/stream/Sink;)V
    .locals 2
    .param p1, "this$1"    # Lj$/util/stream/ReferencePipeline$8;

    .line 286
    .local p0, "this":Lj$/util/stream/ReferencePipeline$8$1;, "Ljava/util/stream/ReferencePipeline$8$1;"
    .local p2, "downstream":Lj$/util/stream/Sink;, "Ljava/util/stream/Sink<-Ljava/lang/Integer;>;"
    iput-object p1, p0, Lj$/util/stream/ReferencePipeline$8$1;->this$1:Lj$/util/stream/ReferencePipeline$8;

    invoke-direct {p0, p2}, Lj$/util/stream/Sink$ChainedReference;-><init>(Lj$/util/stream/Sink;)V

    .line 287
    iget-object v0, p0, Lj$/util/stream/Sink$ChainedReference;->downstream:Lj$/util/stream/Sink;

    invoke-static {v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lj$/util/stream/-$$Lambda$wDsxx48ovPSGeNEb3P6H9u7YX0k;

    invoke-direct {v1, v0}, Lj$/util/stream/-$$Lambda$wDsxx48ovPSGeNEb3P6H9u7YX0k;-><init>(Lj$/util/stream/Sink;)V

    iput-object v1, p0, Lj$/util/stream/ReferencePipeline$8$1;->downstreamAsInt:Lj$/util/function/IntConsumer;

    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;)V
    .locals 3

    .line 295
    .local p0, "this":Lj$/util/stream/ReferencePipeline$8$1;, "Ljava/util/stream/ReferencePipeline$8$1;"
    .local p1, "u":Ljava/lang/Object;, "TP_OUT;"
    iget-object v0, p0, Lj$/util/stream/ReferencePipeline$8$1;->this$1:Lj$/util/stream/ReferencePipeline$8;

    iget-object v0, v0, Lj$/util/stream/ReferencePipeline$8;->val$mapper:Lj$/util/function/Function;

    invoke-interface {v0, p1}, Lj$/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lj$/util/stream/IntStream;

    .line 297
    .local v0, "result":Lj$/util/stream/IntStream;
    if-eqz v0, :cond_0

    .line 298
    :try_start_0
    invoke-interface {v0}, Lj$/util/stream/IntStream;->sequential()Lj$/util/stream/IntStream;

    move-result-object v1

    iget-object v2, p0, Lj$/util/stream/ReferencePipeline$8$1;->downstreamAsInt:Lj$/util/function/IntConsumer;

    invoke-interface {v1, v2}, Lj$/util/stream/IntStream;->forEach(Lj$/util/function/IntConsumer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 295
    :catchall_0
    move-exception v1

    :try_start_1
    invoke-interface {v0}, Lj$/util/stream/BaseStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1

    .line 299
    :cond_0
    :goto_1
    if-eqz v0, :cond_1

    invoke-interface {v0}, Lj$/util/stream/BaseStream;->close()V

    .line 300
    .end local v0    # "result":Lj$/util/stream/IntStream;
    :cond_1
    return-void
.end method

.method public begin(J)V
    .locals 3
    .param p1, "size"    # J

    .line 290
    .local p0, "this":Lj$/util/stream/ReferencePipeline$8$1;, "Ljava/util/stream/ReferencePipeline$8$1;"
    iget-object v0, p0, Lj$/util/stream/Sink$ChainedReference;->downstream:Lj$/util/stream/Sink;

    const-wide/16 v1, -0x1

    invoke-interface {v0, v1, v2}, Lj$/util/stream/Sink;->begin(J)V

    .line 291
    return-void
.end method
