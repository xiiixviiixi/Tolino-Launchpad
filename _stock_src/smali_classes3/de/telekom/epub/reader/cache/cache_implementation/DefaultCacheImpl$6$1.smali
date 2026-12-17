.class Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$6$1;
.super Ljava/lang/Object;
.source "DefaultCacheImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$6;->pageRendered(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$6;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$6;)V
    .locals 0

    .line 252
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$6$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 255
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$6$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$6;

    iget-boolean v0, v0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$6;->val$nextPage:Z

    if-eqz v0, :cond_0

    .line 256
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$6$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$6;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$6;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$6$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$6;

    iget-object v1, v1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$6;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->getNextCachedPage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    goto :goto_0

    .line 258
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$6$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$6;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$6;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$6$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$6;

    iget-object v1, v1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$6;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->getPreviousCachedPage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    :goto_0
    return-void
.end method
