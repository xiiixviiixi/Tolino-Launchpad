.class public Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;
.super Lde/telekom/epub/provider/TilesProvider;
.source "BufferedBitmapIntegerArrayTilesProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider$BitmapRenderListener;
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

.field private static TAG:Ljava/lang/String;


# instance fields
.field private final bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

.field private final buffer:Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 82
    const-class v0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    .line 83
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/dom/interfaces/Renderer;Lde/telekom/epub/dom/interfaces/Document;)V
    .locals 0

    .line 91
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/provider/TilesProvider;-><init>(Lde/telekom/epub/dom/interfaces/Renderer;Lde/telekom/epub/dom/interfaces/Document;)V

    .line 85
    invoke-static {}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->getInstance()Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    .line 87
    invoke-static {}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;->getInstance()Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->buffer:Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;)Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;
    .locals 0

    .line 23
    iget-object p0, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    return-object p0
.end method


# virtual methods
.method public clearCache()V
    .locals 2

    .line 98
    iget-object v0, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    monitor-enter v0

    .line 99
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    invoke-virtual {v1}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->clear()V

    .line 100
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

    .line 107
    iget-object v0, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    monitor-enter v0

    .line 108
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    invoke-virtual {v1, p1}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->get(Ljava/lang/Object;)Lde/telekom/epub/provider/cache/ImageCacheValue;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 110
    invoke-virtual {p1}, Lde/telekom/epub/provider/cache/ImageCacheValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    monitor-exit v0

    return-object p1

    :cond_0
    const/4 p1, 0x0

    .line 112
    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p1

    .line 114
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public bridge synthetic getBitmapForTile(Lde/telekom/epub/dom/Tile;)Ljava/lang/Object;
    .locals 0

    .line 23
    invoke-virtual {p0, p1}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->getBitmapForTile(Lde/telekom/epub/dom/Tile;)Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    move-result-object p1

    return-object p1
.end method

.method public putBitmapForTile(Lde/telekom/epub/dom/Tile;Lde/telekom/epub/provider/beans/BitmapIntegerArray;)V
    .locals 3

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 124
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    monitor-enter v0

    .line 125
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    new-instance v2, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCacheValue;

    invoke-direct {v2, p2}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCacheValue;-><init>(Lde/telekom/epub/provider/beans/BitmapIntegerArray;)V

    invoke-virtual {v1, p1, v2}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->put(Ljava/lang/Object;Lde/telekom/epub/provider/cache/ImageCacheValue;)V

    .line 126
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

    .line 23
    check-cast p2, Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->putBitmapForTile(Lde/telekom/epub/dom/Tile;Lde/telekom/epub/provider/beans/BitmapIntegerArray;)V

    return-void
.end method

.method public remove(Lde/telekom/epub/dom/Tile;)V
    .locals 2

    .line 133
    iget-object v0, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    monitor-enter v0

    .line 134
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    invoke-virtual {v1, p1}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->remove(Ljava/lang/Object;)V

    .line 135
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

    .line 142
    iget-object v0, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    monitor-enter v0

    .line 143
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    invoke-virtual {v1, p1}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->removeAndClear(Ljava/lang/Object;)V

    .line 144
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

    .line 153
    iget-object v0, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    monitor-enter v0

    .line 154
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    invoke-virtual {v1, p1}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->removeLastRecentlyUsed(I)V

    .line 155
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

    .line 164
    iget-object v0, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    monitor-enter v0

    .line 165
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    invoke-virtual {v1, p1}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->removeLastRecentlyUsedIfNecessary(I)V

    .line 166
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

    .line 171
    iget-object v0, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    monitor-enter v0

    .line 172
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    invoke-virtual {v1, p1, p2, p3}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->removeTilesThatIntersectRect(DLandroid/graphics/RectF;)V

    .line 173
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
    .locals 9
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

    .line 189
    iget-object v0, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    monitor-enter v0

    const/4 v1, 0x0

    .line 191
    :try_start_0
    sget-boolean v2, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v2, :cond_0

    sget-object v2, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "requestTile("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, "  bitmapcachesize: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    invoke-virtual {p1}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->size()I

    move-result p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapQueue:Ljava/util/HashSet;

    invoke-virtual {p1, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 193
    iget-object p1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapQueue:Ljava/util/HashSet;

    invoke-virtual {p1, p2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 195
    :cond_1
    sget-object p1, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "bitmapcachesize: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    invoke-virtual {v3}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    iget-object p1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    invoke-virtual {p1, p2}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 205
    iget-object p1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->buffer:Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;

    invoke-virtual {p1}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayRingBuffer;->getNextBuffer()[I

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 208
    :try_start_1
    new-instance v8, Lde/telekom/epub/business/commands/epub/CommandRenderEpubPageRMSDK;

    iget-object v4, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->renderer:Lde/telekom/epub/dom/interfaces/Renderer;

    iget-object v5, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->document:Lde/telekom/epub/dom/interfaces/Document;

    move-object v2, v8

    move-object v3, p1

    move-object v6, p2

    move v7, p3

    invoke-direct/range {v2 .. v7}, Lde/telekom/epub/business/commands/epub/CommandRenderEpubPageRMSDK;-><init>([ILde/telekom/epub/dom/interfaces/Renderer;Lde/telekom/epub/dom/interfaces/Document;Lde/telekom/epub/dom/Tile;Z)V

    .line 209
    invoke-virtual {v8}, Lde/telekom/epub/business/commands/epub/CommandRenderEpubPageRMSDK;->executeCommand()Ljava/lang/Void;

    .line 210
    new-instance p3, Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    invoke-virtual {p2}, Lde/telekom/epub/dom/Tile;->getWidth()I

    move-result v2

    invoke-virtual {p2}, Lde/telekom/epub/dom/Tile;->getHeight()I

    move-result v3

    invoke-direct {p3, p1, v2, v3}, Lde/telekom/epub/provider/beans/BitmapIntegerArray;-><init>([III)V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 211
    :try_start_2
    iget-object p1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    new-instance v1, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCacheValue;

    invoke-direct {v1, p3}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCacheValue;-><init>(Lde/telekom/epub/provider/beans/BitmapIntegerArray;)V

    invoke-virtual {p1, p2, v1}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->put(Ljava/lang/Object;Lde/telekom/epub/provider/cache/ImageCacheValue;)V
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p1

    move-object v1, p3

    goto :goto_0

    :catch_0
    move-exception p1

    move-object v1, p3

    goto :goto_2

    :catchall_1
    move-exception p1

    .line 216
    :goto_0
    :try_start_3
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 217
    instance-of p1, p1, Ljava/lang/OutOfMemoryError;

    if-eqz p1, :cond_2

    .line 218
    invoke-virtual {p0}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->clearCache()V

    :cond_2
    :goto_1
    move-object p3, v1

    goto :goto_3

    :catch_1
    move-exception p1

    :goto_2
    const-string p2, "wingAndyB"

    .line 214
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HANDLE ME SOMEHOW ?!?!!\n-----------------------------------\n"

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 223
    :cond_3
    invoke-virtual {p0, p2}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->getBitmapForTile(Lde/telekom/epub/dom/Tile;)Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    move-result-object p3

    .line 225
    :goto_3
    monitor-exit v0

    return-object p3

    :catchall_2
    move-exception p1

    .line 226
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_5

    :goto_4
    throw p1

    :goto_5
    goto :goto_4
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

    .line 233
    invoke-virtual {p0, p4, p1, p2, p3}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->requestTileAsynch(ILjava/lang/Class;Lde/telekom/epub/dom/Tile;Z)V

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

    .line 248
    iget-object p4, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    monitor-enter p4

    .line 249
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapCache:Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;

    invoke-virtual {v0, p3}, Lde/telekom/epub/provider/cache/BitmapIntegerArrayCache;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapQueue:Ljava/util/HashSet;

    invoke-virtual {v0, p3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 250
    new-instance v0, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;

    iget-object v1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->renderer:Lde/telekom/epub/dom/interfaces/Renderer;

    iget-object v2, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-direct {v0, p2, v1, v2, p3}, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;-><init>(Ljava/lang/Class;Lde/telekom/epub/dom/interfaces/Renderer;Lde/telekom/epub/dom/interfaces/Document;Lde/telekom/epub/dom/Tile;)V

    .line 252
    iget-object p2, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapQueue:Ljava/util/HashSet;

    invoke-virtual {p2, p3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 253
    iget-object p2, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->unstartedFutures:Ljava/util/HashMap;

    iget-object v1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->queueExecutor:Lde/telekom/epub/business/executors/PriorityQueueExecutor;

    new-instance v2, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider$BitmapRenderListener;

    invoke-direct {v2, p0, p3}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider$BitmapRenderListener;-><init>(Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;Lde/telekom/epub/dom/Tile;)V

    invoke-virtual {v1, p1, v0, v2}, Lde/telekom/epub/business/executors/PriorityQueueExecutor;->addRequest(ILde/telekom/epub/business/commands/Command;Lde/telekom/epub/business/listener/BusinessBaseListener;)Ljava/util/concurrent/Future;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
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

    .line 272
    iget-object p3, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapQueue:Ljava/util/HashSet;

    invoke-virtual {p3, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 273
    iget-object p3, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->bitmapQueue:Ljava/util/HashSet;

    invoke-virtual {p3, p2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 275
    :cond_0
    new-instance p3, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;

    iget-object v0, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->renderer:Lde/telekom/epub/dom/interfaces/Renderer;

    iget-object v1, p0, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-direct {p3, p1, v0, v1, p2}, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;-><init>(Ljava/lang/Class;Lde/telekom/epub/dom/interfaces/Renderer;Lde/telekom/epub/dom/interfaces/Document;Lde/telekom/epub/dom/Tile;)V

    .line 278
    :try_start_0
    invoke-virtual {p3}, Lde/telekom/epub/business/commands/pdf/CommandRenderRMSDK;->executeCommand()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/provider/beans/BitmapIntegerArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 280
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 281
    instance-of p1, p1, Ljava/lang/OutOfMemoryError;

    if-eqz p1, :cond_1

    .line 282
    invoke-virtual {p0}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->clearCache()V

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method
