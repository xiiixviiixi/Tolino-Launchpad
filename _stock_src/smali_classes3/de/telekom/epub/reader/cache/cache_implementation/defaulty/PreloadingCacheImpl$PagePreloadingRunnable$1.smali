.class Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable$1;
.super Ljava/lang/Object;
.source "PreloadingCacheImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;)V
    .locals 0

    .line 419
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 422
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->access$400(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;)Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

    iget-object v1, v1, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;

    invoke-static {v1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->access$000(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;)Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->getLastCacheEntry()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable$1$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable$1$1;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable$1;)V

    invoke-interface {v0, v1, v2}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->repositionEngine(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;)V

    return-void
.end method
