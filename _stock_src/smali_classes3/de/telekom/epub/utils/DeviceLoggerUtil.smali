.class public Lde/telekom/epub/utils/DeviceLoggerUtil;
.super Ljava/lang/Object;
.source "DeviceLoggerUtil.java"


# static fields
.field private static final INACCURACY_DELTA:I = 0x1

.field public static final LOG_NAME:Ljava/lang/String;

.field public static final LOG_PATH:Ljava/lang/String;

.field private static lastTimeDown:J

.field private static lastX:J

.field private static lastY:J

.field public static process:Ljava/lang/Process;

.field public static running:Z

.field private static sleep:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelName()Ljava/lang/String;

    move-result-object v1

    const-string v2, " "

    const-string v3, "-"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_TOUCH_LOG.sh"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/utils/DeviceLoggerUtil;->LOG_NAME:Ljava/lang/String;

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/utils/DeviceLoggerUtil;->LOG_PATH:Ljava/lang/String;

    const/4 v0, 0x0

    .line 44
    sput-boolean v0, Lde/telekom/epub/utils/DeviceLoggerUtil;->running:Z

    const-wide/16 v0, -0x1

    .line 109
    sput-wide v0, Lde/telekom/epub/utils/DeviceLoggerUtil;->lastX:J

    .line 110
    sput-wide v0, Lde/telekom/epub/utils/DeviceLoggerUtil;->lastY:J

    .line 111
    sput-wide v0, Lde/telekom/epub/utils/DeviceLoggerUtil;->lastTimeDown:J

    const-string v0, ""

    .line 112
    sput-object v0, Lde/telekom/epub/utils/DeviceLoggerUtil;->sleep:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Process;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    invoke-static {p0, p1}, Lde/telekom/epub/utils/DeviceLoggerUtil;->writeProcessOutputToFile(Ljava/lang/Process;Ljava/lang/String;)V

    return-void
.end method

.method private static allInfosCollected()Z
    .locals 5

    .line 164
    sget-wide v0, Lde/telekom/epub/utils/DeviceLoggerUtil;->lastX:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    sget-wide v0, Lde/telekom/epub/utils/DeviceLoggerUtil;->lastY:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    sget-object v0, Lde/telekom/epub/utils/DeviceLoggerUtil;->sleep:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static enableLogging()V
    .locals 7

    const/4 v0, 0x0

    .line 49
    :try_start_0
    sget-boolean v1, Lde/telekom/epub/utils/DeviceLoggerUtil;->running:Z

    if-eqz v1, :cond_0

    .line 50
    invoke-static {}, Lde/telekom/epub/utils/DeviceLoggerUtil;->terminate()V

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 53
    sput-boolean v1, Lde/telekom/epub/utils/DeviceLoggerUtil;->running:Z

    .line 54
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    sget-object v3, Lde/telekom/epub/utils/DeviceLoggerUtil;->LOG_NAME:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "created log file in %s"

    new-array v4, v1, [Ljava/lang/Object;

    .line 55
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Lde/telekom/epub/utils/DeviceLoggerUtil;->LOG_PATH:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v0

    invoke-static {v3, v4}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 57
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v3

    const-string v4, "getevent -lt /dev/input/event1"

    invoke-virtual {v3, v4}, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v3

    sput-object v3, Lde/telekom/epub/utils/DeviceLoggerUtil;->process:Ljava/lang/Process;

    .line 58
    new-instance v3, Lde/telekom/epub/utils/DeviceLoggerUtil$1;

    invoke-direct {v3, v2}, Lde/telekom/epub/utils/DeviceLoggerUtil$1;-><init>(Ljava/lang/String;)V

    new-array v2, v0, [Ljava/lang/Void;

    .line 68
    invoke-virtual {v3, v2}, Lde/telekom/epub/utils/DeviceLoggerUtil$1;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 71
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v2, v3, :cond_2

    const-string v2, "Log process is %s"

    new-array v1, v1, [Ljava/lang/Object;

    .line 72
    sget-object v3, Lde/telekom/epub/utils/DeviceLoggerUtil;->process:Ljava/lang/Process;

    invoke-virtual {v3}, Ljava/lang/Process;->isAlive()Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "alive"

    goto :goto_0

    :cond_1
    const-string v3, "dead"

    :goto_0
    aput-object v3, v1, v0

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 75
    sput-boolean v0, Lde/telekom/epub/utils/DeviceLoggerUtil;->running:Z

    .line 76
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    :cond_2
    :goto_1
    return-void
.end method

.method private static getCommand()Ljava/lang/String;
    .locals 5

    .line 177
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "adb shell input tap "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v1, Lde/telekom/epub/utils/DeviceLoggerUtil;->lastX:J

    sget-wide v3, Lde/telekom/epub/utils/DeviceLoggerUtil;->lastY:J

    invoke-static {v1, v2, v3, v4}, Lde/telekom/epub/utils/DeviceLoggerUtil;->getDeviceSpecificTapX(JJ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v1, Lde/telekom/epub/utils/DeviceLoggerUtil;->lastX:J

    sget-wide v3, Lde/telekom/epub/utils/DeviceLoggerUtil;->lastY:J

    invoke-static {v1, v2, v3, v4}, Lde/telekom/epub/utils/DeviceLoggerUtil;->getDeviceSpecificTapY(JJ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 178
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "echo \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\"\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 180
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lde/telekom/epub/utils/DeviceLoggerUtil;->sleep:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getCommandAndCleanup()Ljava/lang/String;
    .locals 2

    .line 158
    invoke-static {}, Lde/telekom/epub/utils/DeviceLoggerUtil;->getCommand()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 159
    invoke-static {v1}, Lde/telekom/epub/utils/DeviceLoggerUtil;->reset(Z)V

    return-object v0
.end method

.method private static getDeviceSpecificTapX(JJ)Ljava/lang/String;
    .locals 2

    .line 184
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v0

    const/16 v1, 0x17

    if-ne v0, v1, :cond_0

    .line 185
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result p0

    int-to-long p0, p0

    sub-long/2addr p0, p2

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 186
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v0

    const/16 v1, 0x15

    if-ne v0, v1, :cond_1

    .line 187
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 188
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v0

    const/16 v1, 0x16

    if-ne v0, v1, :cond_2

    .line 189
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 191
    :cond_2
    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getDeviceSpecificTapY(JJ)Ljava/lang/String;
    .locals 2

    .line 196
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v0

    const/16 v1, 0x17

    if-ne v0, v1, :cond_0

    .line 197
    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 198
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v0

    const/16 v1, 0x15

    if-ne v0, v1, :cond_1

    .line 199
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result p2

    int-to-long p2, p2

    sub-long/2addr p2, p0

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 200
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v0

    const/16 v1, 0x16

    if-ne v0, v1, :cond_2

    .line 201
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result p2

    int-to-long p2, p2

    sub-long/2addr p2, p0

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 203
    :cond_2
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static parseLog(Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    const-string v0, "ABS_MT_POSITION_X"

    .line 115
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/16 v2, 0x10

    const-string v3, " "

    const/4 v4, 0x0

    const-string v5, ""

    if-eqz v1, :cond_0

    .line 116
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x11

    add-int/lit8 v0, v0, 0x1

    .line 117
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v3, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "lastx is : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v4, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 119
    invoke-static {p0, v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v0

    sput-wide v0, Lde/telekom/epub/utils/DeviceLoggerUtil;->lastX:J

    .line 120
    invoke-static {}, Lde/telekom/epub/utils/DeviceLoggerUtil;->allInfosCollected()Z

    move-result p0

    if-eqz p0, :cond_4

    .line 121
    invoke-static {}, Lde/telekom/epub/utils/DeviceLoggerUtil;->getCommandAndCleanup()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string v0, "ABS_MT_POSITION_Y"

    .line 124
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 125
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x11

    add-int/lit8 v0, v0, 0x1

    .line 126
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v3, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "lasty is : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v4, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 128
    invoke-static {p0, v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v0

    sput-wide v0, Lde/telekom/epub/utils/DeviceLoggerUtil;->lastY:J

    .line 129
    invoke-static {}, Lde/telekom/epub/utils/DeviceLoggerUtil;->allInfosCollected()Z

    move-result p0

    if-eqz p0, :cond_4

    .line 130
    invoke-static {}, Lde/telekom/epub/utils/DeviceLoggerUtil;->getCommandAndCleanup()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string v0, "UP"

    .line 133
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-array p0, v4, [Ljava/lang/Object;

    const-string v0, "last is UP"

    .line 134
    invoke-static {v0, p0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 135
    invoke-static {v4}, Lde/telekom/epub/utils/DeviceLoggerUtil;->reset(Z)V

    goto/16 :goto_1

    :cond_2
    const-string v0, "DOWN"

    .line 137
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "["

    .line 138
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    const-string v1, "]"

    .line 139
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    new-array v2, v4, [Ljava/lang/Object;

    const-string v4, "last is DOWN"

    .line 140
    invoke-static {v4, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 141
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string v0, "."

    invoke-virtual {p0, v0, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v3, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    .line 142
    sget-wide v6, Lde/telekom/epub/utils/DeviceLoggerUtil;->lastTimeDown:J

    const-wide/16 v8, -0x1

    cmp-long p0, v6, v8

    if-eqz p0, :cond_3

    .line 143
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sleep "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v2, Lde/telekom/epub/utils/DeviceLoggerUtil;->lastTimeDown:J

    sub-long v2, v0, v2

    const-wide/32 v6, 0xf4240

    div-long/2addr v2, v6

    const-wide/16 v6, 0x1

    add-long/2addr v2, v6

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ";"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lde/telekom/epub/utils/DeviceLoggerUtil;->sleep:Ljava/lang/String;

    .line 144
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "echo \""

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lde/telekom/epub/utils/DeviceLoggerUtil;->sleep:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\"\n"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lde/telekom/epub/utils/DeviceLoggerUtil;->sleep:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lde/telekom/epub/utils/DeviceLoggerUtil;->sleep:Ljava/lang/String;

    goto :goto_0

    .line 146
    :cond_3
    sput-object v3, Lde/telekom/epub/utils/DeviceLoggerUtil;->sleep:Ljava/lang/String;

    .line 148
    :goto_0
    sput-wide v0, Lde/telekom/epub/utils/DeviceLoggerUtil;->lastTimeDown:J

    .line 149
    invoke-static {}, Lde/telekom/epub/utils/DeviceLoggerUtil;->allInfosCollected()Z

    move-result p0

    if-eqz p0, :cond_4

    .line 150
    invoke-static {}, Lde/telekom/epub/utils/DeviceLoggerUtil;->getCommandAndCleanup()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    :goto_1
    return-object v5
.end method

.method private static reset(Z)V
    .locals 3

    const-wide/16 v0, -0x1

    .line 168
    sput-wide v0, Lde/telekom/epub/utils/DeviceLoggerUtil;->lastX:J

    .line 169
    sput-wide v0, Lde/telekom/epub/utils/DeviceLoggerUtil;->lastY:J

    const-string v2, ""

    .line 170
    sput-object v2, Lde/telekom/epub/utils/DeviceLoggerUtil;->sleep:Ljava/lang/String;

    if-eqz p0, :cond_0

    .line 172
    sput-wide v0, Lde/telekom/epub/utils/DeviceLoggerUtil;->lastTimeDown:J

    :cond_0
    return-void
.end method

.method private static terminate()V
    .locals 2

    const/4 v0, 0x0

    .line 81
    sput-boolean v0, Lde/telekom/epub/utils/DeviceLoggerUtil;->running:Z

    .line 82
    sget-object v1, Lde/telekom/epub/utils/DeviceLoggerUtil;->process:Ljava/lang/Process;

    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    const/4 v1, 0x1

    .line 83
    invoke-static {v1}, Lde/telekom/epub/utils/DeviceLoggerUtil;->reset(Z)V

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "terminated"

    .line 84
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private static writeProcessOutputToFile(Ljava/lang/Process;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 90
    new-instance p0, Ljava/io/BufferedWriter;

    new-instance v1, Ljava/io/FileWriter;

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    invoke-direct {p0, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    const-string p1, "#!/bin/bash\n"

    .line 91
    invoke-virtual {p0, p1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    .line 92
    sget-boolean v1, Lde/telekom/epub/utils/DeviceLoggerUtil;->running:Z

    if-eqz v1, :cond_0

    const-string v1, "running"

    goto :goto_0

    :cond_0
    const-string v1, "stopped"

    :goto_0
    const/4 v2, 0x0

    aput-object v1, p1, v2

    const-string v1, "starting read stream logger is %s"

    invoke-static {v1, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 93
    :cond_1
    :goto_1
    sget-boolean p1, Lde/telekom/epub/utils/DeviceLoggerUtil;->running:Z

    if-eqz p1, :cond_2

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    if-eqz p1, :cond_1

    .line 96
    invoke-static {p1}, Lde/telekom/epub/utils/DeviceLoggerUtil;->parseLog(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 97
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    new-array v1, v2, [Ljava/lang/Object;

    .line 98
    invoke-static {p1, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 99
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 100
    invoke-virtual {p0}, Ljava/io/BufferedWriter;->flush()V

    goto :goto_1

    :cond_2
    new-array p1, v2, [Ljava/lang/Object;

    const-string v1, "closed stream"

    .line 104
    invoke-static {v1, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 105
    invoke-virtual {p0}, Ljava/io/BufferedWriter;->close()V

    .line 106
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    return-void
.end method
