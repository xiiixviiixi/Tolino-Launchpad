.class abstract Lj$/util/stream/ReferencePipeline$StatefulOp;
.super Lj$/util/stream/ReferencePipeline;
.source ""


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 635
    const-class v0, Lj$/util/stream/ReferencePipeline;

    return-void
.end method

.method constructor <init>(Lj$/util/stream/AbstractPipeline;Lj$/util/stream/StreamShape;I)V
    .locals 0
    .param p2, "inputShape"    # Lj$/util/stream/StreamShape;
    .param p3, "opFlags"    # I

    .line 647
    .local p0, "this":Lj$/util/stream/ReferencePipeline$StatefulOp;, "Ljava/util/stream/ReferencePipeline$StatefulOp<TE_IN;TE_OUT;>;"
    .local p1, "upstream":Lj$/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<*TE_IN;*>;"
    invoke-direct {p0, p1, p3}, Lj$/util/stream/ReferencePipeline;-><init>(Lj$/util/stream/AbstractPipeline;I)V

    .line 648
    nop

    .line 649
    return-void
.end method


# virtual methods
.method final opIsStateful()Z
    .locals 1

    .line 653
    .local p0, "this":Lj$/util/stream/ReferencePipeline$StatefulOp;, "Ljava/util/stream/ReferencePipeline$StatefulOp<TE_IN;TE_OUT;>;"
    const/4 v0, 0x1

    return v0
.end method
