.class Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$1;
.super Landroidx/room/EntityInsertionAdapter;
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
        "Landroidx/room/EntityInsertionAdapter<",
        "Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;Landroidx/room/RoomDatabase;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$1;->this$0:Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl;

    invoke-direct {p0, p2}, Landroidx/room/EntityInsertionAdapter;-><init>(Landroidx/room/RoomDatabase;)V

    return-void
.end method


# virtual methods
.method public bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)V
    .locals 13

    .line 48
    iget-wide v0, p2, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->bookId:J

    const/4 v2, 0x1

    invoke-interface {p1, v2, v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 49
    iget v0, p2, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->pageId:I

    int-to-long v0, v0

    const/4 v2, 0x2

    invoke-interface {p1, v2, v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 50
    iget-object v0, p2, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->pagePath:Ljava/lang/String;

    const/4 v1, 0x3

    if-nez v0, :cond_0

    .line 51
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_0

    .line 53
    :cond_0
    iget-object v0, p2, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->pagePath:Ljava/lang/String;

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    :goto_0
    const/4 v0, 0x4

    .line 55
    iget-wide v1, p2, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->timeStamp:J

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 56
    iget-object p2, p2, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;->page:Lde/telekom/epub/reader/model/Pagination;

    const/16 v0, 0x10

    const/16 v1, 0xf

    const/16 v2, 0xe

    const/16 v3, 0xd

    const/16 v4, 0xc

    const/16 v5, 0xb

    const/16 v6, 0xa

    const/16 v7, 0x9

    const/16 v8, 0x8

    const/4 v9, 0x7

    const/4 v10, 0x6

    const/4 v11, 0x5

    if-eqz p2, :cond_6

    .line 58
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getCfi()Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_1

    .line 59
    invoke-interface {p1, v11}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_1

    .line 61
    :cond_1
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getCfi()Ljava/lang/String;

    move-result-object v12

    invoke-interface {p1, v11, v12}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 63
    :goto_1
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getJsonCfi()Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_2

    .line 64
    invoke-interface {p1, v10}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_2

    .line 66
    :cond_2
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getJsonCfi()Ljava/lang/String;

    move-result-object v11

    invoke-interface {p1, v10, v11}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 68
    :goto_2
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_3

    .line 69
    invoke-interface {p1, v9}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_3

    .line 71
    :cond_3
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object v10

    invoke-interface {p1, v9, v10}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 73
    :goto_3
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getHref()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_4

    .line 74
    invoke-interface {p1, v8}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_4

    .line 76
    :cond_4
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getHref()Ljava/lang/String;

    move-result-object v9

    invoke-interface {p1, v8, v9}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 78
    :goto_4
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getIdRef()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_5

    .line 79
    invoke-interface {p1, v7}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_5

    .line 81
    :cond_5
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getIdRef()Ljava/lang/String;

    move-result-object v8

    invoke-interface {p1, v7, v8}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 83
    :goto_5
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getPageIndex()I

    move-result v7

    int-to-long v7, v7

    invoke-interface {p1, v6, v7, v8}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 84
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v6

    int-to-long v6, v6

    invoke-interface {p1, v5, v6, v7}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 85
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v5

    int-to-long v5, v5

    invoke-interface {p1, v4, v5, v6}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 86
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getWordCountStart()I

    move-result v4

    int-to-long v4, v4

    invoke-interface {p1, v3, v4, v5}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 87
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getWordCountEnd()I

    move-result v3

    int-to-long v3, v3

    invoke-interface {p1, v2, v3, v4}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 89
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->isLastPageOfBook()Z

    move-result v2

    int-to-long v2, v2

    .line 90
    invoke-interface {p1, v1, v2, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 91
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getProgress()F

    move-result p2

    float-to-double v1, p2

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindDouble(ID)V

    goto :goto_6

    .line 93
    :cond_6
    invoke-interface {p1, v11}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    .line 94
    invoke-interface {p1, v10}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    .line 95
    invoke-interface {p1, v9}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    .line 96
    invoke-interface {p1, v8}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    .line 97
    invoke-interface {p1, v7}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    .line 98
    invoke-interface {p1, v6}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    .line 99
    invoke-interface {p1, v5}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    .line 100
    invoke-interface {p1, v4}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    .line 101
    invoke-interface {p1, v3}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    .line 102
    invoke-interface {p1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    .line 103
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    .line 104
    invoke-interface {p1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    :goto_6
    return-void
.end method

.method public bridge synthetic bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
    .locals 0

    .line 40
    check-cast p2, Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao_Impl$1;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lde/telekom/epub/reader/cache/persistence/CachePersistenceModel;)V

    return-void
.end method

.method public createQuery()Ljava/lang/String;
    .locals 1

    const-string v0, "INSERT OR ABORT INTO `readerPersistenceCache` (`bookId`,`pageNumber`,`pagePath`,`timeStamp`,`cfi`,`jsonCfi`,`rmsdkCfi`,`href`,`idRef`,`pageIndex`,`currentPageNumber`,`viewPort`,`wordCountStart`,`wordCountEnd`,`isLastPageOfBook`,`progress`) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)"

    return-object v0
.end method
