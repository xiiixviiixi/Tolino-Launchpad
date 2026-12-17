.class public abstract synthetic Lj$/util/stream/Node$OfLong$-CC;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static $default$copyInto(Lj$/util/stream/Node$OfLong;[Ljava/lang/Long;I)V
    .locals 5
    .param p0, "_this"    # Lj$/util/stream/Node$OfLong;
    .param p1, "boxed"    # [Ljava/lang/Long;
    .param p2, "offset"    # I

    .line 418
    sget-boolean v0, Lj$/util/stream/Tripwire;->ENABLED:Z

    if-nez v0, :cond_1

    .line 421
    invoke-interface {p0}, Lj$/util/stream/Node$OfPrimitive;->asPrimitiveArray()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 422
    .local v0, "array":[J
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 423
    add-int v2, p2, v1

    aget-wide v3, v0, v1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, p1, v2

    .line 422
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 425
    .end local v1    # "i":I
    :cond_0
    return-void

    .line 419
    .end local v0    # "array":[J
    .end local p0    # "_this":Lj$/util/stream/Node$OfLong;
    .end local p1    # "boxed":[Ljava/lang/Long;
    .end local p2    # "offset":I
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "{0} calling Node.OfInt.copyInto(Long[], int)"

    invoke-static {p0, p1}, Lj$/util/stream/Tripwire;->trip(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method

.method public static synthetic $default$copyInto(Lj$/util/stream/Node$OfLong;[Ljava/lang/Object;I)V
    .locals 0
    .param p0, "_this"    # Lj$/util/stream/Node$OfLong;

    .line 386
    check-cast p1, [Ljava/lang/Long;

    invoke-interface {p0, p1, p2}, Lj$/util/stream/Node$OfLong;->copyInto([Ljava/lang/Long;I)V

    return-void
.end method

.method public static $default$forEach(Lj$/util/stream/Node$OfLong;Lj$/util/function/Consumer;)V
    .locals 1
    .param p0, "_this"    # Lj$/util/stream/Node$OfLong;

    .line 398
    .local p1, "consumer":Lj$/util/function/Consumer;, "Ljava/util/function/Consumer<-Ljava/lang/Long;>;"
    instance-of v0, p1, Lj$/util/function/LongConsumer;

    if-eqz v0, :cond_0

    .line 399
    move-object v0, p1

    check-cast v0, Lj$/util/function/LongConsumer;

    invoke-interface {p0, v0}, Lj$/util/stream/Node$OfPrimitive;->forEach(Ljava/lang/Object;)V

    goto :goto_0

    .line 402
    :cond_0
    sget-boolean v0, Lj$/util/stream/Tripwire;->ENABLED:Z

    if-nez v0, :cond_1

    .line 404
    invoke-interface {p0}, Lj$/util/stream/Node$OfPrimitive;->spliterator()Lj$/util/Spliterator$OfPrimitive;

    move-result-object v0

    check-cast v0, Lj$/util/Spliterator$OfLong;

    invoke-interface {v0, p1}, Lj$/util/Spliterator$OfLong;->forEachRemaining(Lj$/util/function/Consumer;)V

    .line 406
    :goto_0
    return-void

    .line 403
    .end local p0    # "_this":Lj$/util/stream/Node$OfLong;
    .end local p1    # "consumer":Lj$/util/function/Consumer;, "Ljava/util/function/Consumer<-Ljava/lang/Long;>;"
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "{0} calling Node.OfLong.forEachRemaining(Consumer)"

    invoke-static {p0, p1}, Lj$/util/stream/Tripwire;->trip(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static $default$getShape(Lj$/util/stream/Node$OfLong;)Lj$/util/stream/StreamShape;
    .locals 1
    .param p0, "_this"    # Lj$/util/stream/Node$OfLong;

    .line 452
    sget-object v0, Lj$/util/stream/StreamShape;->LONG_VALUE:Lj$/util/stream/StreamShape;

    return-object v0
.end method

.method public static synthetic $default$newArray(Lj$/util/stream/Node$OfLong;I)Ljava/lang/Object;
    .locals 0
    .param p0, "_this"    # Lj$/util/stream/Node$OfLong;

    .line 386
    invoke-interface {p0, p1}, Lj$/util/stream/Node$OfLong;->newArray(I)[J

    move-result-object p1

    return-object p1
.end method

.method public static $default$newArray(Lj$/util/stream/Node$OfLong;I)[J
    .locals 1
    .param p0, "_this"    # Lj$/util/stream/Node$OfLong;
    .param p1, "count"    # I

    .line 443
    new-array v0, p1, [J

    return-object v0
.end method

.method public static $default$truncate(Lj$/util/stream/Node$OfLong;JJ)Lj$/util/stream/Node$OfLong;
    .locals 9
    .param p0, "_this"    # Lj$/util/stream/Node$OfLong;
    .param p1, "from"    # J
    .param p3, "to"    # J

    const/4 v0, 0x0

    .line 429
    .local v0, "generator":Lj$/util/function/IntFunction;, "Ljava/util/function/IntFunction<[Ljava/lang/Long;>;"
    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-nez v3, :cond_0

    invoke-interface {p0}, Lj$/util/stream/Node;->count()J

    move-result-wide v1

    cmp-long v3, p3, v1

    if-nez v3, :cond_0

    .line 430
    return-object p0

    .line 431
    :cond_0
    sub-long v1, p3, p1

    .line 432
    .local v1, "size":J
    invoke-interface {p0}, Lj$/util/stream/Node$OfPrimitive;->spliterator()Lj$/util/Spliterator$OfPrimitive;

    move-result-object v3

    check-cast v3, Lj$/util/Spliterator$OfLong;

    .line 433
    .local v3, "spliterator":Lj$/util/Spliterator$OfLong;
    invoke-static {v1, v2}, Lj$/util/stream/Nodes;->longBuilder(J)Lj$/util/stream/Node$Builder$OfLong;

    move-result-object v4

    .line 434
    .local v4, "nodeBuilder":Lj$/util/stream/Node$Builder$OfLong;
    invoke-interface {v4, v1, v2}, Lj$/util/stream/Sink;->begin(J)V

    .line 435
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    int-to-long v6, v5

    cmp-long v8, v6, p1

    if-gez v8, :cond_1

    sget-object v6, Lj$/util/stream/-$$Lambda$Node$OfLong$bPdsg_NFhPin-ja_QQPm0P0wq9s;->INSTANCE:Lj$/util/stream/-$$Lambda$Node$OfLong$bPdsg_NFhPin-ja_QQPm0P0wq9s;

    invoke-interface {v3, v6}, Lj$/util/Spliterator$OfLong;->tryAdvance(Lj$/util/function/LongConsumer;)Z

    move-result v6

    if-eqz v6, :cond_1

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 436
    .end local v5    # "i":I
    :cond_1
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_1
    int-to-long v6, v5

    cmp-long v8, v6, v1

    if-gez v8, :cond_2

    invoke-interface {v3, v4}, Lj$/util/Spliterator$OfLong;->tryAdvance(Lj$/util/function/LongConsumer;)Z

    move-result v6

    if-eqz v6, :cond_2

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 437
    .end local v5    # "i":I
    :cond_2
    invoke-interface {v4}, Lj$/util/stream/Sink;->end()V

    .line 438
    invoke-interface {v4}, Lj$/util/stream/Node$Builder$OfLong;->build()Lj$/util/stream/Node$OfLong;

    move-result-object v5

    return-object v5
.end method

.method public static synthetic $default$truncate(Lj$/util/stream/Node$OfLong;JJLj$/util/function/IntFunction;)Lj$/util/stream/Node;
    .locals 0
    .param p0, "_this"    # Lj$/util/stream/Node$OfLong;

    .line 386
    invoke-interface/range {p0 .. p5}, Lj$/util/stream/Node$OfLong;->truncate(JJLj$/util/function/IntFunction;)Lj$/util/stream/Node$OfLong;

    move-result-object p1

    return-object p1
.end method

.method public static synthetic lambda$truncate$0()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 435
    .local v0, "e":J
    return-void
.end method
