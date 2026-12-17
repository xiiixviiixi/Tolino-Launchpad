.class public Lde/telekom/epub/business/commands/backend/CommandGetResellers;
.super Ljava/lang/Object;
.source "CommandGetResellers.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private executeBackendCall()Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 72
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getResellersUrl()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 73
    invoke-static {v1, v2, v2}, Lde/telekom/epub/business/http/HttpUtils;->createHeaderList(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object v2

    .line 75
    invoke-static {v2}, Lde/telekom/epub/business/rxnet/ApiClient;->mapHeaders(Ljava/util/List;)Ljava/util/HashMap;

    move-result-object v2

    invoke-static {v0, v2}, Lde/telekom/epub/business/rxnet/ApiClient;->createGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/ApiInterface;

    move-result-object v2

    .line 76
    invoke-interface {v2, v0}, Lde/telekom/epub/business/rxnet/ApiInterface;->get(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v2

    sget-object v3, Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 77
    invoke-virtual {v2, v3}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v2

    .line 78
    invoke-virtual {v2}, Lio/reactivex/rxjava3/core/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lretrofit2/Response;

    .line 81
    :try_start_0
    invoke-virtual {v2}, Lretrofit2/Response;->body()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 82
    invoke-virtual {v2}, Lretrofit2/Response;->body()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lokhttp3/ResponseBody;

    invoke-virtual {v3}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v3

    .line 85
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    .line 87
    :cond_0
    :goto_0
    invoke-virtual {v2}, Lretrofit2/Response;->code()I

    move-result v2

    invoke-static {v2, v1, v0}, Lde/telekom/epub/business/http/HttpUtils;->checkServerResponse(ILjava/lang/String;Ljava/lang/String;)V

    return-object v1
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

    .line 50
    invoke-static {v0, v0}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 51
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 55
    :try_start_0
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandGetResellers;->executeBackendCall()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendUnauthorizedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_1

    .line 57
    :catch_1
    :try_start_1
    new-instance v0, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;-><init>()V

    .line 58
    invoke-interface {v0}, Lde/telekom/epub/business/commands/ServiceCommand;->execute()V

    .line 59
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandGetResellers;->executeBackendCall()Ljava/lang/String;

    move-result-object v0

    .line 61
    :goto_0
    invoke-static {v0}, Lde/telekom/epub/business/parser/JsonParser;->parseHandshakeResellers(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 62
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v1

    invoke-virtual {v1, v0}, Lde/telekom/epub/persistence/db/DbHelper;->insertOrUpdateHandshakeResellers(Ljava/util/List;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    .line 64
    :goto_1
    new-instance v1, Lde/telekom/epub/business/exceptions/BackendResponseException;

    invoke-direct {v1, v0}, Lde/telekom/epub/business/exceptions/BackendResponseException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_0
    :goto_2
    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 95
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandGetResellers;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
