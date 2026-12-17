.class public abstract Lde/telekom/epub/persistence/db/RoomDbHelper;
.super Landroidx/room/RoomDatabase;
.source "RoomDbHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/persistence/db/RoomDbHelper$MigrationHandler;
    }
.end annotation


# static fields
.field private static final ALL_MIGRATIONS:[Landroidx/room/migration/Migration;

.field private static final MIGRATION_1_2:Landroidx/room/migration/Migration;

.field private static final MIGRATION_2_3:Landroidx/room/migration/Migration;

.field private static final MIGRATION_3_4:Landroidx/room/migration/Migration;

.field private static final TEMP_DB_NAME:Ljava/lang/String; = "tempDb"

.field private static final TOLINO_ROOM_DB_NAME:Ljava/lang/String; = "TOLINO_ROOM_DBA"

.field private static instance:Lde/telekom/epub/persistence/db/RoomDbHelper;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 60
    new-instance v0, Lde/telekom/epub/persistence/db/RoomDbHelper$1;

    const/4 v1, 0x1

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/persistence/db/RoomDbHelper$1;-><init>(II)V

    sput-object v0, Lde/telekom/epub/persistence/db/RoomDbHelper;->MIGRATION_1_2:Landroidx/room/migration/Migration;

    .line 74
    new-instance v0, Lde/telekom/epub/persistence/db/RoomDbHelper$2;

    const/4 v3, 0x3

    invoke-direct {v0, v2, v3}, Lde/telekom/epub/persistence/db/RoomDbHelper$2;-><init>(II)V

    sput-object v0, Lde/telekom/epub/persistence/db/RoomDbHelper;->MIGRATION_2_3:Landroidx/room/migration/Migration;

    .line 102
    new-instance v0, Lde/telekom/epub/persistence/db/RoomDbHelper$3;

    const/4 v4, 0x4

    invoke-direct {v0, v3, v4}, Lde/telekom/epub/persistence/db/RoomDbHelper$3;-><init>(II)V

    sput-object v0, Lde/telekom/epub/persistence/db/RoomDbHelper;->MIGRATION_3_4:Landroidx/room/migration/Migration;

    new-array v3, v3, [Landroidx/room/migration/Migration;

    .line 111
    sget-object v4, Lde/telekom/epub/persistence/db/RoomDbHelper;->MIGRATION_1_2:Landroidx/room/migration/Migration;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Lde/telekom/epub/persistence/db/RoomDbHelper;->MIGRATION_2_3:Landroidx/room/migration/Migration;

    aput-object v4, v3, v1

    aput-object v0, v3, v2

    sput-object v3, Lde/telekom/epub/persistence/db/RoomDbHelper;->ALL_MIGRATIONS:[Landroidx/room/migration/Migration;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Landroidx/room/RoomDatabase;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;Ljava/lang/String;I)Z
    .locals 0

    .line 38
    invoke-static {p0, p1, p2, p3, p4}, Lde/telekom/epub/persistence/db/RoomDbHelper;->migrateTable(Ljava/lang/String;Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Ljava/lang/String;Z)V
    .locals 0

    .line 38
    invoke-static {p0, p1}, Lde/telekom/epub/persistence/db/RoomDbHelper;->deleteDatabaseFile(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$200(Ljava/lang/String;)Z
    .locals 0

    .line 38
    invoke-static {p0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->dbExists(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;)Z
    .locals 0

    .line 38
    invoke-static {p0, p1}, Lde/telekom/epub/persistence/db/RoomDbHelper;->tempDBTableExists(Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static dBTableExists(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "SELECT DISTINCT tbl_name FROM sqlite_master WHERE tbl_name = \'%s\'"

    .line 255
    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    .line 256
    invoke-virtual {p0, p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 258
    :try_start_0
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    .line 261
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    :cond_1
    return v0

    :catchall_0
    move-exception p1

    .line 256
    :try_start_1
    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v0

    if-eqz p0, :cond_2

    .line 261
    :try_start_2
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw v0

    :cond_3
    if-eqz p0, :cond_4

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    :cond_4
    return v2
.end method

.method private static dbExists(Ljava/lang/String;)Z
    .locals 1

    .line 265
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    return p0
.end method

.method private static deleteDatabaseFile(Ljava/lang/String;Z)V
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 217
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 218
    invoke-virtual {p1, p0}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object p1

    .line 219
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 221
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result p1

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    new-array p1, v1, [Ljava/lang/Object;

    aput-object p0, p1, v0

    const-string v1, "room -> Database \'%s\' deleted!"

    .line 222
    invoke-static {v1, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-array p1, v1, [Ljava/lang/Object;

    aput-object p0, p1, v0

    const-string v1, "room -> Failed to delete database \'%s\'!"

    .line 224
    invoke-static {v1, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 227
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "-journal"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 228
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 229
    invoke-virtual {p1, p0}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object p0

    .line 230
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 232
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_3

    .line 233
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p0

    if-eqz p0, :cond_1

    new-array p0, v0, [Ljava/lang/Object;

    const-string p1, "room -> Database journal deleted!"

    .line 234
    invoke-static {p1, p0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-array p0, v0, [Ljava/lang/Object;

    const-string p1, "room -> Failed to delete database journal!"

    .line 236
    invoke-static {p1, p0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    new-array p0, v0, [Ljava/lang/Object;

    const-string p1, "room -> # migration unsuccessful, skipping database deletion!"

    .line 240
    invoke-static {p1, p0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public static getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;
    .locals 3

    .line 45
    sget-object v0, Lde/telekom/epub/persistence/db/RoomDbHelper;->instance:Lde/telekom/epub/persistence/db/RoomDbHelper;

    if-nez v0, :cond_0

    .line 46
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lde/telekom/epub/persistence/db/RoomDbHelper;

    const-string v2, "TOLINO_ROOM_DBA"

    invoke-static {v0, v1, v2}, Landroidx/room/Room;->databaseBuilder(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Landroidx/room/RoomDatabase$Builder;

    move-result-object v0

    .line 47
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->tablesInitialization()Landroidx/room/RoomDatabase$Callback;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/room/RoomDatabase$Builder;->addCallback(Landroidx/room/RoomDatabase$Callback;)Landroidx/room/RoomDatabase$Builder;

    move-result-object v0

    .line 48
    invoke-virtual {v0}, Landroidx/room/RoomDatabase$Builder;->allowMainThreadQueries()Landroidx/room/RoomDatabase$Builder;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/persistence/db/RoomDbHelper;->ALL_MIGRATIONS:[Landroidx/room/migration/Migration;

    .line 50
    invoke-virtual {v0, v1}, Landroidx/room/RoomDatabase$Builder;->addMigrations([Landroidx/room/migration/Migration;)Landroidx/room/RoomDatabase$Builder;

    move-result-object v0

    .line 51
    invoke-virtual {v0}, Landroidx/room/RoomDatabase$Builder;->build()Landroidx/room/RoomDatabase;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/persistence/db/RoomDbHelper;

    sput-object v0, Lde/telekom/epub/persistence/db/RoomDbHelper;->instance:Lde/telekom/epub/persistence/db/RoomDbHelper;

    .line 53
    :cond_0
    sget-object v0, Lde/telekom/epub/persistence/db/RoomDbHelper;->instance:Lde/telekom/epub/persistence/db/RoomDbHelper;

    return-object v0
.end method

.method private static migrateTable(Ljava/lang/String;Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;Ljava/lang/String;I)Z
    .locals 2

    .line 148
    new-instance v0, Lde/telekom/epub/persistence/db/RoomDbHelper$MigrationHandler;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p0, p4}, Lde/telekom/epub/persistence/db/RoomDbHelper$MigrationHandler;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    .line 149
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/RoomDbHelper$MigrationHandler;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    .line 150
    invoke-virtual {v0, p1, p2, p3}, Lde/telekom/epub/persistence/db/RoomDbHelper$MigrationHandler;->copyFromSourceToDestination(Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    .line 151
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/RoomDbHelper$MigrationHandler;->close()V

    return p0
.end method

.method private static tablesInitialization()Landroidx/room/RoomDatabase$Callback;
    .locals 1

    .line 123
    new-instance v0, Lde/telekom/epub/persistence/db/RoomDbHelper$4;

    invoke-direct {v0}, Lde/telekom/epub/persistence/db/RoomDbHelper$4;-><init>()V

    return-object v0
.end method

.method private static tempDBTableExists(Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const-string/jumbo v1, "tempDb"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    aput-object p1, v0, v1

    const-string p1, "SELECT DISTINCT tbl_name FROM %s.sqlite_master WHERE tbl_name = \'%s\'"

    .line 245
    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 246
    invoke-interface {p0, p1}, Landroidx/sqlite/db/SupportSQLiteDatabase;->query(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 248
    :try_start_0
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez p1, :cond_0

    const/4 v2, 0x1

    :cond_0
    if-eqz p0, :cond_1

    .line 251
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    :cond_1
    return v2

    :catchall_0
    move-exception p1

    .line 246
    :try_start_1
    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v0

    if-eqz p0, :cond_2

    .line 251
    :try_start_2
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    throw v0

    :cond_3
    if-eqz p0, :cond_4

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    :cond_4
    return v2
.end method


# virtual methods
.method public abstract getCachePersistenceDao()Lde/telekom/epub/reader/cache/persistence/CachePersistenceDao;
.end method

.method public abstract getDownloadInfoDao()Lde/telekom/epub/persistence/db/DownloadInfoDao;
.end method

.method public abstract getFamilyMembersDao()Lde/telekom/epub/familysharing/FamilyMembersDao;
.end method

.method public abstract getLcpPassphraseDao()Lde/telekom/epub/reader/model/LcpPassphraseDao;
.end method

.method public abstract getMetricDataDao()Lde/telekom/epub/tracking/MetricDataDao;
.end method

.method public abstract getReadingTimeDao()Lde/telekom/epub/skoti/persistence/ReadingTimeDao;
.end method

.method public abstract getSkotiChapterDataDao()Lde/telekom/epub/skoti/persistence/SkotiChapterDataDao;
.end method

.method public abstract getViewingConfigDao()Lde/telekom/epub/reader/model/ViewingConfigDao;
.end method
