.class public interface abstract Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation;
.super Ljava/lang/Object;
.source "ICacheImplementation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;
    }
.end annotation


# virtual methods
.method public abstract addToCache(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
.end method

.method public abstract changeCacheBounds(II)V
.end method

.method public abstract finishCaching(Lde/telekom/epub/reader/ReaderPresenter$OnFinishedCleanup;)V
.end method

.method public abstract getCacheList()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Lde/telekom/epub/reader/model/Pagination;",
            "Landroid/graphics/Bitmap;",
            ">;>;"
        }
    .end annotation
.end method

.method public abstract getCachedPage(ILde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
.end method

.method public abstract getCachedPage(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
.end method

.method public abstract getNextCachedPage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
.end method

.method public abstract getPreviousCachedPage(Lde/telekom/epub/reader/paging_mode_manager/PagingModeManager$PagingUpdate;)V
.end method

.method public abstract invalidateCache(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/cache/cache_implementation/ICacheImplementation$OnCacheInvalidation;)V
.end method

.method public abstract isInCache(II)Z
.end method

.method public abstract isReady()Z
.end method
