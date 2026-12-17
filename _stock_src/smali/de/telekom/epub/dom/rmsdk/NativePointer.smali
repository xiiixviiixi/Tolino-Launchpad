.class public Lde/telekom/epub/dom/rmsdk/NativePointer;
.super Ljava/lang/Object;
.source "NativePointer.java"


# instance fields
.field public address:J


# direct methods
.method public constructor <init>(J)V
    .locals 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 13
    iput-wide v0, p0, Lde/telekom/epub/dom/rmsdk/NativePointer;->address:J

    .line 23
    iput-wide p1, p0, Lde/telekom/epub/dom/rmsdk/NativePointer;->address:J

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 35
    :cond_0
    instance-of v1, p1, Lde/telekom/epub/dom/rmsdk/NativePointer;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 38
    :cond_1
    iget-wide v3, p0, Lde/telekom/epub/dom/rmsdk/NativePointer;->address:J

    check-cast p1, Lde/telekom/epub/dom/rmsdk/NativePointer;

    iget-wide v5, p1, Lde/telekom/epub/dom/rmsdk/NativePointer;->address:J

    cmp-long p1, v3, v5

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public hashCode()I
    .locals 4

    .line 47
    iget-wide v0, p0, Lde/telekom/epub/dom/rmsdk/NativePointer;->address:J

    const/16 v2, 0x20

    ushr-long v2, v0, v2

    xor-long/2addr v0, v2

    long-to-int v1, v0

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 56
    iget-wide v0, p0, Lde/telekom/epub/dom/rmsdk/NativePointer;->address:J

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
