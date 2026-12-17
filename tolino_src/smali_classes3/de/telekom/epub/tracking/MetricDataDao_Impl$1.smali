.class Lde/telekom/epub/tracking/MetricDataDao_Impl$1;
.super Landroidx/room/EntityInsertionAdapter;
.source "MetricDataDao_Impl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/tracking/MetricDataDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/room/EntityInsertionAdapter<",
        "Lde/telekom/epub/tracking/MetricData;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/tracking/MetricDataDao_Impl;


# direct methods
.method constructor <init>(Lde/telekom/epub/tracking/MetricDataDao_Impl;Landroidx/room/RoomDatabase;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lde/telekom/epub/tracking/MetricDataDao_Impl$1;->this$0:Lde/telekom/epub/tracking/MetricDataDao_Impl;

    invoke-direct {p0, p2}, Landroidx/room/EntityInsertionAdapter;-><init>(Landroidx/room/RoomDatabase;)V

    return-void
.end method


# virtual methods
.method public bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lde/telekom/epub/tracking/MetricData;)V
    .locals 3

    .line 47
    invoke-virtual {p2}, Lde/telekom/epub/tracking/MetricData;->getSoftwareVersion()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 48
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_0

    .line 50
    :cond_0
    invoke-virtual {p2}, Lde/telekom/epub/tracking/MetricData;->getSoftwareVersion()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 52
    :goto_0
    invoke-virtual {p2}, Lde/telekom/epub/tracking/MetricData;->getOsVersion()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    if-nez v0, :cond_1

    .line 53
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_1

    .line 55
    :cond_1
    invoke-virtual {p2}, Lde/telekom/epub/tracking/MetricData;->getOsVersion()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    :goto_1
    const/4 v0, 0x3

    .line 57
    invoke-virtual {p2}, Lde/telekom/epub/tracking/MetricData;->getRecordedAt()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    .line 58
    invoke-virtual {p2}, Lde/telekom/epub/tracking/MetricData;->getContentType()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    if-nez v0, :cond_2

    .line 59
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_2

    .line 61
    :cond_2
    invoke-virtual {p2}, Lde/telekom/epub/tracking/MetricData;->getContentType()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    .line 63
    :goto_2
    invoke-virtual {p2}, Lde/telekom/epub/tracking/MetricData;->getMetrics()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x5

    if-nez v0, :cond_3

    .line 64
    invoke-interface {p1, v1}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V

    goto :goto_3

    .line 66
    :cond_3
    invoke-virtual {p2}, Lde/telekom/epub/tracking/MetricData;->getMetrics()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V

    :goto_3
    const/4 v0, 0x6

    .line 68
    invoke-virtual {p2}, Lde/telekom/epub/tracking/MetricData;->getId()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V

    return-void
.end method

.method public bridge synthetic bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
    .locals 0

    .line 39
    check-cast p2, Lde/telekom/epub/tracking/MetricData;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/tracking/MetricDataDao_Impl$1;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lde/telekom/epub/tracking/MetricData;)V

    return-void
.end method

.method public createQuery()Ljava/lang/String;
    .locals 1

    const-string v0, "INSERT OR ABORT INTO `MetricData` (`softwareVersion`,`osVersion`,`recordedAt`,`contentType`,`metrics`,`id`) VALUES (?,?,?,?,?,nullif(?, 0))"

    return-object v0
.end method
