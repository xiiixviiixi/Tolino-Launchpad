.class public Lde/telekom/epub/business/commands/backend/CommandGetBoshTime;
.super Ljava/lang/Object;
.source "CommandGetBoshTime.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandGetBoshTime;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/commands/backend/CommandGetBoshTime;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private executeBackendCall()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 46
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 47
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getBoshTimeUrl()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 49
    invoke-static {v2, v3}, Lde/telekom/epub/business/rxnet/ApiClient;->createGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/ApiInterface;

    move-result-object v3

    .line 50
    invoke-interface {v3, v2}, Lde/telekom/epub/business/rxnet/ApiInterface;->get(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v3

    sget-object v4, Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 51
    invoke-virtual {v3, v4}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v3

    .line 52
    invoke-virtual {v3}, Lio/reactivex/rxjava3/core/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lretrofit2/Response;

    .line 53
    invoke-virtual {v3}, Lretrofit2/Response;->code()I

    move-result v4

    .line 54
    invoke-static {v3}, Lde/telekom/epub/business/http/HttpUtils;->getRetrofitResp(Lretrofit2/Response;)Ljava/lang/String;

    move-result-object v5

    .line 55
    invoke-static {v4, v5, v2}, Lde/telekom/epub/business/http/HttpUtils;->checkServerResponse(ILjava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xcc

    if-eq v4, v2, :cond_0

    .line 57
    invoke-virtual {v3}, Lretrofit2/Response;->raw()Lokhttp3/Response;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/Response;->receivedResponseAtMillis()J

    move-result-wide v2

    .line 59
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long v0, v4, v0

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x2

    .line 63
    div-long/2addr v0, v4

    add-long/2addr v2, v0

    .line 64
    invoke-static {v2, v3}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->setDeltaTime(J)V

    :cond_0
    return-void
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 37
    invoke-static {v0, v0}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 39
    :try_start_0
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandGetBoshTime;->executeBackendCall()V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendUnauthorizedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 41
    :catch_0
    sget-object v0, Lde/telekom/epub/business/commands/backend/CommandGetBoshTime;->LOG_TAG:Ljava/lang/String;

    const-string v1, "cannot get bosh time"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method
