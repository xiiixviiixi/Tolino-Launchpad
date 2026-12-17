.class public abstract synthetic Lj$/util/stream/Node$OfPrimitive$-CC;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static $default$asArray(Lj$/util/stream/Node$OfPrimitive;Lj$/util/function/IntFunction;)[Ljava/lang/Object;
    .locals 5
    .param p0, "_this"    # Lj$/util/stream/Node$OfPrimitive;

    .line 264
    .local p1, "generator":Lj$/util/function/IntFunction;, "Ljava/util/function/IntFunction<[TT;>;"
    sget-boolean v0, Lj$/util/stream/Tripwire;->ENABLED:Z

    if-nez v0, :cond_1

    .line 267
    invoke-interface {p0}, Lj$/util/stream/Node;->count()J

    move-result-wide v0

    .line 268
    .local v0, "size":J
    const-wide/32 v2, 0x7ffffff7

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    .line 270
    invoke-interface {p0}, Lj$/util/stream/Node;->count()J

    move-result-wide v2

    long-to-int v3, v2

    invoke-interface {p1, v3}, Lj$/util/function/IntFunction;->apply(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/Object;

    .line 271
    .local v2, "boxed":[Ljava/lang/Object;, "[TT;"
    const/4 v3, 0x0

    invoke-interface {p0, v2, v3}, Lj$/util/stream/Node;->copyInto([Ljava/lang/Object;I)V

    .line 272
    return-object v2

    .line 269
    .end local v2    # "boxed":[Ljava/lang/Object;, "[TT;"
    :cond_0
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Stream size exceeds max array size"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 265
    .end local v0    # "size":J
    .end local p0    # "_this":Lj$/util/stream/Node$OfPrimitive;
    .end local p1    # "generator":Lj$/util/function/IntFunction;, "Ljava/util/function/IntFunction<[TT;>;"
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "{0} calling Node.OfPrimitive.asArray"

    invoke-static {p0, p1}, Lj$/util/stream/Tripwire;->trip(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static $default$getChild(Lj$/util/stream/Node$OfPrimitive;)Lj$/util/stream/Node$OfPrimitive;
    .locals 2
    .param p0, "_this"    # Lj$/util/stream/Node$OfPrimitive;

    const/4 v0, 0x0

    .line 249
    .local v0, "i":I
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v1
.end method

.method public static synthetic $default$getChild(Lj$/util/stream/Node$OfPrimitive;I)Lj$/util/stream/Node;
    .locals 0
    .param p0, "_this"    # Lj$/util/stream/Node$OfPrimitive;

    .line 223
    invoke-interface {p0, p1}, Lj$/util/stream/Node$OfPrimitive;->getChild(I)Lj$/util/stream/Node$OfPrimitive;

    move-result-object p1

    return-object p1
.end method
