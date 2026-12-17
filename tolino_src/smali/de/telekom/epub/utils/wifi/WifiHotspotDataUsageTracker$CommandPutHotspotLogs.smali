.class public Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker$CommandPutHotspotLogs;
.super Ljava/lang/Object;
.source "WifiHotspotDataUsageTracker.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CommandPutHotspotLogs"
.end annotation


# instance fields
.field private final TAG:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 108
    const-class v0, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker$CommandPutHotspotLogs;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker$CommandPutHotspotLogs;->TAG:Ljava/lang/String;

    return-void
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

    .line 192
    invoke-static {v0, v1}, Lde/telekom/epub/business/http/HttpUtils;->createHeaderList(Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v0

    .line 193
    invoke-static {v0}, Lde/telekom/epub/business/rxnet/ApiClient;->mapHeaders(Ljava/util/List;)Ljava/util/HashMap;

    move-result-object v0

    invoke-static {p2, v0}, Lde/telekom/epub/business/rxnet/ApiClient;->createGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/ApiInterface;

    move-result-object v0

    .line 194
    invoke-interface {v0, p2, p1}, Lde/telekom/epub/business/rxnet/ApiInterface;->post(Ljava/lang/String;Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    sget-object p2, Lde/telekom/epub/utils/wifi/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 195
    invoke-virtual {p1, p2}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 196
    invoke-virtual {p1}, Lio/reactivex/rxjava3/core/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lretrofit2/Response;

    return-object p1
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    const-string v0, "HotspotDataUsageString"

    const-string v1, "HotspotDataUsage"

    const-string v2, ""

    .line 134
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const/4 v5, 0x0

    .line 137
    :try_start_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6, v1, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-interface {v6, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 138
    new-instance v6, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TracePayload;

    invoke-direct {v6}, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TracePayload;-><init>()V

    .line 139
    new-instance v7, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContent;

    invoke-direct {v7}, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContent;-><init>()V

    .line 140
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iput-object v8, v7, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContent;->contents:Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 144
    :try_start_1
    new-instance v8, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;

    invoke-direct {v8}, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;-><init>()V

    const/16 v9, 0x2328

    .line 145
    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->code:Ljava/lang/String;

    .line 146
    sget-object v9, Lde/telekom/epub/business/types/TraceContentSeverityType;->ERROR:Lde/telekom/epub/business/types/TraceContentSeverityType;

    invoke-virtual {v9}, Lde/telekom/epub/business/types/TraceContentSeverityType;->name()Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->level:Ljava/lang/String;

    .line 147
    sget-object v9, Lde/telekom/epub/business/types/ErrorReportType;->crash:Lde/telekom/epub/business/types/ErrorReportType;

    invoke-virtual {v9}, Lde/telekom/epub/business/types/ErrorReportType;->toString()Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->message:Ljava/lang/String;

    .line 148
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v9, v1, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v9

    invoke-interface {v9, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->details:Ljava/lang/String;

    const/4 v9, 0x0

    .line 149
    iput-object v9, v8, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->deliverableid:Ljava/lang/String;

    const-string v9, "HotspotUsage"

    .line 150
    iput-object v9, v8, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->title:Ljava/lang/String;

    const-string/jumbo v9, "x"

    .line 151
    iput-object v9, v8, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->anid:Ljava/lang/String;

    .line 152
    invoke-static {}, Lde/telekom/epub/application/Globals;->getUniqueDeviceId()Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->hardwareid:Ljava/lang/String;

    .line 153
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "eInk "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v10

    invoke-virtual {v10}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getDisplayedVersionName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->os:Ljava/lang/String;

    .line 154
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationVersionName()Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->appversion:Ljava/lang/String;

    .line 155
    invoke-static {}, Lde/telekom/epub/application/Globals;->getHardwareType()Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->hardwaretype:Ljava/lang/String;

    .line 156
    iput-wide v3, v8, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->timestamp:J

    const-wide/16 v3, 0x0

    .line 157
    iput-wide v3, v8, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->data:J

    .line 159
    iget-object v3, v7, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContent;->contents:Ljava/util/List;

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v3

    :try_start_2
    const-string v4, "Failed preparing hotspot log file: %s"

    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/Object;

    .line 161
    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v8, v5

    invoke-static {v4, v8}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 164
    :goto_0
    iput-object v7, v6, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TracePayload;->traceContent:Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContent;

    .line 167
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getTraceUrl()Ljava/lang/String;

    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 170
    :try_start_3
    invoke-direct {p0, v6, v3}, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker$CommandPutHotspotLogs;->executeBackendCall(Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TracePayload;Ljava/lang/String;)Lretrofit2/Response;

    move-result-object v3
    :try_end_3
    .catch Lde/telekom/epub/business/exceptions/BackendUnauthorizedException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    .line 172
    :catch_1
    :try_start_4
    new-instance v4, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;

    invoke-direct {v4}, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;-><init>()V

    .line 173
    invoke-interface {v4}, Lde/telekom/epub/business/commands/ServiceCommand;->execute()V

    .line 174
    invoke-direct {p0, v6, v3}, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker$CommandPutHotspotLogs;->executeBackendCall(Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TracePayload;Ljava/lang/String;)Lretrofit2/Response;

    move-result-object v3

    :goto_1
    const/16 v4, 0xcc

    .line 178
    invoke-virtual {v3}, Lretrofit2/Response;->code()I

    move-result v6

    if-eq v4, v6, :cond_0

    invoke-virtual {v3}, Lretrofit2/Response;->code()I

    move-result v3

    const/16 v4, 0xc8

    if-ne v3, v4, :cond_2

    .line 179
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v1, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_2

    :cond_1
    const-string v0, "No hotspot logs to report"

    new-array v1, v5, [Ljava/lang/Object;

    .line 182
    invoke-static {v0, v1}, Ltimber/log/Timber;->v(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    new-array v1, v5, [Ljava/lang/Object;

    const-string v2, "Failed sending hotspot log: "

    .line 185
    invoke-static {v0, v2, v1}, Ltimber/log/Timber;->w(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2
    :goto_2
    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 126
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker$CommandPutHotspotLogs;->TAG:Ljava/lang/String;

    return-object v0
.end method
