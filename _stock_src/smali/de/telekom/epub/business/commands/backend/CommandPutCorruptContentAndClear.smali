.class public Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear;
.super Ljava/lang/Object;
.source "CommandPutCorruptContentAndClear.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TracePayload;,
        Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContent;,
        Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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

    .line 156
    invoke-static {v0, v1}, Lde/telekom/epub/business/http/HttpUtils;->createHeaderList(Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v0

    .line 157
    invoke-static {v0}, Lde/telekom/epub/business/rxnet/ApiClient;->mapHeaders(Ljava/util/List;)Ljava/util/HashMap;

    move-result-object v0

    invoke-static {p2, v0}, Lde/telekom/epub/business/rxnet/ApiClient;->createGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/ApiInterface;

    move-result-object v0

    .line 158
    invoke-interface {v0, p2, p1}, Lde/telekom/epub/business/rxnet/ApiInterface;->post(Ljava/lang/String;Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    sget-object p2, Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 159
    invoke-virtual {p1, p2}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 160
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
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    move-object/from16 v0, p0

    const/4 v1, 0x1

    .line 76
    invoke-static {v1, v1}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 77
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v2

    .line 80
    invoke-virtual {v2}, Lde/telekom/epub/persistence/db/DbHelper;->selectAllCorruptContent()Landroid/database/Cursor;

    move-result-object v3

    .line 83
    invoke-interface {v3}, Landroid/database/Cursor;->getCount()I

    move-result v4

    const/4 v5, 0x0

    if-lez v4, :cond_2

    new-array v4, v1, [Ljava/lang/Object;

    .line 84
    invoke-interface {v3}, Landroid/database/Cursor;->getCount()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    const-string v6, "reporting %d corrupt contents..."

    invoke-static {v6, v4}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v4, "deliverableId"

    .line 86
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    const-string v6, "deliverableTitle"

    .line 87
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    const-string v7, "errorCode"

    .line 88
    invoke-interface {v3, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    const-string v8, "errorDetails"

    .line 89
    invoke-interface {v3, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    const-string v9, "errorText"

    .line 90
    invoke-interface {v3, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    const-string/jumbo v10, "severity"

    .line 91
    invoke-interface {v3, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    const-string v11, "anid"

    .line 92
    invoke-interface {v3, v11}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    const-string/jumbo v12, "timestamp"

    .line 93
    invoke-interface {v3, v12}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v12

    int-to-long v12, v12

    const-string v14, "data"

    .line 94
    invoke-interface {v3, v14}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v14

    int-to-long v14, v14

    .line 99
    invoke-static {}, Lde/telekom/epub/application/Globals;->getHardwareType()Ljava/lang/String;

    move-result-object v1

    .line 101
    new-instance v5, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContent;

    invoke-direct {v5}, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContent;-><init>()V

    move-object/from16 v16, v2

    .line 102
    new-instance v2, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TracePayload;

    invoke-direct {v2}, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TracePayload;-><init>()V

    .line 103
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, v5, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContent;->contents:Ljava/util/List;

    .line 106
    :goto_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 107
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v17, v2

    move-object/from16 v18, v5

    const/4 v2, 0x0

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v0, v5}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 109
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;-><init>()V

    .line 110
    invoke-interface {v3, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->code:Ljava/lang/String;

    .line 111
    invoke-interface {v3, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->level:Ljava/lang/String;

    .line 112
    invoke-interface {v3, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->message:Ljava/lang/String;

    .line 113
    invoke-interface {v3, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->details:Ljava/lang/String;

    .line 114
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->deliverableid:Ljava/lang/String;

    .line 115
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->title:Ljava/lang/String;

    .line 116
    invoke-interface {v3, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->anid:Ljava/lang/String;

    .line 117
    invoke-static {}, Lde/telekom/epub/application/Globals;->getUniqueDeviceId()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->hardwareid:Ljava/lang/String;

    .line 118
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "aOS (api level "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->os:Ljava/lang/String;

    .line 119
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationVersionName()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->appversion:Ljava/lang/String;

    .line 120
    iput-object v1, v0, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->hardwaretype:Ljava/lang/String;

    .line 121
    iput-wide v12, v0, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->timestamp:J

    .line 122
    iput-wide v14, v0, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContentItem;->data:J

    move-object/from16 v2, v18

    .line 124
    iget-object v5, v2, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContent;->contents:Ljava/util/List;

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v5, v2

    move-object/from16 v2, v17

    goto :goto_0

    :cond_0
    move-object/from16 v17, v2

    move-object v2, v5

    .line 126
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    move-object/from16 v0, v17

    .line 127
    iput-object v2, v0, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TracePayload;->traceContent:Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TraceContent;

    .line 130
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getTraceUrl()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v2, p0

    .line 133
    :try_start_0
    invoke-direct {v2, v0, v1}, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear;->executeBackendCall(Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TracePayload;Ljava/lang/String;)Lretrofit2/Response;

    move-result-object v0
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendUnauthorizedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 135
    :catch_0
    new-instance v3, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;

    invoke-direct {v3}, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;-><init>()V

    .line 136
    invoke-interface {v3}, Lde/telekom/epub/business/commands/ServiceCommand;->execute()V

    .line 137
    invoke-direct {v2, v0, v1}, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear;->executeBackendCall(Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear$TracePayload;Ljava/lang/String;)Lretrofit2/Response;

    move-result-object v0

    .line 139
    :goto_1
    sget-object v1, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear;->TAG:Ljava/lang/String;

    invoke-static {v1}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v1

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v0}, Lretrofit2/Response;->code()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const-string v5, "rs status: %s"

    invoke-virtual {v1, v5, v4}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 140
    sget-object v1, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear;->TAG:Ljava/lang/String;

    invoke-static {v1}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v1

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v0}, Lde/telekom/epub/business/http/HttpUtils;->getRetrofitResp(Lretrofit2/Response;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v6

    const-string v4, "rs: %s"

    invoke-virtual {v1, v4, v3}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/16 v1, 0xcc

    .line 143
    invoke-virtual {v0}, Lretrofit2/Response;->code()I

    move-result v3

    if-eq v1, v3, :cond_1

    .line 144
    invoke-virtual {v0}, Lretrofit2/Response;->code()I

    move-result v0

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_3

    :cond_1
    const-string v0, "corruptContent"

    move-object/from16 v1, v16

    .line 145
    invoke-virtual {v1, v0}, Lde/telekom/epub/persistence/db/DbHelper;->clearTable(Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    move-object v2, v0

    .line 148
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "nothing to report"

    .line 149
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3
    :goto_2
    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 169
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandPutCorruptContentAndClear;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
