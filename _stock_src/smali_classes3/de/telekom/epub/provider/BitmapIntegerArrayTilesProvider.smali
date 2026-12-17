.class public Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;
.super Lde/telekom/epub/provider/TilesProvider;
.source "BitmapIntegerArrayTilesProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider$BitmapRenderListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lde/telekom/epub/provider/TilesProvider<",
        "Lde/telekom/epub/provider/beans/BitmapIntegerArray;",
        ">;"
    }
.end annotation


# static fields
.field public static final MAX_CURRENT_PRIORITY:I = 0x7ffffffe

.field public static final MAX_PRIORITY:I = 0x7fffffff


# instance fields
.field private final bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;


# direct methods
.method public constructor <init>(Lde/telekom/epub/dom/interfaces/Renderer;Lde/telekom/epub/dom/interfaces/Document;)V
    .locals 0

    .line 81
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/provider/TilesProvider;-><init>(Lde/telekom/epub/dom/interfaces/Renderer;Lde/telekom/epub/dom/interfaces/Document;)V

    .line 77
    invoke-static {}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->getInstance()Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;)Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;
    .locals 0

    .line 18
    iget-object p0, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    return-object p0
.end method


# virtual methods
.method public clearCache()V
    .locals 2

    .line 88
    iget-object v0, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    monitor-enter v0

    .line 89
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    invoke-virtual {v1}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->clear()V

    .line 90
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getBitmapForTile(Lde/telekom/epub/dom/Tile;)Lde/telekom/epub/provider/beans/BitmapIntegerArray;
    .locals 2

    .line 97
    iget-object v0, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    monitor-enter v0

    .line 98
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    invoke-virtual {v1, p1}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->get(Ljava/lang/Object;)Lde/telekom/epub/provider/cache/ImageCacheValue;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 100
    invoke-virtual {p1}, Lde/telekom/epub/provider/cache/ImageCacheValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    monitor-exit v0

    return-object p1

    :cond_0
    const/4 p1, 0x0

    .line 102
    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p1

    .line 104
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public bridge synthetic getBitmapForTile(Lde/telekom/epub/dom/Tile;)Ljava/lang/Object;
    .locals 0

    .line 18
    invoke-virtual {p0, p1}, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->getBitmapForTile(Lde/telekom/epub/dom/Tile;)Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    move-result-object p1

    return-object p1
.end method

.method public putBitmapForTile(Lde/telekom/epub/dom/Tile;Lde/telekom/epub/provider/beans/BitmapIntegerArray;)V
    .locals 3

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 114
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    monitor-enter v0

    .line 115
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    new-instance v2, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCacheValue;

    invoke-direct {v2, p2}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCacheValue;-><init>(Lde/telekom/epub/provider/beans/BitmapIntegerArray;)V

    invoke-virtual {v1, p1, v2}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->put(Ljava/lang/Object;Lde/telekom/epub/provider/cache/ImageCacheValue;)V

    .line 116
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_1
    :goto_0
    return-void
.end method

.method public bridge synthetic putBitmapForTile(Lde/telekom/epub/dom/Tile;Ljava/lang/Object;)V
    .locals 0

    .line 18
    check-cast p2, Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->putBitmapForTile(Lde/telekom/epub/dom/Tile;Lde/telekom/epub/provider/beans/BitmapIntegerArray;)V

    return-void
.end method

.method public remove(Lde/telekom/epub/dom/Tile;)V
    .locals 2

    .line 123
    iget-object v0, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    monitor-enter v0

    .line 124
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    invoke-virtual {v1, p1}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->remove(Ljava/lang/Object;)V

    .line 125
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public removeAndClear(Lde/telekom/epub/dom/Tile;)V
    .locals 2

    .line 132
    iget-object v0, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    monitor-enter v0

    .line 133
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    invoke-virtual {v1, p1}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->removeAndClear(Ljava/lang/Object;)V

    .line 134
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public removeLruFromCache(I)V
    .locals 2

    .line 143
    iget-object v0, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    monitor-enter v0

    .line 144
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    invoke-virtual {v1, p1}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->removeLastRecentlyUsed(I)V

    .line 145
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public removeLruFromCacheIfNecessary(I)V
    .locals 2

    .line 154
    iget-object v0, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    monitor-enter v0

    .line 155
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    invoke-virtual {v1, p1}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->removeLastRecentlyUsedIfNecessary(I)V

    .line 156
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public removeTilesThatIntersectRect(DLandroid/graphics/RectF;)V
    .locals 2

    .line 161
    iget-object v0, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    monitor-enter v0

    .line 162
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    invoke-virtual {v1, p1, p2, p3}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->removeTilesThatIntersectRect(DLandroid/graphics/RectF;)V

    .line 163
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public requestTile(Ljava/lang/Class;Lde/telekom/epub/dom/Tile;Z)Lde/telekom/epub/provider/beans/BitmapIntegerArray;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "Lde/telekom/epub/provider/beans/BitmapIntegerArray;",
            ">;",
            "Lde/telekom/epub/dom/Tile;",
            "Z)",
            "Lde/telekom/epub/provider/beans/BitmapIntegerArray;"
        }
    .end annotation

    .line 179
    iget-object p3, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    monitor-enter p3

    const/4 v0, 0x0

    .line 181
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapQueue:Ljava/util/HashSet;

    invoke-virtual {v1, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 182
    iget-object v1, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapQueue:Ljava/util/HashSet;

    invoke-virtual {v1, p2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 184
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    invoke-virtual {v1, p2}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 185
    new-instance v1, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;

    iget-object v2, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->renderer:Lde/telekom/epub/dom/interfaces/Renderer;

    iget-object v3, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-direct {v1, p1, v2, v3, p2}, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;-><init>(Ljava/lang/Class;Lde/telekom/epub/dom/interfaces/Renderer;Lde/telekom/epub/dom/interfaces/Document;Lde/telekom/epub/dom/Tile;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 188
    :try_start_1
    invoke-virtual {v1}, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->executeCommand()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/provider/beans/BitmapIntegerArray;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez p1, :cond_1

    .line 190
    :try_start_2
    invoke-virtual {p0}, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->clearCache()V

    goto :goto_1

    .line 192
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    new-instance v1, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCacheValue;

    invoke-direct {v1, p1}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCacheValue;-><init>(Lde/telekom/epub/provider/beans/BitmapIntegerArray;)V

    invoke-virtual {v0, p2, v1}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->put(Ljava/lang/Object;Lde/telekom/epub/provider/cache/ImageCacheValue;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p2

    move-object v0, p1

    goto :goto_0

    :catchall_1
    move-exception p2

    .line 195
    :goto_0
    :try_start_3
    invoke-static {p2}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 196
    instance-of p1, p2, Ljava/lang/OutOfMemoryError;

    if-eqz p1, :cond_2

    .line 197
    invoke-virtual {p0}, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->clearCache()V

    :cond_2
    move-object p1, v0

    goto :goto_1

    .line 201
    :cond_3
    invoke-virtual {p0, p2}, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->getBitmapForTile(Lde/telekom/epub/dom/Tile;)Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    move-result-object p1

    .line 203
    :goto_1
    monitor-exit p3

    return-object p1

    :catchall_2
    move-exception p1

    .line 204
    monitor-exit p3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw p1
.end method

.method public requestTile(Ljava/lang/Class;Lde/telekom/epub/dom/Tile;ZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "Lde/telekom/epub/provider/beans/BitmapIntegerArray;",
            ">;",
            "Lde/telekom/epub/dom/Tile;",
            "ZZ)V"
        }
    .end annotation

    const/4 p4, 0x0

    .line 211
    invoke-virtual {p0, p4, p1, p2, p3}, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->requestTileAsynch(ILjava/lang/Class;Lde/telekom/epub/dom/Tile;Z)V

    return-void
.end method

.method public requestTileAsynch(ILjava/lang/Class;Lde/telekom/epub/dom/Tile;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Class<",
            "Lde/telekom/epub/provider/beans/BitmapIntegerArray;",
            ">;",
            "Lde/telekom/epub/dom/Tile;",
            "Z)V"
        }
    .end annotation

    .line 226
    iget-object p4, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    monitor-enter p4

    .line 227
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    invoke-virtual {v0, p3}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapQueue:Ljava/util/HashSet;

    invoke-virtual {v0, p3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 228
    new-instance v0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;

    iget-object v1, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->renderer:Lde/telekom/epub/dom/interfaces/Renderer;

    iget-object v2, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-direct {v0, p2, v1, v2, p3}, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;-><init>(Ljava/lang/Class;Lde/telekom/epub/dom/interfaces/Renderer;Lde/telekom/epub/dom/interfaces/Document;Lde/telekom/epub/dom/Tile;)V

    .line 230
    iget-object p2, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapQueue:Ljava/util/HashSet;

    invoke-virtual {p2, p3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 231
    iget-object p2, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->unstartedFutures:Ljava/util/HashMap;

    iget-object v1, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->queueExecutor:Lde/telekom/epub/business/executors/PriorityQueueExecutor;

    new-instance v2, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider$BitmapRenderListener;

    invoke-direct {v2, p0, p3}, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider$BitmapRenderListener;-><init>(Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;Lde/telekom/epub/dom/Tile;)V

    invoke-virtual {v1, p1, v0, v2}, Lde/telekom/epub/business/executors/PriorityQueueExecutor;->addRequest(ILde/telekom/epub/business/commands/Command;Lde/telekom/epub/business/listener/BusinessBaseListener;)Ljava/util/concurrent/Future;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 233
    :cond_0
    monitor-exit p4

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public requestTileNoCaching(Ljava/lang/Class;Lde/telekom/epub/dom/Tile;Z)Lde/telekom/epub/provider/beans/BitmapIntegerArray;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "Lde/telekom/epub/provider/beans/BitmapIntegerArray;",
            ">;",
            "Lde/telekom/epub/dom/Tile;",
            "Z)",
            "Lde/telekom/epub/provider/beans/BitmapIntegerArray;"
        }
    .end annotation

    .line 250
    iget-object p3, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapQueue:Ljava/util/HashSet;

    invoke-virtual {p3, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 251
    iget-object p3, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->bitmapQueue:Ljava/util/HashSet;

    invoke-virtual {p3, p2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 253
    :cond_0
    new-instance p3, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;

    iget-object v0, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->renderer:Lde/telekom/epub/dom/interfaces/Renderer;

    iget-object v1, p0, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-direct {p3, p1, v0, v1, p2}, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;-><init>(Ljava/lang/Class;Lde/telekom/epub/dom/interfaces/Renderer;Lde/telekom/epub/dom/interfaces/Document;Lde/telekom/epub/dom/Tile;)V

    .line 256
    :try_start_0
    invoke-virtual {p3}, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->executeCommand()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/provider/beans/BitmapIntegerArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 258
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 259
    instance-of p1, p1, Ljava/lang/OutOfMemoryError;

    if-eqz p1, :cond_1

    .line 260
    invoke-virtual {p0}, Lde/telekom/epub/provider/BitmapIntegerArrayTilesProvider;->clearCache()V

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method
