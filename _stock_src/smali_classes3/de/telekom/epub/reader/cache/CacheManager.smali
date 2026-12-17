.class public Lde/telekom/epub/reader/cache/CacheManager;
.super Ljava/lang/Object;
.source "CacheManager.java"


# instance fields
.field private bookId:J

.field private cacheImplementation:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;

.field private currentPage:Lde/telekom/epub/reader/model/Pagination;

.field private pagingUpdateListener:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;


# direct methods
.method public constructor <init>(Landroid/content/Context;JLde/telekom/epub/reader/renderingengine/IRenderingEngine;Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 7

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-wide p2, p0, Lde/telekom/epub/reader/cache/CacheManager;->bookId:J

    .line 44
    iput-object p5, p0, Lde/telekom/epub/reader/cache/CacheManager;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-object v4, p4

    move-object v5, p7

    move-object v6, p6

    .line 45
    invoke-direct/range {v0 .. v6}, Lde/telekom/epub/reader/cache/CacheManager;->initCache(Landroid/content/Context;JLde/telekom/epub/reader/renderingengine/IRenderingEngine;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;Landroid/graphics/Bitmap;)V

    .line 46
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object p1

    new-instance p2, Lde/telekom/epub/reader/cache/CacheManager$1;

    invoke-direct {p2, p0}, Lde/telekom/epub/reader/cache/CacheManager$1;-><init>(Lde/telekom/epub/reader/cache/CacheManager;)V

    invoke-virtual {p1, p2}, Lde/telekom/epub/application/EPubApplication;->setOnLowMemListener(Lde/telekom/epub/application/EPubApplication$OnLowMemListener;)V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/reader/cache/CacheManager;)Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;
    .locals 0

    .line 34
    iget-object p0, p0, Lde/telekom/epub/reader/cache/CacheManager;->cacheImplementation:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;

    return-object p0
.end method

.method static synthetic access$002(Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;)Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;
    .locals 0

    .line 34
    iput-object p1, p0, Lde/telekom/epub/reader/cache/CacheManager;->cacheImplementation:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;

    return-object p1
.end method

.method static synthetic access$102(Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/model/Pagination;)Lde/telekom/epub/reader/model/Pagination;
    .locals 0

    .line 34
    iput-object p1, p0, Lde/telekom/epub/reader/cache/CacheManager;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    return-object p1
.end method

.method private initCache(Landroid/content/Context;JLde/telekom/epub/reader/renderingengine/IRenderingEngine;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 79
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->getInstance(Landroid/content/Context;)Lde/telekom/epub/reader/cache/persistence/CachePersistance;

    move-result-object v0

    invoke-virtual {v0, p2, p3}, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->isCachePersistenceAvailable(J)Z

    move-result v0

    if-nez v0, :cond_0

    .line 81
    new-instance p2, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;

    iget-object p3, p0, Lde/telekom/epub/reader/cache/CacheManager;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    invoke-direct {p2, p1, p4, p3, p6}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;-><init>(Landroid/content/Context;Lde/telekom/epub/reader/renderingengine/IRenderingEngine;Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    iput-object p2, p0, Lde/telekom/epub/reader/cache/CacheManager;->cacheImplementation:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;

    goto :goto_0

    .line 83
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->getInstance(Landroid/content/Context;)Lde/telekom/epub/reader/cache/persistence/CachePersistance;

    move-result-object p1

    iget-object p6, p0, Lde/telekom/epub/reader/cache/CacheManager;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    new-instance v0, Lde/telekom/epub/reader/cache/CacheManager$3;

    invoke-direct {v0, p0, p4, p5}, Lde/telekom/epub/reader/cache/CacheManager$3;-><init>(Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/renderingengine/IRenderingEngine;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    invoke-virtual {p1, p2, p3, p6, v0}, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->getCache(JLde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/cache/persistence/CachePersistance$OnAddToCacheCallback;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public clearCache(Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V
    .locals 2

    .line 55
    iget-object v0, p0, Lde/telekom/epub/reader/cache/CacheManager;->cacheImplementation:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;->invalidateCache(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V

    return-void
.end method

.method public finish(Lde/telekom/epub/reader/ReaderPresenter$OnFinishedCleanup;)V
    .locals 4

    .line 219
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/EPubApplication;->setOnLowMemListener(Lde/telekom/epub/application/EPubApplication$OnLowMemListener;)V

    .line 220
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->getInstance(Landroid/content/Context;)Lde/telekom/epub/reader/cache/persistence/CachePersistance;

    move-result-object v0

    iget-wide v1, p0, Lde/telekom/epub/reader/cache/CacheManager;->bookId:J

    iget-object v3, p0, Lde/telekom/epub/reader/cache/CacheManager;->cacheImplementation:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;

    invoke-interface {v3}, Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;->getCacheList()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->saveCache(JLjava/util/List;)V

    .line 221
    iget-object v0, p0, Lde/telekom/epub/reader/cache/CacheManager;->cacheImplementation:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;

    invoke-interface {v0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;->finishCaching(Lde/telekom/epub/reader/ReaderPresenter$OnFinishedCleanup;)V

    return-void
.end method

.method public getCurrentPage()Lde/telekom/epub/reader/model/Pagination;
    .locals 1

    .line 203
    iget-object v0, p0, Lde/telekom/epub/reader/cache/CacheManager;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    return-object v0
.end method

.method public getImage(Ljava/lang/String;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 0

    .line 215
    iput-object p2, p0, Lde/telekom/epub/reader/cache/CacheManager;->pagingUpdateListener:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    return-void
.end method

.method public getNextImage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 2

    .line 171
    iget-object v0, p0, Lde/telekom/epub/reader/cache/CacheManager;->cacheImplementation:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;

    new-instance v1, Lde/telekom/epub/reader/cache/CacheManager$6;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/reader/cache/CacheManager$6;-><init>(Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    invoke-interface {v0, v1}, Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;->getNextCachedPage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    return-void
.end method

.method public getPage(ILde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 2

    .line 100
    iget-object v0, p0, Lde/telekom/epub/reader/cache/CacheManager;->cacheImplementation:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;

    new-instance v1, Lde/telekom/epub/reader/cache/CacheManager$4;

    invoke-direct {v1, p0, p1, p2}, Lde/telekom/epub/reader/cache/CacheManager$4;-><init>(Lde/telekom/epub/reader/cache/CacheManager;ILde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    const/4 p1, 0x0

    invoke-interface {v0, p1, v1}, Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;->invalidateCache(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V

    return-void
.end method

.method public getPage(Ljava/lang/String;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 2

    .line 132
    iget-object v0, p0, Lde/telekom/epub/reader/cache/CacheManager;->cacheImplementation:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;

    new-instance v1, Lde/telekom/epub/reader/cache/CacheManager$5;

    invoke-direct {v1, p0, p1, p2}, Lde/telekom/epub/reader/cache/CacheManager$5;-><init>(Lde/telekom/epub/reader/cache/CacheManager;Ljava/lang/String;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    const/4 p1, 0x0

    invoke-interface {v0, p1, v1}, Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;->invalidateCache(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V

    return-void
.end method

.method public getPreviousImage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 2

    .line 188
    iget-object v0, p0, Lde/telekom/epub/reader/cache/CacheManager;->cacheImplementation:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;

    new-instance v1, Lde/telekom/epub/reader/cache/CacheManager$7;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/reader/cache/CacheManager$7;-><init>(Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    invoke-interface {v0, v1}, Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;->getPreviousCachedPage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    return-void
.end method

.method public isReady()Z
    .locals 1

    .line 167
    iget-object v0, p0, Lde/telekom/epub/reader/cache/CacheManager;->cacheImplementation:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;

    invoke-interface {v0}, Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;->isReady()Z

    move-result v0

    return v0
.end method

.method public onNewViewingConfig(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;)V
    .locals 2

    .line 59
    iget-object v0, p0, Lde/telekom/epub/reader/cache/CacheManager;->cacheImplementation:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;

    new-instance v1, Lde/telekom/epub/reader/cache/CacheManager$2;

    invoke-direct {v1, p0, p2}, Lde/telekom/epub/reader/cache/CacheManager$2;-><init>(Lde/telekom/epub/reader/cache/CacheManager;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$ViewerSettingsChange;)V

    invoke-interface {v0, p1, v1}, Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;->invalidateCache(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V

    return-void
.end method

.method public requestCacheBoundsChange(II)V
    .locals 1

    .line 211
    iget-object v0, p0, Lde/telekom/epub/reader/cache/CacheManager;->cacheImplementation:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;

    invoke-interface {v0, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;->changeCacheBounds(II)V

    return-void
.end method

.method public updateCurrentPage(Lde/telekom/epub/reader/model/Pagination;)V
    .locals 0

    .line 207
    iput-object p1, p0, Lde/telekom/epub/reader/cache/CacheManager;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    return-void
.end method
