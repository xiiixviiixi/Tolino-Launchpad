.class abstract Lj$/util/stream/IntPipeline$StatefulOp;
.super Lj$/util/stream/IntPipeline;
.source ""


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 608
    const-class v0, Lj$/util/stream/IntPipeline;

    return-void
.end method

.method constructor <init>(Lj$/util/stream/AbstractPipeline;Lj$/util/stream/StreamShape;I)V
    .locals 0
    .param p2, "inputShape"    # Lj$/util/stream/StreamShape;
    .param p3, "opFlags"    # I

    .line 619
    .local p0, "this":Lj$/util/stream/IntPipeline$StatefulOp;, "Ljava/util/stream/IntPipeline$StatefulOp<TE_IN;>;"
    .local p1, "upstream":Lj$/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<*TE_IN;*>;"
    invoke-direct {p0, p1, p3}, Lj$/util/stream/IntPipeline;-><init>(Lj$/util/stream/AbstractPipeline;I)V

    .line 620
    nop

    .line 621
    return-void
.end method


# virtual methods
.method final opIsStateful()Z
    .locals 1

    .line 625
    .local p0, "this":Lj$/util/stream/IntPipeline$StatefulOp;, "Ljava/util/stream/IntPipeline$StatefulOp<TE_IN;>;"
    const/4 v0, 0x1

    return v0
.end method

.method public bridge synthetic parallel()Lj$/util/stream/IntStream;
    .locals 1

    .line 608
    .local p0, "this":Lj$/util/stream/IntPipeline$StatefulOp;, "Ljava/util/stream/IntPipeline$StatefulOp<TE_IN;>;"
    invoke-super {p0}, Lj$/util/stream/AbstractPipeline;->parallel()Lj$/util/stream/BaseStream;

    move-object v0, p0

    check-cast v0, Lj$/util/stream/IntStream;

    return-object v0
.end method

.method public bridge synthetic sequential()Lj$/util/stream/IntStream;
    .locals 1

    .line 608
    .local p0, "this":Lj$/util/stream/IntPipeline$StatefulOp;, "Ljava/util/stream/IntPipeline$StatefulOp<TE_IN;>;"
    invoke-super {p0}, Lj$/util/stream/AbstractPipeline;->sequential()Lj$/util/stream/BaseStream;

    move-object v0, p0

    check-cast v0, Lj$/util/stream/IntStream;

    return-object v0
.end method
