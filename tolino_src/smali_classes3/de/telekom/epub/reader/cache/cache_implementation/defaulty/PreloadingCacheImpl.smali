.class public Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;
.super Ljava/lang/Object;
.source "PreloadingCacheImpl.java"

# interfaces
.implements Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingInterrupt;,
        Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;
    }
.end annotation


# instance fields
.field private final cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

.field private final context:Landroid/content/Context;

.field private preloadHandler:Landroid/os/Handler;

.field private preloadingRunnable:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

.field private final renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lde/telekom/epub/reader/renderingengine/IRenderingEngine;Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->context:Landroid/content/Context;

    .line 38
    iput-object p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    .line 39
    new-instance p1, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    invoke-direct {p1, p3, p4}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;-><init>(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    .line 40
    invoke-direct {p0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->startPreloading()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;)Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->startPreloading()V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->getNextPageFromEngine(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->getPreviousPageFromEngine(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;)Lde/telekom/epub/reader/renderingengine/IRenderingEngine;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->applyNewViewConfig(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;)Landroid/content/Context;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->context:Landroid/content/Context;

    return-object p0
.end method

.method private applyNewViewConfig(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V
    .locals 3

    if-eqz p1, :cond_0

    .line 325
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    invoke-virtual {v1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->getCachePointer()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$13;

    invoke-direct {v2, p0, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$13;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V

    invoke-interface {v0, v1, v2}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getPageAsBitmap(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    goto :goto_0

    .line 350
    :cond_0
    invoke-interface {p2}, Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;->invalidated()V

    :goto_0
    return-void
.end method

.method private getNextPageFromEngine(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 2

    .line 183
    new-instance v0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$7;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$7;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    invoke-direct {p0, v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->stopPreloading(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingInterrupt;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 190
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    new-instance v1, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$8;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$8;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    invoke-interface {v0, v1}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getNextPageAsBitmap(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    :cond_0
    return-void
.end method

.method private getPreviousPageFromEngine(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 2

    .line 273
    new-instance v0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$10;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$10;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    invoke-direct {p0, v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->stopPreloading(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingInterrupt;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 280
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$11;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$11;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method private startPreloading()V
    .locals 4

    .line 209
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->getPagesAfterPointer()I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    invoke-virtual {v1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->getPageCountAfterPointer()I

    move-result v1

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    .line 210
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v1

    const-string v1, "Starting preloading for %s pages"

    invoke-static {v1, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 212
    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->preloadingRunnable:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

    if-nez v1, :cond_0

    .line 213
    new-instance v1, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;I)V

    iput-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->preloadingRunnable:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

    .line 214
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->preloadHandler:Landroid/os/Handler;

    .line 215
    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->preloadingRunnable:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 217
    :cond_0
    invoke-virtual {v1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 218
    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->preloadingRunnable:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

    invoke-virtual {v1, v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;->updatePagesToPreload(I)V

    goto :goto_0

    .line 220
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->preloadHandler:Landroid/os/Handler;

    iget-object v2, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->preloadingRunnable:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 221
    new-instance v1, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;I)V

    iput-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->preloadingRunnable:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

    .line 222
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->preloadHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method private declared-synchronized stopPreloading(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingInterrupt;)Z
    .locals 3

    monitor-enter p0

    :try_start_0
    const-string v0, "stopping preload"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    .line 235
    invoke-static {v0, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 236
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->preloadingRunnable:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

    if-eqz v0, :cond_1

    .line 237
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->preloadingRunnable:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 238
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->preloadingRunnable:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;->stop(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingInterrupt;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x1

    .line 239
    monitor-exit p0

    return p1

    .line 241
    :cond_0
    :try_start_1
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->preloadHandler:Landroid/os/Handler;

    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->preloadingRunnable:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-string p1, "preload was not running"

    new-array v0, v1, [Ljava/lang/Object;

    .line 242
    invoke-static {p1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 243
    monitor-exit p0

    return v1

    :cond_1
    :try_start_2
    const-string v0, "preload was not running"

    new-array v2, v1, [Ljava/lang/Object;

    .line 246
    invoke-static {v0, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 247
    invoke-interface {p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingInterrupt;->onFinishedInterrupt()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 248
    monitor-exit p0

    return v1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method


# virtual methods
.method public addToCache(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 0

    return-void
.end method

.method public changeCacheBounds(II)V
    .locals 2

    .line 56
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    invoke-virtual {v1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->getPagesBehindPointer()I

    move-result v1

    add-int/2addr v1, p1

    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    invoke-virtual {p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->getPagesAfterPointer()I

    move-result p1

    add-int/2addr p1, p2

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->applyNewCacheSize(II)V
    :try_end_0
    .catch Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache$ChangingCacheSizeFailedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 58
    invoke-virtual {p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache$ChangingCacheSizeFailedException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public finishCaching(Lde/telekom/epub/reader/ReaderPresenter$OnFinishedCleanup;)V
    .locals 1

    .line 365
    new-instance v0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$14;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$14;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;Lde/telekom/epub/reader/ReaderPresenter$OnFinishedCleanup;)V

    invoke-direct {p0, v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->stopPreloading(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingInterrupt;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 374
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->clear()V

    .line 375
    invoke-interface {p1}, Lde/telekom/epub/reader/ReaderPresenter$OnFinishedCleanup;->cleanupDone()V

    :cond_0
    return-void
.end method

.method public getCacheList()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Lde/telekom/epub/reader/model/Pagination;",
            "Landroid/graphics/Bitmap;",
            ">;>;"
        }
    .end annotation

    .line 356
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 357
    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    invoke-virtual {v1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->getOrderedCache()Ljava/util/ArrayDeque;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;

    .line 358
    new-instance v3, Landroid/util/Pair;

    invoke-virtual {v2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getPageInformation()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v4

    invoke-virtual {v2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getRenderedPage()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-direct {v3, v4, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public getCachedPage(ILde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 104
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "getCachedPage %s"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 105
    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    invoke-virtual {v1, p1, v3}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->get(II)Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;

    move-result-object v1

    if-eqz v1, :cond_0

    new-array v0, v0, [Ljava/lang/Object;

    .line 107
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v3

    const-string p1, "found page %s in cache"

    invoke-static {p1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 108
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    invoke-virtual {v1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getPageInformation()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->updatePointerPosition(Lde/telekom/epub/reader/model/Pagination;)V

    .line 109
    invoke-virtual {v1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getPageInformation()Lde/telekom/epub/reader/model/Pagination;

    move-result-object p1

    invoke-virtual {v1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getRenderedPage()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-interface {p2, p1, v0}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;->onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 111
    :cond_0
    new-instance v1, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$3;

    invoke-direct {v1, p0, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$3;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;ILde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    invoke-direct {p0, v1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->stopPreloading(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingInterrupt;)Z

    move-result v1

    if-nez v1, :cond_1

    new-array v0, v0, [Ljava/lang/Object;

    .line 118
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v3

    const-string v1, "getting page %s from engine"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 119
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    new-instance v1, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$4;

    invoke-direct {v1, p0, p2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$4;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    invoke-interface {v0, p1, v3, v1}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getPageAsBitmap(IILde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public getCachedPage(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 64
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "getCachedPage %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 65
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->get(Lde/telekom/epub/reader/model/Pagination;)Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;

    move-result-object v0

    if-eqz v0, :cond_0

    new-array p1, v2, [Ljava/lang/Object;

    const-string v1, "found page in cache"

    .line 67
    invoke-static {v1, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 68
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getPageInformation()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v1

    invoke-virtual {p1, v1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->updatePointerPosition(Lde/telekom/epub/reader/model/Pagination;)V

    .line 69
    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getPageInformation()Lde/telekom/epub/reader/model/Pagination;

    move-result-object p1

    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getRenderedPage()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-interface {p2, p1, v0}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;->onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 71
    :cond_0
    new-instance v0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$1;

    invoke-direct {v0, p0, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$1;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    invoke-direct {p0, v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->stopPreloading(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingInterrupt;)Z

    move-result v0

    if-nez v0, :cond_1

    new-array v0, v2, [Ljava/lang/Object;

    const-string v1, "getting page from engine"

    .line 78
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 79
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    new-instance v1, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$2;

    invoke-direct {v1, p0, p2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$2;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    invoke-interface {v0, p1, v1}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getPageAsBitmap(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public getNextCachedPage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 3

    .line 144
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->getNextCacheEntry()Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 146
    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getPageInformation()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->updatePointerPosition(Lde/telekom/epub/reader/model/Pagination;)V

    .line 147
    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getPageInformation()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v1

    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getRenderedPage()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;->onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    .line 148
    invoke-direct {p0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->startPreloading()V

    goto :goto_0

    .line 150
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-interface {v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getCurrentPagination()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    invoke-virtual {v1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->getCachePointer()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->hasSameViewportAndPageNumber(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/model/Pagination;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 151
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->getNextPageFromEngine(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    goto :goto_0

    .line 153
    :cond_1
    new-instance v0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$5;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$5;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1, p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->handleEngineRepositioning(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;ZLde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    :goto_0
    return-void
.end method

.method public getPreviousCachedPage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 3

    .line 254
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->getPreviousCacheEntry()Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 256
    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getPageInformation()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->updatePointerPosition(Lde/telekom/epub/reader/model/Pagination;)V

    .line 257
    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getPageInformation()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v1

    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getRenderedPage()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;->onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 259
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-interface {v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getCurrentPagination()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    invoke-virtual {v1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->getCachePointer()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->hasSameViewportAndPageNumber(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/model/Pagination;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 260
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->getPreviousPageFromEngine(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    goto :goto_0

    .line 262
    :cond_1
    new-instance v0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$9;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$9;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->handleEngineRepositioning(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;ZLde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    :goto_0
    return-void
.end method

.method public handleEngineRepositioning(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;ZLde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 1

    .line 164
    new-instance v0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$6;

    invoke-direct {v0, p0, p2, p3}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$6;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;ZLde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    invoke-direct {p0, v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->stopPreloading(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingInterrupt;)Z

    move-result p2

    if-nez p2, :cond_0

    const/4 p2, 0x6

    new-array p2, p2, [Ljava/lang/Object;

    const/4 p3, 0x0

    .line 175
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-interface {v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getCurrentPagination()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p2, p3

    const/4 p3, 0x1

    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    .line 176
    invoke-interface {v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getCurrentPagination()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p2, p3

    const/4 p3, 0x2

    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-interface {v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getCurrentPagination()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p2, p3

    const/4 p3, 0x3

    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    .line 177
    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->getCachePointer()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p2, p3

    const/4 p3, 0x4

    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->getCachePointer()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p2, p3

    const/4 p3, 0x5

    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->getCachePointer()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p2, p3

    const-string p3, "repositioning engine from %s_%s %s to %s_%s %s "

    .line 175
    invoke-static {p3, p2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 178
    iget-object p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    iget-object p3, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    invoke-virtual {p3}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->getCachePointer()Lde/telekom/epub/reader/model/Pagination;

    move-result-object p3

    invoke-interface {p2, p3, p1}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->repositionEngine(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;)V

    :cond_0
    return-void
.end method

.method public invalidateCache(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V
    .locals 1

    .line 309
    new-instance v0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$12;

    invoke-direct {v0, p0, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$12;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V

    invoke-direct {p0, v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->stopPreloading(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingInterrupt;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 317
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->clear()V

    .line 318
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->applyNewViewConfig(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V

    :cond_0
    return-void
.end method

.method public isInCache(II)Z
    .locals 1

    .line 45
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->cache:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->contains(II)Z

    move-result p1

    return p1
.end method

.method public isReady()Z
    .locals 1

    .line 50
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-interface {v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->isFinishedInitialzing()Z

    move-result v0

    return v0
.end method
