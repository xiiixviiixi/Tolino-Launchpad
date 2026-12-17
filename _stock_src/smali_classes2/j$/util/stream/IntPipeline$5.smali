.class Lj$/util/stream/IntPipeline$5;
.super Lj$/util/stream/LongPipeline$StatelessOp;
.source ""


# instance fields
.field final synthetic val$mapper:Lj$/util/function/IntToLongFunction;


# direct methods
.method constructor <init>(Lj$/util/stream/IntPipeline;Lj$/util/stream/AbstractPipeline;Lj$/util/stream/StreamShape;ILj$/util/function/IntToLongFunction;)V
    .locals 0
    .param p1, "this$0"    # Lj$/util/stream/IntPipeline;
    .param p3, "inputShape"    # Lj$/util/stream/StreamShape;
    .param p4, "opFlags"    # I

    .line 261
    .local p0, "this":Lj$/util/stream/IntPipeline$5;, "Ljava/util/stream/IntPipeline$5;"
    .local p2, "upstream":Lj$/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<*Ljava/lang/Integer;*>;"
    iput-object p5, p0, Lj$/util/stream/IntPipeline$5;->val$mapper:Lj$/util/function/IntToLongFunction;

    invoke-direct {p0, p2, p3, p4}, Lj$/util/stream/LongPipeline$StatelessOp;-><init>(Lj$/util/stream/AbstractPipeline;Lj$/util/stream/StreamShape;I)V

    return-void
.end method


# virtual methods
.method opWrapSink(ILj$/util/stream/Sink;)Lj$/util/stream/Sink;
    .locals 1
    .param p1, "flags"    # I

    .line 264
    .local p0, "this":Lj$/util/stream/IntPipeline$5;, "Ljava/util/stream/IntPipeline$5;"
    .local p2, "sink":Lj$/util/stream/Sink;, "Ljava/util/stream/Sink<Ljava/lang/Long;>;"
    new-instance v0, Lj$/util/stream/IntPipeline$5$1;

    invoke-direct {v0, p0, p2}, Lj$/util/stream/IntPipeline$5$1;-><init>(Lj$/util/stream/IntPipeline$5;Lj$/util/stream/Sink;)V

    return-object v0
.end method
