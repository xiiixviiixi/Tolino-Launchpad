.class Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$9;
.super Ljava/lang/Object;
.source "DefaultCacheImpl.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->applyNewViewConfig(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

.field final synthetic val$callback:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V
    .locals 0

    .line 366
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$9;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    iput-object p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$9;->val$callback:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public pageRendered(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 2

    const-string v0, "DefaultCacheImpl"

    const-string v1, "applyNewViewConfig - page rendered"

    .line 369
    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 370
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$9;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$500(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->addToCache(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;Z)V

    .line 371
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$9;->val$callback:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;

    invoke-interface {v0, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;->success(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public renderingFailed(Ljava/lang/Exception;)V
    .locals 1

    .line 376
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$9;->val$callback:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;

    invoke-interface {v0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;->failed(Ljava/lang/Exception;)V

    return-void
.end method
