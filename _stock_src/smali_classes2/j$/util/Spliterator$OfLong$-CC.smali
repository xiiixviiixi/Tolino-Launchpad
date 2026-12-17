.class public abstract synthetic Lj$/util/Spliterator$OfLong$-CC;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static $default$forEachRemaining(Lj$/util/Spliterator$OfLong;Lj$/util/function/Consumer;)V
    .locals 1
    .param p0, "_this"    # Lj$/util/Spliterator$OfLong;

    .line 756
    .local p1, "action":Lj$/util/function/Consumer;, "Ljava/util/function/Consumer<-Ljava/lang/Long;>;"
    instance-of v0, p1, Lj$/util/function/LongConsumer;

    if-eqz v0, :cond_0

    .line 757
    move-object v0, p1

    check-cast v0, Lj$/util/function/LongConsumer;

    invoke-interface {p0, v0}, Lj$/util/Spliterator$OfLong;->forEachRemaining(Lj$/util/function/LongConsumer;)V

    goto :goto_0

    .line 760
    :cond_0
    sget-boolean v0, Lj$/util/Tripwire;->ENABLED:Z

    if-nez v0, :cond_1

    .line 763
    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/-$$Lambda$9llQTmDvC2fDr-Gds5d6BexJH00;

    invoke-direct {v0, p1}, Lj$/util/-$$Lambda$9llQTmDvC2fDr-Gds5d6BexJH00;-><init>(Lj$/util/function/Consumer;)V

    invoke-interface {p0, v0}, Lj$/util/Spliterator$OfLong;->forEachRemaining(Lj$/util/function/LongConsumer;)V

    .line 765
    :goto_0
    return-void

    .line 761
    .end local p0    # "_this":Lj$/util/Spliterator$OfLong;
    .end local p1    # "action":Lj$/util/function/Consumer;, "Ljava/util/function/Consumer<-Ljava/lang/Long;>;"
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "{0} calling Spliterator.OfLong.forEachRemaining((LongConsumer) action::accept)"

    invoke-static {p0, p1}, Lj$/util/Tripwire;->trip(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static $default$tryAdvance(Lj$/util/Spliterator$OfLong;Lj$/util/function/Consumer;)Z
    .locals 1
    .param p0, "_this"    # Lj$/util/Spliterator$OfLong;

    .line 733
    .local p1, "action":Lj$/util/function/Consumer;, "Ljava/util/function/Consumer<-Ljava/lang/Long;>;"
    instance-of v0, p1, Lj$/util/function/LongConsumer;

    if-eqz v0, :cond_0

    .line 734
    move-object v0, p1

    check-cast v0, Lj$/util/function/LongConsumer;

    invoke-interface {p0, v0}, Lj$/util/Spliterator$OfLong;->tryAdvance(Lj$/util/function/LongConsumer;)Z

    move-result v0

    return v0

    .line 737
    :cond_0
    sget-boolean v0, Lj$/util/Tripwire;->ENABLED:Z

    if-nez v0, :cond_1

    .line 740
    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/-$$Lambda$9llQTmDvC2fDr-Gds5d6BexJH00;

    invoke-direct {v0, p1}, Lj$/util/-$$Lambda$9llQTmDvC2fDr-Gds5d6BexJH00;-><init>(Lj$/util/function/Consumer;)V

    invoke-interface {p0, v0}, Lj$/util/Spliterator$OfLong;->tryAdvance(Lj$/util/function/LongConsumer;)Z

    move-result v0

    return v0

    .line 738
    .end local p0    # "_this":Lj$/util/Spliterator$OfLong;
    .end local p1    # "action":Lj$/util/function/Consumer;, "Ljava/util/function/Consumer<-Ljava/lang/Long;>;"
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "{0} calling Spliterator.OfLong.tryAdvance((LongConsumer) action::accept)"

    invoke-static {p0, p1}, Lj$/util/Tripwire;->trip(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
