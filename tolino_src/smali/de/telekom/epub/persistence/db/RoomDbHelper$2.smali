.class final Lde/telekom/epub/persistence/db/RoomDbHelper$2;
.super Landroidx/room/migration/Migration;
.source "RoomDbHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/persistence/db/RoomDbHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>(II)V
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2}, Landroidx/room/migration/Migration;-><init>(II)V

    return-void
.end method


# virtual methods
.method public migrate(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "TOLINO_ROOM_DBA"

    aput-object v2, v0, v1

    const-string v1, "%s -> MIGRATION_2_3"

    .line 77
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v0, "CREATE TABLE IF NOT EXISTS `DownloadInfo` (`primaryKey` INTEGER NOT NULL,`deliverableId` INTEGER DEFAULT -1,`contentUrl` TEXT DEFAULT NULL,`fileSize` INTEGER DEFAULT NULL,`location` TEXT DEFAULT NULL,`format` TEXT DEFAULT NULL,`trackNo` INTEGER DEFAULT NULL,`encryptionType` TEXT DEFAULT NULL,`encryptionKey` TEXT DEFAULT NULL,`initializationVector` TEXT DEFAULT NULL,`algorithm` TEXT DEFAULT NULL,`drmKeys` TEXT DEFAULT NULL,PRIMARY KEY(`primaryKey`))"

    .line 78
    invoke-interface {p1, v0}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 94
    invoke-static {p1}, Lde/telekom/epub/persistence/db/DownloadInfoV2Migration;->start(Landroidx/sqlite/db/SupportSQLiteDatabase;)V

    return-void
.end method
