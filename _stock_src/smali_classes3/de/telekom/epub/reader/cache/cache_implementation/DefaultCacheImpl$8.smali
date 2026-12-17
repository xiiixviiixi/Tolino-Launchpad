.class Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;
.super Ljava/lang/Object;
.source "DefaultCacheImpl.java"

# interfaces
.implements Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->invalidateCache(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

.field final synthetic val$callback:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;

.field final synthetic val$vc:Lde/telekom/epub/reader/model/ViewingConfig;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V
    .locals 0

    .line 326
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    iput-object p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;->val$vc:Lde/telekom/epub/reader/model/ViewingConfig;

    iput-object p3, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;->val$callback:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public finishedPreloadInterupt()V
    .locals 3

    .line 329
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$900(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    .line 330
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$500(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->access$800(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    .line 331
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_0

    .line 333
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$500(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->access$800(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 335
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1000(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getCurrentPagination()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$400(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Lde/telekom/epub/reader/model/Pagination;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->hasSameViewportAndPageNumber(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/model/Pagination;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "CacheManager"

    const-string v1, "invalidating cache finished"

    .line 336
    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 337
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;->val$vc:Lde/telekom/epub/reader/model/ViewingConfig;

    if-eqz v0, :cond_1

    .line 338
    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    iget-object v2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;->val$callback:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;

    invoke-static {v1, v0, v2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1100(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V

    goto :goto_1

    .line 340
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;->val$callback:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;

    invoke-interface {v0}, Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;->invalidated()V

    goto :goto_1

    .line 343
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1000(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$400(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Lde/telekom/epub/reader/model/Pagination;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8$1;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;)V

    invoke-interface {v0, v1, v2}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getPageAsBitmap(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    :goto_1
    return-void
.end method
