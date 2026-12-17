.class Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$13$1;
.super Ljava/lang/Object;
.source "PreloadingCacheImpl.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$13;->pageRendered(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$13;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$13;)V
    .locals 0

    .line 328
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$13$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$13;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public pageRendered(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 331
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$13$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$13;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$13;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->access$000(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;)Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->updatePointerPosition(Lde/telekom/epub/reader/model/Pagination;)V

    .line 332
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$13$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$13;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$13;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->access$000(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;)Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->addToEndOfCache(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    .line 333
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$13$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$13;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$13;->val$callback:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;

    invoke-interface {v0, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;->success(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public renderingFailed(Ljava/lang/Exception;)V
    .locals 1

    .line 338
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$13$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$13;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$13;->val$callback:Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;

    invoke-interface {v0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;->failed(Ljava/lang/Exception;)V

    return-void
.end method
