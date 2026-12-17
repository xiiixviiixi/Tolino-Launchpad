.class Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$5;
.super Ljava/lang/Object;
.source "DefaultCacheImpl.java"

# interfaces
.implements Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->getPreviousCachedPage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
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

    .line 224
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$5;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    iput-object p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$5;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public finishedPreloadInterupt()V
    .locals 2

    .line 227
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$5;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$5;->val$callback:Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->getPreviousCachedPage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V

    return-void
.end method
