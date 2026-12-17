.class public final Lj$/util/stream/StreamSupport;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static doubleStream(Lj$/util/Spliterator$OfDouble;Z)Lj$/util/stream/DoubleStream;
    .locals 2
    .param p0, "spliterator"    # Lj$/util/Spliterator$OfDouble;
    .param p1, "parallel"    # Z

    .line 274
    new-instance v0, Lj$/util/stream/DoublePipeline$Head;

    .line 275
    invoke-static {p0}, Lj$/util/stream/StreamOpFlag;->fromCharacteristics(Lj$/util/Spliterator;)I

    move-result v1

    invoke-direct {v0, p0, v1, p1}, Lj$/util/stream/DoublePipeline$Head;-><init>(Lj$/util/Spliterator;IZ)V

    .line 274
    return-object v0
.end method

.method public static intStream(Lj$/util/Spliterator$OfInt;Z)Lj$/util/stream/IntStream;
    .locals 2
    .param p0, "spliterator"    # Lj$/util/Spliterator$OfInt;
    .param p1, "parallel"    # Z

    .line 138
    new-instance v0, Lj$/util/stream/IntPipeline$Head;

    .line 139
    invoke-static {p0}, Lj$/util/stream/StreamOpFlag;->fromCharacteristics(Lj$/util/Spliterator;)I

    move-result v1

    invoke-direct {v0, p0, v1, p1}, Lj$/util/stream/IntPipeline$Head;-><init>(Lj$/util/Spliterator;IZ)V

    .line 138
    return-object v0
.end method

.method public static longStream(Lj$/util/Spliterator$OfLong;Z)Lj$/util/stream/LongStream;
    .locals 2
    .param p0, "spliterator"    # Lj$/util/Spliterator$OfLong;
    .param p1, "parallel"    # Z

    .line 206
    new-instance v0, Lj$/util/stream/LongPipeline$Head;

    .line 207
    invoke-static {p0}, Lj$/util/stream/StreamOpFlag;->fromCharacteristics(Lj$/util/Spliterator;)I

    move-result v1

    invoke-direct {v0, p0, v1, p1}, Lj$/util/stream/LongPipeline$Head;-><init>(Lj$/util/Spliterator;IZ)V

    .line 206
    return-object v0
.end method

.method public static stream(Lj$/util/Spliterator;Z)Lj$/util/stream/Stream;
    .locals 2
    .param p1, "parallel"    # Z

    .line 68
    .local p0, "spliterator":Lj$/util/Spliterator;, "Ljava/util/Spliterator<TT;>;"
    invoke-static {p0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    new-instance v0, Lj$/util/stream/ReferencePipeline$Head;

    .line 70
    invoke-static {p0}, Lj$/util/stream/StreamOpFlag;->fromCharacteristics(Lj$/util/Spliterator;)I

    move-result v1

    invoke-direct {v0, p0, v1, p1}, Lj$/util/stream/ReferencePipeline$Head;-><init>(Lj$/util/Spliterator;IZ)V

    .line 69
    return-object v0
.end method
