.class public final Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;
.super Ljava/lang/Object;
.source "LcpPassphraseDao_Impl.java"

# interfaces
.implements Lde/telekom/epub/reader/model/LcpPassphraseDao;


# instance fields
.field private final __db:Landroidx/room/RoomDatabase;

.field private final __insertionAdapterOfLcpPassphrase:Landroidx/room/EntityInsertionAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityInsertionAdapter<",
            "Lde/telekom/epub/reader/model/LcpPassphrase;",
            ">;"
        }
    .end annotation
.end field

.field private final __preparedStmtOfClearTable:Landroidx/room/SharedSQLiteStatement;


# direct methods
.method public constructor <init>(Landroidx/room/RoomDatabase;)V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;->__db:Landroidx/room/RoomDatabase;

    .line 29
    new-instance v0, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl$1;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl$1;-><init>(Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;->__insertionAdapterOfLcpPassphrase:Landroidx/room/EntityInsertionAdapter;

    .line 45
    new-instance v0, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl$2;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl$2;-><init>(Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;->__preparedStmtOfClearTable:Landroidx/room/SharedSQLiteStatement;

    return-void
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

    .line 112
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public clearTable()V
    .locals 3

    .line 68
    iget-object v0, p0, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 69
    iget-object v0, p0, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;->__preparedStmtOfClearTable:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v0}, Landroidx/room/SharedSQLiteStatement;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;

    move-result-object v0

    .line 70
    iget-object v1, p0, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 72
    :try_start_0
    invoke-interface {v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->executeUpdateDelete()I

    .line 73
    iget-object v1, p0, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 75
    iget-object v1, p0, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 76
    iget-object v1, p0, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;->__preparedStmtOfClearTable:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v1, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    return-void

    :catchall_0
    move-exception v1

    .line 75
    iget-object v2, p0, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 76
    iget-object v2, p0, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;->__preparedStmtOfClearTable:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v2, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 77
    throw v1
.end method

.method public getAll()Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/model/LcpPassphrase;",
            ">;"
        }
    .end annotation

    const-string v0, "SELECT * FROM LcpPassphrase"

    const/4 v1, 0x0

    .line 83
    invoke-static {v0, v1}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v0

    .line 84
    iget-object v2, p0, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 85
    iget-object v2, p0, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const/4 v3, 0x0

    invoke-static {v2, v0, v1, v3}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v1

    :try_start_0
    const-string v2, "CREATION_DATE"

    .line 87
    invoke-static {v1, v2}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    const-string v4, "HASH"

    .line 88
    invoke-static {v1, v4}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    .line 89
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 90
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 93
    invoke-interface {v1, v4}, Landroid/database/Cursor;->isNull(I)Z

    move-result v6

    if-eqz v6, :cond_0

    move-object v6, v3

    goto :goto_1

    .line 96
    :cond_0
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 98
    :goto_1
    new-instance v7, Lde/telekom/epub/reader/model/LcpPassphrase;

    invoke-direct {v7, v6}, Lde/telekom/epub/reader/model/LcpPassphrase;-><init>(Ljava/lang/String;)V

    .line 100
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    .line 101
    invoke-virtual {v7, v8, v9}, Lde/telekom/epub/reader/model/LcpPassphrase;->setDate(J)V

    .line 102
    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 106
    :cond_1
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 107
    invoke-virtual {v0}, Landroidx/room/RoomSQLiteQuery;->release()V

    return-object v5

    :catchall_0
    move-exception v2

    .line 106
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 107
    invoke-virtual {v0}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 108
    goto :goto_3

    :goto_2
    throw v2

    :goto_3
    goto :goto_2
.end method

.method public insert(Lde/telekom/epub/reader/model/LcpPassphrase;)V
    .locals 1

    .line 56
    iget-object v0, p0, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 57
    iget-object v0, p0, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 59
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;->__insertionAdapterOfLcpPassphrase:Landroidx/room/EntityInsertionAdapter;

    invoke-virtual {v0, p1}, Landroidx/room/EntityInsertionAdapter;->insert(Ljava/lang/Object;)V

    .line 60
    iget-object p1, p0, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 62
    iget-object p1, p0, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->endTransaction()V

    return-void

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lde/telekom/epub/reader/model/LcpPassphraseDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 63
    throw p1
.end method
