.class public abstract synthetic Lj$/util/Spliterator$OfInt$-CC;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static $default$forEachRemaining(Lj$/util/Spliterator$OfInt;Lj$/util/function/Consumer;)V
    .locals 1
    .param p0, "_this"    # Lj$/util/Spliterator$OfInt;

    .line 692
    .local p1, "action":Lj$/util/function/Consumer;, "Ljava/util/function/Consumer<-Ljava/lang/Integer;>;"
    instance-of v0, p1, Lj$/util/function/IntConsumer;

    if-eqz v0, :cond_0

    .line 693
    move-object v0, p1

    check-cast v0, Lj$/util/function/IntConsumer;

    invoke-interface {p0, v0}, Lj$/util/Spliterator$OfInt;->forEachRemaining(Lj$/util/function/IntConsumer;)V

    goto :goto_0

    .line 696
    :cond_0
    sget-boolean v0, Lj$/util/Tripwire;->ENABLED:Z

    if-nez v0, :cond_1

    .line 699
    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/-$$Lambda$E08DiBhfezKzcLFK-72WvmuOUJs;

    invoke-direct {v0, p1}, Lj$/util/-$$Lambda$E08DiBhfezKzcLFK-72WvmuOUJs;-><init>(Lj$/util/function/Consumer;)V

    invoke-interface {p0, v0}, Lj$/util/Spliterator$OfInt;->forEachRemaining(Lj$/util/function/IntConsumer;)V

    .line 701
    :goto_0
    return-void

    .line 697
    .end local p0    # "_this":Lj$/util/Spliterator$OfInt;
    .end local p1    # "action":Lj$/util/function/Consumer;, "Ljava/util/function/Consumer<-Ljava/lang/Integer;>;"
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "{0} calling Spliterator.OfInt.forEachRemaining((IntConsumer) action::accept)"

    invoke-static {p0, p1}, Lj$/util/Tripwire;->trip(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static $default$tryAdvance(Lj$/util/Spliterator$OfInt;Lj$/util/function/Consumer;)Z
    .locals 1
    .param p0, "_this"    # Lj$/util/Spliterator$OfInt;

    .line 669
    .local p1, "action":Lj$/util/function/Consumer;, "Ljava/util/function/Consumer<-Ljava/lang/Integer;>;"
    instance-of v0, p1, Lj$/util/function/IntConsumer;

    if-eqz v0, :cond_0

    .line 670
    move-object v0, p1

    check-cast v0, Lj$/util/function/IntConsumer;

    invoke-interface {p0, v0}, Lj$/util/Spliterator$OfInt;->tryAdvance(Lj$/util/function/IntConsumer;)Z

    move-result v0

    return v0

    .line 673
    :cond_0
    sget-boolean v0, Lj$/util/Tripwire;->ENABLED:Z

    if-nez v0, :cond_1

    .line 676
    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/-$$Lambda$E08DiBhfezKzcLFK-72WvmuOUJs;

    invoke-direct {v0, p1}, Lj$/util/-$$Lambda$E08DiBhfezKzcLFK-72WvmuOUJs;-><init>(Lj$/util/function/Consumer;)V

    invoke-interface {p0, v0}, Lj$/util/Spliterator$OfInt;->tryAdvance(Lj$/util/function/IntConsumer;)Z

    move-result v0

    return v0

    .line 674
    .end local p0    # "_this":Lj$/util/Spliterator$OfInt;
    .end local p1    # "action":Lj$/util/function/Consumer;, "Ljava/util/function/Consumer<-Ljava/lang/Integer;>;"
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "{0} calling Spliterator.OfInt.tryAdvance((IntConsumer) action::accept)"

    invoke-static {p0, p1}, Lj$/util/Tripwire;->trip(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
