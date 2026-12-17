.class public Lde/telekom/epub/business/commands/backend/CommandSendCrashLogs;
.super Ljava/lang/Object;
.source "CommandSendCrashLogs.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private createSingleCrashReportItem(Ljava/io/File;)Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;
    .locals 7

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 111
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_0

    .line 114
    :cond_0
    invoke-direct {p0, p1}, Lde/telekom/epub/business/commands/backend/CommandSendCrashLogs;->readFromCrashFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    return-object v0

    .line 118
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    .line 119
    new-instance v2, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;

    invoke-direct {v2}, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;-><init>()V

    const-string v3, "-"

    .line 121
    invoke-virtual {p1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    .line 122
    aget-object v4, v3, v4

    invoke-static {v4}, Lde/telekom/epub/business/types/ErrorReportType;->fromChar(Ljava/lang/String;)Lde/telekom/epub/business/types/ErrorReportType;

    move-result-object v4

    const/4 v5, 0x1

    .line 123
    aget-object v3, v3, v5

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    .line 125
    invoke-virtual {v4}, Lde/telekom/epub/business/types/ErrorReportType;->toInt()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->code:Ljava/lang/String;

    .line 126
    sget-object v3, Lde/telekom/epub/business/types/TraceContentSeverityType;->ERROR:Lde/telekom/epub/business/types/TraceContentSeverityType;

    invoke-virtual {v3}, Lde/telekom/epub/business/types/TraceContentSeverityType;->name()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->level:Ljava/lang/String;

    .line 127
    sget-object v3, Lde/telekom/epub/business/types/ErrorReportType;->crash:Lde/telekom/epub/business/types/ErrorReportType;

    invoke-virtual {v3}, Lde/telekom/epub/business/types/ErrorReportType;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->message:Ljava/lang/String;

    .line 128
    iput-object v1, v2, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->details:Ljava/lang/String;

    .line 129
    iput-object v0, v2, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->deliverableid:Ljava/lang/String;

    .line 130
    iput-object p1, v2, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->title:Ljava/lang/String;

    const-string/jumbo p1, "x"

    .line 131
    iput-object p1, v2, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->anid:Ljava/lang/String;

    .line 132
    invoke-static {}, Lde/telekom/epub/application/Globals;->getUniqueDeviceId()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->hardwareid:Ljava/lang/String;

    .line 133
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "eInk "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getDisplayedVersionName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->os:Ljava/lang/String;

    .line 134
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationVersionName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->appversion:Ljava/lang/String;

    .line 135
    invoke-static {}, Lde/telekom/epub/application/Globals;->getHardwareType()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->hardwaretype:Ljava/lang/String;

    .line 136
    iput-wide v5, v2, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->timestamp:J

    const-wide/16 v0, 0x0

    .line 137
    iput-wide v0, v2, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->data:J

    return-object v2

    :cond_2
    :goto_0
    return-object v0
.end method

.method private executeBackendCall(Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TracePayload;Ljava/lang/String;)Lretrofit2/Response;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TracePayload;",
            "Ljava/lang/String;",
            ")",
            "Lretrofit2/Response<",
            "Lokhttp3/ResponseBody;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;,
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 87
    invoke-static {v0, v1}, Lde/telekom/epub/business/http/HttpUtils;->createHeaderList(Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v0

    .line 88
    invoke-static {v0}, Lde/telekom/epub/business/rxnet/ApiClient;->mapHeaders(Ljava/util/List;)Ljava/util/HashMap;

    move-result-object v0

    invoke-static {p2, v0}, Lde/telekom/epub/business/rxnet/ApiClient;->createGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/ApiInterface;

    move-result-object v0

    .line 89
    invoke-interface {v0, p2, p1}, Lde/telekom/epub/business/rxnet/ApiInterface;->post(Ljava/lang/String;Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    sget-object p2, Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 90
    invoke-virtual {p1, p2}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 91
    invoke-virtual {p1}, Lio/reactivex/rxjava3/core/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lretrofit2/Response;

    return-object p1
.end method

.method private getCrashReportPayload()Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TracePayload;
    .locals 7

    .line 142
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_REPORTS_DIR:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 143
    new-instance v1, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TracePayload;

    invoke-direct {v1}, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TracePayload;-><init>()V

    if-eqz v0, :cond_2

    .line 144
    array-length v2, v0

    if-lez v2, :cond_2

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    .line 145
    array-length v3, v0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Lde/telekom/epub/application/SDCardHelper;->FILE_REPORTS_DIR:Ljava/io/File;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-string v3, "Found %d crash logs at %s"

    invoke-static {v3, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 146
    new-instance v2, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContent;

    invoke-direct {v2}, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContent;-><init>()V

    .line 147
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v2, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContent;->contents:Ljava/util/List;

    .line 148
    array-length v3, v0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v0, v4

    .line 149
    invoke-direct {p0, v5}, Lde/telekom/epub/business/commands/backend/CommandSendCrashLogs;->createSingleCrashReportItem(Ljava/io/File;)Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;

    move-result-object v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 153
    :cond_0
    iget-object v6, v2, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContent;->contents:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 155
    :cond_1
    iput-object v2, v1, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TracePayload;->traceContent:Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContent;

    :cond_2
    return-object v1
.end method

.method private readFromCrashFile(Ljava/io/File;)Ljava/lang/String;
    .locals 3

    if-eqz p1, :cond_2

    .line 95
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_3

    .line 98
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 100
    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 101
    :goto_0
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 102
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 104
    :cond_1
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catchall_0
    move-exception p1

    .line 100
    :try_start_3
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v2

    .line 104
    :try_start_4
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v1

    :try_start_5
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    move-exception p1

    .line 105
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 107
    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    :goto_3
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 44
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isReportErrors()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "CommandSendCrashLogs() -> crash reporting is disabled."

    .line 45
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 48
    :cond_0
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_REPORTS_DIR:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    new-array v0, v2, [Ljava/lang/Object;

    .line 49
    sget-object v2, Lde/telekom/epub/application/SDCardHelper;->FILE_REPORTS_DIR:Ljava/io/File;

    aput-object v2, v0, v1

    const-string v1, "CommandSendCrashLogs() -> folder does not exist: %s "

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 52
    :cond_1
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandSendCrashLogs;->getCrashReportPayload()Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TracePayload;

    move-result-object v0

    .line 53
    iget-object v3, v0, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TracePayload;->traceContent:Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContent;

    if-eqz v3, :cond_5

    iget-object v3, v0, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TracePayload;->traceContent:Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContent;

    iget-object v3, v3, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContent;->contents:Ljava/util/List;

    if-eqz v3, :cond_5

    iget-object v3, v0, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TracePayload;->traceContent:Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContent;

    iget-object v3, v3, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContent;->contents:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_2

    goto :goto_3

    .line 64
    :cond_2
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getTraceUrl()Ljava/lang/String;

    move-result-object v3

    .line 67
    :try_start_0
    invoke-direct {p0, v0, v3}, Lde/telekom/epub/business/commands/backend/CommandSendCrashLogs;->executeBackendCall(Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TracePayload;Ljava/lang/String;)Lretrofit2/Response;

    move-result-object v0
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendUnauthorizedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 69
    :catch_0
    new-instance v4, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;

    invoke-direct {v4}, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;-><init>()V

    .line 70
    invoke-interface {v4}, Lde/telekom/epub/business/commands/ServiceCommand;->execute()V

    .line 71
    invoke-direct {p0, v0, v3}, Lde/telekom/epub/business/commands/backend/CommandSendCrashLogs;->executeBackendCall(Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TracePayload;Ljava/lang/String;)Lretrofit2/Response;

    move-result-object v0

    :goto_0
    const/16 v3, 0xcc

    .line 73
    invoke-virtual {v0}, Lretrofit2/Response;->code()I

    move-result v4

    if-eq v3, v4, :cond_4

    const/16 v3, 0xc8

    invoke-virtual {v0}, Lretrofit2/Response;->code()I

    move-result v4

    if-ne v3, v4, :cond_3

    goto :goto_1

    :cond_3
    new-array v2, v2, [Ljava/lang/Object;

    .line 76
    invoke-virtual {v0}, Lretrofit2/Response;->code()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v1

    const-string v0, "Error sending crash logs to backend: %d "

    invoke-static {v0, v2}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2

    .line 74
    :cond_4
    :goto_1
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_REPORTS_DIR:Ljava/io/File;

    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->deleteAllFolderEntries(Ljava/io/File;)V

    :goto_2
    return-void

    :cond_5
    :goto_3
    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "CommandSendCrashLogs() -> no crash logs to send."

    .line 54
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 82
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
