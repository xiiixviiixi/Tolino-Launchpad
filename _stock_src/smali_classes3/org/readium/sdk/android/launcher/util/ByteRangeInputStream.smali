.class public Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;
.super Ljava/io/InputStream;
.source "ByteRangeInputStream.java"


# instance fields
.field private alreadyRead:J

.field private final criticalSectionSynchronizedLock:Ljava/lang/Object;

.field private isOpen:Z

.field private isRange:Z

.field private requestedOffset:J

.field protected final ris:Lorg/readium/sdk/android/util/ResourceInputStream;


# direct methods
.method public constructor <init>(Lorg/readium/sdk/android/util/ResourceInputStream;ZLjava/lang/Object;)V
    .locals 2

    .line 42
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const-wide/16 v0, 0x0

    .line 35
    iput-wide v0, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->requestedOffset:J

    .line 36
    iput-wide v0, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->alreadyRead:J

    const/4 v0, 0x1

    .line 39
    iput-boolean v0, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->isOpen:Z

    .line 43
    iput-boolean p2, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->isRange:Z

    .line 44
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->ris:Lorg/readium/sdk/android/util/ResourceInputStream;

    .line 45
    iput-object p3, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->criticalSectionSynchronizedLock:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public available()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->criticalSectionSynchronizedLock:Ljava/lang/Object;

    monitor-enter v0

    .line 70
    :try_start_0
    iget-object v1, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->ris:Lorg/readium/sdk/android/util/ResourceInputStream;

    invoke-virtual {v1}, Lorg/readium/sdk/android/util/ResourceInputStream;->available()I

    move-result v1

    .line 71
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    int-to-long v0, v1

    .line 72
    iget-wide v2, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->alreadyRead:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    move-wide v0, v2

    :cond_0
    long-to-int v1, v0

    return v1

    :catchall_0
    move-exception v1

    .line 71
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 50
    iput-boolean v0, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->isOpen:Z

    .line 51
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->criticalSectionSynchronizedLock:Ljava/lang/Object;

    monitor-enter v0

    .line 52
    :try_start_0
    iget-object v1, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->ris:Lorg/readium/sdk/android/util/ResourceInputStream;

    invoke-virtual {v1}, Lorg/readium/sdk/android/util/ResourceInputStream;->close()V

    .line 53
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    iget-boolean v0, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->isOpen:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    new-array v1, v0, [B

    .line 60
    invoke-virtual {p0, v1}, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->read([B)I

    move-result v2

    if-ne v2, v0, :cond_0

    const/4 v0, 0x0

    .line 61
    aget-byte v0, v1, v0

    return v0

    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method public read([BII)I
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p2, :cond_4

    const/4 p2, -0x1

    if-eqz p3, :cond_3

    .line 108
    iget-boolean v0, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->isOpen:Z

    if-nez v0, :cond_0

    goto :goto_3

    .line 113
    :cond_0
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->criticalSectionSynchronizedLock:Ljava/lang/Object;

    monitor-enter v0

    .line 115
    :try_start_0
    iget-boolean v1, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->isRange:Z

    if-eqz v1, :cond_1

    .line 117
    iget-object v2, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->ris:Lorg/readium/sdk/android/util/ResourceInputStream;

    iget-wide v3, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->requestedOffset:J

    iget-wide v5, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->alreadyRead:J

    add-long/2addr v3, v5

    int-to-long v5, p3

    move-object v7, p1

    invoke-virtual/range {v2 .. v7}, Lorg/readium/sdk/android/util/ResourceInputStream;->getRangeBytesX(JJ[B)J

    move-result-wide v1

    :goto_0
    long-to-int p1, v1

    goto :goto_1

    .line 121
    :cond_1
    iget-object v1, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->ris:Lorg/readium/sdk/android/util/ResourceInputStream;

    int-to-long v2, p3

    invoke-virtual {v1, v2, v3, p1}, Lorg/readium/sdk/android/util/ResourceInputStream;->readX(J[B)J

    move-result-wide v1

    goto :goto_0

    .line 123
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 125
    iget-wide v0, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->alreadyRead:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->alreadyRead:J

    if-nez p1, :cond_2

    goto :goto_2

    :cond_2
    move p2, p1

    :goto_2
    return p2

    :catchall_0
    move-exception p1

    .line 123
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :cond_3
    :goto_3
    return p2

    .line 106
    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Offset parameter can only be zero"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_5

    :goto_4
    throw p1

    :goto_5
    goto :goto_4
.end method

.method public declared-synchronized reset()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 93
    :try_start_0
    iget-boolean v0, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->isRange:Z

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x0

    .line 94
    iput-wide v0, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->requestedOffset:J

    .line 95
    iput-wide v0, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->alreadyRead:J

    goto :goto_0

    .line 97
    :cond_0
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->criticalSectionSynchronizedLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 98
    :try_start_1
    iget-object v1, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->ris:Lorg/readium/sdk/android/util/ResourceInputStream;

    invoke-virtual {v1}, Lorg/readium/sdk/android/util/ResourceInputStream;->reset()V

    .line 99
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 101
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v1

    .line 99
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public skip(J)J
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 81
    iget-boolean v0, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->isRange:Z

    if-eqz v0, :cond_0

    .line 82
    iget-wide v0, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->alreadyRead:J

    add-long/2addr v0, p1

    iput-wide v0, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->requestedOffset:J

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_1

    .line 84
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->criticalSectionSynchronizedLock:Ljava/lang/Object;

    monitor-enter v0

    .line 85
    :try_start_0
    iget-object v1, p0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->ris:Lorg/readium/sdk/android/util/ResourceInputStream;

    invoke-virtual {v1, p1, p2}, Lorg/readium/sdk/android/util/ResourceInputStream;->skip(J)J

    move-result-wide p1

    monitor-exit v0

    return-wide p1

    :catchall_0
    move-exception p1

    .line 86
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_1
    :goto_0
    return-wide p1
.end method
