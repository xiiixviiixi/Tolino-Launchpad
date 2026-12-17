.class Lde/telekom/epub/persistence/db/RoomDbHelper$MigrationHandler;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "RoomDbHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/persistence/db/RoomDbHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MigrationHandler"
.end annotation


# instance fields
.field private final SOURCE_DB_PATH:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 1

    const/4 v0, 0x0

    .line 160
    invoke-direct {p0, p1, p2, v0, p3}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 161
    invoke-virtual {p1, p2}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/persistence/db/RoomDbHelper$MigrationHandler;->SOURCE_DB_PATH:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public copyFromSourceToDestination(Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 7

    .line 167
    iget-object v0, p0, Lde/telekom/epub/persistence/db/RoomDbHelper$MigrationHandler;->SOURCE_DB_PATH:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->access$200(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 169
    invoke-interface {p1}, Landroidx/sqlite/db/SupportSQLiteDatabase;->setTransactionSuccessful()V

    .line 170
    invoke-interface {p1}, Landroidx/sqlite/db/SupportSQLiteDatabase;->endTransaction()V

    const/4 v0, 0x2

    new-array v3, v0, [Ljava/lang/Object;

    .line 173
    iget-object v4, p0, Lde/telekom/epub/persistence/db/RoomDbHelper$MigrationHandler;->SOURCE_DB_PATH:Ljava/lang/String;

    aput-object v4, v3, v1

    const-string/jumbo v4, "tempDb"

    aput-object v4, v3, v2

    const-string v5, "ATTACH DATABASE \'%s\' AS %s"

    invoke-static {v5, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-array v5, v2, [Ljava/lang/Object;

    aput-object v3, v5, v1

    const-string v6, "room -> %s"

    .line 174
    invoke-static {v6, v5}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 175
    invoke-interface {p1, v3}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 178
    invoke-static {p1, p2}, Lde/telekom/epub/persistence/db/RoomDbHelper;->access$300(Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    :try_start_0
    const-string v3, "INSERT INTO %s SELECT * FROM %s.%s"

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    aput-object p3, v5, v1

    aput-object v4, v5, v2

    aput-object p2, v5, v0

    .line 180
    invoke-static {v3, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-array p3, v2, [Ljava/lang/Object;

    aput-object p2, p3, v1

    .line 181
    invoke-static {v6, p3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 182
    invoke-interface {p1, p2}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 185
    invoke-static {p2}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    const/4 p2, 0x0

    goto :goto_1

    :cond_0
    new-array p3, v2, [Ljava/lang/Object;

    aput-object p2, p3, v1

    const-string p2, "room -> ## table \'%s\' doesn\'t exist, skipping table migration!"

    .line 188
    invoke-static {p2, p3}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    const/4 p2, 0x1

    :goto_1
    new-array p3, v2, [Ljava/lang/Object;

    aput-object v4, p3, v1

    const-string v0, "DETACH %s"

    .line 193
    invoke-static {v0, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    new-array v0, v2, [Ljava/lang/Object;

    aput-object p3, v0, v1

    .line 194
    invoke-static {v6, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 195
    invoke-interface {p1, p3}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 198
    invoke-interface {p1}, Landroidx/sqlite/db/SupportSQLiteDatabase;->beginTransaction()V

    move v1, p2

    goto :goto_2

    :cond_1
    new-array p1, v2, [Ljava/lang/Object;

    .line 201
    iget-object p2, p0, Lde/telekom/epub/persistence/db/RoomDbHelper$MigrationHandler;->SOURCE_DB_PATH:Ljava/lang/String;

    aput-object p2, p1, v1

    const-string p2, "room -> ## database \'%s\' doesn\'t exist, skipping migration!"

    invoke-static {p2, p1}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_2
    return v1
.end method

.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    return-void
.end method
