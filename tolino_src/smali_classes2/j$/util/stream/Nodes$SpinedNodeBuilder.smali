.class final Lj$/util/stream/Nodes$SpinedNodeBuilder;
.super Lj$/util/stream/SpinedBuffer;
.source ""

# interfaces
.implements Lj$/util/stream/Node;
.implements Lj$/util/stream/Node$Builder;


# instance fields
.field private building:Z


# direct methods
.method constructor <init>()V
    .locals 1

    .line 1251
    .local p0, "this":Lj$/util/stream/Nodes$SpinedNodeBuilder;, "Ljava/util/stream/Nodes$SpinedNodeBuilder<TT;>;"
    invoke-direct {p0}, Lj$/util/stream/SpinedBuffer;-><init>()V

    .line 1249
    const/4 v0, 0x0

    iput-boolean v0, p0, Lj$/util/stream/Nodes$SpinedNodeBuilder;->building:Z

    .line 1251
    return-void
.end method


# virtual methods
.method public synthetic accept(D)V
    .locals 0

    invoke-static {p0}, Lj$/util/stream/Sink$-CC;->$default$acceptb(Lj$/util/stream/Sink;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public synthetic accept(I)V
    .locals 0

    invoke-static {p0}, Lj$/util/stream/Sink$-CC;->$default$accept(Lj$/util/stream/Sink;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public synthetic accept(J)V
    .locals 0

    invoke-static {p0}, Lj$/util/stream/Sink$-CC;->$default$accepta(Lj$/util/stream/Sink;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public accept(Ljava/lang/Object;)V
    .locals 0

    .line 1276
    .local p0, "this":Lj$/util/stream/Nodes$SpinedNodeBuilder;, "Ljava/util/stream/Nodes$SpinedNodeBuilder<TT;>;"
    .local p1, "t":Ljava/lang/Object;, "TT;"
    nop

    .line 1277
    invoke-super {p0, p1}, Lj$/util/stream/SpinedBuffer;->accept(Ljava/lang/Object;)V

    .line 1278
    return-void
.end method

.method public asArray(Lj$/util/function/IntFunction;)[Ljava/lang/Object;
    .locals 1

    .line 1295
    .local p0, "this":Lj$/util/stream/Nodes$SpinedNodeBuilder;, "Ljava/util/stream/Nodes$SpinedNodeBuilder<TT;>;"
    .local p1, "arrayFactory":Lj$/util/function/IntFunction;, "Ljava/util/function/IntFunction<[TT;>;"
    nop

    .line 1296
    invoke-super {p0, p1}, Lj$/util/stream/SpinedBuffer;->asArray(Lj$/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public begin(J)V
    .locals 1
    .param p1, "size"    # J

    .line 1268
    .local p0, "this":Lj$/util/stream/Nodes$SpinedNodeBuilder;, "Ljava/util/stream/Nodes$SpinedNodeBuilder<TT;>;"
    nop

    .line 1269
    const/4 v0, 0x1

    iput-boolean v0, p0, Lj$/util/stream/Nodes$SpinedNodeBuilder;->building:Z

    .line 1270
    invoke-virtual {p0}, Lj$/util/stream/SpinedBuffer;->clear()V

    .line 1271
    invoke-virtual {p0, p1, p2}, Lj$/util/stream/SpinedBuffer;->ensureCapacity(J)V

    .line 1272
    return-void
.end method

.method public build()Lj$/util/stream/Node;
    .locals 0

    .line 1301
    .local p0, "this":Lj$/util/stream/Nodes$SpinedNodeBuilder;, "Ljava/util/stream/Nodes$SpinedNodeBuilder<TT;>;"
    nop

    .line 1302
    return-object p0
.end method

.method public synthetic cancellationRequested()Z
    .locals 1

    invoke-static {}, Lj$/util/stream/Sink$-CC;->$default$cancellationRequested()Z

    const/4 v0, 0x0

    return v0
.end method

.method public copyInto([Ljava/lang/Object;I)V
    .locals 0
    .param p2, "offset"    # I

    .line 1289
    .local p0, "this":Lj$/util/stream/Nodes$SpinedNodeBuilder;, "Ljava/util/stream/Nodes$SpinedNodeBuilder<TT;>;"
    .local p1, "array":[Ljava/lang/Object;, "[TT;"
    nop

    .line 1290
    invoke-super {p0, p1, p2}, Lj$/util/stream/SpinedBuffer;->copyInto([Ljava/lang/Object;I)V

    .line 1291
    return-void
.end method

.method public end()V
    .locals 1

    .line 1282
    .local p0, "this":Lj$/util/stream/Nodes$SpinedNodeBuilder;, "Ljava/util/stream/Nodes$SpinedNodeBuilder<TT;>;"
    nop

    .line 1283
    const/4 v0, 0x0

    iput-boolean v0, p0, Lj$/util/stream/Nodes$SpinedNodeBuilder;->building:Z

    .line 1285
    return-void
.end method

.method public forEach(Lj$/util/function/Consumer;)V
    .locals 0

    .line 1261
    .local p0, "this":Lj$/util/stream/Nodes$SpinedNodeBuilder;, "Ljava/util/stream/Nodes$SpinedNodeBuilder<TT;>;"
    .local p1, "consumer":Lj$/util/function/Consumer;, "Ljava/util/function/Consumer<-TT;>;"
    nop

    .line 1262
    invoke-super {p0, p1}, Lj$/util/stream/SpinedBuffer;->forEach(Lj$/util/function/Consumer;)V

    .line 1263
    return-void
.end method

.method public synthetic getChild(I)Lj$/util/stream/Node;
    .locals 0

    invoke-static {p0}, Lj$/util/stream/Node$-CC;->$default$getChild(Lj$/util/stream/Node;)Lj$/util/stream/Node;

    const/4 p1, 0x0

    throw p1
.end method

.method public synthetic getChildCount()I
    .locals 1

    invoke-static {}, Lj$/util/stream/Node$-CC;->$default$getChildCount()I

    const/4 v0, 0x0

    return v0
.end method

.method public spliterator()Lj$/util/Spliterator;
    .locals 1

    .line 1255
    .local p0, "this":Lj$/util/stream/Nodes$SpinedNodeBuilder;, "Ljava/util/stream/Nodes$SpinedNodeBuilder<TT;>;"
    nop

    .line 1256
    invoke-super {p0}, Lj$/util/stream/SpinedBuffer;->spliterator()Lj$/util/Spliterator;

    move-result-object v0

    return-object v0
.end method

.method public synthetic truncate(JJLj$/util/function/IntFunction;)Lj$/util/stream/Node;
    .locals 0

    invoke-static/range {p0 .. p5}, Lj$/util/stream/Node$-CC;->$default$truncate(Lj$/util/stream/Node;JJLj$/util/function/IntFunction;)Lj$/util/stream/Node;

    move-result-object p1

    return-object p1
.end method
