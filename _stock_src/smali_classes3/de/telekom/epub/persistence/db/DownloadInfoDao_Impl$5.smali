.class Lde/telekom/epub/persistence/db/DownloadInfoDao_Impl$5;
.super Landroidx/room/SharedSQLiteStatement;
.source "DownloadInfoDao_Impl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/persistence/db/DownloadInfoDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/persistence/db/DownloadInfoDao_Impl;


# direct methods
.method constructor <init>(Lde/telekom/epub/persistence/db/DownloadInfoDao_Impl;Landroidx/room/RoomDatabase;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lde/telekom/epub/persistence/db/DownloadInfoDao_Impl$5;->this$0:Lde/telekom/epub/persistence/db/DownloadInfoDao_Impl;

    invoke-direct {p0, p2}, Landroidx/room/SharedSQLiteStatement;-><init>(Landroidx/room/RoomDatabase;)V

    return-void
.end method


# virtual methods
.method public createQuery()Ljava/lang/String;
    .locals 1

    const-string v0, "UPDATE DownloadInfo SET deliverableId = (?), contentUrl = (?), fileSize = (?), location = (?),format = (?),trackNo = (?),encryptionType = (?),encryptionKey = (?),initializationVector = (?),algorithm = (?),drmKeys = (?)  WHERE uuid=(?)"

    return-object v0
.end method
