.class public Lde/telekom/epub/dom/rmsdk/RMRangeInfo;
.super Ljava/lang/Object;
.source "RMRangeInfo.java"

# interfaces
.implements Lde/telekom/epub/dom/interfaces/RangeInfo;


# instance fields
.field private peerAddress:J


# direct methods
.method public constructor <init>(J)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 29
    new-instance v0, Lde/telekom/epub/dom/rmsdk/NativePointer;

    invoke-direct {v0, p1, p2}, Lde/telekom/epub/dom/rmsdk/NativePointer;-><init>(J)V

    invoke-direct {p0, v0}, Lde/telekom/epub/dom/rmsdk/RMRangeInfo;-><init>(Lde/telekom/epub/dom/rmsdk/NativePointer;)V

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/dom/rmsdk/NativePointer;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 16
    iput-wide v0, p0, Lde/telekom/epub/dom/rmsdk/RMRangeInfo;->peerAddress:J

    if-eqz p1, :cond_0

    .line 42
    iget-wide v2, p1, Lde/telekom/epub/dom/rmsdk/NativePointer;->address:J

    cmp-long v4, v2, v0

    if-eqz v4, :cond_0

    .line 45
    iget-wide v0, p1, Lde/telekom/epub/dom/rmsdk/NativePointer;->address:J

    iput-wide v0, p0, Lde/telekom/epub/dom/rmsdk/RMRangeInfo;->peerAddress:J

    return-void

    .line 43
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Not pointing to valid instance!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private synchronized native nativeGetBox(ILde/telekom/epub/dom/DocumentRectangle;)Z
.end method

.method private synchronized native nativeGetBoxCount()I
.end method


# virtual methods
.method public final getBox(ILde/telekom/epub/dom/DocumentRectangle;)Z
    .locals 0

    .line 54
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMRangeInfo;->nativeGetBox(ILde/telekom/epub/dom/DocumentRectangle;)Z

    move-result p1

    return p1
.end method

.method public final getBoxCount()I
    .locals 1

    .line 63
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMRangeInfo;->nativeGetBoxCount()I

    move-result v0

    return v0
.end method

.method public synchronized native release()V
.end method
