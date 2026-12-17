.class public final Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;
.super Ljava/lang/Object;
.source "FamilyMembersDao_Impl.java"

# interfaces
.implements Lde/telekom/epub/familysharing/FamilyMembersDao;


# instance fields
.field private final __db:Landroidx/room/RoomDatabase;

.field private final __insertionAdapterOfMemberData:Landroidx/room/EntityInsertionAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityInsertionAdapter<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;"
        }
    .end annotation
.end field

.field private final __preparedStmtOfDeleteAll:Landroidx/room/SharedSQLiteStatement;

.field private final __preparedStmtOfDeleteMemberById:Landroidx/room/SharedSQLiteStatement;

.field private final __updateAdapterOfMemberData:Landroidx/room/EntityDeletionOrUpdateAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityDeletionOrUpdateAdapter<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroidx/room/RoomDatabase;)V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    .line 35
    new-instance v0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl$1;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl$1;-><init>(Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__insertionAdapterOfMemberData:Landroidx/room/EntityInsertionAdapter;

    .line 55
    new-instance v0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl$2;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl$2;-><init>(Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__updateAdapterOfMemberData:Landroidx/room/EntityDeletionOrUpdateAdapter;

    .line 80
    new-instance v0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl$3;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl$3;-><init>(Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__preparedStmtOfDeleteMemberById:Landroidx/room/SharedSQLiteStatement;

    .line 87
    new-instance v0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl$4;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl$4;-><init>(Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;Landroidx/room/RoomDatabase;)V

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__preparedStmtOfDeleteAll:Landroidx/room/SharedSQLiteStatement;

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

    .line 213
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public deleteAll()V
    .locals 3

    .line 166
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 167
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__preparedStmtOfDeleteAll:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v0}, Landroidx/room/SharedSQLiteStatement;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;

    move-result-object v0

    .line 168
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 170
    :try_start_0
    invoke-interface {v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->executeUpdateDelete()I

    .line 171
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 173
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 174
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__preparedStmtOfDeleteAll:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v1, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    return-void

    :catchall_0
    move-exception v1

    .line 173
    iget-object v2, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 174
    iget-object v2, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__preparedStmtOfDeleteAll:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v2, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 175
    throw v1
.end method

.method public deleteMemberById(Ljava/lang/String;)V
    .locals 2

    .line 146
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 147
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__preparedStmtOfDeleteMemberById:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v0}, Landroidx/room/SharedSQLiteStatement;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;

    move-result-object v0

    const/4 v1, 0x1

    if-nez p1, :cond_0

    .line 150
    invoke-interface {v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_0

    .line 152
    :cond_0
    invoke-interface {v0, v1, p1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 154
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 156
    :try_start_0
    invoke-interface {v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->executeUpdateDelete()I

    .line 157
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 159
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 160
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__preparedStmtOfDeleteMemberById:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {p1, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    return-void

    :catchall_0
    move-exception p1

    .line 159
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v1}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 160
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__preparedStmtOfDeleteMemberById:Landroidx/room/SharedSQLiteStatement;

    invoke-virtual {v1, v0}, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V

    .line 161
    throw p1
.end method

.method public getAllMembers()Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;"
        }
    .end annotation

    const-string v0, "SELECT * FROM family_members"

    const/4 v1, 0x0

    .line 181
    invoke-static {v0, v1}, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;

    move-result-object v0

    .line 182
    iget-object v2, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v2}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 183
    iget-object v2, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const/4 v3, 0x0

    invoke-static {v2, v0, v1, v3}, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v1

    :try_start_0
    const-string v2, "id"

    .line 185
    invoke-static {v1, v2}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    const-string v4, "name"

    .line 186
    invoke-static {v1, v4}, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    .line 187
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 188
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 191
    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v6

    if-eqz v6, :cond_0

    move-object v6, v3

    goto :goto_1

    .line 194
    :cond_0
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 197
    :goto_1
    invoke-interface {v1, v4}, Landroid/database/Cursor;->isNull(I)Z

    move-result v7

    if-eqz v7, :cond_1

    move-object v7, v3

    goto :goto_2

    .line 200
    :cond_1
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 202
    :goto_2
    new-instance v8, Lde/telekom/epub/business/models/familysharing/MemberData;

    invoke-direct {v8, v6, v7}, Lde/telekom/epub/business/models/familysharing/MemberData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 203
    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 207
    :cond_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 208
    invoke-virtual {v0}, Landroidx/room/RoomSQLiteQuery;->release()V

    return-object v5

    :catchall_0
    move-exception v2

    .line 207
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 208
    invoke-virtual {v0}, Landroidx/room/RoomSQLiteQuery;->release()V

    .line 209
    goto :goto_4

    :goto_3
    throw v2

    :goto_4
    goto :goto_3
.end method

.method public insertAll(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;)V"
        }
    .end annotation

    .line 110
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 111
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 113
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__insertionAdapterOfMemberData:Landroidx/room/EntityInsertionAdapter;

    invoke-virtual {v0, p1}, Landroidx/room/EntityInsertionAdapter;->insert(Ljava/lang/Iterable;)V

    .line 114
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 116
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->endTransaction()V

    return-void

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 117
    throw p1
.end method

.method public insertOneItem(Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 1

    .line 98
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 99
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 101
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__insertionAdapterOfMemberData:Landroidx/room/EntityInsertionAdapter;

    invoke-virtual {v0, p1}, Landroidx/room/EntityInsertionAdapter;->insert(Ljava/lang/Object;)V

    .line 102
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 104
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->endTransaction()V

    return-void

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 105
    throw p1
.end method

.method public updateAll(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;)V"
        }
    .end annotation

    .line 134
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 135
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 137
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__updateAdapterOfMemberData:Landroidx/room/EntityDeletionOrUpdateAdapter;

    invoke-virtual {v0, p1}, Landroidx/room/EntityDeletionOrUpdateAdapter;->handleMultiple(Ljava/lang/Iterable;)I

    .line 138
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 140
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->endTransaction()V

    return-void

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 141
    throw p1
.end method

.method public updateOneItem(Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 1

    .line 122
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V

    .line 123
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->beginTransaction()V

    .line 125
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__updateAdapterOfMemberData:Landroidx/room/EntityDeletionOrUpdateAdapter;

    invoke-virtual {v0, p1}, Landroidx/room/EntityDeletionOrUpdateAdapter;->handle(Ljava/lang/Object;)I

    .line 126
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 128
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {p1}, Landroidx/room/RoomDatabase;->endTransaction()V

    return-void

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilyMembersDao_Impl;->__db:Landroidx/room/RoomDatabase;

    invoke-virtual {v0}, Landroidx/room/RoomDatabase;->endTransaction()V

    .line 129
    throw p1
.end method
