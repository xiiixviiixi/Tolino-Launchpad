.class abstract Lj$/util/stream/SortedOps;
.super Ljava/lang/Object;
.source ""


# direct methods
.method static makeDouble(Lj$/util/stream/AbstractPipeline;)Lj$/util/stream/DoubleStream;
    .locals 1

    .line 93
    .local p0, "upstream":Lj$/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<*Ljava/lang/Double;*>;"
    new-instance v0, Lj$/util/stream/SortedOps$OfDouble;

    invoke-direct {v0, p0}, Lj$/util/stream/SortedOps$OfDouble;-><init>(Lj$/util/stream/AbstractPipeline;)V

    return-object v0
.end method

.method static makeInt(Lj$/util/stream/AbstractPipeline;)Lj$/util/stream/IntStream;
    .locals 1

    .line 73
    .local p0, "upstream":Lj$/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<*Ljava/lang/Integer;*>;"
    new-instance v0, Lj$/util/stream/SortedOps$OfInt;

    invoke-direct {v0, p0}, Lj$/util/stream/SortedOps$OfInt;-><init>(Lj$/util/stream/AbstractPipeline;)V

    return-object v0
.end method

.method static makeLong(Lj$/util/stream/AbstractPipeline;)Lj$/util/stream/LongStream;
    .locals 1

    .line 83
    .local p0, "upstream":Lj$/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<*Ljava/lang/Long;*>;"
    new-instance v0, Lj$/util/stream/SortedOps$OfLong;

    invoke-direct {v0, p0}, Lj$/util/stream/SortedOps$OfLong;-><init>(Lj$/util/stream/AbstractPipeline;)V

    return-object v0
.end method

.method static makeRef(Lj$/util/stream/AbstractPipeline;)Lj$/util/stream/Stream;
    .locals 1

    .line 51
    .local p0, "upstream":Lj$/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<*TT;*>;"
    new-instance v0, Lj$/util/stream/SortedOps$OfRef;

    invoke-direct {v0, p0}, Lj$/util/stream/SortedOps$OfRef;-><init>(Lj$/util/stream/AbstractPipeline;)V

    return-object v0
.end method

.method static makeRef(Lj$/util/stream/AbstractPipeline;Ljava/util/Comparator;)Lj$/util/stream/Stream;
    .locals 1

    .line 63
    .local p0, "upstream":Lj$/util/stream/AbstractPipeline;, "Ljava/util/stream/AbstractPipeline<*TT;*>;"
    .local p1, "comparator":Ljava/util/Comparator;, "Ljava/util/Comparator<-TT;>;"
    new-instance v0, Lj$/util/stream/SortedOps$OfRef;

    invoke-direct {v0, p0, p1}, Lj$/util/stream/SortedOps$OfRef;-><init>(Lj$/util/stream/AbstractPipeline;Ljava/util/Comparator;)V

    return-object v0
.end method
