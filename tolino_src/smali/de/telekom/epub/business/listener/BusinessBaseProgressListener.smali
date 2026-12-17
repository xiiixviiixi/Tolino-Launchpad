.class public abstract Lde/telekom/epub/business/listener/BusinessBaseProgressListener;
.super Ljava/lang/Object;
.source "BusinessBaseProgressListener.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessBaseListener;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<ResultType:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lde/telekom/epub/business/listener/BusinessBaseListener<",
        "TResultType;>;"
    }
.end annotation


# instance fields
.field private dataMonitor:Ljava/lang/Object;

.field private progress:J

.field private totalLength:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 17
    iput-wide v0, p0, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->totalLength:J

    .line 18
    iput-wide v0, p0, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->progress:J

    .line 19
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->dataMonitor:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final addProgress(J)V
    .locals 4

    .line 33
    iget-object v0, p0, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->dataMonitor:Ljava/lang/Object;

    monitor-enter v0

    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-ltz v3, :cond_0

    .line 37
    :try_start_0
    iget-wide v1, p0, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->progress:J

    add-long/2addr v1, p1

    iput-wide v1, p0, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->progress:J

    .line 38
    invoke-virtual {p0}, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->onProgressChanged()V

    .line 39
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    goto :goto_0

    .line 35
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Parameter submittedBytes has to be > 0."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 39
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final calculateProgress()I
    .locals 6

    .line 51
    iget-object v0, p0, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->dataMonitor:Ljava/lang/Object;

    monitor-enter v0

    .line 52
    :try_start_0
    iget-wide v1, p0, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->totalLength:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    const/16 v1, 0x64

    .line 53
    monitor-exit v0

    return v1

    :cond_0
    const-wide/16 v1, 0x64

    .line 56
    iget-wide v3, p0, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->progress:J

    mul-long v3, v3, v1

    long-to-float v1, v3

    iget-wide v2, p0, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->totalLength:J

    long-to-float v2, v2

    div-float/2addr v1, v2

    float-to-int v1, v1

    .line 57
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 58
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final getProgress()J
    .locals 2

    .line 68
    iget-wide v0, p0, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->progress:J

    return-wide v0
.end method

.method public final getTotalLength()J
    .locals 2

    .line 78
    iget-wide v0, p0, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->totalLength:J

    return-wide v0
.end method

.method public abstract onProgressChanged()V
.end method

.method public setProgress(J)V
    .locals 4

    .line 110
    iget-object v0, p0, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->dataMonitor:Ljava/lang/Object;

    monitor-enter v0

    .line 111
    :try_start_0
    iget-wide v1, p0, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->progress:J

    cmp-long v3, p1, v1

    if-gez v3, :cond_1

    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-nez v3, :cond_0

    goto :goto_0

    .line 112
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Parameter progress has to be greater or equal to the current progress. The progress can only grow."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 116
    :cond_1
    :goto_0
    iput-wide p1, p0, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->progress:J

    .line 117
    invoke-virtual {p0}, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->onProgressChanged()V

    .line 118
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final setTotalLength(J)V
    .locals 3

    const-wide/16 v0, -0x1

    cmp-long v2, p1, v0

    if-ltz v2, :cond_0

    .line 135
    iget-object v0, p0, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->dataMonitor:Ljava/lang/Object;

    monitor-enter v0

    .line 136
    :try_start_0
    iput-wide p1, p0, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;->totalLength:J

    .line 137
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 133
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Parameter totalLength has to be > -1."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
