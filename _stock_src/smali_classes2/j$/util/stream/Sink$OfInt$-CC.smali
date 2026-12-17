.class public abstract synthetic Lj$/util/stream/Sink$OfInt$-CC;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static $default$accept(Lj$/util/stream/Sink$OfInt;Ljava/lang/Integer;)V
    .locals 1
    .param p0, "_this"    # Lj$/util/stream/Sink$OfInt;
    .param p1, "i"    # Ljava/lang/Integer;

    .line 195
    sget-boolean v0, Lj$/util/stream/Tripwire;->ENABLED:Z

    if-nez v0, :cond_0

    .line 197
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {p0, v0}, Lj$/util/stream/Sink$OfInt;->accept(I)V

    .line 198
    return-void

    .line 196
    .end local p0    # "_this":Lj$/util/stream/Sink$OfInt;
    .end local p1    # "i":Ljava/lang/Integer;
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "{0} calling Sink.OfInt.accept(Integer)"

    invoke-static {p0, p1}, Lj$/util/stream/Tripwire;->trip(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static synthetic $default$accept(Lj$/util/stream/Sink$OfInt;Ljava/lang/Object;)V
    .locals 0
    .param p0, "_this"    # Lj$/util/stream/Sink$OfInt;

    .line 189
    check-cast p1, Ljava/lang/Integer;

    invoke-interface {p0, p1}, Lj$/util/stream/Sink$OfInt;->accept(Ljava/lang/Integer;)V

    return-void
.end method
