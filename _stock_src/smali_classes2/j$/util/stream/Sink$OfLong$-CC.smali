.class public abstract synthetic Lj$/util/stream/Sink$OfLong$-CC;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static $default$accept(Lj$/util/stream/Sink$OfLong;Ljava/lang/Long;)V
    .locals 2
    .param p0, "_this"    # Lj$/util/stream/Sink$OfLong;
    .param p1, "i"    # Ljava/lang/Long;

    .line 212
    sget-boolean v0, Lj$/util/stream/Tripwire;->ENABLED:Z

    if-nez v0, :cond_0

    .line 214
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-interface {p0, v0, v1}, Lj$/util/stream/Sink$OfLong;->accept(J)V

    .line 215
    return-void

    .line 213
    .end local p0    # "_this":Lj$/util/stream/Sink$OfLong;
    .end local p1    # "i":Ljava/lang/Long;
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "{0} calling Sink.OfLong.accept(Long)"

    invoke-static {p0, p1}, Lj$/util/stream/Tripwire;->trip(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static synthetic $default$accept(Lj$/util/stream/Sink$OfLong;Ljava/lang/Object;)V
    .locals 0
    .param p0, "_this"    # Lj$/util/stream/Sink$OfLong;

    .line 206
    check-cast p1, Ljava/lang/Long;

    invoke-interface {p0, p1}, Lj$/util/stream/Sink$OfLong;->accept(Ljava/lang/Long;)V

    return-void
.end method
