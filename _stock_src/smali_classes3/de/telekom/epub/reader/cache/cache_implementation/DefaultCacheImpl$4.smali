.class Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$4;
.super Ljava/lang/Object;
.source "DefaultCacheImpl.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->getNextCachedPage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

.field final synthetic val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 0

    .line 191
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$4;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    iput-object p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$4;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public pageRendered(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 2

    .line 194
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$4;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$402(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Lde/telekom/epub/reader/model/Pagination;)Lde/telekom/epub/reader/model/Pagination;

    .line 195
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$4;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$500(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$4;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$700(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, p1, p2, v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->addToCache(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;Z)V

    .line 196
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$4;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$702(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Z)Z

    .line 197
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$4;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-interface {v0, p1, p2}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;->onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public renderingFailed(Ljava/lang/Exception;)V
    .locals 1

    .line 202
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$4;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$600(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Ljava/lang/Exception;)V

    .line 203
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$4;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-interface {v0, p1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;->onNoNewPage(Ljava/lang/Exception;)V

    return-void
.end method
