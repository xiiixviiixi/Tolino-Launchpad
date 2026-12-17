.class public Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;
.super Ljava/lang/Object;
.source "DefaultCacheImpl.java"

# interfaces
.implements Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;,
        Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;
    }
.end annotation


# instance fields
.field private cacheImp:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

.field private currentPage:Lde/telekom/epub/reader/model/Pagination;

.field private preloadPlanedToRun:Z

.field private preloadRuning:Ljava/lang/Boolean;

.field private preloadWasInterrupted:Z

.field private renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

.field private stableCacheList:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lde/telekom/epub/reader/model/Pagination;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lde/telekom/epub/reader/renderingengine/IRenderingEngine;Lde/telekom/epub/reader/model/Pagination;)V
    .locals 2

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 39
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->preloadRuning:Ljava/lang/Boolean;

    .line 42
    iput-boolean v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->preloadPlanedToRun:Z

    .line 43
    iput-boolean v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->preloadWasInterrupted:Z

    .line 48
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    .line 49
    iput-object p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    .line 50
    new-instance p1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    invoke-direct {p1, p0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)V

    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->cacheImp:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    .line 51
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->stableCacheList:Ljava/util/LinkedList;

    .line 52
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "cache init at page "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "CacheManager"

    invoke-static {p2, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/reader/renderingengine/IRenderingEngine;Ljava/util/List;Lde/telekom/epub/reader/model/Pagination;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/reader/renderingengine/IRenderingEngine;",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Lde/telekom/epub/reader/model/Pagination;",
            "Landroid/graphics/Bitmap;",
            ">;>;",
            "Lde/telekom/epub/reader/model/Pagination;",
            ")V"
        }
    .end annotation

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 39
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->preloadRuning:Ljava/lang/Boolean;

    .line 42
    iput-boolean v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->preloadPlanedToRun:Z

    .line 43
    iput-boolean v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->preloadWasInterrupted:Z

    .line 56
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    .line 57
    iput-object p3, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    .line 58
    new-instance p1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    invoke-direct {p1, p0, p2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Ljava/util/List;)V

    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->cacheImp:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    .line 59
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "cache init at page "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " with persistence"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "CacheManager"

    invoke-static {p2, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Lde/telekom/epub/reader/renderingengine/IRenderingEngine;
    .locals 0

    .line 35
    iget-object p0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    return-object p0
.end method

.method static synthetic access$1100(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->applyNewViewConfig(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V

    return-void
.end method

.method static synthetic access$1200(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->logCurCache()V

    return-void
.end method

.method static synthetic access$1300(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Lde/telekom/epub/reader/model/Pagination;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->addToLinkedCacheList(Lde/telekom/epub/reader/model/Pagination;)V

    return-void
.end method

.method static synthetic access$1400(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Ljava/lang/Boolean;
    .locals 0

    .line 35
    iget-object p0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->preloadRuning:Ljava/lang/Boolean;

    return-object p0
.end method

.method static synthetic access$1402(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Ljava/lang/Boolean;)Ljava/lang/Boolean;
    .locals 0

    .line 35
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->preloadRuning:Ljava/lang/Boolean;

    return-object p1
.end method

.method static synthetic access$1600(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Z
    .locals 0

    .line 35
    iget-boolean p0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->preloadPlanedToRun:Z

    return p0
.end method

.method static synthetic access$1602(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Z)Z
    .locals 0

    .line 35
    iput-boolean p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->preloadPlanedToRun:Z

    return p1
.end method

.method static synthetic access$1800(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->setEngineToLastRenderedPage(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Lde/telekom/epub/reader/model/Pagination;
    .locals 0

    .line 35
    iget-object p0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    return-object p0
.end method

.method static synthetic access$402(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Lde/telekom/epub/reader/model/Pagination;)Lde/telekom/epub/reader/model/Pagination;
    .locals 0

    .line 35
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    return-object p1
.end method

.method static synthetic access$500(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;
    .locals 0

    .line 35
    iget-object p0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->cacheImp:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Ljava/lang/Exception;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->handleRenderingIssues(Ljava/lang/Exception;)V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Z
    .locals 0

    .line 35
    iget-boolean p0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->preloadWasInterrupted:Z

    return p0
.end method

.method static synthetic access$702(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Z)Z
    .locals 0

    .line 35
    iput-boolean p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->preloadWasInterrupted:Z

    return p1
.end method

.method static synthetic access$900(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Ljava/util/LinkedList;
    .locals 0

    .line 35
    iget-object p0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->stableCacheList:Ljava/util/LinkedList;

    return-object p0
.end method

.method private addToLinkedCacheList(Lde/telekom/epub/reader/model/Pagination;)V
    .locals 2

    .line 311
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->stableCacheList:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 312
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->stableCacheList:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v0

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    if-gt v0, v1, :cond_1

    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->stableCacheList:Ljava/util/LinkedList;

    .line 313
    invoke-virtual {v0}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v0

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->stableCacheList:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v0

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v1

    if-le v0, v1, :cond_0

    goto :goto_0

    .line 316
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->stableCacheList:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 314
    :cond_1
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->stableCacheList:Ljava/util/LinkedList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Ljava/util/LinkedList;->add(ILjava/lang/Object;)V

    goto :goto_1

    .line 319
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->stableCacheList:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    :goto_1
    return-void
.end method

.method private applyNewViewConfig(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V
    .locals 2

    .line 366
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-interface {v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getViewingSettingsHandler()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$ViewingSettingsHandler;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$9;

    invoke-direct {v1, p0, p2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$9;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V

    invoke-interface {v0, p1, v1}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$ViewingSettingsHandler;->updateViewerSettings(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    return-void
.end method

.method private getDefaultPageRenderedListener(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;
    .locals 1

    .line 285
    new-instance v0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$7;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$7;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    return-object v0
.end method

.method private handlePageIsInCache(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;Lde/telekom/epub/reader/model/Pagination;Z)V
    .locals 2

    .line 278
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "get "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " page from cache"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CacheManager"

    invoke-static {v1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 279
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->cacheImp:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    invoke-virtual {v0, p2, p3}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->getFromCache(Lde/telekom/epub/reader/model/Pagination;Z)Landroid/util/Pair;

    move-result-object p2

    .line 280
    iget-object p3, p2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p3, Lde/telekom/epub/reader/model/Pagination;

    iput-object p3, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    .line 281
    iget-object p3, p2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p3, Lde/telekom/epub/reader/model/Pagination;

    iget-object p2, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p2, Landroid/graphics/Bitmap;

    invoke-interface {p1, p3, p2}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;->onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method private handleRenderingIssues(Ljava/lang/Exception;)V
    .locals 0

    .line 392
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private logCurCache()V
    .locals 10

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "_____cur cache____"

    .line 397
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 398
    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->cacheImp:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    invoke-static {v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->access$800(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x3

    const-string v6, "%s _ %s  -  %s"

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    new-array v5, v5, [Ljava/lang/Object;

    .line 399
    iget-object v7, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v7}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v5, v0

    iget-object v7, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v7}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v5, v4

    iget-object v2, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v5, v3

    invoke-static {v6, v5}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "__________________"

    .line 401
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v1, v0, [Ljava/lang/Object;

    const-string v7, "_____cur linked list____"

    .line 403
    invoke-static {v7, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 404
    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->stableCacheList:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lde/telekom/epub/reader/model/Pagination;

    new-array v8, v5, [Ljava/lang/Object;

    .line 405
    invoke-virtual {v7}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v0

    invoke-virtual {v7}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v4

    invoke-virtual {v7}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v8, v3

    invoke-static {v6, v8}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-array v0, v0, [Ljava/lang/Object;

    .line 407
    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private resetEnginePosition(ZLde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)Z
    .locals 4

    .line 241
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-interface {v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getCurrentPagination()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    invoke-static {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->hasSameViewportAndPageNumber(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/model/Pagination;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    .line 243
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-interface {v2}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getCurrentPagination()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getCfi()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " <-rendering engine at, detail: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-interface {v2}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getCurrentPagination()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-interface {v3}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getCurrentPagination()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    .line 244
    invoke-virtual {v3}, Lde/telekom/epub/reader/model/Pagination;->getCfi()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " <-but current page is, detail: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v3}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\njumping to current page now."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CacheManager"

    .line 243
    invoke-static {v2, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 246
    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    iget-object v2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    new-instance v3, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$6;

    invoke-direct {v3, p0, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$6;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;ZLde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    invoke-interface {v1, v2, v3}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getPageAsBitmap(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private setEngineToLastRenderedPage(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 2

    .line 274
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->stableCacheList:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/reader/model/Pagination;

    invoke-interface {v0, v1, p1}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getPageAsBitmap(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    return-void
.end method


# virtual methods
.method public addToCache(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 2

    .line 304
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "add to cache called with page: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CacheManager"

    invoke-static {v1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 305
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->addToLinkedCacheList(Lde/telekom/epub/reader/model/Pagination;)V

    .line 306
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->cacheImp:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->access$800(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Landroid/util/Pair;

    invoke-direct {v1, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 307
    invoke-direct {p0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->logCurCache()V

    return-void
.end method

.method public changeCacheBounds(II)V
    .locals 2

    .line 74
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->cacheImp:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->access$100(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;)I

    move-result v1

    add-int/2addr v1, p1

    invoke-static {v0, v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->access$102(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;I)I

    .line 75
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->cacheImp:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    invoke-static {p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->access$200(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;)I

    move-result v0

    add-int/2addr v0, p2

    const/4 v1, 0x3

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->cacheImp:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->access$200(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;)I

    move-result v1

    add-int/2addr v1, p2

    invoke-static {v0, v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->access$202(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;I)I

    move-result p2

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->cacheImp:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    invoke-static {p2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->access$200(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;)I

    move-result p2

    :goto_0
    invoke-static {p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->access$202(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;I)I

    return-void
.end method

.method public finishCaching(Lde/telekom/epub/reader/ReaderPresenter$OnFinishedCleanup;)V
    .locals 0

    return-void
.end method

.method public getCacheList()Ljava/util/List;
    .locals 1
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

    .line 383
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->cacheImp:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->access$800(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getCachedPage(ILde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 3

    const/4 v0, 0x0

    .line 148
    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->isInCache(II)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 149
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "get "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "page from cache"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CacheManager"

    invoke-static {v2, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->cacheImp:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    invoke-virtual {v1, p1, v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->getFromCache(II)Landroid/util/Pair;

    move-result-object p1

    .line 151
    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Lde/telekom/epub/reader/model/Pagination;

    iput-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    .line 152
    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Lde/telekom/epub/reader/model/Pagination;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/Bitmap;

    invoke-interface {p2, v0, p1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;->onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 154
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    new-instance v2, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$2;

    invoke-direct {v2, p0, p2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$2;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    invoke-interface {v1, p1, v0, v2}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getPageAsBitmap(IILde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    :goto_0
    return-void
.end method

.method public getCachedPage(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 2

    .line 122
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v0

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->isInCache(II)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "get "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "page from cache"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CacheManager"

    invoke-static {v1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->cacheImp:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->getFromCache(Lde/telekom/epub/reader/model/Pagination;Z)Landroid/util/Pair;

    move-result-object p1

    .line 125
    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Lde/telekom/epub/reader/model/Pagination;

    iput-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    .line 126
    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Lde/telekom/epub/reader/model/Pagination;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/Bitmap;

    invoke-interface {p2, v0, p1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;->onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 128
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->stableCacheList:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    .line 129
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    new-instance v1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$1;

    invoke-direct {v1, p0, p2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$1;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    invoke-interface {v0, p1, v1}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getPageAsBitmap(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    :goto_0
    return-void
.end method

.method public getNextCachedPage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 4

    const-string v0, "CacheManager"

    const-string v1, "inGetNextPage"

    .line 173
    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 174
    invoke-virtual {p0, v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->hasPage(Z)Lde/telekom/epub/reader/model/Pagination;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 176
    iget-boolean v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->preloadWasInterrupted:Z

    xor-int/2addr v0, v1

    invoke-direct {p0, p1, v2, v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->handlePageIsInCache(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;Lde/telekom/epub/reader/model/Pagination;Z)V

    const/4 p1, 0x0

    .line 177
    iput-boolean p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->preloadWasInterrupted:Z

    goto :goto_0

    .line 179
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "get "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v3}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v3

    add-int/2addr v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " or "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v3}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v3}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v3

    add-int/2addr v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " page from engine"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->cacheImp:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->isPreloadActive()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 181
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->cacheImp:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    new-instance v1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$3;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$3;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->stopPreloading(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;)V

    goto :goto_0

    .line 190
    :cond_1
    invoke-direct {p0, v1, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->resetEnginePosition(ZLde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 191
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    new-instance v1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$4;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$4;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    invoke-interface {v0, v1}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getNextPageAsBitmap(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public getPreviousCachedPage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 3

    .line 213
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v0

    if-nez v0, :cond_0

    .line 214
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "NoPreviousPage"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;->onNoNewPage(Ljava/lang/Exception;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 218
    invoke-virtual {p0, v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->hasPage(Z)Lde/telekom/epub/reader/model/Pagination;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 220
    invoke-direct {p0, p1, v1, v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->handlePageIsInCache(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;Lde/telekom/epub/reader/model/Pagination;Z)V

    goto :goto_0

    .line 222
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "get "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " or "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " page from engine"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CacheManager"

    invoke-static {v2, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 223
    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->cacheImp:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    invoke-virtual {v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->isPreloadActive()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 224
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->cacheImp:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    new-instance v1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$5;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$5;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->stopPreloading(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;)V

    goto :goto_0

    .line 231
    :cond_2
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->resetEnginePosition(ZLde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "calling getPrevious Page from rendering engine"

    .line 232
    invoke-static {v2, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 233
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-direct {p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->getDefaultPageRenderedListener(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;

    move-result-object p1

    invoke-interface {v0, p1}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getPreviousPageAsBitmap(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public hasPage(Z)Lde/telekom/epub/reader/model/Pagination;
    .locals 5

    .line 80
    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->hasPageInLinkedList(Z)Lde/telekom/epub/reader/model/Pagination;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 85
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->cacheImp:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    iget-object v2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v2

    const/4 v3, 0x1

    if-eqz p1, :cond_1

    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v4, -0x1

    :goto_0
    add-int/2addr v2, v4

    invoke-static {v0, v1, v2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->access$000(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;II)Lde/telekom/epub/reader/model/Pagination;

    move-result-object v0

    if-eqz v0, :cond_2

    return-object v0

    :cond_2
    if-eqz p1, :cond_3

    .line 90
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->cacheImp:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v0

    add-int/2addr v0, v3

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->access$000(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;II)Lde/telekom/epub/reader/model/Pagination;

    move-result-object p1

    goto :goto_1

    .line 92
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->cacheImp:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v0

    sub-int/2addr v0, v3

    invoke-static {p1, v0, v3}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->access$300(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;IZ)Lde/telekom/epub/reader/model/Pagination;

    move-result-object p1

    :goto_1
    return-object p1
.end method

.method public hasPageInLinkedList(Z)Lde/telekom/epub/reader/model/Pagination;
    .locals 7

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 98
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "checking page in linked list %s"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 99
    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->stableCacheList:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, -0x1

    .line 102
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_2

    .line 103
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/reader/model/Pagination;

    add-int/2addr v2, v0

    .line 106
    iget-object v6, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->currentPage:Lde/telekom/epub/reader/model/Pagination;

    invoke-static {v4, v6}, Lde/telekom/epub/reader/model/Pagination;->hasSameViewportAndPageNumber(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/model/Pagination;)Z

    move-result v4

    if-eqz v4, :cond_0

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "found page in list"

    .line 107
    invoke-static {v4, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_1

    .line 108
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 109
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/reader/model/Pagination;

    return-object p1

    :cond_1
    if-nez p1, :cond_2

    if-lez v2, :cond_2

    .line 111
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->stableCacheList:Ljava/util/LinkedList;

    sub-int/2addr v2, v0

    invoke-virtual {p1, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/reader/model/Pagination;

    return-object p1

    :cond_2
    return-object v5
.end method

.method public invalidateCache(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V
    .locals 2

    const-string v0, "CacheManager"

    const-string v1, "invalidate Cache called"

    .line 325
    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 326
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->cacheImp:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    new-instance v1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;

    invoke-direct {v1, p0, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->stopPreloading(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;)V

    return-void
.end method

.method public isInCache(II)Z
    .locals 1

    .line 64
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->cacheImp:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    invoke-static {v0, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->access$000(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;II)Lde/telekom/epub/reader/model/Pagination;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public isReady()Z
    .locals 1

    .line 69
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->renderingEngine:Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    invoke-interface {v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->isFinishedInitialzing()Z

    move-result v0

    return v0
.end method
