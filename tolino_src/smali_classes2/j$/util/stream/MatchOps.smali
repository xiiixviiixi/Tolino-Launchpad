.class abstract Lj$/util/stream/MatchOps;
.super Ljava/lang/Object;
.source ""


# direct methods
.method static synthetic lambda$makeDouble$3(Lj$/util/stream/MatchOps$MatchKind;Lj$/util/function/DoublePredicate;)Lj$/util/stream/MatchOps$BooleanTerminalSink;
    .locals 1
    .param p0, "matchKind"    # Lj$/util/stream/MatchOps$MatchKind;
    .param p1, "predicate"    # Lj$/util/function/DoublePredicate;

    .line 186
    new-instance v0, Lj$/util/stream/MatchOps$4MatchSink;

    invoke-direct {v0, p0, p1}, Lj$/util/stream/MatchOps$4MatchSink;-><init>(Lj$/util/stream/MatchOps$MatchKind;Lj$/util/function/DoublePredicate;)V

    return-object v0
.end method

.method static synthetic lambda$makeInt$1(Lj$/util/stream/MatchOps$MatchKind;Lj$/util/function/IntPredicate;)Lj$/util/stream/MatchOps$BooleanTerminalSink;
    .locals 1
    .param p0, "matchKind"    # Lj$/util/stream/MatchOps$MatchKind;
    .param p1, "predicate"    # Lj$/util/function/IntPredicate;

    .line 126
    new-instance v0, Lj$/util/stream/MatchOps$2MatchSink;

    invoke-direct {v0, p0, p1}, Lj$/util/stream/MatchOps$2MatchSink;-><init>(Lj$/util/stream/MatchOps$MatchKind;Lj$/util/function/IntPredicate;)V

    return-object v0
.end method

.method static synthetic lambda$makeLong$2(Lj$/util/stream/MatchOps$MatchKind;Lj$/util/function/LongPredicate;)Lj$/util/stream/MatchOps$BooleanTerminalSink;
    .locals 1
    .param p0, "matchKind"    # Lj$/util/stream/MatchOps$MatchKind;
    .param p1, "predicate"    # Lj$/util/function/LongPredicate;

    .line 156
    new-instance v0, Lj$/util/stream/MatchOps$3MatchSink;

    invoke-direct {v0, p0, p1}, Lj$/util/stream/MatchOps$3MatchSink;-><init>(Lj$/util/stream/MatchOps$MatchKind;Lj$/util/function/LongPredicate;)V

    return-object v0
.end method

.method static synthetic lambda$makeRef$0(Lj$/util/stream/MatchOps$MatchKind;Lj$/util/function/Predicate;)Lj$/util/stream/MatchOps$BooleanTerminalSink;
    .locals 1
    .param p0, "matchKind"    # Lj$/util/stream/MatchOps$MatchKind;
    .param p1, "predicate"    # Lj$/util/function/Predicate;

    .line 97
    new-instance v0, Lj$/util/stream/MatchOps$1MatchSink;

    invoke-direct {v0, p0, p1}, Lj$/util/stream/MatchOps$1MatchSink;-><init>(Lj$/util/stream/MatchOps$MatchKind;Lj$/util/function/Predicate;)V

    return-object v0
.end method

.method public static makeDouble(Lj$/util/function/DoublePredicate;Lj$/util/stream/MatchOps$MatchKind;)Lj$/util/stream/TerminalOp;
    .locals 3
    .param p0, "predicate"    # Lj$/util/function/DoublePredicate;
    .param p1, "matchKind"    # Lj$/util/stream/MatchOps$MatchKind;

    .line 169
    invoke-static {p0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 186
    new-instance v0, Lj$/util/stream/MatchOps$MatchOp;

    sget-object v1, Lj$/util/stream/StreamShape;->DOUBLE_VALUE:Lj$/util/stream/StreamShape;

    new-instance v2, Lj$/util/stream/-$$Lambda$MatchOps$VXR1J72V6WzQCN-3NkesXDVJ1uc;

    invoke-direct {v2, p1, p0}, Lj$/util/stream/-$$Lambda$MatchOps$VXR1J72V6WzQCN-3NkesXDVJ1uc;-><init>(Lj$/util/stream/MatchOps$MatchKind;Lj$/util/function/DoublePredicate;)V

    invoke-direct {v0, v1, p1, v2}, Lj$/util/stream/MatchOps$MatchOp;-><init>(Lj$/util/stream/StreamShape;Lj$/util/stream/MatchOps$MatchKind;Lj$/util/function/Supplier;)V

    return-object v0
.end method

.method public static makeInt(Lj$/util/function/IntPredicate;Lj$/util/stream/MatchOps$MatchKind;)Lj$/util/stream/TerminalOp;
    .locals 3
    .param p0, "predicate"    # Lj$/util/function/IntPredicate;
    .param p1, "matchKind"    # Lj$/util/stream/MatchOps$MatchKind;

    .line 110
    invoke-static {p0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    new-instance v0, Lj$/util/stream/MatchOps$MatchOp;

    sget-object v1, Lj$/util/stream/StreamShape;->INT_VALUE:Lj$/util/stream/StreamShape;

    new-instance v2, Lj$/util/stream/-$$Lambda$MatchOps$emK14UX33I4-nqH2o5l7hLEVAy8;

    invoke-direct {v2, p1, p0}, Lj$/util/stream/-$$Lambda$MatchOps$emK14UX33I4-nqH2o5l7hLEVAy8;-><init>(Lj$/util/stream/MatchOps$MatchKind;Lj$/util/function/IntPredicate;)V

    invoke-direct {v0, v1, p1, v2}, Lj$/util/stream/MatchOps$MatchOp;-><init>(Lj$/util/stream/StreamShape;Lj$/util/stream/MatchOps$MatchKind;Lj$/util/function/Supplier;)V

    return-object v0
.end method

.method public static makeLong(Lj$/util/function/LongPredicate;Lj$/util/stream/MatchOps$MatchKind;)Lj$/util/stream/TerminalOp;
    .locals 3
    .param p0, "predicate"    # Lj$/util/function/LongPredicate;
    .param p1, "matchKind"    # Lj$/util/stream/MatchOps$MatchKind;

    .line 139
    invoke-static {p0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 156
    new-instance v0, Lj$/util/stream/MatchOps$MatchOp;

    sget-object v1, Lj$/util/stream/StreamShape;->LONG_VALUE:Lj$/util/stream/StreamShape;

    new-instance v2, Lj$/util/stream/-$$Lambda$MatchOps$kCrOdGmndcbZklBaJ6Z4blQ1F5M;

    invoke-direct {v2, p1, p0}, Lj$/util/stream/-$$Lambda$MatchOps$kCrOdGmndcbZklBaJ6Z4blQ1F5M;-><init>(Lj$/util/stream/MatchOps$MatchKind;Lj$/util/function/LongPredicate;)V

    invoke-direct {v0, v1, p1, v2}, Lj$/util/stream/MatchOps$MatchOp;-><init>(Lj$/util/stream/StreamShape;Lj$/util/stream/MatchOps$MatchKind;Lj$/util/function/Supplier;)V

    return-object v0
.end method

.method public static makeRef(Lj$/util/function/Predicate;Lj$/util/stream/MatchOps$MatchKind;)Lj$/util/stream/TerminalOp;
    .locals 3
    .param p1, "matchKind"    # Lj$/util/stream/MatchOps$MatchKind;

    .line 81
    .local p0, "predicate":Lj$/util/function/Predicate;, "Ljava/util/function/Predicate<-TT;>;"
    invoke-static {p0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    new-instance v0, Lj$/util/stream/MatchOps$MatchOp;

    sget-object v1, Lj$/util/stream/StreamShape;->REFERENCE:Lj$/util/stream/StreamShape;

    new-instance v2, Lj$/util/stream/-$$Lambda$MatchOps$_LtFSpSMfVwoPv-8p_1cMGGcaHA;

    invoke-direct {v2, p1, p0}, Lj$/util/stream/-$$Lambda$MatchOps$_LtFSpSMfVwoPv-8p_1cMGGcaHA;-><init>(Lj$/util/stream/MatchOps$MatchKind;Lj$/util/function/Predicate;)V

    invoke-direct {v0, v1, p1, v2}, Lj$/util/stream/MatchOps$MatchOp;-><init>(Lj$/util/stream/StreamShape;Lj$/util/stream/MatchOps$MatchKind;Lj$/util/function/Supplier;)V

    return-object v0
.end method
