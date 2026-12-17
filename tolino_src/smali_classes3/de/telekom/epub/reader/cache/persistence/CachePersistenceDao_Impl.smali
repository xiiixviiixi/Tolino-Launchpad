.class public final Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;
.super Ljava/lang/Object;
.source "CachePersistenceDao_Impl.java"

# interfaces
.implements Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao;


# instance fields
.field private final __db:Landroidx/room/RoomDatabase;

.field private final __deletionAdapterOfCachePersistenceModel:Landroidx/room/EntityDeletionOrUpdateAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityDeletionOrUpdateAdapter<",
            "Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;",
            ">;"
        }
    .end annotation
.end field

.field private final __insertionAdapterOfCachePersistenceModel:Landroidx/room/EntityInsertionAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityInsertionAdapter<",
            "Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;",
            ">;"
        }
    .end annotation
.end field

.field private final __preparedStmtOfDeleteDeprecatedCache:Landroidx/room/SharedSQLiteStatement;

.field private final __updateAdapterOfCachePersistenceModel:Landroidx/room/EntityDeletionOrUpdateAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityDeletionOrUpdateAdapter<",
            "Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroidx/room/RoomDatabase;)V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;->__db:Landroidx/room/RoomDatabase;

    .line 40
    new-instance v0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$1;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$1;-><init>(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;->__insertionAdapterOfCachePersistenceModel:Landroidx/room/EntityInsertionAdapter;

    .line 108
    new-instance v0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$2;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$2;-><init>(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;->__deletionAdapterOfCachePersistenceModel:Landroidx/room/EntityDeletionOrUpdateAdapter;

    .line 120
    new-instance v0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$3;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$3;-><init>(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;->__updateAdapterOfCachePersistenceModel:Landroidx/room/EntityDeletionOrUpdateAdapter;

    .line 190
    new-instance v0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$4;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$4;-><init>(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;->__preparedStmtOfDeleteDeprecatedCache:Landroidx/room/SharedSQLiteStatement;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;)Landroidx/room/RoomDatabase;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;->__db:Landroidx/room/RoomDatabase;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;)Landroidx/room/EntityInsertionAdapter;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;->__insertionAdapterOfCachePersistenceModel:Landroidx/room/EntityInsertionAdapter;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;)Landroidx/room/EntityDeletionOrUpdateAdapter;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;->__deletionAdapterOfCachePersistenceModel:Landroidx/room/EntityDeletionOrUpdateAdapter;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;)Landroidx/room/EntityDeletionOrUpdateAdapter;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;->__updateAdapterOfCachePersistenceModel:Landroidx/room/EntityDeletionOrUpdateAdapter;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;)Landroidx/room/SharedSQLiteStatement;
    .locals 0

    .line 27
    iget-object p0, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;->__preparedStmtOfDeleteDeprecatedCache:Landroidx/room/SharedSQLiteStatement;

    return-object p0
.end method

.method public static getRequiredConverters()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation

    .line 448
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public varargs deleteAll([Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)Lio/reactivex/rxjava3/core/Maybe;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;",
            ")",
            "Lio/reactivex/rxjava3/core/Maybe<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 253
    new-instance v0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$8;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$8;-><init>(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;[Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)V

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Maybe;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p1

    return-object p1
.end method

.method public deleteDeprecatedCache(J)Lio/reactivex/rxjava3/core/Maybe;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Lio/reactivex/rxjava3/core/Maybe<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 307
    new-instance v0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$11;

    invoke-direct {v0, p0, p1, p2}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$11;-><init>(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;J)V

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Maybe;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p1

    return-object p1
.end method

.method public deleteOneItem(Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)Lio/reactivex/rxjava3/core/Maybe;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;",
            ")",
            "Lio/reactivex/rxjava3/core/Maybe<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 235
    new-instance v0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$7;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$7;-><init>(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)V

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Maybe;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p1

    return-object p1
.end method

.method public varargs insertAll([Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)Lio/reactivex/rxjava3/core/Maybe;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;",
            ")",
            "Lio/reactivex/rxjava3/core/Maybe<",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation

    .line 218
    new-instance v0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$6;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$6;-><init>(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;[Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)V

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Maybe;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p1

    return-object p1
.end method

.method public insertOneItem(Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)Lio/reactivex/rxjava3/core/Maybe;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;",
            ")",
            "Lio/reactivex/rxjava3/core/Maybe<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 201
    new-instance v0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$5;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$5;-><init>(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)V

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Maybe;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p1

    return-object p1
.end method

.method public loadByBookId(J)Lio/reactivex/rxjava3/core/Maybe;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Lio/reactivex/rxjava3/core/Maybe<",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;",
            ">;>;"
        }
    .end annotation

    const-string v0, "SELECT * FROM readerPersistenceCache WHERE bookId LIKE ? ORDER BY pageNumber ASC"

    const/4 v1, 0x1

    .line 329
    invoke-static {v0, v1}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v0

    .line 331
    invoke-virtual {v0, v1, p1, p2}, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V

    .line 332
    new-instance p1, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$12;

    invoke-direct {p1, p0, v0}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$12;-><init>(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {p1}, Lio/reactivex/rxjava3/core/Maybe;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p1

    return-object p1
.end method

.method public varargs updateAll([Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)Lio/reactivex/rxjava3/core/Maybe;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;",
            ")",
            "Lio/reactivex/rxjava3/core/Maybe<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 289
    new-instance v0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$10;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$10;-><init>(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;[Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)V

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Maybe;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p1

    return-object p1
.end method

.method public updateOneItem(Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)Lio/reactivex/rxjava3/core/Maybe;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;",
            ")",
            "Lio/reactivex/rxjava3/core/Maybe<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 271
    new-instance v0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$9;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$9;-><init>(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)V

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Maybe;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p1

    return-object p1
.end method
