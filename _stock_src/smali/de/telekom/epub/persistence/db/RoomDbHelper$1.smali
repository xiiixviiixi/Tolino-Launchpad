.class final Lde/telekom/epub/persistence/db/RoomDbHelper$1;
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

    .line 60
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

    const-string v1, "%s -> MIGRATION_1_2"

    .line 63
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v0, "CREATE TABLE IF NOT EXISTS `LcpPassphrase` (`CREATION_DATE` INTEGER NOT NULL, `HASH` TEXT, PRIMARY KEY(`CREATION_DATE`))"

    .line 64
    invoke-interface {p1, v0}, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V

    return-void
.end method
