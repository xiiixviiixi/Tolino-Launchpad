.class Lj$/util/stream/LongPipeline$5;
.super Lj$/util/stream/DoublePipeline$StatelessOp;
.source ""


# instance fields
.field final synthetic val$mapper:Lj$/util/function/LongToDoubleFunction;


# direct methods
.method constructor <init>(Lj$/util/stream/LongPipeline;Lj$/util/stream/AbstractPipeline;Lj$/util/stream/StreamShape;ILj$/util/function/LongToDoubleFunction;)V
    .locals 0
    .param p1, "this$0"    # Lj$/util/stream/LongPipeline;
    .param p3, "inputShape"    # Lj$/util/stream/StreamShape;
    .param p4, "opFlags"    # I

    .line 259
    .local p0, "this":Lj$/util/stream/LongPipeline$5;, "Ljava/util/stream/LongPipeline$5;"
    .local p2, "upstream":Lj$/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<*Ljava/lang/Long;*>;"
    iput-object p5, p0, Lj$/util/stream/LongPipeline$5;->val$mapper:Lj$/util/function/LongToDoubleFunction;

    invoke-direct {p0, p2, p3, p4}, Lj$/util/stream/DoublePipeline$StatelessOp;-><init>(Lj$/util/stream/AbstractPipeline;Lj$/util/stream/StreamShape;I)V

    return-void
.end method


# virtual methods
.method opWrapSink(ILj$/util/stream/Sink;)Lj$/util/stream/Sink;
    .locals 1
    .param p1, "flags"    # I

    .line 262
    .local p0, "this":Lj$/util/stream/LongPipeline$5;, "Ljava/util/stream/LongPipeline$5;"
    .local p2, "sink":Lj$/util/stream/Sink;, "Ljava/util/stream/Sink<Ljava/lang/Double;>;"
    new-instance v0, Lj$/util/stream/LongPipeline$5$1;

    invoke-direct {v0, p0, p2}, Lj$/util/stream/LongPipeline$5$1;-><init>(Lj$/util/stream/LongPipeline$5;Lj$/util/stream/Sink;)V

    return-object v0
.end method
