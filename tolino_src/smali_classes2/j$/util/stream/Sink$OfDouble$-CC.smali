.class public abstract synthetic Lj$/util/stream/Sink$OfDouble$-CC;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static $default$accept(Lj$/util/stream/Sink$OfDouble;Ljava/lang/Double;)V
    .locals 2
    .param p0, "_this"    # Lj$/util/stream/Sink$OfDouble;
    .param p1, "i"    # Ljava/lang/Double;

    .line 229
    sget-boolean v0, Lj$/util/stream/Tripwire;->ENABLED:Z

    if-nez v0, :cond_0

    .line 231
    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-interface {p0, v0, v1}, Lj$/util/stream/Sink$OfDouble;->accept(D)V

    .line 232
    return-void

    .line 230
    .end local p0    # "_this":Lj$/util/stream/Sink$OfDouble;
    .end local p1    # "i":Ljava/lang/Double;
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "{0} calling Sink.OfDouble.accept(Double)"

    invoke-static {p0, p1}, Lj$/util/stream/Tripwire;->trip(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static synthetic $default$accept(Lj$/util/stream/Sink$OfDouble;Ljava/lang/Object;)V
    .locals 0
    .param p0, "_this"    # Lj$/util/stream/Sink$OfDouble;

    .line 223
    check-cast p1, Ljava/lang/Double;

    invoke-interface {p0, p1}, Lj$/util/stream/Sink$OfDouble;->accept(Ljava/lang/Double;)V

    return-void
.end method
