.class public Lde/telekom/epub/business/commands/backend/CommandGetUserId;
.super Ljava/lang/Object;
.source "CommandGetUserId.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private executeBackendCall(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendServerException;,
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 126
    invoke-static {v0, v1}, Lde/telekom/epub/business/http/HttpUtils;->createHeaderList(Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v0

    .line 128
    invoke-static {v0}, Lde/telekom/epub/business/rxnet/ApiClient;->mapHeaders(Ljava/util/List;)Ljava/util/HashMap;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/business/rxnet/ApiClient;->createGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/ApiInterface;

    move-result-object v0

    .line 129
    invoke-interface {v0, p1}, Lde/telekom/epub/business/rxnet/ApiInterface;->get(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 130
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 131
    invoke-virtual {v0}, Lio/reactivex/rxjava3/core/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lretrofit2/Response;

    .line 132
    invoke-virtual {v0}, Lretrofit2/Response;->code()I

    move-result v1

    .line 133
    invoke-static {v0}, Lde/telekom/epub/business/http/HttpUtils;->getRetrofitResp(Lretrofit2/Response;)Ljava/lang/String;

    move-result-object v0

    .line 134
    invoke-static {v1, p1}, Lde/telekom/epub/business/http/HttpUtils;->checkHttpStatusCode(ILjava/lang/String;)V

    return-object v0
.end method

.method private getDeviceKey()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 146
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandHardwareRegistration;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/CommandHardwareRegistration;-><init>()V

    .line 147
    invoke-virtual {v0}, Lde/telekom/epub/business/commands/backend/CommandHardwareRegistration;->execute()V

    return-void
.end method

.method private isAlreadyUsedAccount(Ljava/lang/String;)Z
    .locals 2

    .line 157
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    .line 158
    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->getBookshelfId()Ljava/lang/String;

    move-result-object v0

    .line 159
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz p1, :cond_0

    .line 161
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method public cleanupAndClose()V
    .locals 0

    return-void
.end method

.method public execute()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 64
    invoke-static {v0, v0}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 66
    :try_start_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUserIdUrl()Ljava/lang/String;

    move-result-object v1

    const-string v2, "${hardwareId}"

    .line 67
    invoke-static {}, Lde/telekom/epub/application/Globals;->getUniqueDeviceId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1

    .line 70
    :try_start_1
    invoke-direct {p0, v1}, Lde/telekom/epub/business/commands/backend/CommandGetUserId;->executeBackendCall(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catch Lde/telekom/epub/business/exceptions/BackendUnauthorizedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 72
    :catch_0
    :try_start_2
    new-instance v2, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;

    invoke-direct {v2}, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;-><init>()V

    .line 73
    invoke-virtual {v2}, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;->setDontSetBookshelfId()V

    .line 74
    invoke-virtual {v2}, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;->execute()V

    .line 75
    invoke-direct {p0, v1}, Lde/telekom/epub/business/commands/backend/CommandGetUserId;->executeBackendCall(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 78
    :goto_0
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_b

    .line 81
    invoke-static {v1}, Lde/telekom/epub/business/parser/JsonParser;->parseUserId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 82
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v2

    .line 83
    invoke-virtual {v2}, Lde/telekom/epub/business/TokenManager;->getUserId()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_0

    const-string v3, ""

    :cond_0
    const/4 v4, 0x0

    .line 88
    invoke-static {v4}, Lde/telekom/epub/utils/Utils;->getBookshelfId(Z)Ljava/lang/String;

    move-result-object v5

    .line 89
    invoke-direct {p0, v5}, Lde/telekom/epub/business/commands/backend/CommandGetUserId;->isAlreadyUsedAccount(Ljava/lang/String;)Z

    move-result v6

    const-string v7, "null"

    .line 92
    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_8

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_5

    .line 102
    :cond_1
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_2

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    const/4 v3, 0x1

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_4

    if-eqz v6, :cond_3

    goto :goto_2

    .line 105
    :cond_3
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendWrongUserException;

    const-string/jumbo v1, "userId has changed"

    invoke-direct {v0, v1}, Lde/telekom/epub/business/exceptions/BackendWrongUserException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    :goto_2
    if-eqz v3, :cond_5

    if-eqz v6, :cond_5

    goto :goto_3

    :cond_5
    const/4 v0, 0x0

    .line 110
    :goto_3
    invoke-virtual {v2}, Lde/telekom/epub/business/TokenManager;->getDeviceKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_7

    if-eqz v0, :cond_6

    goto :goto_4

    .line 113
    :cond_6
    invoke-virtual {v2, v1}, Lde/telekom/epub/business/TokenManager;->setUserId(Ljava/lang/String;)V

    .line 114
    invoke-virtual {v2, v5}, Lde/telekom/epub/business/TokenManager;->setBookshelfId(Ljava/lang/String;)V

    goto :goto_7

    .line 111
    :cond_7
    :goto_4
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandGetUserId;->getDeviceKey()V

    goto :goto_7

    .line 93
    :cond_8
    :goto_5
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    if-eqz v6, :cond_9

    goto :goto_6

    .line 98
    :cond_9
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendWrongUserException;

    const-string v1, "new userId - hardware has to be registered"

    invoke-direct {v0, v1}, Lde/telekom/epub/business/exceptions/BackendWrongUserException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 95
    :cond_a
    :goto_6
    invoke-direct {p0}, Lde/telekom/epub/business/commands/backend/CommandGetUserId;->getDeviceKey()V

    :goto_7
    return-void

    .line 79
    :cond_b
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendResponseException;

    const-string v1, "/userid: InitAppResponse is empty!"

    invoke-direct {v0, v1}, Lde/telekom/epub/business/exceptions/BackendResponseException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    move-exception v0

    .line 119
    new-instance v1, Lde/telekom/epub/business/exceptions/BackendResponseException;

    invoke-direct {v1, v0}, Lde/telekom/epub/business/exceptions/BackendResponseException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 173
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandGetUserId;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
