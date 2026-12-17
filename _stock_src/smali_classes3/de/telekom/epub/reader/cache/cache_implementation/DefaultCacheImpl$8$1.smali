.class Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8$1;
.super Ljava/lang/Object;
.source "DefaultCacheImpl.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;->finishedPreloadInterupt()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;)V
    .locals 0

    .line 343
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public pageRendered(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 1

    const-string p1, "CacheManager"

    const-string p2, "invalidating cache finished2"

    .line 346
    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 347
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;

    iget-object p1, p1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;->val$vc:Lde/telekom/epub/reader/model/ViewingConfig;

    if-eqz p1, :cond_0

    .line 348
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;

    iget-object p1, p1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    iget-object p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;

    iget-object p2, p2, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;->val$vc:Lde/telekom/epub/reader/model/ViewingConfig;

    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;->val$callback:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;

    invoke-static {p1, p2, v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1100(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V

    goto :goto_0

    .line 350
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;

    iget-object p1, p1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;->val$callback:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;

    invoke-interface {p1}, Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;->invalidated()V

    :goto_0
    return-void
.end method

.method public renderingFailed(Ljava/lang/Exception;)V
    .locals 1

    .line 356
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$8;->val$callback:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;

    invoke-interface {v0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;->failed(Ljava/lang/Exception;)V

    .line 357
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method
