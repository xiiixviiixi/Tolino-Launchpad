.class public Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;
.super Ljava/lang/Object;
.source "Cache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache$CacheIntegrityBrokenException;,
        Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache$ChangingCacheSizeFailedException;
    }
.end annotation


# static fields
.field private static final MINIMAL_PAGES_AFTER_POINTER:I = 0x3

.field private static final MINIMAL_PAGES_BEHIND_POINTER:I = 0x1


# instance fields
.field private final cache:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;",
            ">;"
        }
    .end annotation
.end field

.field private pagesAfterPointer:I

.field private pagesBehindPointer:I

.field private pointer:Lde/telekom/epub/reader/model/Pagination;


# direct methods
.method public constructor <init>(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 19
    iput v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->pagesBehindPointer:I

    const/4 v0, 0x5

    .line 20
    iput v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->pagesAfterPointer:I

    .line 23
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->cache:Ljava/util/ArrayDeque;

    .line 24
    new-instance v1, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;

    invoke-direct {v1, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;-><init>(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 25
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->pointer:Lde/telekom/epub/reader/model/Pagination;

    return-void
.end method

.method private cleanup()V
    .locals 4

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "Cache before cleanup:"

    .line 154
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 155
    invoke-direct {p0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->logCache()V

    .line 156
    invoke-direct {p0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->getPageCountBeforePointer()I

    move-result v1

    iget v2, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->pagesBehindPointer:I

    sub-int/2addr v1, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 157
    invoke-virtual {p0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->getPageCountAfterPointer()I

    move-result v2

    iget v3, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->pagesAfterPointer:I

    sub-int/2addr v2, v3

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v2

    :goto_0
    if-lez v1, :cond_0

    .line 160
    iget-object v3, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->cache:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;

    invoke-virtual {v3}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getRenderedPage()Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 161
    iget-object v3, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->cache:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_0
    :goto_1
    if-lez v2, :cond_1

    .line 166
    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->cache:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->getLast()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;

    invoke-virtual {v1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getRenderedPage()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 167
    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->cache:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeLast()Ljava/lang/Object;

    add-int/lit8 v2, v2, -0x1

    goto :goto_1

    :cond_1
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Cache after cleanup:"

    .line 170
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 171
    invoke-direct {p0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->logCache()V

    return-void
.end method

.method private getPageAfterCachePointer()Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;
    .locals 4

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 136
    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->pointer:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->pointer:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "getting next page from cache realtive to %s _ %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 137
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->cache:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 139
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 140
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;

    invoke-virtual {v1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getPageInformation()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v1

    .line 142
    iget-object v3, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->pointer:Lde/telekom/epub/reader/model/Pagination;

    invoke-static {v1, v3}, Lde/telekom/epub/reader/model/Pagination;->hasSameViewportAndPageNumber(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/model/Pagination;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 143
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 144
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;

    return-object v0

    :cond_1
    return-object v2
.end method

.method private getPageBeforeCachePointer()Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;
    .locals 7

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 115
    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->pointer:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->pointer:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "getting previous page from cache realtive to %s _ %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 116
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->cache:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    move-object v3, v1

    move-object v4, v3

    .line 120
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    if-ltz v2, :cond_1

    move-object v4, v3

    .line 125
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;

    add-int/lit8 v2, v2, 0x1

    .line 128
    invoke-virtual {v3}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getPageInformation()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v5

    iget-object v6, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->pointer:Lde/telekom/epub/reader/model/Pagination;

    invoke-static {v5, v6}, Lde/telekom/epub/reader/model/Pagination;->hasSameViewportAndPageNumber(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/model/Pagination;)Z

    move-result v5

    if-eqz v5, :cond_0

    return-object v4

    :cond_2
    return-object v1
.end method

.method private getPageCountBeforePointer()I
    .locals 4

    .line 176
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->cache:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;

    .line 177
    invoke-virtual {v2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getPageInformation()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->pointer:Lde/telekom/epub/reader/model/Pagination;

    invoke-static {v2, v3}, Lde/telekom/epub/reader/model/Pagination;->hasSameViewportAndPageNumber(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/model/Pagination;)Z

    move-result v2

    if-eqz v2, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private declared-synchronized logCache()V
    .locals 7

    monitor-enter p0

    :try_start_0
    const-string v0, "########Current Cache########"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    .line 197
    invoke-static {v0, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 199
    :try_start_1
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->cache:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;

    const-string v3, "%s%s_%s  -  %s"

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    .line 200
    invoke-virtual {v2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getPageInformation()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v5

    iget-object v6, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->pointer:Lde/telekom/epub/reader/model/Pagination;

    invoke-static {v5, v6}, Lde/telekom/epub/reader/model/Pagination;->hasSameViewportAndPageNumber(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/model/Pagination;)Z

    move-result v5

    if-eqz v5, :cond_0

    const-string v5, ">"

    goto :goto_1

    :cond_0
    const-string v5, ""

    :goto_1
    aput-object v5, v4, v1

    const/4 v5, 0x1

    invoke-virtual {v2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getPageInformation()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v6

    invoke-virtual {v6}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x2

    invoke-virtual {v2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getPageInformation()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v6

    invoke-virtual {v6}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x3

    invoke-virtual {v2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getPageInformation()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v4, v5

    invoke-static {v3, v4}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 213
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    const-string v0, "######### ######### #########"

    new-array v1, v1, [Ljava/lang/Object;

    .line 215
    invoke-static {v0, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 216
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method


# virtual methods
.method public add(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache$CacheIntegrityBrokenException;
        }
    .end annotation

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    .line 226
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

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "Trying to add %s_%s %s to cache"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 227
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->cache:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    if-gtz v0, :cond_0

    .line 230
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->pointer:Lde/telekom/epub/reader/model/Pagination;

    .line 231
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->cache:Ljava/util/ArrayDeque;

    new-instance v1, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;

    invoke-direct {v1, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;-><init>(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    return-void

    .line 228
    :cond_0
    new-instance p1, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache$CacheIntegrityBrokenException;

    const-string p2, "Adding to ordered cache while has cache entries breaks order"

    invoke-direct {p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache$CacheIntegrityBrokenException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addToEndOfCache(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    .line 42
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

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "add to End of Cache: %s_%s  -  %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 43
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->cache:Ljava/util/ArrayDeque;

    new-instance v1, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;

    invoke-direct {v1, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;-><init>(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 44
    invoke-direct {p0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->cleanup()V

    return-void
.end method

.method public addToStartOfCache(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    .line 48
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

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "add to Start of Cache: %s_%s  -  %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 49
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->cache:Ljava/util/ArrayDeque;

    new-instance v1, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;

    invoke-direct {v1, p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;-><init>(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->addFirst(Ljava/lang/Object;)V

    .line 50
    invoke-direct {p0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->cleanup()V

    return-void
.end method

.method public applyNewCacheSize(II)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache$ChangingCacheSizeFailedException;
        }
    .end annotation

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 90
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "cache size change requested to behind = %s and after = %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-lt p1, v2, :cond_1

    const/4 v0, 0x3

    if-lt p2, v0, :cond_0

    .line 97
    iput p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->pagesBehindPointer:I

    .line 98
    iput p2, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->pagesAfterPointer:I

    .line 99
    invoke-direct {p0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->cleanup()V

    return-void

    .line 95
    :cond_0
    new-instance p1, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache$ChangingCacheSizeFailedException;

    const-string p2, "Cant make cached pages after even smaller, would be below limit"

    invoke-direct {p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache$ChangingCacheSizeFailedException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 92
    :cond_1
    new-instance p1, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache$ChangingCacheSizeFailedException;

    const-string p2, "Cant make cached pages behind even smaller, would be below limit"

    invoke-direct {p1, p2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache$ChangingCacheSizeFailedException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public clear()V
    .locals 2

    .line 54
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->cache:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;

    .line 55
    invoke-virtual {v1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getRenderedPage()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_0

    .line 57
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->cache:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    return-void
.end method

.method public contains(II)Z
    .locals 3

    .line 29
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->cache:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;

    .line 30
    invoke-virtual {v1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getPageInformation()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v2

    if-ne v2, p2, :cond_0

    invoke-virtual {v1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getPageInformation()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    if-ne v1, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public get(II)Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;
    .locals 3

    .line 77
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->cache:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;

    .line 78
    invoke-virtual {v1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getPageInformation()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v2

    if-ne v2, p2, :cond_0

    invoke-virtual {v1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getPageInformation()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v2

    if-ne v2, p1, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public get(Lde/telekom/epub/reader/model/Pagination;)Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;
    .locals 1

    .line 69
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v0

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->get(II)Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;

    move-result-object p1

    return-object p1
.end method

.method public getCachePointer()Lde/telekom/epub/reader/model/Pagination;
    .locals 1

    .line 73
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->pointer:Lde/telekom/epub/reader/model/Pagination;

    return-object v0
.end method

.method public getLastCacheEntry()Lde/telekom/epub/reader/model/Pagination;
    .locals 1

    .line 86
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->cache:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->getLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;

    invoke-virtual {v0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getPageInformation()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v0

    return-object v0
.end method

.method public getNextCacheEntry()Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;
    .locals 1

    .line 107
    invoke-direct {p0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->getPageAfterCachePointer()Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;

    move-result-object v0

    return-object v0
.end method

.method public getOrderedCache()Ljava/util/ArrayDeque;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayDeque<",
            "Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;",
            ">;"
        }
    .end annotation

    .line 103
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->cache:Ljava/util/ArrayDeque;

    return-object v0
.end method

.method public getPageCountAfterPointer()I
    .locals 4

    .line 187
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->cache:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;

    .line 188
    invoke-virtual {v2}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;->getPageInformation()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->pointer:Lde/telekom/epub/reader/model/Pagination;

    invoke-static {v2, v3}, Lde/telekom/epub/reader/model/Pagination;->hasSameViewportAndPageNumber(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/model/Pagination;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 189
    iget-object v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->cache:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    add-int/lit8 v1, v1, 0x1

    sub-int/2addr v0, v1

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public getPagesAfterPointer()I
    .locals 1

    .line 65
    iget v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->pagesAfterPointer:I

    return v0
.end method

.method public getPagesBehindPointer()I
    .locals 1

    .line 61
    iget v0, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->pagesBehindPointer:I

    return v0
.end method

.method public getPreviousCacheEntry()Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;
    .locals 1

    .line 111
    invoke-direct {p0}, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->getPageBeforeCachePointer()Lde/telekom/epub/reader/cache/cache_implementation/defaulty/CacheEntry;

    move-result-object v0

    return-object v0
.end method

.method public updatePointerPosition(Lde/telekom/epub/reader/model/Pagination;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lde/telekom/epub/reader/cache/cache_implementation/defaulty/Cache;->pointer:Lde/telekom/epub/reader/model/Pagination;

    return-void
.end method
