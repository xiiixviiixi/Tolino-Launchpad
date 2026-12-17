.class public Lde/telekom/epub/provider/BitmapTilesProvider;
.super Lde/telekom/epub/provider/TilesProvider;
.source "BitmapTilesProvider.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lde/telekom/epub/provider/TilesProvider<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# static fields
.field public static final MAX_CURRENT_PRIORITY:I = 0x7ffffffe

.field public static final MAX_PRIORITY:I = 0x7fffffff


# instance fields
.field private final bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lde/telekom/epub/dom/interfaces/Renderer;Lde/telekom/epub/dom/interfaces/Document;)V
    .locals 0

    .line 88
    invoke-direct {p0, p2, p3}, Lde/telekom/epub/provider/TilesProvider;-><init>(Lde/telekom/epub/dom/interfaces/Renderer;Lde/telekom/epub/dom/interfaces/Document;)V

    .line 80
    invoke-static {}, Lde/telekom/epub/provider/cache/BitmapCache;->getInstance()Lde/telekom/epub/provider/cache/BitmapCache;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/provider/BitmapTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    return-void
.end method


# virtual methods
.method public clearCache()V
    .locals 2

    .line 95
    iget-object v0, p0, Lde/telekom/epub/provider/BitmapTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    monitor-enter v0

    .line 96
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BitmapTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    invoke-virtual {v1}, Lde/telekom/epub/provider/cache/BitmapCache;->clear()V

    .line 97
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getBitmapForTile(Lde/telekom/epub/dom/Tile;)Landroid/graphics/Bitmap;
    .locals 2

    .line 104
    iget-object v0, p0, Lde/telekom/epub/provider/BitmapTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    monitor-enter v0

    .line 105
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BitmapTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    invoke-virtual {v1, p1}, Lde/telekom/epub/provider/cache/BitmapCache;->get(Ljava/lang/Object;)Lde/telekom/epub/provider/cache/ImageCacheValue;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 107
    invoke-virtual {p1}, Lde/telekom/epub/provider/cache/ImageCacheValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    monitor-exit v0

    return-object p1

    :cond_0
    const/4 p1, 0x0

    .line 109
    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p1

    .line 111
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public bridge synthetic getBitmapForTile(Lde/telekom/epub/dom/Tile;)Ljava/lang/Object;
    .locals 0

    .line 21
    invoke-virtual {p0, p1}, Lde/telekom/epub/provider/BitmapTilesProvider;->getBitmapForTile(Lde/telekom/epub/dom/Tile;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public putBitmapForTile(Lde/telekom/epub/dom/Tile;Landroid/graphics/Bitmap;)V
    .locals 3

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 121
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/provider/BitmapTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    monitor-enter v0

    .line 122
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BitmapTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    new-instance v2, Lde/telekom/epub/provider/cache/BitmapCacheValue;

    invoke-direct {v2, p2}, Lde/telekom/epub/provider/cache/BitmapCacheValue;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, p1, v2}, Lde/telekom/epub/provider/cache/BitmapCache;->put(Ljava/lang/Object;Lde/telekom/epub/provider/cache/ImageCacheValue;)V

    .line 123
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

    .line 21
    check-cast p2, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/provider/BitmapTilesProvider;->putBitmapForTile(Lde/telekom/epub/dom/Tile;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public remove(Lde/telekom/epub/dom/Tile;)V
    .locals 2

    .line 130
    iget-object v0, p0, Lde/telekom/epub/provider/BitmapTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    monitor-enter v0

    .line 131
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BitmapTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    invoke-virtual {v1, p1}, Lde/telekom/epub/provider/cache/BitmapCache;->remove(Ljava/lang/Object;)V

    .line 132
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

    .line 139
    iget-object v0, p0, Lde/telekom/epub/provider/BitmapTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    monitor-enter v0

    .line 140
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BitmapTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    invoke-virtual {v1, p1}, Lde/telekom/epub/provider/cache/BitmapCache;->removeAndClear(Ljava/lang/Object;)V

    .line 141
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

    .line 150
    iget-object v0, p0, Lde/telekom/epub/provider/BitmapTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    monitor-enter v0

    .line 151
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BitmapTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    invoke-virtual {v1, p1}, Lde/telekom/epub/provider/cache/BitmapCache;->removeLastRecentlyUsed(I)V

    .line 152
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

    .line 161
    iget-object v0, p0, Lde/telekom/epub/provider/BitmapTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    monitor-enter v0

    .line 162
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BitmapTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    invoke-virtual {v1, p1}, Lde/telekom/epub/provider/cache/BitmapCache;->removeLastRecentlyUsedIfNecessary(I)V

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

.method public removeTilesThatIntersectRect(DLandroid/graphics/RectF;)V
    .locals 2

    .line 168
    iget-object v0, p0, Lde/telekom/epub/provider/BitmapTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    monitor-enter v0

    .line 169
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BitmapTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    invoke-virtual {v1, p1, p2, p3}, Lde/telekom/epub/provider/cache/BitmapCache;->removeTilesThatIntersectRect(DLandroid/graphics/RectF;)V

    .line 170
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public requestTile(ILjava/lang/Class;Lde/telekom/epub/dom/Tile;Z)Landroid/graphics/Bitmap;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Class<",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Lde/telekom/epub/dom/Tile;",
            "Z)",
            "Landroid/graphics/Bitmap;"
        }
    .end annotation

    .line 192
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    const-class v0, Lde/telekom/epub/provider/BitmapTilesProvider;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "requestTile("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, "  bitmapcachesize: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lde/telekom/epub/provider/BitmapTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    invoke-virtual {p1}, Lde/telekom/epub/provider/cache/BitmapCache;->size()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 p1, 0x0

    .line 195
    iget-object p4, p0, Lde/telekom/epub/provider/BitmapTilesProvider;->bitmapQueue:Ljava/util/HashSet;

    invoke-virtual {p4, p3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_1

    .line 196
    iget-object p4, p0, Lde/telekom/epub/provider/BitmapTilesProvider;->bitmapQueue:Ljava/util/HashSet;

    invoke-virtual {p4, p3}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 199
    :cond_1
    iget-object p4, p0, Lde/telekom/epub/provider/BitmapTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    invoke-virtual {p4, p3}, Lde/telekom/epub/provider/cache/BitmapCache;->contains(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_3

    .line 200
    new-instance p4, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;

    iget-object v0, p0, Lde/telekom/epub/provider/BitmapTilesProvider;->renderer:Lde/telekom/epub/dom/interfaces/Renderer;

    iget-object v1, p0, Lde/telekom/epub/provider/BitmapTilesProvider;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-direct {p4, p2, v0, v1, p3}, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;-><init>(Ljava/lang/Class;Lde/telekom/epub/dom/interfaces/Renderer;Lde/telekom/epub/dom/interfaces/Document;Lde/telekom/epub/dom/Tile;)V

    .line 202
    :try_start_0
    invoke-virtual {p4}, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->executeCommand()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez p2, :cond_2

    .line 204
    :try_start_1
    invoke-virtual {p0}, Lde/telekom/epub/provider/BitmapTilesProvider;->clearCache()V

    goto :goto_1

    .line 206
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/provider/BitmapTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapCache;

    new-instance p4, Lde/telekom/epub/provider/cache/BitmapCacheValue;

    invoke-direct {p4, p2}, Lde/telekom/epub/provider/cache/BitmapCacheValue;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p1, p3, p4}, Lde/telekom/epub/provider/cache/BitmapCache;->put(Ljava/lang/Object;Lde/telekom/epub/provider/cache/ImageCacheValue;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catchall_1
    move-exception p2

    move-object v3, p2

    move-object p2, p1

    move-object p1, v3

    .line 209
    :goto_0
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 210
    instance-of p1, p1, Ljava/lang/OutOfMemoryError;

    if-eqz p1, :cond_4

    .line 211
    invoke-virtual {p0}, Lde/telekom/epub/provider/BitmapTilesProvider;->clearCache()V

    goto :goto_1

    .line 215
    :cond_3
    invoke-virtual {p0, p3}, Lde/telekom/epub/provider/BitmapTilesProvider;->getBitmapForTile(Lde/telekom/epub/dom/Tile;)Landroid/graphics/Bitmap;

    move-result-object p2

    :cond_4
    :goto_1
    return-object p2
.end method

.method public requestTile(Ljava/lang/Class;Lde/telekom/epub/dom/Tile;ZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Lde/telekom/epub/dom/Tile;",
            "ZZ)V"
        }
    .end annotation

    const/4 p4, 0x0

    .line 177
    invoke-virtual {p0, p4, p1, p2, p3}, Lde/telekom/epub/provider/BitmapTilesProvider;->requestTile(ILjava/lang/Class;Lde/telekom/epub/dom/Tile;Z)Landroid/graphics/Bitmap;

    return-void
.end method
