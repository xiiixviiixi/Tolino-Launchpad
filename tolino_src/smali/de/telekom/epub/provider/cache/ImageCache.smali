.class public Lde/telekom/epub/provider/cache/ImageCache;
.super Ljava/lang/Object;
.source "ImageCache.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "ImageType:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final CACHE_CLEAN_UP_THRESHOLD:F

.field private final cacheMonitor:Ljava/lang/Object;

.field private final cacheValues:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "TK;",
            "Lde/telekom/epub/provider/cache/ImageCacheValue<",
            "TImageType;>;>;"
        }
    .end annotation
.end field

.field private estimatedCacheSize:I

.field private final keyQueue:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "TK;>;"
        }
    .end annotation
.end field

.field private final maxCacheSizeBytes:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/provider/cache/ImageCache;->cacheValues:Ljava/util/Map;

    .line 26
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/provider/cache/ImageCache;->cacheMonitor:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 31
    iput v0, p0, Lde/telekom/epub/provider/cache/ImageCache;->estimatedCacheSize:I

    .line 37
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/provider/cache/ImageCache;->keyQueue:Ljava/util/Queue;

    const/high16 v0, 0x42960000    # 75.0f

    .line 43
    iput v0, p0, Lde/telekom/epub/provider/cache/ImageCache;->CACHE_CLEAN_UP_THRESHOLD:F

    .line 47
    iput p1, p0, Lde/telekom/epub/provider/cache/ImageCache;->maxCacheSizeBytes:I

    return-void
.end method

.method private getCurrentCacheSize()I
    .locals 1

    .line 98
    iget v0, p0, Lde/telekom/epub/provider/cache/ImageCache;->estimatedCacheSize:I

    return v0
.end method

.method private removeEntryAndClear(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)V"
        }
    .end annotation

    .line 162
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/provider/cache/ImageCache;->keyQueue:Ljava/util/Queue;

    invoke-interface {v0, p1}, Ljava/util/Queue;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 164
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 166
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/provider/cache/ImageCache;->cacheValues:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/provider/cache/ImageCacheValue;

    if-eqz p1, :cond_0

    .line 168
    iget v0, p0, Lde/telekom/epub/provider/cache/ImageCache;->estimatedCacheSize:I

    invoke-virtual {p1}, Lde/telekom/epub/provider/cache/ImageCacheValue;->getValueSize()I

    move-result v1

    sub-int/2addr v0, v1

    iput v0, p0, Lde/telekom/epub/provider/cache/ImageCache;->estimatedCacheSize:I

    .line 169
    invoke-virtual {p1}, Lde/telekom/epub/provider/cache/ImageCacheValue;->clear()V

    :cond_0
    return-void
.end method

.method private removeLastRecentlyUsed()V
    .locals 3

    .line 178
    iget-object v0, p0, Lde/telekom/epub/provider/cache/ImageCache;->keyQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "removed oldest cache entry"

    .line 180
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 181
    invoke-direct {p0, v0}, Lde/telekom/epub/provider/cache/ImageCache;->removeEntryAndClear(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private willExceedCacheSize(Lde/telekom/epub/provider/cache/ImageCacheValue;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/provider/cache/ImageCacheValue<",
            "TImageType;>;)Z"
        }
    .end annotation

    .line 258
    iget v0, p0, Lde/telekom/epub/provider/cache/ImageCache;->maxCacheSizeBytes:I

    const/4 v1, 0x0

    const v2, 0x7fffffff

    if-ne v0, v2, :cond_0

    return v1

    .line 261
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/provider/cache/ImageCache;->getCurrentCacheSize()I

    move-result v0

    invoke-virtual {p1}, Lde/telekom/epub/provider/cache/ImageCacheValue;->getValueSize()I

    move-result p1

    add-int/2addr v0, p1

    iget p1, p0, Lde/telekom/epub/provider/cache/ImageCache;->maxCacheSizeBytes:I

    if-le v0, p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method


# virtual methods
.method public clear()V
    .locals 4

    const-string v0, "Clearing cache!"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    .line 52
    invoke-static {v0, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 53
    iget-object v0, p0, Lde/telekom/epub/provider/cache/ImageCache;->cacheMonitor:Ljava/lang/Object;

    monitor-enter v0

    .line 54
    :try_start_0
    iget-object v2, p0, Lde/telekom/epub/provider/cache/ImageCache;->cacheValues:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 55
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/provider/cache/ImageCacheValue;

    invoke-virtual {v3}, Lde/telekom/epub/provider/cache/ImageCacheValue;->clear()V

    goto :goto_0

    .line 57
    :cond_0
    iget-object v2, p0, Lde/telekom/epub/provider/cache/ImageCache;->cacheValues:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 58
    iget-object v2, p0, Lde/telekom/epub/provider/cache/ImageCache;->keyQueue:Ljava/util/Queue;

    invoke-interface {v2}, Ljava/util/Queue;->clear()V

    .line 59
    iput v1, p0, Lde/telekom/epub/provider/cache/ImageCache;->estimatedCacheSize:I

    .line 60
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)Z"
        }
    .end annotation

    .line 70
    iget-object v0, p0, Lde/telekom/epub/provider/cache/ImageCache;->cacheMonitor:Ljava/lang/Object;

    monitor-enter v0

    .line 71
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/cache/ImageCache;->cacheValues:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    monitor-exit v0

    return p1

    :catchall_0
    move-exception p1

    .line 72
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public get(Ljava/lang/Object;)Lde/telekom/epub/provider/cache/ImageCacheValue;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)",
            "Lde/telekom/epub/provider/cache/ImageCacheValue<",
            "TImageType;>;"
        }
    .end annotation

    .line 84
    iget-object v0, p0, Lde/telekom/epub/provider/cache/ImageCache;->cacheMonitor:Ljava/lang/Object;

    monitor-enter v0

    .line 85
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/cache/ImageCache;->cacheValues:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/provider/cache/ImageCacheValue;

    if-eqz p1, :cond_0

    .line 87
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lde/telekom/epub/provider/cache/ImageCacheValue;->setLastAccess(J)V

    .line 89
    :cond_0
    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p1

    .line 90
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public put(Ljava/lang/Object;Lde/telekom/epub/provider/cache/ImageCacheValue;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;",
            "Lde/telekom/epub/provider/cache/ImageCacheValue<",
            "TImageType;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 117
    iget-object v0, p0, Lde/telekom/epub/provider/cache/ImageCache;->cacheMonitor:Ljava/lang/Object;

    monitor-enter v0

    .line 118
    :goto_0
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/cache/ImageCache;->cacheValues:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-direct {p0, p2}, Lde/telekom/epub/provider/cache/ImageCache;->willExceedCacheSize(Lde/telekom/epub/provider/cache/ImageCacheValue;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 119
    invoke-direct {p0}, Lde/telekom/epub/provider/cache/ImageCache;->removeLastRecentlyUsed()V

    goto :goto_0

    .line 121
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/provider/cache/ImageCache;->cacheValues:Ljava/util/Map;

    invoke-interface {v1, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 123
    :try_start_1
    iget-object v1, p0, Lde/telekom/epub/provider/cache/ImageCache;->keyQueue:Ljava/util/Queue;

    invoke-interface {v1, p1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 125
    :try_start_2
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logWarning(Ljava/lang/Throwable;)V

    .line 127
    :goto_1
    iget p1, p0, Lde/telekom/epub/provider/cache/ImageCache;->estimatedCacheSize:I

    invoke-virtual {p2}, Lde/telekom/epub/provider/cache/ImageCacheValue;->getValueSize()I

    move-result p2

    add-int/2addr p1, p2

    iput p1, p0, Lde/telekom/epub/provider/cache/ImageCache;->estimatedCacheSize:I

    .line 128
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1

    .line 114
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Key or bitmap must not be null!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public remove(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)V"
        }
    .end annotation

    .line 133
    iget-object v0, p0, Lde/telekom/epub/provider/cache/ImageCache;->cacheMonitor:Ljava/lang/Object;

    monitor-enter v0

    .line 135
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/cache/ImageCache;->keyQueue:Ljava/util/Queue;

    invoke-interface {v1, p1}, Ljava/util/Queue;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 137
    :try_start_1
    invoke-static {v1}, Lde/telekom/epub/application/exception/LogUtils;->logWarning(Ljava/lang/Throwable;)V

    .line 139
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/provider/cache/ImageCache;->cacheValues:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/provider/cache/ImageCacheValue;

    if-eqz p1, :cond_0

    .line 141
    iget v1, p0, Lde/telekom/epub/provider/cache/ImageCache;->estimatedCacheSize:I

    invoke-virtual {p1}, Lde/telekom/epub/provider/cache/ImageCacheValue;->getValueSize()I

    move-result p1

    sub-int/2addr v1, p1

    iput v1, p0, Lde/telekom/epub/provider/cache/ImageCache;->estimatedCacheSize:I

    .line 143
    :cond_0
    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public removeAndClear(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)V"
        }
    .end annotation

    .line 148
    iget-object v0, p0, Lde/telekom/epub/provider/cache/ImageCache;->cacheMonitor:Ljava/lang/Object;

    monitor-enter v0

    .line 149
    :try_start_0
    invoke-direct {p0, p1}, Lde/telekom/epub/provider/cache/ImageCache;->removeEntryAndClear(Ljava/lang/Object;)V

    .line 150
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public removeLastRecentlyUsed(I)V
    .locals 4

    .line 193
    iget-object v0, p0, Lde/telekom/epub/provider/cache/ImageCache;->cacheMonitor:Ljava/lang/Object;

    monitor-enter v0

    if-gtz p1, :cond_0

    .line 195
    :try_start_0
    monitor-exit v0

    return-void

    .line 197
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removing "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " oldest cache entries"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v1, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    if-ge v2, p1, :cond_2

    .line 200
    iget-object v1, p0, Lde/telekom/epub/provider/cache/ImageCache;->keyQueue:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 202
    invoke-direct {p0, v1}, Lde/telekom/epub/provider/cache/ImageCache;->removeEntryAndClear(Ljava/lang/Object;)V

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 205
    :cond_2
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method public removeLastRecentlyUsedIfNecessary(I)V
    .locals 5

    .line 216
    iget v0, p0, Lde/telekom/epub/provider/cache/ImageCache;->estimatedCacheSize:I

    int-to-float v1, v0

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float v1, v1, v2

    iget v2, p0, Lde/telekom/epub/provider/cache/ImageCache;->maxCacheSizeBytes:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    .line 217
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const-string v0, "current cache size: %s"

    invoke-static {v0, v3}, Ltimber/log/Timber;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v0, v2, [Ljava/lang/Object;

    .line 218
    iget v3, p0, Lde/telekom/epub/provider/cache/ImageCache;->maxCacheSizeBytes:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v4

    const-string v3, "max cache size: %s"

    invoke-static {v3, v0}, Ltimber/log/Timber;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v0, v2, [Ljava/lang/Object;

    .line 219
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    aput-object v2, v0, v4

    const-string v2, "cache size ratio: %s"

    invoke-static {v2, v0}, Ltimber/log/Timber;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    const/high16 v0, 0x42960000    # 75.0f

    cmpl-float v0, v1, v0

    if-lez v0, :cond_0

    .line 221
    invoke-virtual {p0, p1}, Lde/telekom/epub/provider/cache/ImageCache;->removeLastRecentlyUsed(I)V

    :cond_0
    return-void
.end method

.method public removeTilesThatIntersectRect(DLandroid/graphics/RectF;)V
    .locals 9

    .line 227
    iget-object v0, p0, Lde/telekom/epub/provider/cache/ImageCache;->cacheMonitor:Ljava/lang/Object;

    monitor-enter v0

    .line 228
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/cache/ImageCache;->keyQueue:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 229
    instance-of v3, v2, Lde/telekom/epub/dom/Tile;

    if-eqz v3, :cond_0

    .line 230
    move-object v3, v2

    check-cast v3, Lde/telekom/epub/dom/Tile;

    .line 231
    invoke-virtual {v3}, Lde/telekom/epub/dom/Tile;->getPage()D

    move-result-wide v4

    cmpl-double v6, v4, p1

    if-nez v6, :cond_0

    .line 232
    new-instance v4, Landroid/graphics/RectF;

    invoke-virtual {v3}, Lde/telekom/epub/dom/Tile;->getX()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3}, Lde/telekom/epub/dom/Tile;->getY()I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v3}, Lde/telekom/epub/dom/Tile;->getX()I

    move-result v7

    invoke-virtual {v3}, Lde/telekom/epub/dom/Tile;->getWidth()I

    move-result v8

    add-int/2addr v7, v8

    int-to-float v7, v7

    .line 233
    invoke-virtual {v3}, Lde/telekom/epub/dom/Tile;->getY()I

    move-result v8

    invoke-virtual {v3}, Lde/telekom/epub/dom/Tile;->getHeight()I

    move-result v3

    add-int/2addr v8, v3

    int-to-float v3, v8

    invoke-direct {v4, v5, v6, v7, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 234
    invoke-virtual {p3, v4}, Landroid/graphics/RectF;->intersect(Landroid/graphics/RectF;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 235
    invoke-direct {p0, v2}, Lde/telekom/epub/provider/cache/ImageCache;->removeEntryAndClear(Ljava/lang/Object;)V

    goto :goto_0

    .line 240
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method public size()I
    .locals 2

    .line 248
    iget-object v0, p0, Lde/telekom/epub/provider/cache/ImageCache;->cacheMonitor:Ljava/lang/Object;

    monitor-enter v0

    .line 249
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/cache/ImageCache;->cacheValues:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 250
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
