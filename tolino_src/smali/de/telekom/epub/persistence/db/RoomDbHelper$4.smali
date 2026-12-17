.class final Lde/telekom/epub/persistence/db/RoomDbHelper$4;
.super Landroidx/room/RoomDatabase$Callback;
.source "RoomDbHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/persistence/db/RoomDbHelper;->tablesInitialization()Landroidx/room/RoomDatabase$Callback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 123
    invoke-direct {p0}, Landroidx/room/RoomDatabase$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
    .locals 3

    .line 126
    invoke-super {p0, p1}, Landroidx/room/RoomDatabase$Callback;->onCreate(Landroidx/sqlite/db/SupportSQLiteDatabase;)V

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "room -> Initialization"

    .line 127
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string/jumbo v0, "viewing-config"

    const-string v1, "ViewingConfig"

    const/4 v2, 0x1

    .line 129
    invoke-static {v0, p1, v1, v1, v2}, Lde/telekom/epub/persistence/db/RoomDbHelper;->access$000(Ljava/lang/String;Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v1

    .line 130
    invoke-static {v0, v1}, Lde/telekom/epub/persistence/db/RoomDbHelper;->access$100(Ljava/lang/String;Z)V

    const-string v0, "FAMILY_SHARING_DB_NAME"

    const-string v1, "family_members"

    .line 132
    invoke-static {v0, p1, v1, v1, v2}, Lde/telekom/epub/persistence/db/RoomDbHelper;->access$000(Ljava/lang/String;Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v1

    .line 133
    invoke-static {v0, v1}, Lde/telekom/epub/persistence/db/RoomDbHelper;->access$100(Ljava/lang/String;Z)V

    const-string v0, "READER_CACHE_DB_NAME"

    const-string v1, "readerPersistenceCache"

    .line 135
    invoke-static {v0, p1, v1, v1, v2}, Lde/telekom/epub/persistence/db/RoomDbHelper;->access$000(Ljava/lang/String;Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v1

    .line 136
    invoke-static {v0, v1}, Lde/telekom/epub/persistence/db/RoomDbHelper;->access$100(Ljava/lang/String;Z)V

    const-string v0, "SKOTI_CHAPTER_INFO_DB"

    const-string v1, "SkotiChapterData"

    .line 138
    invoke-static {v0, p1, v1, v1, v2}, Lde/telekom/epub/persistence/db/RoomDbHelper;->access$000(Ljava/lang/String;Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v1

    .line 139
    invoke-static {v0, v1}, Lde/telekom/epub/persistence/db/RoomDbHelper;->access$100(Ljava/lang/String;Z)V

    const-string v0, "READING_TIME_DB"

    const-string v1, "ReadingTime"

    .line 141
    invoke-static {v0, p1, v1, v1, v2}, Lde/telekom/epub/persistence/db/RoomDbHelper;->access$000(Ljava/lang/String;Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result p1

    .line 142
    invoke-static {v0, p1}, Lde/telekom/epub/persistence/db/RoomDbHelper;->access$100(Ljava/lang/String;Z)V

    return-void
.end method
