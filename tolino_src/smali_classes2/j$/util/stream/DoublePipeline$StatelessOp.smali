.class abstract Lj$/util/stream/DoublePipeline$StatelessOp;
.super Lj$/util/stream/DoublePipeline;
.source ""


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 585
    const-class v0, Lj$/util/stream/DoublePipeline;

    return-void
.end method

.method constructor <init>(Lj$/util/stream/AbstractPipeline;Lj$/util/stream/StreamShape;I)V
    .locals 0
    .param p2, "inputShape"    # Lj$/util/stream/StreamShape;
    .param p3, "opFlags"    # I

    .line 597
    .local p0, "this":Lj$/util/stream/DoublePipeline$StatelessOp;, "Ljava/util/stream/DoublePipeline$StatelessOp<TE_IN;>;"
    .local p1, "upstream":Lj$/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<*TE_IN;*>;"
    invoke-direct {p0, p1, p3}, Lj$/util/stream/DoublePipeline;-><init>(Lj$/util/stream/AbstractPipeline;I)V

    .line 598
    nop

    .line 599
    return-void
.end method


# virtual methods
.method final opIsStateful()Z
    .locals 1

    .line 603
    .local p0, "this":Lj$/util/stream/DoublePipeline$StatelessOp;, "Ljava/util/stream/DoublePipeline$StatelessOp<TE_IN;>;"
    const/4 v0, 0x0

    return v0
.end method

.method public bridge synthetic parallel()Lj$/util/stream/DoubleStream;
    .locals 1

    .line 585
    .local p0, "this":Lj$/util/stream/DoublePipeline$StatelessOp;, "Ljava/util/stream/DoublePipeline$StatelessOp<TE_IN;>;"
    invoke-super {p0}, Lj$/util/stream/AbstractPipeline;->parallel()Lj$/util/stream/BaseStream;

    move-object v0, p0

    check-cast v0, Lj$/util/stream/DoubleStream;

    return-object v0
.end method

.method public bridge synthetic sequential()Lj$/util/stream/DoubleStream;
    .locals 1

    .line 585
    .local p0, "this":Lj$/util/stream/DoublePipeline$StatelessOp;, "Ljava/util/stream/DoublePipeline$StatelessOp<TE_IN;>;"
    invoke-super {p0}, Lj$/util/stream/AbstractPipeline;->sequential()Lj$/util/stream/BaseStream;

    move-object v0, p0

    check-cast v0, Lj$/util/stream/DoubleStream;

    return-object v0
.end method
