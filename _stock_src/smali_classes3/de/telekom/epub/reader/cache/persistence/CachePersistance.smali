.class public Lde/telekom/epub/reader/cache/persistence/CachePersistance;
.super Ljava/lang/Object;
.source "CachePersistance.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/cache/persistence/CachePersistance$ImageLoaderAsyncTask;,
        Lde/telekom/epub/reader/cache/persistence/CachePersistance$OnAddToCacheCallback;
    }
.end annotation


# static fields
.field private static final CACHE_LIFETIME_THRESHOLD_IN_DAYS:I = 0x7

.field private static cachePersistance:Lde/telekom/epub/reader/cache/persistence/CachePersistance;


# instance fields
.field private final CACHE_DIR_NAME:Ljava/lang/String;

.field private final TAG:Ljava/lang/String;

.field private applicationContext:Landroid/content/Context;

.field private cacheDao:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao;

.field private compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "reader_cache"

    .line 46
    iput-object v0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->CACHE_DIR_NAME:Ljava/lang/String;

    .line 47
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->TAG:Ljava/lang/String;

    .line 54
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getCachePersistenceDao()Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->cacheDao:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao;

    .line 55
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->applicationContext:Landroid/content/Context;

    return-void
.end method

.method private addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 235
    iget-object v0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 236
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 238
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method private deleteDeprecatedCacheFlow(I)Lio/reactivex/rxjava3/core/Observable;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 226
    iget-object v0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->TAG:Ljava/lang/String;

    const-string v1, "Cache: cleaning from from items that are older than 7 days..."

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-object v2, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    int-to-long v3, p1

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 228
    iget-object p1, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->cacheDao:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao;

    invoke-interface {p1, v0, v1}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao;->deleteDeprecatedCache(J)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/rxjava3/core/Maybe;->toObservable()Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/reader/cache/persistence/-$$Lambda$CachePersistance$zK-H2uN-B5T5ZqySB2AxufbwYYM;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/cache/persistence/-$$Lambda$CachePersistance$zK-H2uN-B5T5ZqySB2AxufbwYYM;-><init>(Lde/telekom/epub/reader/cache/persistence/CachePersistance;)V

    .line 229
    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/core/Observable;->doOnNext(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    return-object p1
.end method

.method public static getInstance(Landroid/content/Context;)Lde/telekom/epub/reader/cache/persistence/CachePersistance;
    .locals 1

    .line 59
    sget-object v0, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->cachePersistance:Lde/telekom/epub/reader/cache/persistence/CachePersistance;

    if-nez v0, :cond_0

    .line 60
    new-instance v0, Lde/telekom/epub/reader/cache/persistence/CachePersistance;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/cache/persistence/CachePersistance;-><init>(Landroid/content/Context;)V

    sput-object v0, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->cachePersistance:Lde/telekom/epub/reader/cache/persistence/CachePersistance;

    .line 62
    :cond_0
    sget-object p0, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->cachePersistance:Lde/telekom/epub/reader/cache/persistence/CachePersistance;

    return-object p0
.end method

.method static synthetic lambda$getCache$3(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/cache/persistence/CachePersistance$OnAddToCacheCallback;Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 92
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "room -> %d cache items retrieved from db!"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 93
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 96
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;

    .line 97
    iget-object v5, v4, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->page:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v5}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v5

    invoke-virtual {p0}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v6

    if-ne v5, v6, :cond_0

    .line 98
    iget-object v2, v4, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->page:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 99
    iget-object v2, v4, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->pagePath:Ljava/lang/String;

    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 100
    iget-object v5, v4, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->page:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v5}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v5

    iget-object v4, v4, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->page:Lde/telekom/epub/reader/model/Pagination;

    invoke-interface {p1, v5, v4, v2}, Lde/telekom/epub/reader/cache/persistence/CachePersistance$OnAddToCacheCallback;->onNewCacheItemFromSdCard(ILde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    .line 106
    :cond_1
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;

    .line 107
    iget-object v5, v4, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->page:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v5}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v5

    invoke-virtual {p0}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v6

    add-int/2addr v6, v0

    if-ne v5, v6, :cond_2

    .line 108
    iget-object v2, v4, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->page:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 109
    new-instance v2, Lde/telekom/epub/reader/cache/persistence/CachePersistance$ImageLoaderAsyncTask;

    invoke-direct {v2, p1}, Lde/telekom/epub/reader/cache/persistence/CachePersistance$ImageLoaderAsyncTask;-><init>(Lde/telekom/epub/reader/cache/persistence/CachePersistance$OnAddToCacheCallback;)V

    new-array v5, v0, [Landroid/util/Pair;

    new-instance v6, Landroid/util/Pair;

    iget-object v7, v4, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->page:Lde/telekom/epub/reader/model/Pagination;

    iget-object v4, v4, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->pagePath:Ljava/lang/String;

    invoke-direct {v6, v7, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v6, v5, v3

    invoke-virtual {v2, v5}, Lde/telekom/epub/reader/cache/persistence/CachePersistance$ImageLoaderAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 115
    :cond_3
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;

    .line 116
    iget-object v5, v4, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->page:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v5}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v5

    invoke-virtual {p0}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v6

    sub-int/2addr v6, v0

    if-ne v5, v6, :cond_4

    .line 117
    iget-object p0, v4, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->page:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {p0}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 118
    new-instance p0, Lde/telekom/epub/reader/cache/persistence/CachePersistance$ImageLoaderAsyncTask;

    invoke-direct {p0, p1}, Lde/telekom/epub/reader/cache/persistence/CachePersistance$ImageLoaderAsyncTask;-><init>(Lde/telekom/epub/reader/cache/persistence/CachePersistance$OnAddToCacheCallback;)V

    new-array v2, v0, [Landroid/util/Pair;

    new-instance v5, Landroid/util/Pair;

    iget-object v6, v4, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->page:Lde/telekom/epub/reader/model/Pagination;

    iget-object v4, v4, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->pagePath:Ljava/lang/String;

    invoke-direct {v5, v6, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v5, v2, v3

    invoke-virtual {p0, v2}, Lde/telekom/epub/reader/cache/persistence/CachePersistance$ImageLoaderAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 123
    :cond_5
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;

    .line 124
    iget-object v2, p2, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->page:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 125
    new-instance v2, Lde/telekom/epub/reader/cache/persistence/CachePersistance$ImageLoaderAsyncTask;

    invoke-direct {v2, p1}, Lde/telekom/epub/reader/cache/persistence/CachePersistance$ImageLoaderAsyncTask;-><init>(Lde/telekom/epub/reader/cache/persistence/CachePersistance$OnAddToCacheCallback;)V

    new-array v4, v0, [Landroid/util/Pair;

    new-instance v5, Landroid/util/Pair;

    iget-object v6, p2, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->page:Lde/telekom/epub/reader/model/Pagination;

    iget-object p2, p2, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->pagePath:Ljava/lang/String;

    invoke-direct {v5, v6, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v5, v4, v3

    invoke-virtual {v2, v4}, Lde/telekom/epub/reader/cache/persistence/CachePersistance$ImageLoaderAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    :cond_7
    return-void
.end method

.method private synthetic lambda$saveCache$0(Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)Lio/reactivex/rxjava3/core/Maybe;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->cacheDao:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao;

    invoke-interface {v0, p1}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao;->deleteOneItem(Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p1

    return-object p1
.end method

.method private synthetic lambda$saveCache$1(JLandroid/util/Pair;)Lio/reactivex/rxjava3/core/Maybe;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->cacheDao:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao;

    new-instance v7, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;

    iget-object v1, p3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v4

    iget-object v1, p3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    iget-object v2, p3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Landroid/graphics/Bitmap;

    invoke-direct {p0, p1, p2, v1, v2}, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->saveImage(JILandroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object v5

    iget-object p3, p3, Landroid/util/Pair;->first:Ljava/lang/Object;

    move-object v6, p3

    check-cast v6, Lde/telekom/epub/reader/model/Pagination;

    move-object v1, v7

    move-wide v2, p1

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;-><init>(JILjava/lang/String;Lde/telekom/epub/reader/model/Pagination;)V

    invoke-interface {v0, v7}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao;->insertOneItem(Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p1

    return-object p1
.end method

.method private static synthetic lambda$saveCache$2(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Object;

    const-string v0, "room -> saveCache operations finished!"

    .line 83
    invoke-static {v0, p0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private saveImage(JILandroid/graphics/Bitmap;)Ljava/lang/String;
    .locals 4

    .line 133
    new-instance v0, Landroid/content/ContextWrapper;

    iget-object v1, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->applicationContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V

    const-string v1, "reader_cache"

    const/4 v2, 0x0

    .line 134
    invoke-virtual {v0, v1, v2}, Landroid/content/ContextWrapper;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v0

    .line 135
    new-instance v1, Ljava/io/File;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 136
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_0

    .line 137
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 139
    :cond_0
    new-instance p1, Ljava/io/File;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ".jpg"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, v1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 143
    :try_start_0
    new-instance p3, Ljava/io/FileOutputStream;

    invoke-direct {p3, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 144
    :try_start_1
    sget-object p2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v0, 0x64

    invoke-virtual {p4, p2, v0, p3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 149
    :try_start_2
    invoke-virtual {p3}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    :catch_0
    move-exception p2

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_1
    move-exception p3

    move-object v3, p3

    move-object p3, p2

    move-object p2, v3

    .line 146
    :goto_0
    :try_start_3
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 149
    :try_start_4
    invoke-virtual {p3}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_1

    :catch_2
    move-exception p2

    .line 151
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    .line 154
    :goto_1
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :catchall_1
    move-exception p1

    move-object p2, p3

    .line 149
    :goto_2
    :try_start_5
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_3

    :catch_3
    move-exception p2

    .line 151
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    .line 153
    :goto_3
    throw p1
.end method


# virtual methods
.method public disposeAll()V
    .locals 1

    .line 243
    iget-object v0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 244
    iget-object v0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    :cond_0
    return-void
.end method

.method public getCache(JLde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/cache/persistence/CachePersistance$OnAddToCacheCallback;)V
    .locals 1

    .line 89
    iget-object v0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->cacheDao:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao;

    invoke-interface {v0, p1, p2}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao;->loadByBookId(J)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p1

    .line 90
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/reactivex/rxjava3/core/Maybe;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p1

    new-instance p2, Lde/telekom/epub/reader/cache/persistence/-$$Lambda$CachePersistance$3zXDZpEZCnMMKUsMTS8MIcVePhQ;

    invoke-direct {p2, p3, p4}, Lde/telekom/epub/reader/cache/persistence/-$$Lambda$CachePersistance$3zXDZpEZCnMMKUsMTS8MIcVePhQ;-><init>(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/cache/persistence/CachePersistance$OnAddToCacheCallback;)V

    sget-object p3, Lde/telekom/epub/reader/cache/persistence/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;->INSTANCE:Lde/telekom/epub/reader/cache/persistence/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;

    .line 91
    invoke-virtual {p1, p2, p3}, Lio/reactivex/rxjava3/core/Maybe;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 129
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method public getLastShownPageIndex(Ljava/util/List;I)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;I)I"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 169
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 170
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, p2, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public getLastShownPageKey(Ljava/util/List;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .line 158
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/Integer;

    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Integer;

    .line 159
    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 160
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x6

    if-ltz v1, :cond_0

    .line 161
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x6

    aget-object p1, v0, p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public isCachePersistenceAvailable(J)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public synthetic lambda$deleteDeprecatedCacheFlow$4$CachePersistance(Ljava/lang/Integer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 230
    iget-object v0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistance;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cache: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " have been deleted."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public saveCache(JLjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Lde/telekom/epub/reader/model/Pagination;",
            "Landroid/graphics/Bitmap;",
            ">;>;)V"
        }
    .end annotation

    return-void
.end method
