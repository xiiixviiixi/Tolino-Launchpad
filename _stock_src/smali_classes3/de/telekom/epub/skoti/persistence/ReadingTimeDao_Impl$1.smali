.class Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$1;
.super Landroidx/room/EntityInsertionAdapter;
.source "ReadingTimeDao_Impl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/room/EntityInsertionAdapter<",
        "Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;


# direct methods
.method constructor <init>(Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;Landroidx/room/RoomDatabase;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$1;->this$0:Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl;

    invoke-direct {p0, p2}, Landroidx/room/EntityInsertionAdapter;-><init>(Landroidx/room/RoomDatabase;)V

    return-void
.end method


# virtual methods
.method public bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;)V
    .locals 3

    .line 43
    invoke-virtual {p2}, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->getTolinoBookshelfId()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 44
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_0

    .line 46
    :cond_0
    invoke-virtual {p2}, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->getTolinoBookshelfId()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 48
    :goto_0
    invoke-virtual {p2}, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->getStableBookId()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    if-nez v0, :cond_1

    .line 49
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_1

    .line 51
    :cond_1
    invoke-virtual {p2}, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->getStableBookId()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    :goto_1
    const/4 v0, 0x3

    .line 53
    invoke-virtual {p2}, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->getJournalId()I

    move-result v1

    int-to-long v1, v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    const/4 v0, 0x4

    .line 54
    invoke-virtual {p2}, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->getStartingWord()I

    move-result v1

    int-to-long v1, v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    const/4 v0, 0x5

    .line 55
    invoke-virtual {p2}, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->getEndWord()I

    move-result v1

    int-to-long v1, v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    const/4 v0, 0x6

    .line 56
    invoke-virtual {p2}, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->getTimestampMillis()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    const/4 v0, 0x7

    .line 57
    invoke-virtual {p2}, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->getPercentage()F

    move-result p2

    float-to-double v1, p2

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindDouble(ID)V

    return-void
.end method

.method public bridge synthetic bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
    .locals 0

    .line 35
    check-cast p2, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao_Impl$1;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;)V

    return-void
.end method

.method public createQuery()Ljava/lang/String;
    .locals 1

    const-string v0, "INSERT OR ABORT INTO `ReadingTime` (`BOOKSHELF_ID`,`STABLE_BOOK_ID`,`JOURNAL_ID`,`START_WORD`,`END_WORD`,`TIMESTAMP`,`PERCENTAGE`) VALUES (?,?,nullif(?, 0),?,?,?,?)"

    return-object v0
.end method
