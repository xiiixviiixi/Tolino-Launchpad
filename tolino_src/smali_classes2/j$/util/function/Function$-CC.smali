.class public final synthetic Lj$/util/function/Function$-CC;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static $default$andThen(Lj$/util/function/Function;Lj$/util/function/Function;)Lj$/util/function/Function;
    .locals 1
    .param p0, "_this"    # Lj$/util/function/Function;

    .line 87
    .local p1, "after":Lj$/util/function/Function;, "Ljava/util/function/Function<-TR;+TV;>;"
    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    new-instance v0, Lj$/util/function/-$$Lambda$Function$T8wYIfMRq5hbW0Q4qNkHIIrI-BA;

    invoke-direct {v0, p0, p1}, Lj$/util/function/-$$Lambda$Function$T8wYIfMRq5hbW0Q4qNkHIIrI-BA;-><init>(Lj$/util/function/Function;Lj$/util/function/Function;)V

    return-object v0
.end method

.method public static $default$compose(Lj$/util/function/Function;Lj$/util/function/Function;)Lj$/util/function/Function;
    .locals 1
    .param p0, "_this"    # Lj$/util/function/Function;

    .line 67
    .local p1, "before":Lj$/util/function/Function;, "Ljava/util/function/Function<-TV;+TT;>;"
    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    new-instance v0, Lj$/util/function/-$$Lambda$Function$kjgb589uNKoZ3YFTNw1Kwl-DNBo;

    invoke-direct {v0, p0, p1}, Lj$/util/function/-$$Lambda$Function$kjgb589uNKoZ3YFTNw1Kwl-DNBo;-><init>(Lj$/util/function/Function;Lj$/util/function/Function;)V

    return-object v0
.end method

.method public static synthetic lambda$andThen$1(Lj$/util/function/Function;Lj$/util/function/Function;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "_this"    # Lj$/util/function/Function;
    .param p1, "after"    # Lj$/util/function/Function;
    .param p2, "t"    # Ljava/lang/Object;

    .line 88
    invoke-interface {p0, p2}, Lj$/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p1, v0}, Lj$/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic lambda$compose$0(Lj$/util/function/Function;Lj$/util/function/Function;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p0, "_this"    # Lj$/util/function/Function;
    .param p1, "before"    # Lj$/util/function/Function;
    .param p2, "v"    # Ljava/lang/Object;

    .line 68
    invoke-interface {p1, p2}, Lj$/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p0, v0}, Lj$/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
