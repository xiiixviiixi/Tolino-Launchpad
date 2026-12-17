.class Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable$2;
.super Ljava/lang/Object;
.source "PreloadingCacheImpl.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;->preload()V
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

    .line 436
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable$2;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public pageRendered(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 5

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    .line 439
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x2

    aput-object v1, v0, v4

    const-string v1, "preloaded page: %s_%s %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 440
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable$2;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

    iget-object v0, v0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;->access$000(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl;)Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->addToEndOfCache(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    .line 441
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable$2;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

    invoke-static {p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;->access$700(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 442
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable$2;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

    invoke-static {p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;->access$800(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;)V

    goto :goto_0

    .line 443
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable$2;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

    invoke-static {p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;->access$900(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;)I

    move-result p1

    sub-int/2addr p1, v3

    if-lez p1, :cond_1

    .line 444
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable$2;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

    invoke-static {p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;->access$900(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;)I

    move-result p2

    sub-int/2addr p2, v3

    invoke-virtual {p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;->updatePagesToPreload(I)V

    .line 445
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable$2;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

    invoke-virtual {p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;->preload()V

    goto :goto_0

    :cond_1
    new-array p1, v2, [Ljava/lang/Object;

    const-string p2, "preload finished"

    .line 447
    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 448
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable$2;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

    invoke-static {p1, v2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;->access$1002(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;Z)Z

    :goto_0
    return-void
.end method

.method public renderingFailed(Ljava/lang/Exception;)V
    .locals 1

    .line 454
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable$2;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;->access$800(Lde/telekom/epub/reader/cache/cache_implementation/defaulty/PreloadingCacheImpl$PagePreloadingRunnable;)V

    .line 455
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method
