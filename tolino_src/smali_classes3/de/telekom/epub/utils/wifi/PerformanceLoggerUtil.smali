.class public Lde/telekom/epub/utils/wifi/PerformanceLoggerUtil;
.super Ljava/lang/Object;
.source "PerformanceLoggerUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static activate()V
    .locals 1

    const/4 v0, 0x1

    .line 18
    sput-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->performanceLogging:Z

    return-void
.end method

.method public static deactivate()V
    .locals 1

    const/4 v0, 0x0

    .line 22
    sput-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->performanceLogging:Z

    return-void
.end method

.method public static isActive()Z
    .locals 1

    .line 14
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->performanceLogging:Z

    return v0
.end method

.method public static logEnd(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 33
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 34
    sget-boolean v2, Lde/telekom/epub/application/ApplicationEnviromentProperties;->performanceLogging:Z

    if-eqz v2, :cond_0

    .line 35
    invoke-static {p0, p1, v0, v1}, Lde/telekom/epub/utils/wifi/PerformanceLoggerUtil;->logMessage(Ljava/lang/String;Ljava/lang/String;J)V

    :cond_0
    return-void
.end method

.method private static logMessage(Ljava/lang/String;Ljava/lang/String;J)V
    .locals 2

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PerformanceLogger@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, " |"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static logStart(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 26
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 27
    sget-boolean v2, Lde/telekom/epub/application/ApplicationEnviromentProperties;->performanceLogging:Z

    if-eqz v2, :cond_0

    .line 28
    invoke-static {p0, p1, v0, v1}, Lde/telekom/epub/utils/wifi/PerformanceLoggerUtil;->logMessage(Ljava/lang/String;Ljava/lang/String;J)V

    :cond_0
    return-void
.end method
