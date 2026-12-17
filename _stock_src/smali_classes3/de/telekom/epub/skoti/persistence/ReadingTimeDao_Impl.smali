.class public final Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;
.super Ljava/lang/Object;
.source "ReadingTimeDao_Impl.java"

# interfaces
.implements Lde/telekom/epub/skoti/persistence/ReadingTimeDao;


# instance fields
.field private final __db:Landroidx/room/RoomDatabase;

.field private final __insertionAdapterOfReadingTime:Landroidx/room/EntityInsertionAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityInsertionAdapter<",
            "Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;",
            ">;"
        }
    .end annotation
.end field

.field private final __preparedStmtOfClearTable:Landroidx/room/SharedSQLiteStatement;


# direct methods
.method public constructor <init>(Landroidx/room/RoomDatabase;)V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;->__db:Landroidx/room/RoomDatabase;

    .line 35
    new-instance v0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$1;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$1;-><init>(Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;->__insertionAdapterOfReadingTime:Landroidx/room/EntityInsertionAdapter;

    .line 60
    new-instance v0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$2;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$2;-><init>(Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;->__preparedStmtOfClearTable:Landroidx/room/SharedSQLiteStatement;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;)Landroidx/room/RoomDatabase;
    .locals 0

    .line 26
    iget-object p0, p0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;->__db:Landroidx/room/RoomDatabase;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;)Landroidx/room/EntityInsertionAdapter;
    .locals 0

    .line 26
    iget-object p0, p0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;->__insertionAdapterOfReadingTime:Landroidx/room/EntityInsertionAdapter;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;)Landroidx/room/SharedSQLiteStatement;
    .locals 0

    .line 26
    iget-object p0, p0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;->__preparedStmtOfClearTable:Landroidx/room/SharedSQLiteStatement;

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

    .line 197
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public clearTable()Lio/reactivex/rxjava3/core/Maybe;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/rxjava3/core/Maybe<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 122
    new-instance v0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$6;

    invoke-direct {v0, p0}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$6;-><init>(Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;)V

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Maybe;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object v0

    return-object v0
.end method

.method public getAll()Lio/reactivex/rxjava3/core/Maybe;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/rxjava3/core/Maybe<",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;",
            ">;>;"
        }
    .end annotation

    const-string v0, "SELECT * FROM ReadingTime"

    const/4 v1, 0x0

    .line 142
    invoke-static {v0, v1}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v0

    .line 143
    new-instance v1, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$7;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$7;-><init>(Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {v1}, Lio/reactivex/rxjava3/core/Maybe;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object v0

    return-object v0
.end method

.method public insert(Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;)Lio/reactivex/rxjava3/core/Maybe;
    .locals 1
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

    .line 71
    new-instance v0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$3;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$3;-><init>(Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;)V

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Maybe;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p1

    return-object p1
.end method

.method public varargs insertAll([Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;)Lio/reactivex/rxjava3/core/Maybe;
    .locals 1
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

    .line 88
    new-instance v0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$4;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$4;-><init>(Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;[Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;)V

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Maybe;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p1

    return-object p1
.end method

.method public insertList(Ljava/util/List;)Lio/reactivex/rxjava3/core/Maybe;
    .locals 1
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

    .line 105
    new-instance v0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$5;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$5;-><init>(Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;Ljava/util/List;)V

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Maybe;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p1

    return-object p1
.end method
