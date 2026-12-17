.class Lj$/util/stream/ReferencePipeline$3;
.super Lj$/util/stream/ReferencePipeline$StatelessOp;
.source ""


# instance fields
.field final synthetic val$mapper:Lj$/util/function/Function;


# direct methods
.method constructor <init>(Lj$/util/stream/ReferencePipeline;Lj$/util/stream/AbstractPipeline;Lj$/util/stream/StreamShape;ILj$/util/function/Function;)V
    .locals 0
    .param p1, "this$0"    # Lj$/util/stream/ReferencePipeline;
    .param p3, "inputShape"    # Lj$/util/stream/StreamShape;
    .param p4, "opFlags"    # I

    .line 187
    .local p0, "this":Lj$/util/stream/ReferencePipeline$3;, "Ljava/util/stream/ReferencePipeline$3;"
    .local p2, "upstream":Lj$/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<*TP_OUT;*>;"
    iput-object p5, p0, Lj$/util/stream/ReferencePipeline$3;->val$mapper:Lj$/util/function/Function;

    invoke-direct {p0, p2, p3, p4}, Lj$/util/stream/ReferencePipeline$StatelessOp;-><init>(Lj$/util/stream/AbstractPipeline;Lj$/util/stream/StreamShape;I)V

    return-void
.end method


# virtual methods
.method opWrapSink(ILj$/util/stream/Sink;)Lj$/util/stream/Sink;
    .locals 1
    .param p1, "flags"    # I

    .line 190
    .local p0, "this":Lj$/util/stream/ReferencePipeline$3;, "Ljava/util/stream/ReferencePipeline$3;"
    .local p2, "sink":Lj$/util/stream/Sink;, "Ljava/util/stream/Sink<TR;>;"
    new-instance v0, Lj$/util/stream/ReferencePipeline$3$1;

    invoke-direct {v0, p0, p2}, Lj$/util/stream/ReferencePipeline$3$1;-><init>(Lj$/util/stream/ReferencePipeline$3;Lj$/util/stream/Sink;)V

    return-object v0
.end method
