.class Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$10;
.super Ljava/lang/Object;
.source "PreloadingCacheImpl.java"

# interfaces
.implements Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingInterrupt;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->getPreviousPageFromEngine(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;

.field final synthetic val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
    .locals 0

    .line 273
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$10;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;

    iput-object p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$10;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFinishedInterrupt()V
    .locals 2

    .line 276
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$10;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$10;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->getPreviousCachedPage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    return-void
.end method
