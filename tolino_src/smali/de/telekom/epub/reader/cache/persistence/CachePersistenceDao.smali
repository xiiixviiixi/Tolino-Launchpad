.class public interface abstract Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao;
.super Ljava/lang/Object;
.source "CachePersistenceDao.java"


# virtual methods
.method public varargs abstract deleteAll([Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)Lio/reactivex/rxjava3/core/Maybe;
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
.end method

.method public abstract deleteDeprecatedCache(J)Lio/reactivex/rxjava3/core/Maybe;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Lio/reactivex/rxjava3/core/Maybe<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end method

.method public abstract deleteOneItem(Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)Lio/reactivex/rxjava3/core/Maybe;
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
.end method

.method public varargs abstract insertAll([Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)Lio/reactivex/rxjava3/core/Maybe;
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
.end method

.method public abstract insertOneItem(Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)Lio/reactivex/rxjava3/core/Maybe;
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
.end method

.method public abstract loadByBookId(J)Lio/reactivex/rxjava3/core/Maybe;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Lio/reactivex/rxjava3/core/Maybe<",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;",
            ">;>;"
        }
    .end annotation
.end method

.method public varargs abstract updateAll([Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)Lio/reactivex/rxjava3/core/Maybe;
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
.end method

.method public abstract updateOneItem(Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)Lio/reactivex/rxjava3/core/Maybe;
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
.end method
