.class Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;
.super Ljava/lang/Object;
.source "DefaultCacheImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "PreloadRunner"
.end annotation


# instance fields
.field pages:I

.field private terminationFinishedCallback:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;

.field final synthetic this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;


# direct methods
.method public constructor <init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;I)V
    .locals 0

    .line 468
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 466
    iput p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->pages:I

    .line 469
    iput p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->pages:I

    return-void
.end method

.method static synthetic access$1500(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;)Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;
    .locals 0

    .line 463
    iget-object p0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->terminationFinishedCallback:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;

    return-object p0
.end method

.method static synthetic access$1502(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;)Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;
    .locals 0

    .line 463
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->terminationFinishedCallback:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;

    return-object p1
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 479
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1402(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    .line 480
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1000(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner$1;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;)V

    invoke-interface {v0, v1}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getNextPageAsBitmap(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    return-void
.end method

.method public setTerminationFinishedCallback(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;)V
    .locals 0

    .line 473
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->terminationFinishedCallback:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;

    return-void
.end method
