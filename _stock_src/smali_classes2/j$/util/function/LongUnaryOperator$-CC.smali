.class public abstract synthetic Lj$/util/function/LongUnaryOperator$-CC;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static $default$andThen(Lj$/util/function/LongUnaryOperator;Lj$/util/function/LongUnaryOperator;)Lj$/util/function/LongUnaryOperator;
    .locals 1
    .param p0, "_this"    # Lj$/util/function/LongUnaryOperator;
    .param p1, "after"    # Lj$/util/function/LongUnaryOperator;

    .line 83
    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    new-instance v0, Lj$/util/function/-$$Lambda$LongUnaryOperator$MxQtG8PPTeFzxiwgpkR3tXC-HLU;

    invoke-direct {v0, p0, p1}, Lj$/util/function/-$$Lambda$LongUnaryOperator$MxQtG8PPTeFzxiwgpkR3tXC-HLU;-><init>(Lj$/util/function/LongUnaryOperator;Lj$/util/function/LongUnaryOperator;)V

    return-object v0
.end method

.method public static $default$compose(Lj$/util/function/LongUnaryOperator;Lj$/util/function/LongUnaryOperator;)Lj$/util/function/LongUnaryOperator;
    .locals 1
    .param p0, "_this"    # Lj$/util/function/LongUnaryOperator;
    .param p1, "before"    # Lj$/util/function/LongUnaryOperator;

    .line 65
    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    new-instance v0, Lj$/util/function/-$$Lambda$LongUnaryOperator$e52YMvir03pwSw7KvpRuqEbSDRg;

    invoke-direct {v0, p0, p1}, Lj$/util/function/-$$Lambda$LongUnaryOperator$e52YMvir03pwSw7KvpRuqEbSDRg;-><init>(Lj$/util/function/LongUnaryOperator;Lj$/util/function/LongUnaryOperator;)V

    return-object v0
.end method

.method public static synthetic lambda$andThen$1(Lj$/util/function/LongUnaryOperator;Lj$/util/function/LongUnaryOperator;J)J
    .locals 2
    .param p0, "_this"    # Lj$/util/function/LongUnaryOperator;
    .param p1, "after"    # Lj$/util/function/LongUnaryOperator;
    .param p2, "t"    # J

    .line 84
    invoke-interface {p0, p2, p3}, Lj$/util/function/LongUnaryOperator;->applyAsLong(J)J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Lj$/util/function/LongUnaryOperator;->applyAsLong(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public static synthetic lambda$compose$0(Lj$/util/function/LongUnaryOperator;Lj$/util/function/LongUnaryOperator;J)J
    .locals 2
    .param p0, "_this"    # Lj$/util/function/LongUnaryOperator;
    .param p1, "before"    # Lj$/util/function/LongUnaryOperator;
    .param p2, "v"    # J

    .line 66
    invoke-interface {p1, p2, p3}, Lj$/util/function/LongUnaryOperator;->applyAsLong(J)J

    move-result-wide v0

    invoke-interface {p0, v0, v1}, Lj$/util/function/LongUnaryOperator;->applyAsLong(J)J

    move-result-wide v0

    return-wide v0
.end method
