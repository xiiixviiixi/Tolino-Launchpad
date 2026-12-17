.class Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$3;
.super Landroidx/room/EntityDeletionOrUpdateAdapter;
.source "CachePersistenceDao_Impl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/room/EntityDeletionOrUpdateAdapter<",
        "Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;Landroidx/room/RoomDatabase;)V
    .locals 0

    .line 120
    iput-object p1, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$3;->this$0:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;

    invoke-direct {p0, p2}, Landroidx/room/EntityDeletionOrUpdateAdapter;-><init>(Landroidx/room/RoomDatabase;)V

    return-void
.end method


# virtual methods
.method public bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)V
    .locals 16

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    .line 128
    iget-wide v2, v1, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->bookId:J

    const/4 v4, 0x1

    invoke-interface {v0, v4, v2, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 129
    iget v2, v1, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->pageId:I

    int-to-long v2, v2

    const/4 v4, 0x2

    invoke-interface {v0, v4, v2, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 130
    iget-object v2, v1, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->pagePath:Ljava/lang/String;

    const/4 v3, 0x3

    if-nez v2, :cond_0

    .line 131
    invoke-interface {v0, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_0

    .line 133
    :cond_0
    iget-object v2, v1, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->pagePath:Ljava/lang/String;

    invoke-interface {v0, v3, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    :goto_0
    const/4 v2, 0x4

    .line 135
    iget-wide v3, v1, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->timeStamp:J

    invoke-interface {v0, v2, v3, v4}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 136
    iget-object v2, v1, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->page:Lde/telekom/epub/reader/model/Pagination;

    const/16 v3, 0x10

    const/16 v4, 0xf

    const/16 v5, 0xe

    const/16 v6, 0xd

    const/16 v7, 0xc

    const/16 v8, 0xb

    const/16 v9, 0xa

    const/16 v10, 0x9

    const/16 v11, 0x8

    const/4 v12, 0x7

    const/4 v13, 0x6

    const/4 v14, 0x5

    if-eqz v2, :cond_6

    .line 138
    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getCfi()Ljava/lang/String;

    move-result-object v15

    if-nez v15, :cond_1

    .line 139
    invoke-interface {v0, v14}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_1

    .line 141
    :cond_1
    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getCfi()Ljava/lang/String;

    move-result-object v15

    invoke-interface {v0, v14, v15}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 143
    :goto_1
    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getJsonCfi()Ljava/lang/String;

    move-result-object v14

    if-nez v14, :cond_2

    .line 144
    invoke-interface {v0, v13}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_2

    .line 146
    :cond_2
    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getJsonCfi()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v0, v13, v14}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 148
    :goto_2
    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_3

    .line 149
    invoke-interface {v0, v12}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_3

    .line 151
    :cond_3
    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v0, v12, v13}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 153
    :goto_3
    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getHref()Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_4

    .line 154
    invoke-interface {v0, v11}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_4

    .line 156
    :cond_4
    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getHref()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v0, v11, v12}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 158
    :goto_4
    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getIdRef()Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_5

    .line 159
    invoke-interface {v0, v10}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_5

    .line 161
    :cond_5
    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getIdRef()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v0, v10, v11}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 163
    :goto_5
    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getPageIndex()I

    move-result v10

    int-to-long v10, v10

    invoke-interface {v0, v9, v10, v11}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 164
    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v9

    int-to-long v9, v9

    invoke-interface {v0, v8, v9, v10}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 165
    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v8

    int-to-long v8, v8

    invoke-interface {v0, v7, v8, v9}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 166
    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getWordCountStart()I

    move-result v7

    int-to-long v7, v7

    invoke-interface {v0, v6, v7, v8}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 167
    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getWordCountEnd()I

    move-result v6

    int-to-long v6, v6

    invoke-interface {v0, v5, v6, v7}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 169
    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->isLastPageOfBook()Z

    move-result v5

    int-to-long v5, v5

    .line 170
    invoke-interface {v0, v4, v5, v6}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 171
    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getProgress()F

    move-result v2

    float-to-double v4, v2

    invoke-interface {v0, v3, v4, v5}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindDouble(ID)V

    goto :goto_6

    .line 173
    :cond_6
    invoke-interface {v0, v14}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    .line 174
    invoke-interface {v0, v13}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    .line 175
    invoke-interface {v0, v12}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    .line 176
    invoke-interface {v0, v11}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    .line 177
    invoke-interface {v0, v10}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    .line 178
    invoke-interface {v0, v9}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    .line 179
    invoke-interface {v0, v8}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    .line 180
    invoke-interface {v0, v7}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    .line 181
    invoke-interface {v0, v6}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    .line 182
    invoke-interface {v0, v5}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    .line 183
    invoke-interface {v0, v4}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    .line 184
    invoke-interface {v0, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    :goto_6
    const/16 v2, 0x11

    .line 186
    iget-wide v3, v1, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->bookId:J

    invoke-interface {v0, v2, v3, v4}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    const/16 v2, 0x12

    .line 187
    iget v1, v1, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->pageId:I

    int-to-long v3, v1

    invoke-interface {v0, v2, v3, v4}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    return-void
.end method

.method public bridge synthetic bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
    .locals 0

    .line 120
    check-cast p2, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$3;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)V

    return-void
.end method

.method public createQuery()Ljava/lang/String;
    .locals 1

    const-string v0, "UPDATE OR ABORT `readerPersistenceCache` SET `bookId` = ?,`pageNumber` = ?,`pagePath` = ?,`timeStamp` = ?,`cfi` = ?,`jsonCfi` = ?,`rmsdkCfi` = ?,`href` = ?,`idRef` = ?,`pageIndex` = ?,`currentPageNumber` = ?,`viewPort` = ?,`wordCountStart` = ?,`wordCountEnd` = ?,`isLastPageOfBook` = ?,`progress` = ? WHERE `bookId` = ? AND `pageNumber` = ?"

    return-object v0
.end method
