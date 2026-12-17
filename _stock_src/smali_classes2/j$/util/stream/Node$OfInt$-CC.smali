.class public abstract synthetic Lj$/util/stream/Node$OfInt$-CC;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static $default$copyInto(Lj$/util/stream/Node$OfInt;[Ljava/lang/Integer;I)V
    .locals 4
    .param p0, "_this"    # Lj$/util/stream/Node$OfInt;
    .param p1, "boxed"    # [Ljava/lang/Integer;
    .param p2, "offset"    # I

    .line 345
    sget-boolean v0, Lj$/util/stream/Tripwire;->ENABLED:Z

    if-nez v0, :cond_1

    .line 348
    invoke-interface {p0}, Lj$/util/stream/Node$OfPrimitive;->asPrimitiveArray()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 349
    .local v0, "array":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 350
    add-int v2, p2, v1

    aget v3, v0, v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, p1, v2

    .line 349
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 352
    .end local v1    # "i":I
    :cond_0
    return-void

    .line 346
    .end local v0    # "array":[I
    .end local p0    # "_this":Lj$/util/stream/Node$OfInt;
    .end local p1    # "boxed":[Ljava/lang/Integer;
    .end local p2    # "offset":I
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "{0} calling Node.OfInt.copyInto(Integer[], int)"

    invoke-static {p0, p1}, Lj$/util/stream/Tripwire;->trip(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method

.method public static synthetic $default$copyInto(Lj$/util/stream/Node$OfInt;[Ljava/lang/Object;I)V
    .locals 0
    .param p0, "_this"    # Lj$/util/stream/Node$OfInt;

    .line 313
    check-cast p1, [Ljava/lang/Integer;

    invoke-interface {p0, p1, p2}, Lj$/util/stream/Node$OfInt;->copyInto([Ljava/lang/Integer;I)V

    return-void
.end method

.method public static $default$forEach(Lj$/util/stream/Node$OfInt;Lj$/util/function/Consumer;)V
    .locals 1
    .param p0, "_this"    # Lj$/util/stream/Node$OfInt;

    .line 325
    .local p1, "consumer":Lj$/util/function/Consumer;, "Ljava/util/function/Consumer<-Ljava/lang/Integer;>;"
    instance-of v0, p1, Lj$/util/function/IntConsumer;

    if-eqz v0, :cond_0

    .line 326
    move-object v0, p1

    check-cast v0, Lj$/util/function/IntConsumer;

    invoke-interface {p0, v0}, Lj$/util/stream/Node$OfPrimitive;->forEach(Ljava/lang/Object;)V

    goto :goto_0

    .line 329
    :cond_0
    sget-boolean v0, Lj$/util/stream/Tripwire;->ENABLED:Z

    if-nez v0, :cond_1

    .line 331
    invoke-interface {p0}, Lj$/util/stream/Node$OfPrimitive;->spliterator()Lj$/util/Spliterator$OfPrimitive;

    move-result-object v0

    check-cast v0, Lj$/util/Spliterator$OfInt;

    invoke-interface {v0, p1}, Lj$/util/Spliterator$OfInt;->forEachRemaining(Lj$/util/function/Consumer;)V

    .line 333
    :goto_0
    return-void

    .line 330
    .end local p0    # "_this":Lj$/util/stream/Node$OfInt;
    .end local p1    # "consumer":Lj$/util/function/Consumer;, "Ljava/util/function/Consumer<-Ljava/lang/Integer;>;"
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "{0} calling Node.OfInt.forEachRemaining(Consumer)"

    invoke-static {p0, p1}, Lj$/util/stream/Tripwire;->trip(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static $default$getShape(Lj$/util/stream/Node$OfInt;)Lj$/util/stream/StreamShape;
    .locals 1
    .param p0, "_this"    # Lj$/util/stream/Node$OfInt;

    .line 379
    sget-object v0, Lj$/util/stream/StreamShape;->INT_VALUE:Lj$/util/stream/StreamShape;

    return-object v0
.end method

.method public static synthetic $default$newArray(Lj$/util/stream/Node$OfInt;I)Ljava/lang/Object;
    .locals 0
    .param p0, "_this"    # Lj$/util/stream/Node$OfInt;

    .line 313
    invoke-interface {p0, p1}, Lj$/util/stream/Node$OfInt;->newArray(I)[I

    move-result-object p1

    return-object p1
.end method

.method public static $default$newArray(Lj$/util/stream/Node$OfInt;I)[I
    .locals 1
    .param p0, "_this"    # Lj$/util/stream/Node$OfInt;
    .param p1, "count"    # I

    .line 370
    new-array v0, p1, [I

    return-object v0
.end method

.method public static $default$truncate(Lj$/util/stream/Node$OfInt;JJ)Lj$/util/stream/Node$OfInt;
    .locals 9
    .param p0, "_this"    # Lj$/util/stream/Node$OfInt;
    .param p1, "from"    # J
    .param p3, "to"    # J

    const/4 v0, 0x0

    .line 356
    .local v0, "generator":Lj$/util/function/IntFunction;, "Ljava/util/function/IntFunction<[Ljava/lang/Integer;>;"
    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-nez v3, :cond_0

    invoke-interface {p0}, Lj$/util/stream/Node;->count()J

    move-result-wide v1

    cmp-long v3, p3, v1

    if-nez v3, :cond_0

    .line 357
    return-object p0

    .line 358
    :cond_0
    sub-long v1, p3, p1

    .line 359
    .local v1, "size":J
    invoke-interface {p0}, Lj$/util/stream/Node$OfPrimitive;->spliterator()Lj$/util/Spliterator$OfPrimitive;

    move-result-object v3

    check-cast v3, Lj$/util/Spliterator$OfInt;

    .line 360
    .local v3, "spliterator":Lj$/util/Spliterator$OfInt;
    invoke-static {v1, v2}, Lj$/util/stream/Nodes;->intBuilder(J)Lj$/util/stream/Node$Builder$OfInt;

    move-result-object v4

    .line 361
    .local v4, "nodeBuilder":Lj$/util/stream/Node$Builder$OfInt;
    invoke-interface {v4, v1, v2}, Lj$/util/stream/Sink;->begin(J)V

    .line 362
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    int-to-long v6, v5

    cmp-long v8, v6, p1

    if-gez v8, :cond_1

    sget-object v6, Lj$/util/stream/-$$Lambda$Node$OfInt$SR5qcq7S0oCtehCDXAgbRdnvBbw;->INSTANCE:Lj$/util/stream/-$$Lambda$Node$OfInt$SR5qcq7S0oCtehCDXAgbRdnvBbw;

    invoke-interface {v3, v6}, Lj$/util/Spliterator$OfInt;->tryAdvance(Lj$/util/function/IntConsumer;)Z

    move-result v6

    if-eqz v6, :cond_1

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 363
    .end local v5    # "i":I
    :cond_1
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_1
    int-to-long v6, v5

    cmp-long v8, v6, v1

    if-gez v8, :cond_2

    invoke-interface {v3, v4}, Lj$/util/Spliterator$OfInt;->tryAdvance(Lj$/util/function/IntConsumer;)Z

    move-result v6

    if-eqz v6, :cond_2

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 364
    .end local v5    # "i":I
    :cond_2
    invoke-interface {v4}, Lj$/util/stream/Sink;->end()V

    .line 365
    invoke-interface {v4}, Lj$/util/stream/Node$Builder$OfInt;->build()Lj$/util/stream/Node$OfInt;

    move-result-object v5

    return-object v5
.end method

.method public static synthetic $default$truncate(Lj$/util/stream/Node$OfInt;JJLj$/util/function/IntFunction;)Lj$/util/stream/Node;
    .locals 0
    .param p0, "_this"    # Lj$/util/stream/Node$OfInt;

    .line 313
    invoke-interface/range {p0 .. p5}, Lj$/util/stream/Node$OfInt;->truncate(JJLj$/util/function/IntFunction;)Lj$/util/stream/Node$OfInt;

    move-result-object p1

    return-object p1
.end method

.method public static synthetic lambda$truncate$0()V
    .locals 1

    const/4 v0, 0x0

    .line 362
    .local v0, "e":I
    return-void
.end method
