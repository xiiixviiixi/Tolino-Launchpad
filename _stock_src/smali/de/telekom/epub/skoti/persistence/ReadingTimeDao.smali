.class public interface abstract Lde/telekom/epub/skoti/persistence/ReadingTimeDao;
.super Ljava/lang/Object;
.source "ReadingTimeDao.java"


# virtual methods
.method public abstract clearTable()Lio/reactivex/rxjava3/core/Maybe;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/rxjava3/core/Maybe<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getAll()Lio/reactivex/rxjava3/core/Maybe;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/rxjava3/core/Maybe<",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;",
            ">;>;"
        }
    .end annotation
.end method

.method public abstract insert(Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;)Lio/reactivex/rxjava3/core/Maybe;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;",
            ")",
            "Lio/reactivex/rxjava3/core/Maybe<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end method

.method public varargs abstract insertAll([Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;)Lio/reactivex/rxjava3/core/Maybe;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;",
            ")",
            "Lio/reactivex/rxjava3/core/Maybe<",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end method

.method public abstract insertList(Ljava/util/List;)Lio/reactivex/rxjava3/core/Maybe;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;",
            ">;)",
            "Lio/reactivex/rxjava3/core/Maybe<",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end method
