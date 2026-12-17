.class public abstract synthetic Lj$/util/stream/Node$OfDouble$-CC;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static $default$copyInto(Lj$/util/stream/Node$OfDouble;[Ljava/lang/Double;I)V
    .locals 5
    .param p0, "_this"    # Lj$/util/stream/Node$OfDouble;
    .param p1, "boxed"    # [Ljava/lang/Double;
    .param p2, "offset"    # I

    .line 493
    sget-boolean v0, Lj$/util/stream/Tripwire;->ENABLED:Z

    if-nez v0, :cond_1

    .line 496
    invoke-interface {p0}, Lj$/util/stream/Node$OfPrimitive;->asPrimitiveArray()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [D

    .line 497
    .local v0, "array":[D
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 498
    add-int v2, p2, v1

    aget-wide v3, v0, v1

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    aput-object v3, p1, v2

    .line 497
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 500
    .end local v1    # "i":I
    :cond_0
    return-void

    .line 494
    .end local v0    # "array":[D
    .end local p0    # "_this":Lj$/util/stream/Node$OfDouble;
    .end local p1    # "boxed":[Ljava/lang/Double;
    .end local p2    # "offset":I
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "{0} calling Node.OfDouble.copyInto(Double[], int)"

    invoke-static {p0, p1}, Lj$/util/stream/Tripwire;->trip(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method

.method public static synthetic $default$copyInto(Lj$/util/stream/Node$OfDouble;[Ljava/lang/Object;I)V
    .locals 0
    .param p0, "_this"    # Lj$/util/stream/Node$OfDouble;

    .line 459
    check-cast p1, [Ljava/lang/Double;

    invoke-interface {p0, p1, p2}, Lj$/util/stream/Node$OfDouble;->copyInto([Ljava/lang/Double;I)V

    return-void
.end method

.method public static $default$forEach(Lj$/util/stream/Node$OfDouble;Lj$/util/function/Consumer;)V
    .locals 1
    .param p0, "_this"    # Lj$/util/stream/Node$OfDouble;

    .line 471
    .local p1, "consumer":Lj$/util/function/Consumer;, "Ljava/util/function/Consumer<-Ljava/lang/Double;>;"
    instance-of v0, p1, Lj$/util/function/DoubleConsumer;

    if-eqz v0, :cond_0

    .line 472
    move-object v0, p1

    check-cast v0, Lj$/util/function/DoubleConsumer;

    invoke-interface {p0, v0}, Lj$/util/stream/Node$OfPrimitive;->forEach(Ljava/lang/Object;)V

    goto :goto_0

    .line 475
    :cond_0
    sget-boolean v0, Lj$/util/stream/Tripwire;->ENABLED:Z

    if-nez v0, :cond_1

    .line 477
    invoke-interface {p0}, Lj$/util/stream/Node$OfPrimitive;->spliterator()Lj$/util/Spliterator$OfPrimitive;

    move-result-object v0

    check-cast v0, Lj$/util/Spliterator$OfDouble;

    invoke-interface {v0, p1}, Lj$/util/Spliterator$OfDouble;->forEachRemaining(Lj$/util/function/Consumer;)V

    .line 479
    :goto_0
    return-void

    .line 476
    .end local p0    # "_this":Lj$/util/stream/Node$OfDouble;
    .end local p1    # "consumer":Lj$/util/function/Consumer;, "Ljava/util/function/Consumer<-Ljava/lang/Double;>;"
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "{0} calling Node.OfLong.forEachRemaining(Consumer)"

    invoke-static {p0, p1}, Lj$/util/stream/Tripwire;->trip(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static $default$getShape(Lj$/util/stream/Node$OfDouble;)Lj$/util/stream/StreamShape;
    .locals 1
    .param p0, "_this"    # Lj$/util/stream/Node$OfDouble;

    .line 528
    sget-object v0, Lj$/util/stream/StreamShape;->DOUBLE_VALUE:Lj$/util/stream/StreamShape;

    return-object v0
.end method

.method public static synthetic $default$newArray(Lj$/util/stream/Node$OfDouble;I)Ljava/lang/Object;
    .locals 0
    .param p0, "_this"    # Lj$/util/stream/Node$OfDouble;

    .line 459
    invoke-interface {p0, p1}, Lj$/util/stream/Node$OfDouble;->newArray(I)[D

    move-result-object p1

    return-object p1
.end method

.method public static $default$newArray(Lj$/util/stream/Node$OfDouble;I)[D
    .locals 1
    .param p0, "_this"    # Lj$/util/stream/Node$OfDouble;
    .param p1, "count"    # I

    .line 518
    new-array v0, p1, [D

    return-object v0
.end method

.method public static $default$truncate(Lj$/util/stream/Node$OfDouble;JJ)Lj$/util/stream/Node$OfDouble;
    .locals 9
    .param p0, "_this"    # Lj$/util/stream/Node$OfDouble;
    .param p1, "from"    # J
    .param p3, "to"    # J

    const/4 v0, 0x0

    .line 504
    .local v0, "generator":Lj$/util/function/IntFunction;, "Ljava/util/function/IntFunction<[Ljava/lang/Double;>;"
    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-nez v3, :cond_0

    invoke-interface {p0}, Lj$/util/stream/Node;->count()J

    move-result-wide v1

    cmp-long v3, p3, v1

    if-nez v3, :cond_0

    .line 505
    return-object p0

    .line 506
    :cond_0
    sub-long v1, p3, p1

    .line 507
    .local v1, "size":J
    invoke-interface {p0}, Lj$/util/stream/Node$OfPrimitive;->spliterator()Lj$/util/Spliterator$OfPrimitive;

    move-result-object v3

    check-cast v3, Lj$/util/Spliterator$OfDouble;

    .line 508
    .local v3, "spliterator":Lj$/util/Spliterator$OfDouble;
    invoke-static {v1, v2}, Lj$/util/stream/Nodes;->doubleBuilder(J)Lj$/util/stream/Node$Builder$OfDouble;

    move-result-object v4

    .line 509
    .local v4, "nodeBuilder":Lj$/util/stream/Node$Builder$OfDouble;
    invoke-interface {v4, v1, v2}, Lj$/util/stream/Sink;->begin(J)V

    .line 510
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    int-to-long v6, v5

    cmp-long v8, v6, p1

    if-gez v8, :cond_1

    sget-object v6, Lj$/util/stream/-$$Lambda$Node$OfDouble$5XMtiGLC0wkQzF2OIEVEnEBoYWM;->INSTANCE:Lj$/util/stream/-$$Lambda$Node$OfDouble$5XMtiGLC0wkQzF2OIEVEnEBoYWM;

    invoke-interface {v3, v6}, Lj$/util/Spliterator$OfDouble;->tryAdvance(Lj$/util/function/DoubleConsumer;)Z

    move-result v6

    if-eqz v6, :cond_1

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 511
    .end local v5    # "i":I
    :cond_1
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_1
    int-to-long v6, v5

    cmp-long v8, v6, v1

    if-gez v8, :cond_2

    invoke-interface {v3, v4}, Lj$/util/Spliterator$OfDouble;->tryAdvance(Lj$/util/function/DoubleConsumer;)Z

    move-result v6

    if-eqz v6, :cond_2

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 512
    .end local v5    # "i":I
    :cond_2
    invoke-interface {v4}, Lj$/util/stream/Sink;->end()V

    .line 513
    invoke-interface {v4}, Lj$/util/stream/Node$Builder$OfDouble;->build()Lj$/util/stream/Node$OfDouble;

    move-result-object v5

    return-object v5
.end method

.method public static synthetic $default$truncate(Lj$/util/stream/Node$OfDouble;JJLj$/util/function/IntFunction;)Lj$/util/stream/Node;
    .locals 0
    .param p0, "_this"    # Lj$/util/stream/Node$OfDouble;

    .line 459
    invoke-interface/range {p0 .. p5}, Lj$/util/stream/Node$OfDouble;->truncate(JJLj$/util/function/IntFunction;)Lj$/util/stream/Node$OfDouble;

    move-result-object p1

    return-object p1
.end method

.method public static synthetic lambda$truncate$0()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 510
    .local v0, "e":D
    return-void
.end method
