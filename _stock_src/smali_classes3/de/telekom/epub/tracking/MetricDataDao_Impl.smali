.class public final Lde/telekom/epub/tracking/MetricDataDao_Impl;
.super Ljava/lang/Object;
.source "MetricDataDao_Impl.java"

# interfaces
.implements Lde/telekom/epub/tracking/MetricDataDao;


# instance fields
.field private final __db:Landroidx/room/RoomDatabase;

.field private final __insertionAdapterOfMetricData:Landroidx/room/EntityInsertionAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityInsertionAdapter<",
            "Lde/telekom/epub/tracking/MetricData;",
            ">;"
        }
    .end annotation
.end field

.field private final __preparedStmtOfClearTable:Landroidx/room/SharedSQLiteStatement;

.field private final __preparedStmtOfClearTableRange:Landroidx/room/SharedSQLiteStatement;

.field private final __preparedStmtOfDeleteMetricById:Landroidx/room/SharedSQLiteStatement;


# direct methods
.method public constructor <init>(Landroidx/room/RoomDatabase;)V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl;->__db:Landroidx/room/RoomDatabase;

    .line 39
    new-instance v0, Lde/telekom/epub/tracking/MetricDataDao_Impl$1;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/tracking/MetricDataDao_Impl$1;-><init>(Lde/telekom/epub/tracking/MetricDataDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl;->__insertionAdapterOfMetricData:Landroidx/room/EntityInsertionAdapter;

    .line 71
    new-instance v0, Lde/telekom/epub/tracking/MetricDataDao_Impl$2;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/tracking/MetricDataDao_Impl$2;-><init>(Lde/telekom/epub/tracking/MetricDataDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl;->__preparedStmtOfDeleteMetricById:Landroidx/room/SharedSQLiteStatement;

    .line 78
    new-instance v0, Lde/telekom/epub/tracking/MetricDataDao_Impl$3;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/tracking/MetricDataDao_Impl$3;-><init>(Lde/telekom/epub/tracking/MetricDataDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl;->__preparedStmtOfClearTableRange:Landroidx/room/SharedSQLiteStatement;

    .line 85
    new-instance v0, Lde/telekom/epub/tracking/MetricDataDao_Impl$4;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/tracking/MetricDataDao_Impl$4;-><init>(Lde/telekom/epub/tracking/MetricDataDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl;->__preparedStmtOfClearTable:Landroidx/room/SharedSQLiteStatement;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/tracking/MetricDataDao_Impl;)Landroidx/room/RoomDatabase;
    .locals 0

    .line 26
    iget-object p0, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl;->__db:Landroidx/room/RoomDatabase;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/tracking/MetricDataDao_Impl;)Landroidx/room/EntityInsertionAdapter;
    .locals 0

    .line 26
    iget-object p0, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl;->__insertionAdapterOfMetricData:Landroidx/room/EntityInsertionAdapter;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/tracking/MetricDataDao_Impl;)Landroidx/room/SharedSQLiteStatement;
    .locals 0

    .line 26
    iget-object p0, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl;->__preparedStmtOfDeleteMetricById:Landroidx/room/SharedSQLiteStatement;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/tracking/MetricDataDao_Impl;)Landroidx/room/SharedSQLiteStatement;
    .locals 0

    .line 26
    iget-object p0, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl;->__preparedStmtOfClearTableRange:Landroidx/room/SharedSQLiteStatement;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/tracking/MetricDataDao_Impl;)Landroidx/room/SharedSQLiteStatement;
    .locals 0

    .line 26
    iget-object p0, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl;->__preparedStmtOfClearTable:Landroidx/room/SharedSQLiteStatement;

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

    .line 328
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

    .line 178
    new-instance v0, Lde/telekom/epub/tracking/MetricDataDao_Impl$9;

    invoke-direct {v0, p0}, Lde/telekom/epub/tracking/MetricDataDao_Impl$9;-><init>(Lde/telekom/epub/tracking/MetricDataDao_Impl;)V

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Maybe;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object v0

    return-object v0
.end method

.method public clearTableRange(JJ)Lio/reactivex/rxjava3/core/Maybe;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ)",
            "Lio/reactivex/rxjava3/core/Maybe<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 155
    new-instance v6, Lde/telekom/epub/tracking/MetricDataDao_Impl$8;

    move-object v0, v6

    move-object v1, p0

    move-wide v2, p1

    move-wide v4, p3

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/tracking/MetricDataDao_Impl$8;-><init>(Lde/telekom/epub/tracking/MetricDataDao_Impl;JJ)V

    invoke-static {v6}, Lio/reactivex/rxjava3/core/Maybe;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p1

    return-object p1
.end method

.method public deleteMetricById(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Maybe;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/rxjava3/core/Maybe<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 130
    new-instance v0, Lde/telekom/epub/tracking/MetricDataDao_Impl$7;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/tracking/MetricDataDao_Impl$7;-><init>(Lde/telekom/epub/tracking/MetricDataDao_Impl;Ljava/lang/String;)V

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Maybe;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p1

    return-object p1
.end method

.method public getAllMetrics()Lio/reactivex/rxjava3/core/Maybe;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/rxjava3/core/Maybe<",
            "Ljava/util/List<",
            "Lde/telekom/epub/tracking/MetricData;",
            ">;>;"
        }
    .end annotation

    const-string v0, "SELECT * FROM MetricData ORDER BY id ASC"

    const/4 v1, 0x0

    .line 267
    invoke-static {v0, v1}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v0

    .line 268
    new-instance v1, Lde/telekom/epub/tracking/MetricDataDao_Impl$11;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/tracking/MetricDataDao_Impl$11;-><init>(Lde/telekom/epub/tracking/MetricDataDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {v1}, Lio/reactivex/rxjava3/core/Maybe;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object v0

    return-object v0
.end method

.method public getMetricById(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Maybe;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/rxjava3/core/Maybe<",
            "Lde/telekom/epub/tracking/MetricData;",
            ">;"
        }
    .end annotation

    const-string v0, "SELECT * FROM MetricData WHERE id = (?)"

    const/4 v1, 0x1

    .line 198
    invoke-static {v0, v1}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v0

    if-nez p1, :cond_0

    .line 201
    invoke-virtual {v0, v1}, Landroidx/room/RoomSQLiteQuery;->bindNull(I)V

    goto :goto_0

    .line 203
    :cond_0
    invoke-virtual {v0, v1, p1}, Landroidx/room/RoomSQLiteQuery;->bindString(ILjava/lang/String;)V

    .line 205
    :goto_0
    new-instance p1, Lde/telekom/epub/tracking/MetricDataDao_Impl$10;

    invoke-direct {p1, p0, v0}, Lde/telekom/epub/tracking/MetricDataDao_Impl$10;-><init>(Lde/telekom/epub/tracking/MetricDataDao_Impl;Landroidx/room/RoomSQLiteQuery;)V

    invoke-static {p1}, Lio/reactivex/rxjava3/core/Maybe;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p1

    return-object p1
.end method

.method public insert(Lde/telekom/epub/tracking/MetricData;)Lio/reactivex/rxjava3/core/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/tracking/MetricData;",
            ")",
            "Lio/reactivex/rxjava3/core/Single<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 96
    new-instance v0, Lde/telekom/epub/tracking/MetricDataDao_Impl$5;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/tracking/MetricDataDao_Impl$5;-><init>(Lde/telekom/epub/tracking/MetricDataDao_Impl;Lde/telekom/epub/tracking/MetricData;)V

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Single;

    move-result-object p1

    return-object p1
.end method

.method public insertAll(Ljava/util/List;)Lio/reactivex/rxjava3/core/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/tracking/MetricData;",
            ">;)",
            "Lio/reactivex/rxjava3/core/Single<",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation

    .line 113
    new-instance v0, Lde/telekom/epub/tracking/MetricDataDao_Impl$6;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/tracking/MetricDataDao_Impl$6;-><init>(Lde/telekom/epub/tracking/MetricDataDao_Impl;Ljava/util/List;)V

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Single;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Single;

    move-result-object p1

    return-object p1
.end method
