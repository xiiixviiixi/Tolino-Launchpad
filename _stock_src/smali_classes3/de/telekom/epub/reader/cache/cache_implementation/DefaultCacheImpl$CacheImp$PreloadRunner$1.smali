.class Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner$1;
.super Ljava/lang/Object;
.source "DefaultCacheImpl.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;)V
    .locals 0

    .line 480
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner$1;->this$2:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public pageRendered(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 3

    .line 484
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "preloaded img"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CacheManager"

    invoke-static {v1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 485
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner$1;->this$2:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    const/4 v1, 0x0

    .line 487
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 485
    invoke-virtual {v0, p1, p2, v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->addToCache(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;Z)V

    .line 486
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner$1;->this$2:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

    invoke-static {p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->access$1500(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;)Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 487
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner$1;->this$2:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

    iget-object p1, p1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    iget-object p1, p1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {p1, v2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1402(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    .line 488
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner$1;->this$2:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

    iget-object p1, p1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    iget-object p1, p1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {p1, v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1602(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Z)Z

    .line 489
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner$1;->this$2:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

    invoke-static {p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->access$1500(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;)Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;->finishedPreloadInterupt()V

    .line 490
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner$1;->this$2:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->access$1502(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;)Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;

    goto :goto_0

    .line 492
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner$1;->this$2:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

    iget p2, p1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->pages:I

    const/4 v0, 0x1

    sub-int/2addr p2, v0

    iput p2, p1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->pages:I

    .line 493
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner$1;->this$2:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

    iget p1, p1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->pages:I

    if-lez p1, :cond_1

    .line 494
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner$1;->this$2:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

    iget-object p1, p1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    iget-object p1, p1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {p1, v2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1402(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    .line 495
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner$1;->this$2:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

    iget-object p1, p1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    iget-object p1, p1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {p1, v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1602(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Z)Z

    .line 496
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner$1;->this$2:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

    iget-object p1, p1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    invoke-static {p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->access$1700(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner$1;->this$2:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

    const-wide/16 v0, 0x32

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 498
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner$1;->this$2:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

    iget-object p1, p1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    iget-object p1, p1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {p1, v2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1402(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    .line 499
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner$1;->this$2:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

    iget-object p1, p1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    iget-object p1, p1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {p1, v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1602(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Z)Z

    :goto_0
    return-void
.end method

.method public renderingFailed(Ljava/lang/Exception;)V
    .locals 3

    .line 506
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner$1;->this$2:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v0, v2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1402(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    .line 507
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner$1;->this$2:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v0, v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1602(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Z)Z

    .line 508
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner$1;->this$2:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->access$1500(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;)Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 509
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner$1;->this$2:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->access$1500(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;)Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;->finishedPreloadInterupt()V

    .line 510
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner$1;->this$2:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->access$1502(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;)Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;

    .line 512
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner$1;->this$2:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$600(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Ljava/lang/Exception;)V

    return-void
.end method
