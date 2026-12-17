.class public final Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;
.super Ljava/lang/Object;
.source "SkotiChapterDataDao_Impl.java"

# interfaces
.implements Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao;


# instance fields
.field private final __db:Landroidx/room/RoomDatabase;

.field private final __insertionAdapterOfSkotiChapterData:Landroidx/room/EntityInsertionAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityInsertionAdapter<",
            "Lde/telekom/epub/skoti/persistence/SkotiChapterData;",
            ">;"
        }
    .end annotation
.end field

.field private final __preparedStmtOfClearTable:Landroidx/room/SharedSQLiteStatement;

.field private final __preparedStmtOfDeleteAllChaptersForSkotiBook:Landroidx/room/SharedSQLiteStatement;


# direct methods
.method public constructor <init>(Landroidx/room/RoomDatabase;)V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->__db:Landroidx/room/RoomDatabase;

    .line 36
    new-instance v0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$1;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$1;-><init>(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->__insertionAdapterOfSkotiChapterData:Landroidx/room/EntityInsertionAdapter;

    .line 56
    new-instance v0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$2;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$2;-><init>(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->__preparedStmtOfClearTable:Landroidx/room/SharedSQLiteStatement;

    .line 63
    new-instance v0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$3;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$3;-><init>(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->__preparedStmtOfDeleteAllChaptersForSkotiBook:Landroidx/room/SharedSQLiteStatement;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;)Landroidx/room/RoomDatabase;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->__db:Landroidx/room/RoomDatabase;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;)Landroidx/room/EntityInsertionAdapter;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->__insertionAdapterOfSkotiChapterData:Landroidx/room/EntityInsertionAdapter;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;)Landroidx/room/SharedSQLiteStatement;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->__preparedStmtOfClearTable:Landroidx/room/SharedSQLiteStatement;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;)Landroidx/room/SharedSQLiteStatement;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->__preparedStmtOfDeleteAllChaptersForSkotiBook:Landroidx/room/SharedSQLiteStatement;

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

    .line 199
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

    .line 108
    new-instance v0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$6;

    invoke-direct {v0, p0}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$6;-><init>(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;)V

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Maybe;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object v0

    return-object v0
.end method

.method public deleteAllChaptersForSkotiBook(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Maybe;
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

    .line 127
    new-instance v0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$7;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$7;-><init>(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;Ljava/lang/String;)V

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Maybe;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p1

    return-object p1
.end method

.method public getAllChaptersForSkotiBook(Ljava/lang/String;)Ljava/util/List;
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/skoti/persistence/SkotiChapterData;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "SELECT * FROM SkotiChapterData WHERE STABLE_BOOK_ID = (?)"

    const/4 v3, 0x1

    .line 153
    invoke-static {v2, v3}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v2

    if-nez v0, :cond_0

    .line 156
    invoke-virtual {v2, v3}, Landroidx/room/RoomSQLiteQuery;->bindNull(I)V

    goto :goto_0

    .line 158
    :cond_0
    invoke-virtual {v2, v3, v0}, Landroidx/room/RoomSQLiteQuery;->bindString(ILjava/lang/String;)V

    .line 160
    :goto_0
    iget-object v0, v1, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 161
    iget-object v0, v1, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v0, v2, v3, v4}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v3

    :try_start_0
    const-string v0, "primaryKey"

    .line 163
    invoke-static {v3, v0}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    const-string v5, "STABLE_BOOK_ID"

    .line 164
    invoke-static {v3, v5}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    const-string v6, "CHAPTER_NO"

    .line 165
    invoke-static {v3, v6}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    const-string v7, "WORD_COUNT"

    .line 166
    invoke-static {v3, v7}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    const-string v8, "CHAR_LENGTH"

    .line 167
    invoke-static {v3, v8}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    const-string v9, "CHAR_POSITION"

    .line 168
    invoke-static {v3, v9}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    .line 169
    new-instance v10, Ljava/util/ArrayList;

    invoke-interface {v3}, Landroid/database/Cursor;->getCount()I

    move-result v11

    invoke-direct {v10, v11}, Ljava/util/ArrayList;-><init>(I)V

    .line 170
    :goto_1
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v11

    if-eqz v11, :cond_2

    .line 173
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v22

    .line 175
    invoke-interface {v3, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v11

    if-eqz v11, :cond_1

    move-object v13, v4

    goto :goto_2

    .line 178
    :cond_1
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    move-object v13, v11

    .line 181
    :goto_2
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    .line 183
    invoke-interface {v3, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v16

    .line 185
    invoke-interface {v3, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v18

    .line 187
    invoke-interface {v3, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v20

    .line 188
    new-instance v11, Lde/telekom/epub/skoti/persistence/SkotiChapterData;

    move-object v12, v11

    invoke-direct/range {v12 .. v22}, Lde/telekom/epub/skoti/persistence/SkotiChapterData;-><init>(Ljava/lang/String;JJJJI)V

    .line 189
    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 193
    :cond_2
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 194
    invoke-virtual {v2}, Landroidx/room/RoomSQLiteQuery;->release()V

    return-object v10

    :catchall_0
    move-exception v0

    .line 193
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 194
    invoke-virtual {v2}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 195
    goto :goto_4

    :goto_3
    throw v0

    :goto_4
    goto :goto_3
.end method

.method public insert(Lde/telekom/epub/skoti/persistence/SkotiChapterData;)Lio/reactivex/rxjava3/core/Maybe;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/skoti/persistence/SkotiChapterData;",
            ")",
            "Lio/reactivex/rxjava3/core/Maybe<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 74
    new-instance v0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$4;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$4;-><init>(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;Lde/telekom/epub/skoti/persistence/SkotiChapterData;)V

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
            "Lde/telekom/epub/skoti/persistence/SkotiChapterData;",
            ">;)",
            "Lio/reactivex/rxjava3/core/Maybe<",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation

    .line 91
    new-instance v0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$5;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$5;-><init>(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;Ljava/util/List;)V

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Maybe;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p1

    return-object p1
.end method
