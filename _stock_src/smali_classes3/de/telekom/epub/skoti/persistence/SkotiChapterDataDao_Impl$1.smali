.class Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$1;
.super Landroidx/room/EntityInsertionAdapter;
.source "SkotiChapterDataDao_Impl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/room/EntityInsertionAdapter<",
        "Lde/telekom/epub/skoti/persistence/SkotiChapterData;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;


# direct methods
.method constructor <init>(Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;Landroidx/room/RoomDatabase;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$1;->this$0:Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl;

    invoke-direct {p0, p2}, Landroidx/room/EntityInsertionAdapter;-><init>(Landroidx/room/RoomDatabase;)V

    return-void
.end method


# virtual methods
.method public bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lde/telekom/epub/skoti/persistence/SkotiChapterData;)V
    .locals 3

    .line 44
    invoke-virtual {p2}, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->getPrimaryKey()I

    move-result v0

    int-to-long v0, v0

    const/4 v2, 0x1

    invoke-interface {p1, v2, v0, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 45
    invoke-virtual {p2}, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->getStableBookID()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    if-nez v0, :cond_0

    .line 46
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_0

    .line 48
    :cond_0
    invoke-virtual {p2}, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->getStableBookID()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    :goto_0
    const/4 v0, 0x3

    .line 50
    invoke-virtual {p2}, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->getChapterNr()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    const/4 v0, 0x4

    .line 51
    invoke-virtual {p2}, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->getWordCount()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    const/4 v0, 0x5

    .line 52
    invoke-virtual {p2}, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->getCharLength()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    const/4 v0, 0x6

    .line 53
    invoke-virtual {p2}, Lde/telekom/epub/skoti/persistence/SkotiChapterData;->getCharPosition()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    return-void
.end method

.method public bridge synthetic bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
    .locals 0

    .line 36
    check-cast p2, Lde/telekom/epub/skoti/persistence/SkotiChapterData;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao_Impl$1;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lde/telekom/epub/skoti/persistence/SkotiChapterData;)V

    return-void
.end method

.method public createQuery()Ljava/lang/String;
    .locals 1

    const-string v0, "INSERT OR ABORT INTO `SkotiChapterData` (`primaryKey`,`STABLE_BOOK_ID`,`CHAPTER_NO`,`WORD_COUNT`,`CHAR_LENGTH`,`CHAR_POSITION`) VALUES (nullif(?, 0),?,?,?,?,?)"

    return-object v0
.end method
