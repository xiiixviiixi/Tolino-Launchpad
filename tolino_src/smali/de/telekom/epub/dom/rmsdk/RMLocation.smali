.class public Lde/telekom/epub/dom/rmsdk/RMLocation;
.super Ljava/lang/Object;
.source "RMLocation.java"

# interfaces
.implements Lde/telekom/epub/dom/interfaces/Location;


# instance fields
.field private bookmark:Ljava/lang/String;

.field private hashCode:I

.field private pagePosition:D

.field private peerAddress:J

.field private released:Z


# direct methods
.method public constructor <init>(J)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 15
    iput-wide v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->peerAddress:J

    const/4 v2, 0x0

    .line 18
    iput v2, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->hashCode:I

    const/4 v3, 0x1

    .line 20
    iput-boolean v3, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->released:Z

    const-wide/high16 v3, -0x4010000000000000L    # -1.0

    .line 23
    iput-wide v3, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->pagePosition:D

    const/4 v3, 0x0

    .line 26
    iput-object v3, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->bookmark:Ljava/lang/String;

    cmp-long v3, p1, v0

    if-eqz v3, :cond_0

    .line 42
    iput-wide p1, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->peerAddress:J

    .line 43
    iput-boolean v2, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->released:Z

    return-void

    .line 40
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Not pointing to valid instance!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Lde/telekom/epub/dom/rmsdk/NativePointer;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 15
    iput-wide v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->peerAddress:J

    const/4 v2, 0x0

    .line 18
    iput v2, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->hashCode:I

    const/4 v3, 0x1

    .line 20
    iput-boolean v3, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->released:Z

    const-wide/high16 v3, -0x4010000000000000L    # -1.0

    .line 23
    iput-wide v3, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->pagePosition:D

    const/4 v3, 0x0

    .line 26
    iput-object v3, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->bookmark:Ljava/lang/String;

    if-eqz p1, :cond_0

    .line 56
    iget-wide v3, p1, Lde/telekom/epub/dom/rmsdk/NativePointer;->address:J

    cmp-long v5, v3, v0

    if-eqz v5, :cond_0

    .line 59
    iget-wide v0, p1, Lde/telekom/epub/dom/rmsdk/NativePointer;->address:J

    iput-wide v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->peerAddress:J

    .line 60
    iput-boolean v2, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->released:Z

    return-void

    .line 57
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Not pointing to valid instance!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private native nativeCompare(J)I
.end method

.method private nativeCompareSynced(J)I
    .locals 1

    .line 153
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    monitor-enter v0

    .line 154
    :try_start_0
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMLocation;->nativeCompare(J)I

    move-result p1

    monitor-exit v0

    return p1

    :catchall_0
    move-exception p1

    .line 155
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private native nativeGetBookmark()Ljava/lang/String;
.end method

.method private nativeGetBookmarkSynced()Ljava/lang/String;
    .locals 2

    .line 163
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    monitor-enter v0

    .line 164
    :try_start_0
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMLocation;->nativeGetBookmark()Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 165
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private native nativeGetPagePosition()D
.end method

.method private nativeGetPagePositionSynced()D
    .locals 3

    .line 173
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    monitor-enter v0

    .line 174
    :try_start_0
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMLocation;->nativeGetPagePosition()D

    move-result-wide v1

    monitor-exit v0

    return-wide v1

    :catchall_0
    move-exception v1

    .line 175
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private native nativeRelease()V
.end method

.method private nativeReleaseSynced()V
    .locals 2

    .line 183
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    monitor-enter v0

    .line 184
    :try_start_0
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMLocation;->nativeRelease()V

    .line 185
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method


# virtual methods
.method public compare(Lde/telekom/epub/dom/interfaces/Location;)I
    .locals 2

    .line 72
    iget-boolean v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->released:Z

    if-eqz v0, :cond_0

    const/4 p1, 0x4

    return p1

    .line 75
    :cond_0
    instance-of v0, p1, Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v0, :cond_1

    .line 76
    check-cast p1, Lde/telekom/epub/dom/rmsdk/RMLocation;

    iget-wide v0, p1, Lde/telekom/epub/dom/rmsdk/RMLocation;->peerAddress:J

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/dom/rmsdk/RMLocation;->nativeCompareSynced(J)I

    move-result p1

    return p1

    .line 78
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Location to compare to is not an RMLocation or null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 87
    iget-boolean v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->released:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    .line 91
    :cond_0
    instance-of v2, p1, Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v2, :cond_1

    .line 92
    check-cast p1, Lde/telekom/epub/dom/rmsdk/RMLocation;

    invoke-virtual {p0, p1}, Lde/telekom/epub/dom/rmsdk/RMLocation;->compare(Lde/telekom/epub/dom/interfaces/Location;)I

    move-result p1

    if-nez p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public finalize()V
    .locals 0

    .line 104
    invoke-virtual {p0}, Lde/telekom/epub/dom/rmsdk/RMLocation;->release()V

    return-void
.end method

.method public getPagePosition()D
    .locals 5

    .line 113
    iget-boolean v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->released:Z

    if-eqz v0, :cond_0

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    return-wide v0

    .line 116
    :cond_0
    iget-wide v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->pagePosition:D

    const-wide/16 v2, 0x0

    cmpg-double v4, v0, v2

    if-gez v4, :cond_1

    .line 117
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMLocation;->nativeGetPagePositionSynced()D

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->pagePosition:D

    .line 119
    :cond_1
    iget-wide v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->pagePosition:D

    return-wide v0
.end method

.method public getPeerAddress()J
    .locals 2

    .line 129
    iget-wide v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->peerAddress:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 1

    .line 138
    iget-boolean v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->released:Z

    if-nez v0, :cond_1

    iget v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->hashCode:I

    if-nez v0, :cond_1

    .line 139
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->bookmark:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 140
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMLocation;->nativeGetBookmarkSynced()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->bookmark:Ljava/lang/String;

    .line 142
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->bookmark:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->hashCode:I

    .line 145
    :cond_1
    iget v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->hashCode:I

    return v0
.end method

.method public declared-synchronized release()V
    .locals 1

    monitor-enter p0

    .line 194
    :try_start_0
    iget-boolean v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->released:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 195
    iput-boolean v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->released:Z

    const/4 v0, 0x0

    .line 196
    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->bookmark:Ljava/lang/String;

    .line 197
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMLocation;->nativeRelease()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 199
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public selectWord(ILde/telekom/epub/dom/rmsdk/RMSelectionInfo;Z)I
    .locals 6

    .line 207
    iget-boolean v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->released:Z

    if-eqz v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 210
    :cond_0
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    iget-wide v1, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->peerAddress:J

    move v3, p1

    move-object v4, p2

    move v5, p3

    invoke-virtual/range {v0 .. v5}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->selectWord(JILde/telekom/epub/dom/rmsdk/RMSelectionInfo;Z)I

    move-result p1

    return p1
.end method

.method public selectWordWithoutImage(ILde/telekom/epub/dom/rmsdk/RMSelectionInfo;Z)I
    .locals 6

    .line 219
    iget-boolean v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->released:Z

    if-eqz v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 222
    :cond_0
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    iget-wide v1, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->peerAddress:J

    move v3, p1

    move-object v4, p2

    move v5, p3

    invoke-virtual/range {v0 .. v5}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->selectWordWithoutImage(JILde/telekom/epub/dom/rmsdk/RMSelectionInfo;Z)I

    move-result p1

    return p1
.end method

.method public setPeerAddress(J)V
    .locals 0

    .line 233
    invoke-virtual {p0}, Lde/telekom/epub/dom/rmsdk/RMLocation;->release()V

    .line 234
    iput-wide p1, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->peerAddress:J

    const/4 p1, 0x0

    .line 235
    iput-boolean p1, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->released:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 244
    iget-boolean v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->released:Z

    if-eqz v0, :cond_0

    const-string v0, ""

    return-object v0

    .line 247
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->bookmark:Ljava/lang/String;

    if-nez v0, :cond_1

    .line 248
    invoke-direct {p0}, Lde/telekom/epub/dom/rmsdk/RMLocation;->nativeGetBookmarkSynced()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->bookmark:Ljava/lang/String;

    .line 250
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/dom/rmsdk/RMLocation;->bookmark:Ljava/lang/String;

    return-object v0
.end method

.method public toStringVerbose()Ljava/lang/String;
    .locals 3

    .line 259
    new-instance v0, Ljava/lang/StringBuffer;

    const/16 v1, 0x12c

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 260
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " | addr: "

    .line 261
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    const-string v1, " | page: "

    .line 262
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPagePosition()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;

    .line 263
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
