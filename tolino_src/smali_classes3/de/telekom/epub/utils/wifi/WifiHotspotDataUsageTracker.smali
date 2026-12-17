.class public Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker;
.super Ljava/lang/Object;
.source "WifiHotspotDataUsageTracker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker$CommandPutHotspotLogs;,
        Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker$WifiConnectionChangedReceiver;
    }
.end annotation


# static fields
.field private static dataUsedTemp:J = 0x0L

.field private static loggingStarted:Z = false

.field private static sessionEndTime:J

.field private static sessionStartTime:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    .line 40
    invoke-static {}, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker;->startLoggingDataUsage()V

    return-void
.end method

.method static synthetic access$100()Z
    .locals 1

    .line 40
    sget-boolean v0, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker;->loggingStarted:Z

    return v0
.end method

.method static synthetic access$200()V
    .locals 0

    .line 40
    invoke-static {}, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker;->stopLoggingDataUsage()V

    return-void
.end method

.method private static getDataUsage()J
    .locals 4

    .line 91
    invoke-static {}, Landroid/net/TrafficStats;->getTotalRxBytes()J

    move-result-wide v0

    invoke-static {}, Landroid/net/TrafficStats;->getTotalTxBytes()J

    move-result-wide v2

    add-long/2addr v0, v2

    return-wide v0
.end method

.method private static saveNewHotspotDataUsage(JJJ)V
    .locals 6

    .line 95
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "HotspotDataUsage"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "HotspotDataUsageString"

    const-string v3, ""

    .line 96
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 98
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 99
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ";"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 100
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    const-string v0, "WifiHotspotDataUsage"

    .line 103
    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "used data in last connection (startTime,endTime,byte): "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-array p1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, p1}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private static startLoggingDataUsage()V
    .locals 2

    .line 74
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker;->sessionStartTime:J

    .line 75
    invoke-static {}, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker;->getDataUsage()J

    move-result-wide v0

    sput-wide v0, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker;->dataUsedTemp:J

    const/4 v0, 0x1

    .line 76
    sput-boolean v0, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker;->loggingStarted:Z

    return-void
.end method

.method private static stopLoggingDataUsage()V
    .locals 10

    .line 81
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker;->sessionEndTime:J

    .line 82
    invoke-static {}, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker;->getDataUsage()J

    move-result-wide v0

    sget-wide v2, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker;->dataUsedTemp:J

    sub-long v8, v0, v2

    sput-wide v8, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker;->dataUsedTemp:J

    .line 83
    sget-wide v4, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker;->sessionStartTime:J

    sget-wide v6, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker;->sessionEndTime:J

    invoke-static/range {v4 .. v9}, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker;->saveNewHotspotDataUsage(JJJ)V

    const-wide/16 v0, 0x0

    .line 84
    sput-wide v0, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker;->dataUsedTemp:J

    .line 85
    sput-wide v0, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker;->sessionStartTime:J

    .line 86
    sput-wide v0, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker;->sessionEndTime:J

    const/4 v0, 0x0

    .line 87
    sput-boolean v0, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker;->loggingStarted:Z

    return-void
.end method
