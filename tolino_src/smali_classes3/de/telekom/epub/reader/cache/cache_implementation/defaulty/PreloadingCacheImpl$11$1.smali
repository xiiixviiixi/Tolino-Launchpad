.class Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$11$1;
.super Ljava/lang/Object;
.source "PreloadingCacheImpl.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$11;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$11;)V
    .locals 0

    .line 283
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$11$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public pageRendered(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 286
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$11$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$11;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$11;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->access$000(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;)Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->updatePointerPosition(Lde/telekom/epub/reader/model/Pagination;)V

    .line 287
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$11$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$11;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$11;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->access$000(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;)Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->addToStartOfCache(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    .line 288
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$11$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$11;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$11;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-interface {v0, p1, p2}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;->onNewPage(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public renderingFailed(Ljava/lang/Exception;)V
    .locals 1

    .line 293
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 294
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$11$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$11;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$11;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-interface {v0, p1}, Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;->onNoNewPage(Ljava/lang/Exception;)V

    return-void
.end method
