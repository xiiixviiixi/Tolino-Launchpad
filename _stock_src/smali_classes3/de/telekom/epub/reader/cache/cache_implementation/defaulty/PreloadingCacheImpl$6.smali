.class Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$6;
.super Ljava/lang/Object;
.source "PreloadingCacheImpl.java"

# interfaces
.implements Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingInterrupt;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->handleEngineRepositioning(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;ZLde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;

.field final synthetic val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

.field final synthetic val$nextPage:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;ZLde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 0

    .line 164
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$6;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;

    iput-boolean p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$6;->val$nextPage:Z

    iput-object p3, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$6;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFinishedInterrupt()V
    .locals 2

    .line 167
    iget-boolean v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$6;->val$nextPage:Z

    if-eqz v0, :cond_0

    .line 168
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$6;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$6;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->getNextCachedPage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    goto :goto_0

    .line 170
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$6;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$6;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->getPreviousCachedPage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    :goto_0
    return-void
.end method
