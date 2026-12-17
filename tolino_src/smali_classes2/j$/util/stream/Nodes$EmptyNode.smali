.class abstract Lj$/util/stream/Nodes$EmptyNode;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lj$/util/stream/Node;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 558
    .local p0, "this":Lj$/util/stream/Nodes$EmptyNode;, "Ljava/util/stream/Nodes$EmptyNode<TT;TT_ARR;TT_CONS;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asArray(Lj$/util/function/IntFunction;)[Ljava/lang/Object;
    .locals 1

    .line 562
    .local p0, "this":Lj$/util/stream/Nodes$EmptyNode;, "Ljava/util/stream/Nodes$EmptyNode<TT;TT_ARR;TT_CONS;>;"
    .local p1, "generator":Lj$/util/function/IntFunction;, "Ljava/util/function/IntFunction<[TT;>;"
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lj$/util/function/IntFunction;->apply(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    return-object v0
.end method

.method public copyInto(Ljava/lang/Object;I)V
    .locals 0
    .param p2, "offset"    # I

    .line 565
    .local p0, "this":Lj$/util/stream/Nodes$EmptyNode;, "Ljava/util/stream/Nodes$EmptyNode<TT;TT_ARR;TT_CONS;>;"
    .local p1, "array":Ljava/lang/Object;, "TT_ARR;"
    return-void
.end method

.method public count()J
    .locals 2

    .line 569
    .local p0, "this":Lj$/util/stream/Nodes$EmptyNode;, "Ljava/util/stream/Nodes$EmptyNode<TT;TT_ARR;TT_CONS;>;"
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public forEach(Ljava/lang/Object;)V
    .locals 0

    .line 572
    .local p0, "this":Lj$/util/stream/Nodes$EmptyNode;, "Ljava/util/stream/Nodes$EmptyNode<TT;TT_ARR;TT_CONS;>;"
    .local p1, "consumer":Ljava/lang/Object;, "TT_CONS;"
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

.method public synthetic truncate(JJLj$/util/function/IntFunction;)Lj$/util/stream/Node;
    .locals 0

    invoke-static/range {p0 .. p5}, Lj$/util/stream/Node$-CC;->$default$truncate(Lj$/util/stream/Node;JJLj$/util/function/IntFunction;)Lj$/util/stream/Node;

    move-result-object p1

    return-object p1
.end method
