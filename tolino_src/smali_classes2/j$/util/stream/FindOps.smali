.class abstract Lj$/util/stream/FindOps;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static makeDouble(Z)Lj$/util/stream/TerminalOp;
    .locals 7
    .param p0, "mustFindFirst"    # Z

    .line 94
    new-instance v6, Lj$/util/stream/FindOps$FindOp;

    sget-object v2, Lj$/util/stream/StreamShape;->DOUBLE_VALUE:Lj$/util/stream/StreamShape;

    invoke-static {}, Lj$/util/OptionalDouble;->empty()Lj$/util/OptionalDouble;

    move-result-object v3

    sget-object v4, Lj$/util/stream/-$$Lambda$yrGzfUbU_IPNM4mz8V8FlMUHCw4;->INSTANCE:Lj$/util/stream/-$$Lambda$yrGzfUbU_IPNM4mz8V8FlMUHCw4;

    sget-object v5, Lj$/util/stream/-$$Lambda$l1vHMFuOMPAI8WfDQT6zNBh_B7U;->INSTANCE:Lj$/util/stream/-$$Lambda$l1vHMFuOMPAI8WfDQT6zNBh_B7U;

    move-object v0, v6

    move v1, p0

    invoke-direct/range {v0 .. v5}, Lj$/util/stream/FindOps$FindOp;-><init>(ZLj$/util/stream/StreamShape;Ljava/lang/Object;Lj$/util/function/Predicate;Lj$/util/function/Supplier;)V

    return-object v6
.end method

.method public static makeInt(Z)Lj$/util/stream/TerminalOp;
    .locals 7
    .param p0, "mustFindFirst"    # Z

    .line 70
    new-instance v6, Lj$/util/stream/FindOps$FindOp;

    sget-object v2, Lj$/util/stream/StreamShape;->INT_VALUE:Lj$/util/stream/StreamShape;

    invoke-static {}, Lj$/util/OptionalInt;->empty()Lj$/util/OptionalInt;

    move-result-object v3

    sget-object v4, Lj$/util/stream/-$$Lambda$timJ2_RnT5GwsTSax4Q0EMpi4pc;->INSTANCE:Lj$/util/stream/-$$Lambda$timJ2_RnT5GwsTSax4Q0EMpi4pc;

    sget-object v5, Lj$/util/stream/-$$Lambda$mpgi0fNdNmnu9LkjGowG335UgGc;->INSTANCE:Lj$/util/stream/-$$Lambda$mpgi0fNdNmnu9LkjGowG335UgGc;

    move-object v0, v6

    move v1, p0

    invoke-direct/range {v0 .. v5}, Lj$/util/stream/FindOps$FindOp;-><init>(ZLj$/util/stream/StreamShape;Ljava/lang/Object;Lj$/util/function/Predicate;Lj$/util/function/Supplier;)V

    return-object v6
.end method

.method public static makeLong(Z)Lj$/util/stream/TerminalOp;
    .locals 7
    .param p0, "mustFindFirst"    # Z

    .line 82
    new-instance v6, Lj$/util/stream/FindOps$FindOp;

    sget-object v2, Lj$/util/stream/StreamShape;->LONG_VALUE:Lj$/util/stream/StreamShape;

    invoke-static {}, Lj$/util/OptionalLong;->empty()Lj$/util/OptionalLong;

    move-result-object v3

    sget-object v4, Lj$/util/stream/-$$Lambda$XcCQq8gYss3OrVBeBIbyvBZpOz8;->INSTANCE:Lj$/util/stream/-$$Lambda$XcCQq8gYss3OrVBeBIbyvBZpOz8;

    sget-object v5, Lj$/util/stream/-$$Lambda$YpedFjT304pmSbvYSkjP1adjrAo;->INSTANCE:Lj$/util/stream/-$$Lambda$YpedFjT304pmSbvYSkjP1adjrAo;

    move-object v0, v6

    move v1, p0

    invoke-direct/range {v0 .. v5}, Lj$/util/stream/FindOps$FindOp;-><init>(ZLj$/util/stream/StreamShape;Ljava/lang/Object;Lj$/util/function/Predicate;Lj$/util/function/Supplier;)V

    return-object v6
.end method

.method public static makeRef(Z)Lj$/util/stream/TerminalOp;
    .locals 7
    .param p0, "mustFindFirst"    # Z

    .line 58
    new-instance v6, Lj$/util/stream/FindOps$FindOp;

    sget-object v2, Lj$/util/stream/StreamShape;->REFERENCE:Lj$/util/stream/StreamShape;

    invoke-static {}, Lj$/util/Optional;->empty()Lj$/util/Optional;

    move-result-object v3

    sget-object v4, Lj$/util/stream/-$$Lambda$bjSXRjZ5UYwAzkW-XPKwqbJ9BRQ;->INSTANCE:Lj$/util/stream/-$$Lambda$bjSXRjZ5UYwAzkW-XPKwqbJ9BRQ;

    sget-object v5, Lj$/util/stream/-$$Lambda$opQ7JxjVCJzqzgTxGU3LVtqC7is;->INSTANCE:Lj$/util/stream/-$$Lambda$opQ7JxjVCJzqzgTxGU3LVtqC7is;

    move-object v0, v6

    move v1, p0

    invoke-direct/range {v0 .. v5}, Lj$/util/stream/FindOps$FindOp;-><init>(ZLj$/util/stream/StreamShape;Ljava/lang/Object;Lj$/util/function/Predicate;Lj$/util/function/Supplier;)V

    return-object v6
.end method
