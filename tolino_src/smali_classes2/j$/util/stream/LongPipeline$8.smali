.class Lj$/util/stream/LongPipeline$8;
.super Lj$/util/stream/LongPipeline$StatelessOp;
.source ""


# instance fields
.field final synthetic val$predicate:Lj$/util/function/LongPredicate;


# direct methods
.method constructor <init>(Lj$/util/stream/LongPipeline;Lj$/util/stream/AbstractPipeline;Lj$/util/stream/StreamShape;ILj$/util/function/LongPredicate;)V
    .locals 0
    .param p1, "this$0"    # Lj$/util/stream/LongPipeline;
    .param p3, "inputShape"    # Lj$/util/stream/StreamShape;
    .param p4, "opFlags"    # I

    .line 313
    .local p0, "this":Lj$/util/stream/LongPipeline$8;, "Ljava/util/stream/LongPipeline$8;"
    .local p2, "upstream":Lj$/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<*Ljava/lang/Long;*>;"
    iput-object p5, p0, Lj$/util/stream/LongPipeline$8;->val$predicate:Lj$/util/function/LongPredicate;

    invoke-direct {p0, p2, p3, p4}, Lj$/util/stream/LongPipeline$StatelessOp;-><init>(Lj$/util/stream/AbstractPipeline;Lj$/util/stream/StreamShape;I)V

    return-void
.end method


# virtual methods
.method opWrapSink(ILj$/util/stream/Sink;)Lj$/util/stream/Sink;
    .locals 1
    .param p1, "flags"    # I

    .line 316
    .local p0, "this":Lj$/util/stream/LongPipeline$8;, "Ljava/util/stream/LongPipeline$8;"
    .local p2, "sink":Lj$/util/stream/Sink;, "Ljava/util/stream/Sink<Ljava/lang/Long;>;"
    new-instance v0, Lj$/util/stream/LongPipeline$8$1;

    invoke-direct {v0, p0, p2}, Lj$/util/stream/LongPipeline$8$1;-><init>(Lj$/util/stream/LongPipeline$8;Lj$/util/stream/Sink;)V

    return-object v0
.end method
