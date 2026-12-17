.class Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;
.super Ljava/lang/Object;
.source "DefaultCacheImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CacheImp"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;
    }
.end annotation


# instance fields
.field private cache2:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Lde/telekom/epub/reader/model/Pagination;",
            "Landroid/graphics/Bitmap;",
            ">;>;"
        }
    .end annotation
.end field

.field private pagesAfter:I

.field private pagesBefore:I

.field private preloadHandler:Landroid/os/Handler;

.field private preloadRunner:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

.field final synthetic this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;


# direct methods
.method public constructor <init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)V
    .locals 0

    .line 422
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x2

    .line 417
    iput p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->pagesBefore:I

    const/4 p1, 0x5

    .line 419
    iput p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->pagesAfter:I

    .line 423
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->cache2:Ljava/util/List;

    .line 424
    invoke-direct {p0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->initPreloadRunner()V

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;II)V
    .locals 0

    .line 427
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x2

    .line 417
    iput p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->pagesBefore:I

    const/4 p1, 0x5

    .line 419
    iput p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->pagesAfter:I

    .line 428
    iput p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->pagesBefore:I

    .line 429
    iput p3, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->pagesAfter:I

    .line 430
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->cache2:Ljava/util/List;

    .line 431
    invoke-direct {p0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->initPreloadRunner()V

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Lde/telekom/epub/reader/model/Pagination;",
            "Landroid/graphics/Bitmap;",
            ">;>;)V"
        }
    .end annotation

    .line 434
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x2

    .line 417
    iput p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->pagesBefore:I

    const/4 p1, 0x5

    .line 419
    iput p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->pagesAfter:I

    .line 435
    iput-object p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->cache2:Ljava/util/List;

    .line 436
    invoke-direct {p0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->initPreloadRunner()V

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Ljava/util/List;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Lde/telekom/epub/reader/model/Pagination;",
            "Landroid/graphics/Bitmap;",
            ">;>;II)V"
        }
    .end annotation

    .line 439
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x2

    .line 417
    iput p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->pagesBefore:I

    const/4 p1, 0x5

    .line 419
    iput p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->pagesAfter:I

    .line 440
    iput p3, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->pagesBefore:I

    .line 441
    iput p4, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->pagesAfter:I

    .line 442
    iput-object p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->cache2:Ljava/util/List;

    .line 443
    invoke-direct {p0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->initPreloadRunner()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;II)Lde/telekom/epub/reader/model/Pagination;
    .locals 0

    .line 410
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->getPagination(II)Lde/telekom/epub/reader/model/Pagination;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;)I
    .locals 0

    .line 410
    iget p0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->pagesBefore:I

    return p0
.end method

.method static synthetic access$102(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;I)I
    .locals 0

    .line 410
    iput p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->pagesBefore:I

    return p1
.end method

.method static synthetic access$1700(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;)Landroid/os/Handler;
    .locals 0

    .line 410
    iget-object p0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->preloadHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;)I
    .locals 0

    .line 410
    iget p0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->pagesAfter:I

    return p0
.end method

.method static synthetic access$202(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;I)I
    .locals 0

    .line 410
    iput p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->pagesAfter:I

    return p1
.end method

.method static synthetic access$300(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;IZ)Lde/telekom/epub/reader/model/Pagination;
    .locals 0

    .line 410
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->getPaginationByPagenumber(IZ)Lde/telekom/epub/reader/model/Pagination;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;)Ljava/util/List;
    .locals 0

    .line 410
    iget-object p0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->cache2:Ljava/util/List;

    return-object p0
.end method

.method private getCacheMaxSize()I
    .locals 2

    .line 736
    iget v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->pagesBefore:I

    iget v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->pagesAfter:I

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private getCurrentCacheSize()I
    .locals 1

    .line 674
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->cache2:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method private getFromCache(Lde/telekom/epub/reader/model/Pagination;)Landroid/util/Pair;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/reader/model/Pagination;",
            ")",
            "Landroid/util/Pair<",
            "Lde/telekom/epub/reader/model/Pagination;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 560
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->cache2:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    .line 561
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v2

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v3

    if-ne v2, v3, :cond_0

    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v2

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v3

    if-ne v2, v3, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private getPagination(II)Lde/telekom/epub/reader/model/Pagination;
    .locals 3

    .line 610
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->cache2:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    .line 611
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v2

    if-ne v2, p1, :cond_0

    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v2

    if-ne v2, p2, :cond_0

    .line 612
    iget-object p1, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Lde/telekom/epub/reader/model/Pagination;

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private getPaginationByPagenumber(IZ)Lde/telekom/epub/reader/model/Pagination;
    .locals 4

    .line 589
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 590
    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->cache2:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    .line 591
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v3}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v3

    if-ne v3, p1, :cond_0

    .line 592
    iget-object v2, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 596
    :cond_1
    new-instance p1, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$2;

    invoke-direct {p1, p0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$2;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;)V

    invoke-static {v0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 603
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    if-eqz p2, :cond_2

    .line 604
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/reader/model/Pagination;

    return-object p1

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method private initPreloadRunner()V
    .locals 2

    .line 519
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->preloadHandler:Landroid/os/Handler;

    return-void
.end method

.method private isBigger(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/model/Pagination;)Z
    .locals 2

    .line 670
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v0

    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v0

    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v1

    if-gt v0, v1, :cond_1

    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result p1

    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result p2

    if-le p1, p2, :cond_2

    :cond_1
    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method public addToCache(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;Z)V
    .locals 4

    .line 447
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->getFromCache(Lde/telekom/epub/reader/model/Pagination;)Landroid/util/Pair;

    move-result-object v0

    const-string v1, "_"

    const-string v2, "CacheManager"

    if-eqz v0, :cond_0

    .line 448
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "adding page failed, page("

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ") is already in cache"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 449
    iget-object p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {p2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1200(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)V

    .line 452
    invoke-virtual {p0, p1, p3}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->updatePreloaded(Lde/telekom/epub/reader/model/Pagination;Z)V

    return-void

    .line 455
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1300(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Lde/telekom/epub/reader/model/Pagination;)V

    .line 456
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->cache2:Ljava/util/List;

    new-instance v3, Landroid/util/Pair;

    invoke-direct {v3, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 457
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "added page "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " to cache"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 458
    iget-object p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {p2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1200(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)V

    .line 459
    invoke-virtual {p0, p1, p3}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->updatePreloaded(Lde/telekom/epub/reader/model/Pagination;Z)V

    return-void
.end method

.method public cleanCacheFromTooOldEntries(Lde/telekom/epub/reader/model/Pagination;)V
    .locals 5

    .line 619
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "before remove from cache(current size:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->cache2:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "CacheManager"

    invoke-static {v2, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 620
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 621
    :goto_0
    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->getCachedPagesBeforeCount(Lde/telekom/epub/reader/model/Pagination;)I

    move-result v3

    iget v4, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->pagesBefore:I

    if-le v3, v4, :cond_0

    .line 622
    invoke-virtual {p0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->getSmallestPage()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v3

    invoke-direct {p0, v3}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->getFromCache(Lde/telekom/epub/reader/model/Pagination;)Landroid/util/Pair;

    move-result-object v3

    .line 623
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 624
    iget-object v4, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->cache2:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 627
    :cond_0
    :goto_1
    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->getCachedPagesAfterCount(Lde/telekom/epub/reader/model/Pagination;)I

    move-result v3

    iget v4, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->pagesAfter:I

    if-le v3, v4, :cond_1

    .line 628
    invoke-virtual {p0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->getBiggestPage()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v3

    invoke-direct {p0, v3}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->getFromCache(Lde/telekom/epub/reader/model/Pagination;)Landroid/util/Pair;

    move-result-object v3

    .line 629
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 630
    iget-object v4, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->cache2:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_1

    .line 633
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/Pair;

    .line 634
    iget-object v4, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 635
    iget-object v4, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v4}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$900(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Ljava/util/LinkedList;

    move-result-object v4

    iget-object v3, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v4, v3}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    goto :goto_2

    .line 637
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_3

    .line 638
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "after remove from cache(current size:"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->cache2:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "removed:"

    .line 639
    invoke-static {v2, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 640
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    .line 641
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v3}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "_"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 644
    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "no items removed from cache(current size:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->cache2:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    return-void
.end method

.method public getBiggestPage()Lde/telekom/epub/reader/model/Pagination;
    .locals 6

    .line 714
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->cache2:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    move-object v3, v2

    const/4 v2, -0x1

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/Pair;

    .line 715
    iget-object v5, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v5}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v5

    if-le v5, v1, :cond_1

    .line 716
    iget-object v1, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    .line 717
    iget-object v2, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v2

    .line 718
    iget-object v3, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Lde/telekom/epub/reader/model/Pagination;

    goto :goto_0

    .line 720
    :cond_1
    iget-object v5, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v5}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v5

    if-ne v5, v1, :cond_0

    .line 721
    iget-object v5, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v5}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v5

    if-le v5, v2, :cond_0

    .line 722
    iget-object v2, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v2

    .line 723
    iget-object v3, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Lde/telekom/epub/reader/model/Pagination;

    goto :goto_0

    :cond_2
    const-string v0, "CacheManager"

    if-eqz v3, :cond_3

    .line 728
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "biggest page is: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    const-string v1, "biggest page is null"

    .line 730
    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-object v3
.end method

.method public getCachedPagesAfterCount(Lde/telekom/epub/reader/model/Pagination;)I
    .locals 3

    .line 660
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->cache2:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    .line 661
    iget-object v2, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lde/telekom/epub/reader/model/Pagination;

    invoke-direct {p0, v2, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->isBigger(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/model/Pagination;)Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public getCachedPagesBeforeCount(Lde/telekom/epub/reader/model/Pagination;)I
    .locals 3

    .line 650
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->cache2:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    .line 651
    iget-object v2, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lde/telekom/epub/reader/model/Pagination;

    invoke-direct {p0, v2, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->isBigger(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/model/Pagination;)Z

    move-result v2

    if-nez v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public getFromCache(II)Landroid/util/Pair;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Landroid/util/Pair<",
            "Lde/telekom/epub/reader/model/Pagination;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 569
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->cache2:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    .line 570
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v2

    if-ne v2, p1, :cond_0

    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v2

    if-ne v2, p2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getFromCache(Lde/telekom/epub/reader/model/Pagination;Z)Landroid/util/Pair;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/reader/model/Pagination;",
            "Z)",
            "Landroid/util/Pair<",
            "Lde/telekom/epub/reader/model/Pagination;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 578
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->updatePreloaded(Lde/telekom/epub/reader/model/Pagination;Z)V

    .line 580
    iget-object p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->cache2:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    .line 581
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v2

    if-ne v1, v2, :cond_0

    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v1

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v2

    if-ne v1, v2, :cond_0

    return-object v0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getSmallestPage()Lde/telekom/epub/reader/model/Pagination;
    .locals 6

    .line 685
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->cache2:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const v1, 0x7fffffff

    const/4 v2, 0x0

    move-object v3, v2

    const v2, 0x7fffffff

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/Pair;

    .line 686
    iget-object v5, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v5}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v5

    if-ge v5, v1, :cond_1

    .line 687
    iget-object v1, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    .line 688
    iget-object v2, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v2

    .line 689
    iget-object v3, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Lde/telekom/epub/reader/model/Pagination;

    goto :goto_0

    .line 691
    :cond_1
    iget-object v5, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v5}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v5

    if-ne v5, v1, :cond_0

    .line 692
    iget-object v5, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v5}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v5

    if-ge v5, v2, :cond_0

    .line 693
    iget-object v2, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v2

    .line 694
    iget-object v3, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Lde/telekom/epub/reader/model/Pagination;

    goto :goto_0

    :cond_2
    const-string v0, "CacheManager"

    if-eqz v3, :cond_3

    .line 699
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "smallest page is: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    const-string v1, "smallest page is null"

    .line 701
    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-object v3
.end method

.method public isPreloadActive()Z
    .locals 1

    .line 740
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1400(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1600(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public preload(II)V
    .locals 3

    .line 546
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "trying to start preload, preloadRunning="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1400(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " preloadPlanedToRun="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1600(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CacheManager"

    invoke-static {v1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-lez p1, :cond_0

    .line 548
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1400(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1600(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 549
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "started preload for "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " pages with delay: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 550
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1602(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Z)Z

    .line 551
    new-instance v0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;I)V

    iput-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->preloadRunner:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

    .line 552
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->preloadHandler:Landroid/os/Handler;

    int-to-long v1, p2

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 555
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1602(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Z)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public stopPreloading(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;)V
    .locals 2

    .line 744
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "stop preloading, preloadRuning="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1400(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " preloadPlannedToRun="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1600(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CacheManager"

    invoke-static {v1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 745
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1400(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1600(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 748
    :cond_0
    invoke-interface {p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;->finishedPreloadInterupt()V

    goto :goto_1

    .line 746
    :cond_1
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->preloadRunner:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$PreloadRunner;->setTerminationFinishedCallback(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$OnPreloadingStoped;)V

    :goto_1
    return-void
.end method

.method public updatePreloaded(Lde/telekom/epub/reader/model/Pagination;Z)V
    .locals 1

    .line 523
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1400(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    .line 524
    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->cleanCacheFromTooOldEntries(Lde/telekom/epub/reader/model/Pagination;)V

    if-eqz p2, :cond_1

    .line 526
    iget-object p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {p2}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1000(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Lde/telekom/epub/reader/renderingengine/IRenderingEngine;

    move-result-object p2

    invoke-interface {p2}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine;->getCurrentPagination()Lde/telekom/epub/reader/model/Pagination;

    move-result-object p2

    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    invoke-static {v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$900(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/reader/model/Pagination;

    invoke-static {p2, v0}, Lde/telekom/epub/reader/model/Pagination;->hasSameViewportAndPageNumber(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/model/Pagination;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 527
    iget-object p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->this$0:Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;

    new-instance v0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$1;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp$1;-><init>(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;Lde/telekom/epub/reader/model/Pagination;)V

    invoke-static {p2, v0}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;->access$1800(Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    goto :goto_0

    .line 539
    :cond_0
    iget p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->pagesAfter:I

    invoke-virtual {p0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->getCachedPagesAfterCount(Lde/telekom/epub/reader/model/Pagination;)I

    move-result p1

    sub-int/2addr p2, p1

    const/16 p1, 0x7d0

    invoke-virtual {p0, p2, p1}, Lde/telekom/epub/reader/cache/cache_implementation/DefaultCacheImpl$CacheImp;->preload(II)V

    :cond_1
    :goto_0
    return-void
.end method
