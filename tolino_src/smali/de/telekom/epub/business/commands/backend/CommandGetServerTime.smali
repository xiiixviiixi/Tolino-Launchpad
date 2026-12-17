.class public Lde/telekom/epub/business/commands/backend/CommandGetServerTime;
.super Ljava/lang/Object;
.source "CommandGetServerTime.java"

# interfaces
.implements Lde/telekom/epub/business/commands/Command;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/business/commands/Command<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final TIME_SERVER_URL1:Ljava/lang/String; = "ptbtime1.ptb.de"

.field private static final TIME_SERVER_URL2:Ljava/lang/String; = "time.google.com"

.field private static final TIME_SERVER_URL3:Ljava/lang/String; = "de.pool.ntp.org"


# instance fields
.field private final timeServer:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 23
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandGetServerTime;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/commands/backend/CommandGetServerTime;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "ptbtime1.ptb.de"

    const-string/jumbo v1, "time.google.com"

    const-string v2, "de.pool.ntp.org"

    .line 30
    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/commands/backend/CommandGetServerTime;->timeServer:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public bridge synthetic executeCommand()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 21
    invoke-virtual {p0}, Lde/telekom/epub/business/commands/backend/CommandGetServerTime;->executeCommand()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method public executeCommand()Ljava/lang/Void;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 42
    new-instance v0, Lde/telekom/epub/utils/reflection/ProxySntpClient;

    invoke-direct {v0}, Lde/telekom/epub/utils/reflection/ProxySntpClient;-><init>()V

    .line 46
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLastServerTimeRequested(J)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 47
    :goto_0
    iget-object v3, p0, Lde/telekom/epub/business/commands/backend/CommandGetServerTime;->timeServer:[Ljava/lang/String;

    array-length v4, v3

    if-ge v1, v4, :cond_2

    .line 48
    aget-object v2, v3, v1

    const/16 v3, 0x1b58

    invoke-virtual {v0, v2, v3}, Lde/telekom/epub/utils/reflection/ProxySntpClient;->requestTime(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 50
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 51
    sget-object v3, Lde/telekom/epub/business/commands/backend/CommandGetServerTime;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Successfully requested time from: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lde/telekom/epub/business/commands/backend/CommandGetServerTime;->timeServer:[Ljava/lang/String;

    aget-object v1, v5, v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 55
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 56
    sget-object v3, Lde/telekom/epub/business/commands/backend/CommandGetServerTime;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to requested time from: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lde/telekom/epub/business/commands/backend/CommandGetServerTime;->timeServer:[Ljava/lang/String;

    aget-object v5, v5, v1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-eqz v2, :cond_4

    .line 61
    invoke-virtual {v0}, Lde/telekom/epub/utils/reflection/ProxySntpClient;->getNtpTime()J

    move-result-wide v1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    add-long/2addr v1, v3

    .line 62
    invoke-virtual {v0}, Lde/telekom/epub/utils/reflection/ProxySntpClient;->getNtpTimeReference()J

    move-result-wide v3

    sub-long/2addr v1, v3

    .line 64
    :try_start_0
    invoke-static {v1, v2}, Landroid/os/SystemClock;->setCurrentTimeMillis(J)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 66
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsServerTimeRequested(Z)V

    .line 67
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 68
    sget-object v0, Lde/telekom/epub/business/commands/backend/CommandGetServerTime;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "requested time from server: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "formatted: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4, v1, v2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 72
    :cond_3
    sget-object v0, Lde/telekom/epub/business/commands/backend/CommandGetServerTime;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Failed to set the system time requested from server. Is system app installed?"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 76
    sget-object v1, Lde/telekom/epub/business/commands/backend/CommandGetServerTime;->LOG_TAG:Ljava/lang/String;

    .line 79
    invoke-virtual {v0}, Ljava/lang/Exception;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    const-string v2, "Unable to set retrieved server time as system setting. Please ensure that you\'ve deployed a system app?"

    .line 76
    invoke-static {v1, v2, v0}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_4
    :goto_2
    const/4 v0, 0x0

    return-object v0
.end method
