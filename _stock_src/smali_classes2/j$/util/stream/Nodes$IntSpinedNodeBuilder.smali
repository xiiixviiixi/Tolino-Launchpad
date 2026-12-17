.class final Lj$/util/stream/Nodes$IntSpinedNodeBuilder;
.super Lj$/util/stream/SpinedBuffer$OfInt;
.source ""

# interfaces
.implements Lj$/util/stream/Node$OfInt;
.implements Lj$/util/stream/Node$Builder$OfInt;


# instance fields
.field private building:Z


# direct methods
.method constructor <init>()V
    .locals 1

    .line 1643
    invoke-direct {p0}, Lj$/util/stream/SpinedBuffer$OfInt;-><init>()V

    .line 1641
    const/4 v0, 0x0

    iput-boolean v0, p0, Lj$/util/stream/Nodes$IntSpinedNodeBuilder;->building:Z

    .line 1643
    return-void
.end method


# virtual methods
.method public synthetic accept(D)V
    .locals 0

    invoke-static {p0}, Lj$/util/stream/Sink$-CC;->$default$acceptb(Lj$/util/stream/Sink;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public accept(I)V
    .locals 0
    .param p1, "i"    # I

    .line 1668
    nop

    .line 1669
    invoke-super {p0, p1}, Lj$/util/stream/SpinedBuffer$OfInt;->accept(I)V

    .line 1670
    return-void
.end method

.method public synthetic accept(J)V
    .locals 0

    invoke-static {p0}, Lj$/util/stream/Sink$-CC;->$default$accepta(Lj$/util/stream/Sink;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public synthetic accept(Ljava/lang/Integer;)V
    .locals 0

    invoke-static {p0, p1}, Lj$/util/stream/Sink$OfInt$-CC;->$default$accept(Lj$/util/stream/Sink$OfInt;Ljava/lang/Integer;)V

    return-void
.end method

.method public bridge synthetic accept(Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1}, Lj$/util/stream/Sink$OfInt$-CC;->$default$accept(Lj$/util/stream/Sink$OfInt;Ljava/lang/Object;)V

    return-void
.end method

.method public synthetic andThen(Lj$/util/function/Consumer;)Lj$/util/function/Consumer;
    .locals 0

    invoke-static {p0, p1}, Lj$/util/function/Consumer$-CC;->$default$andThen(Lj$/util/function/Consumer;Lj$/util/function/Consumer;)Lj$/util/function/Consumer;

    move-result-object p1

    return-object p1
.end method

.method public synthetic asArray(Lj$/util/function/IntFunction;)[Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1}, Lj$/util/stream/Node$OfPrimitive$-CC;->$default$asArray(Lj$/util/stream/Node$OfPrimitive;Lj$/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic asPrimitiveArray()Ljava/lang/Object;
    .locals 1

    .line 1638
    invoke-virtual {p0}, Lj$/util/stream/Nodes$IntSpinedNodeBuilder;->asPrimitiveArray()[I

    move-result-object v0

    return-object v0
.end method

.method public asPrimitiveArray()[I
    .locals 1

    .line 1687
    nop

    .line 1688
    invoke-super {p0}, Lj$/util/stream/SpinedBuffer$OfPrimitive;->asPrimitiveArray()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    return-object v0
.end method

.method public begin(J)V
    .locals 1
    .param p1, "size"    # J

    .line 1660
    nop

    .line 1661
    const/4 v0, 0x1

    iput-boolean v0, p0, Lj$/util/stream/Nodes$IntSpinedNodeBuilder;->building:Z

    .line 1662
    invoke-virtual {p0}, Lj$/util/stream/SpinedBuffer$OfPrimitive;->clear()V

    .line 1663
    invoke-virtual {p0, p1, p2}, Lj$/util/stream/SpinedBuffer$OfPrimitive;->ensureCapacity(J)V

    .line 1664
    return-void
.end method

.method public build()Lj$/util/stream/Node$OfInt;
    .locals 0

    .line 1693
    nop

    .line 1694
    return-object p0
.end method

.method public bridge synthetic build()Lj$/util/stream/Node;
    .locals 0

    .line 1638
    invoke-virtual {p0}, Lj$/util/stream/Nodes$IntSpinedNodeBuilder;->build()Lj$/util/stream/Node$OfInt;

    return-object p0
.end method

.method public synthetic cancellationRequested()Z
    .locals 1

    invoke-static {}, Lj$/util/stream/Sink$-CC;->$default$cancellationRequested()Z

    const/4 v0, 0x0

    return v0
.end method

.method public bridge synthetic copyInto(Ljava/lang/Object;I)V
    .locals 0

    .line 1638
    check-cast p1, [I

    invoke-virtual {p0, p1, p2}, Lj$/util/stream/Nodes$IntSpinedNodeBuilder;->copyInto([II)V

    return-void
.end method

.method public copyInto([II)V
    .locals 0
    .param p1, "array"    # [I
    .param p2, "offset"    # I

    .line 1681
    nop

    .line 1682
    invoke-super {p0, p1, p2}, Lj$/util/stream/SpinedBuffer$OfPrimitive;->copyInto(Ljava/lang/Object;I)V

    .line 1683
    return-void
.end method

.method public synthetic copyInto([Ljava/lang/Integer;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lj$/util/stream/Node$OfInt$-CC;->$default$copyInto(Lj$/util/stream/Node$OfInt;[Ljava/lang/Integer;I)V

    return-void
.end method

.method public bridge synthetic copyInto([Ljava/lang/Object;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lj$/util/stream/Node$OfInt$-CC;->$default$copyInto(Lj$/util/stream/Node$OfInt;[Ljava/lang/Object;I)V

    return-void
.end method

.method public end()V
    .locals 1

    .line 1674
    nop

    .line 1675
    const/4 v0, 0x0

    iput-boolean v0, p0, Lj$/util/stream/Nodes$IntSpinedNodeBuilder;->building:Z

    .line 1677
    return-void
.end method

.method public forEach(Lj$/util/function/IntConsumer;)V
    .locals 0
    .param p1, "consumer"    # Lj$/util/function/IntConsumer;

    .line 1653
    nop

    .line 1654
    invoke-super {p0, p1}, Lj$/util/stream/SpinedBuffer$OfPrimitive;->forEach(Ljava/lang/Object;)V

    .line 1655
    return-void
.end method

.method public bridge synthetic forEach(Ljava/lang/Object;)V
    .locals 0

    .line 1638
    check-cast p1, Lj$/util/function/IntConsumer;

    invoke-virtual {p0, p1}, Lj$/util/stream/Nodes$IntSpinedNodeBuilder;->forEach(Lj$/util/function/IntConsumer;)V

    return-void
.end method

.method public synthetic getChild(I)Lj$/util/stream/Node$OfPrimitive;
    .locals 0

    invoke-static {p0}, Lj$/util/stream/Node$OfPrimitive$-CC;->$default$getChild(Lj$/util/stream/Node$OfPrimitive;)Lj$/util/stream/Node$OfPrimitive;

    const/4 p1, 0x0

    throw p1
.end method

.method public bridge synthetic getChild(I)Lj$/util/stream/Node;
    .locals 0

    invoke-static {p0, p1}, Lj$/util/stream/Node$OfPrimitive$-CC;->$default$getChild(Lj$/util/stream/Node$OfPrimitive;I)Lj$/util/stream/Node;

    move-result-object p1

    return-object p1
.end method

.method public synthetic getChildCount()I
    .locals 1

    invoke-static {}, Lj$/util/stream/Node$-CC;->$default$getChildCount()I

    const/4 v0, 0x0

    return v0
.end method

.method public spliterator()Lj$/util/Spliterator$OfInt;
    .locals 1

    .line 1647
    nop

    .line 1648
    invoke-super {p0}, Lj$/util/stream/SpinedBuffer$OfInt;->spliterator()Lj$/util/Spliterator$OfInt;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic spliterator()Lj$/util/Spliterator$OfPrimitive;
    .locals 1

    .line 1638
    invoke-virtual {p0}, Lj$/util/stream/Nodes$IntSpinedNodeBuilder;->spliterator()Lj$/util/Spliterator$OfInt;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic spliterator()Lj$/util/Spliterator;
    .locals 1

    .line 1638
    invoke-virtual {p0}, Lj$/util/stream/Nodes$IntSpinedNodeBuilder;->spliterator()Lj$/util/Spliterator$OfInt;

    move-result-object v0

    return-object v0
.end method

.method public synthetic truncate(JJLj$/util/function/IntFunction;)Lj$/util/stream/Node$OfInt;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lj$/util/stream/Node$OfInt$-CC;->$default$truncate(Lj$/util/stream/Node$OfInt;JJ)Lj$/util/stream/Node$OfInt;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic truncate(JJLj$/util/function/IntFunction;)Lj$/util/stream/Node;
    .locals 0

    invoke-static/range {p0 .. p5}, Lj$/util/stream/Node$OfInt$-CC;->$default$truncate(Lj$/util/stream/Node$OfInt;JJLj$/util/function/IntFunction;)Lj$/util/stream/Node;

    move-result-object p1

    return-object p1
.end method
