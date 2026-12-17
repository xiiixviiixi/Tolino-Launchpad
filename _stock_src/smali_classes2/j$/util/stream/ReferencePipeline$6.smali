.class Lj$/util/stream/ReferencePipeline$6;
.super Lj$/util/stream/DoublePipeline$StatelessOp;
.source ""


# instance fields
.field final synthetic val$mapper:Lj$/util/function/ToDoubleFunction;


# direct methods
.method constructor <init>(Lj$/util/stream/ReferencePipeline;Lj$/util/stream/AbstractPipeline;Lj$/util/stream/StreamShape;ILj$/util/function/ToDoubleFunction;)V
    .locals 0
    .param p1, "this$0"    # Lj$/util/stream/ReferencePipeline;
    .param p3, "inputShape"    # Lj$/util/stream/StreamShape;
    .param p4, "opFlags"    # I

    .line 238
    .local p0, "this":Lj$/util/stream/ReferencePipeline$6;, "Ljava/util/stream/ReferencePipeline$6;"
    .local p2, "upstream":Lj$/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<*TP_OUT;*>;"
    iput-object p5, p0, Lj$/util/stream/ReferencePipeline$6;->val$mapper:Lj$/util/function/ToDoubleFunction;

    invoke-direct {p0, p2, p3, p4}, Lj$/util/stream/DoublePipeline$StatelessOp;-><init>(Lj$/util/stream/AbstractPipeline;Lj$/util/stream/StreamShape;I)V

    return-void
.end method


# virtual methods
.method opWrapSink(ILj$/util/stream/Sink;)Lj$/util/stream/Sink;
    .locals 1
    .param p1, "flags"    # I

    .line 241
    .local p0, "this":Lj$/util/stream/ReferencePipeline$6;, "Ljava/util/stream/ReferencePipeline$6;"
    .local p2, "sink":Lj$/util/stream/Sink;, "Ljava/util/stream/Sink<Ljava/lang/Double;>;"
    new-instance v0, Lj$/util/stream/ReferencePipeline$6$1;

    invoke-direct {v0, p0, p2}, Lj$/util/stream/ReferencePipeline$6$1;-><init>(Lj$/util/stream/ReferencePipeline$6;Lj$/util/stream/Sink;)V

    return-object v0
.end method
