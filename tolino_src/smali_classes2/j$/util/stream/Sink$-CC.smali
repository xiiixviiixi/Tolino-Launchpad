.class public abstract synthetic Lj$/util/stream/Sink$-CC;
.super Ljava/lang/Object;
.source ""


# direct methods
.method public static $default$accept(Lj$/util/stream/Sink;)V
    .locals 3
    .param p0, "_this"    # Lj$/util/stream/Sink;

    const/4 v0, 0x0

    .line 159
    .local v0, "value":I
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "called wrong accept method"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static $default$accepta(Lj$/util/stream/Sink;)V
    .locals 4
    .param p0, "_this"    # Lj$/util/stream/Sink;

    const-wide/16 v0, 0x0

    .line 170
    .local v0, "value":J
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "called wrong accept method"

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public static $default$acceptb(Lj$/util/stream/Sink;)V
    .locals 4
    .param p0, "_this"    # Lj$/util/stream/Sink;

    const-wide/16 v0, 0x0

    .line 181
    .local v0, "value":D
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "called wrong accept method"

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public static $default$begin()V
    .locals 3

    const/4 v0, 0x0

    .local v0, "_this":Lj$/util/stream/Sink;
    const-wide/16 v1, 0x0

    .line 128
    .local v1, "size":J
    return-void
.end method

.method public static $default$cancellationRequested()Z
    .locals 2

    const/4 v0, 0x0

    .line 148
    .local v0, "_this":Lj$/util/stream/Sink;
    const/4 v1, 0x0

    return v1
.end method

.method public static $default$end()V
    .locals 1

    const/4 v0, 0x0

    .line 138
    .local v0, "_this":Lj$/util/stream/Sink;
    return-void
.end method
