.class public abstract Lde/telekom/epub/provider/TilesProvider;
.super Ljava/lang/Object;
.source "TilesProvider.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<BitmapType:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field protected bitmapQueue:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Lde/telekom/epub/dom/Tile;",
            ">;"
        }
    .end annotation
.end field

.field protected final document:Lde/telekom/epub/dom/interfaces/Document;

.field protected queueExecutor:Lde/telekom/epub/business/executors/PriorityQueueExecutor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lde/telekom/epub/business/executors/PriorityQueueExecutor<",
            "TBitmapType;>;"
        }
    .end annotation
.end field

.field protected final renderer:Lde/telekom/epub/dom/interfaces/Renderer;

.field private tilesProviderListener:Lde/telekom/epub/provider/interfaces/TilesProviderListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lde/telekom/epub/provider/interfaces/TilesProviderListener<",
            "TBitmapType;>;"
        }
    .end annotation
.end field

.field protected unstartedFutures:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lde/telekom/epub/dom/Tile;",
            "Ljava/util/concurrent/Future;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 27
    const-class v0, Lde/telekom/epub/provider/TilesProvider;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/provider/TilesProvider;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>(Lde/telekom/epub/dom/interfaces/Renderer;Lde/telekom/epub/dom/interfaces/Document;)V
    .locals 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/provider/TilesProvider;->unstartedFutures:Ljava/util/HashMap;

    const/4 v0, 0x0

    .line 32
    iput-object v0, p0, Lde/telekom/epub/provider/TilesProvider;->tilesProviderListener:Lde/telekom/epub/provider/interfaces/TilesProviderListener;

    .line 47
    iput-object p1, p0, Lde/telekom/epub/provider/TilesProvider;->renderer:Lde/telekom/epub/dom/interfaces/Renderer;

    .line 48
    iput-object p2, p0, Lde/telekom/epub/provider/TilesProvider;->document:Lde/telekom/epub/dom/interfaces/Document;

    .line 49
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/provider/TilesProvider;->bitmapQueue:Ljava/util/HashSet;

    .line 50
    new-instance p1, Lde/telekom/epub/business/executors/PriorityQueueExecutor;

    invoke-direct {p1}, Lde/telekom/epub/business/executors/PriorityQueueExecutor;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/provider/TilesProvider;->queueExecutor:Lde/telekom/epub/business/executors/PriorityQueueExecutor;

    return-void
.end method


# virtual methods
.method public abstract clearCache()V
.end method

.method public abstract getBitmapForTile(Lde/telekom/epub/dom/Tile;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/dom/Tile;",
            ")TBitmapType;"
        }
    .end annotation
.end method

.method public getTilesProviderListener()Lde/telekom/epub/provider/interfaces/TilesProviderListener;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lde/telekom/epub/provider/interfaces/TilesProviderListener<",
            "TBitmapType;>;"
        }
    .end annotation

    .line 76
    iget-object v0, p0, Lde/telekom/epub/provider/TilesProvider;->tilesProviderListener:Lde/telekom/epub/provider/interfaces/TilesProviderListener;

    return-object v0
.end method

.method protected notifyFailedListener(Lde/telekom/epub/dom/Tile;Ljava/lang/Throwable;)V
    .locals 1

    .line 81
    iget-object v0, p0, Lde/telekom/epub/provider/TilesProvider;->tilesProviderListener:Lde/telekom/epub/provider/interfaces/TilesProviderListener;

    if-eqz v0, :cond_0

    .line 82
    invoke-interface {v0, p1, p2}, Lde/telekom/epub/provider/interfaces/TilesProviderListener;->onTileFailed(Lde/telekom/epub/dom/Tile;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method protected notifyListener(Lde/telekom/epub/dom/Tile;Ljava/lang/Object;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/dom/Tile;",
            "TBitmapType;Z)V"
        }
    .end annotation

    .line 88
    iget-object v0, p0, Lde/telekom/epub/provider/TilesProvider;->tilesProviderListener:Lde/telekom/epub/provider/interfaces/TilesProviderListener;

    if-eqz v0, :cond_0

    .line 89
    invoke-interface {v0, p1, p2, p3}, Lde/telekom/epub/provider/interfaces/TilesProviderListener;->onTileAvailable(Lde/telekom/epub/dom/Tile;Ljava/lang/Object;Z)V

    :cond_0
    return-void
.end method

.method public abstract putBitmapForTile(Lde/telekom/epub/dom/Tile;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/dom/Tile;",
            "TBitmapType;)V"
        }
    .end annotation
.end method

.method public abstract remove(Lde/telekom/epub/dom/Tile;)V
.end method

.method public abstract removeAndClear(Lde/telekom/epub/dom/Tile;)V
.end method

.method public abstract removeLruFromCache(I)V
.end method

.method public abstract removeLruFromCacheIfNecessary(I)V
.end method

.method public abstract requestTile(Ljava/lang/Class;Lde/telekom/epub/dom/Tile;ZZ)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TBitmapType;>;",
            "Lde/telekom/epub/dom/Tile;",
            "ZZ)V"
        }
    .end annotation
.end method

.method public setTilesProviderListener(Lde/telekom/epub/provider/interfaces/TilesProviderListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/provider/interfaces/TilesProviderListener<",
            "TBitmapType;>;)V"
        }
    .end annotation

    .line 156
    iput-object p1, p0, Lde/telekom/epub/provider/TilesProvider;->tilesProviderListener:Lde/telekom/epub/provider/interfaces/TilesProviderListener;

    return-void
.end method

.method public declared-synchronized stopAllRequests()V
    .locals 5

    monitor-enter p0

    .line 169
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/provider/TilesProvider;->unstartedFutures:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object v0

    .line 170
    array-length v1, v0

    .line 171
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    .line 172
    sget-object v2, Lde/telekom/epub/provider/TilesProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "stopAllRequests: currently have  #"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " requests"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    :goto_0
    if-lez v1, :cond_1

    .line 177
    :try_start_1
    aget-object v2, v0, v1

    check-cast v2, Ljava/util/concurrent/Future;

    const/4 v3, 0x1

    .line 179
    invoke-interface {v2, v3}, Ljava/util/concurrent/Future;->cancel(Z)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_1
    move-exception v0

    .line 186
    :try_start_2
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result v1

    if-ltz v1, :cond_1

    .line 187
    sget-object v1, Lde/telekom/epub/provider/TilesProvider;->LOG_TAG:Ljava/lang/String;

    const-string v2, "error shutting down tile requests, you might be in for a crash"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 191
    :cond_1
    monitor-exit p0

    return-void

    :goto_1
    monitor-exit p0

    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method
