.class abstract Lj$/util/stream/LongPipeline$StatelessOp;
.super Lj$/util/stream/LongPipeline;
.source ""


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 561
    const-class v0, Lj$/util/stream/LongPipeline;

    return-void
.end method

.method constructor <init>(Lj$/util/stream/AbstractPipeline;Lj$/util/stream/StreamShape;I)V
    .locals 0
    .param p2, "inputShape"    # Lj$/util/stream/StreamShape;
    .param p3, "opFlags"    # I

    .line 572
    .local p0, "this":Lj$/util/stream/LongPipeline$StatelessOp;, "Ljava/util/stream/LongPipeline$StatelessOp<TE_IN;>;"
    .local p1, "upstream":Lj$/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<*TE_IN;*>;"
    invoke-direct {p0, p1, p3}, Lj$/util/stream/LongPipeline;-><init>(Lj$/util/stream/AbstractPipeline;I)V

    .line 573
    nop

    .line 574
    return-void
.end method


# virtual methods
.method final opIsStateful()Z
    .locals 1

    .line 578
    .local p0, "this":Lj$/util/stream/LongPipeline$StatelessOp;, "Ljava/util/stream/LongPipeline$StatelessOp<TE_IN;>;"
    const/4 v0, 0x0

    return v0
.end method

.method public bridge synthetic parallel()Lj$/util/stream/LongStream;
    .locals 1

    .line 561
    .local p0, "this":Lj$/util/stream/LongPipeline$StatelessOp;, "Ljava/util/stream/LongPipeline$StatelessOp<TE_IN;>;"
    invoke-super {p0}, Lj$/util/stream/AbstractPipeline;->parallel()Lj$/util/stream/BaseStream;

    move-object v0, p0

    check-cast v0, Lj$/util/stream/LongStream;

    return-object v0
.end method

.method public bridge synthetic sequential()Lj$/util/stream/LongStream;
    .locals 1

    .line 561
    .local p0, "this":Lj$/util/stream/LongPipeline$StatelessOp;, "Ljava/util/stream/LongPipeline$StatelessOp<TE_IN;>;"
    invoke-super {p0}, Lj$/util/stream/AbstractPipeline;->sequential()Lj$/util/stream/BaseStream;

    move-object v0, p0

    check-cast v0, Lj$/util/stream/LongStream;

    return-object v0
.end method
