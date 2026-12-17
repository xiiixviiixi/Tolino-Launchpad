.class public Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList;
.super Ljava/lang/Object;
.source "CommandFamilyGetResellerList.java"

# interfaces
.implements Lde/telekom/epub/business/commands/ServiceCommand;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList$GetResellerRequestListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private listener:Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList$GetResellerRequestListener;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    const-class v0, Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList$GetResellerRequestListener;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList;->listener:Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList$GetResellerRequestListener;

    return-void
.end method

.method private parseResponse(Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 72
    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 73
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 74
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 75
    new-instance v4, Lde/telekom/epub/business/beans/BeanResellerFtu;

    invoke-direct {v4}, Lde/telekom/epub/business/beans/BeanResellerFtu;-><init>()V

    const-string v5, "resellerId"

    .line 76
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Lde/telekom/epub/business/beans/BeanResellerFtu;->setId(I)V

    const-string v5, "resellerName"

    .line 77
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lde/telekom/epub/business/beans/BeanResellerFtu;->setName(Ljava/lang/String;)V

    const-string v5, "resellerLogo"

    .line 78
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Lde/telekom/epub/business/beans/BeanResellerFtu;->setLogoUrl(Ljava/lang/String;)V

    .line 79
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    move-exception v1

    .line 82
    sget-object v2, Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unable to parse "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    iget-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList;->listener:Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList$GetResellerRequestListener;

    invoke-interface {p1, v1}, Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList$GetResellerRequestListener;->onCallFailed(Ljava/lang/Throwable;)V

    .line 85
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList;->listener:Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList$GetResellerRequestListener;

    invoke-interface {p1, v0}, Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList$GetResellerRequestListener;->onCallFinished(Ljava/util/List;)V

    return-void
.end method

.method private performNetworkJobAndCheckResponse(Ljava/lang/String;)Lretrofit2/Response;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lretrofit2/Response<",
            "Lokhttp3/ResponseBody;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 89
    invoke-static {v0, v1, v1}, Lde/telekom/epub/business/http/HttpUtils;->createHeaderListV2(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object v0

    .line 91
    invoke-static {v0}, Lde/telekom/epub/business/rxnet/ApiClient;->mapHeaders(Ljava/util/List;)Ljava/util/HashMap;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/business/rxnet/ApiClient;->createGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/ApiInterface;

    move-result-object v0

    .line 92
    invoke-interface {v0, p1}, Lde/telekom/epub/business/rxnet/ApiInterface;->get(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/business/commands/backend/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 93
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 94
    invoke-virtual {v0}, Lio/reactivex/rxjava3/core/Observable;->blockingFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lretrofit2/Response;

    .line 95
    invoke-virtual {v0}, Lretrofit2/Response;->code()I

    move-result v1

    .line 96
    invoke-static {v0}, Lde/telekom/epub/business/http/HttpUtils;->getRetrofitResp(Lretrofit2/Response;)Ljava/lang/String;

    move-result-object v2

    .line 97
    invoke-static {v1, v2, p1}, Lde/telekom/epub/business/http/HttpUtils;->checkServerResponse(ILjava/lang/String;Ljava/lang/String;)V

    return-object v0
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

    .line 56
    invoke-static {v0, v0}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 57
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getFamilyUrlResellerList()Ljava/lang/String;

    move-result-object v0

    .line 60
    :try_start_0
    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList;->performNetworkJobAndCheckResponse(Ljava/lang/String;)Lretrofit2/Response;

    move-result-object v0
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendUnauthorizedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 62
    :catch_0
    new-instance v1, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;

    invoke-direct {v1}, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;-><init>()V

    .line 63
    invoke-interface {v1}, Lde/telekom/epub/business/commands/ServiceCommand;->execute()V

    .line 64
    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList;->performNetworkJobAndCheckResponse(Ljava/lang/String;)Lretrofit2/Response;

    move-result-object v0

    .line 66
    :goto_0
    invoke-static {v0}, Lde/telekom/epub/business/http/HttpUtils;->getRetrofitResp(Lretrofit2/Response;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList;->parseResponse(Ljava/lang/String;)V

    return-void
.end method

.method public getUniqueIdentifier()Ljava/lang/String;
    .locals 1

    .line 106
    sget-object v0, Lde/telekom/epub/business/commands/backend/CommandFamilyGetResellerList;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method
