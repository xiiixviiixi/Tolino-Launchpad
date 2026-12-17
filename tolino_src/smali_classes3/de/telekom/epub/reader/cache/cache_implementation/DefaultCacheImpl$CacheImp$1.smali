.class Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$1;
.super Ljava/lang/Object;
.source "DefaultCacheImpl.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->updatePreloaded(Lde/telekom/epub/reader/model/Pagination;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

.field final synthetic val$page:Lde/telekom/epub/reader/model/Pagination;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;Lde/telekom/epub/reader/model/Pagination;)V
    .locals 0

    .line 527
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    iput-object p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$1;->val$page:Lde/telekom/epub/reader/model/Pagination;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public pageRendered(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 2

    .line 530
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    invoke-static {p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->access$200(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;)I

    move-result p2

    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$1;->this$1:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$1;->val$page:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->getCachedPagesAfterCount(Lde/telekom/epub/reader/model/Pagination;)I

    move-result v0

    sub-int/2addr p2, v0

    const/16 v0, 0x76c

    invoke-virtual {p1, p2, v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->preload(II)V

    return-void
.end method

.method public renderingFailed(Ljava/lang/Exception;)V
    .locals 0

    .line 535
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method
