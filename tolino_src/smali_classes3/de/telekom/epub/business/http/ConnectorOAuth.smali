.class public Lde/telekom/epub/business/http/ConnectorOAuth;
.super Ljava/lang/Object;
.source "ConnectorOAuth.java"


# static fields
.field public static final POST_KEY_CLIENT_ID:Ljava/lang/String; = "client_id"

.field public static final POST_KEY_CODE:Ljava/lang/String; = "code"

.field public static final POST_KEY_GRANT_TYPE:Ljava/lang/String; = "grant_type"

.field public static final POST_KEY_REDICT_URI:Ljava/lang/String; = "redirect_uri"

.field public static final POST_KEY_REFRESH_TOKEN:Ljava/lang/String; = "refresh_token"

.field public static final POST_KEY_SCOPE:Ljava/lang/String; = "scope"

.field public static final POST_KEY_TOKEN:Ljava/lang/String; = "token"

.field public static final POST_KEY_TOKEN_TYPE:Ljava/lang/String; = "token_type"

.field public static final POST_VALUE_GRANT_TYPE_AUTHORISATION_CODE:Ljava/lang/String; = "authorization_code"

.field public static final POST_VALUE_GRANT_TYPE_REFRESH_TOKEN:Ljava/lang/String; = "refresh_token"

.field public static final POST_VALUE_TOKEN_TYPE_REFRESH_TOKEN:Ljava/lang/String; = "refresh_token"

.field public static final SERVICE_NAME_OAUTH:Ljava/lang/String; = "OAUTH"


# direct methods
.method private constructor <init>()V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static sendRequestForAccessTokenWithAuthorisationCode(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 35
    invoke-static {v0, v1}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 37
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const-string v2, "Content-Type"

    const-string v3, "application/x-www-form-urlencoded"

    .line 38
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    sget-object v2, Lde/telekom/epub/ui/types/ApplicationUrlTypes;->OAUTH_USER_AGENT:Ljava/lang/String;

    const-string v3, "User-Agent"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    invoke-static {v1}, Lde/telekom/epub/business/http/HttpURLConnectionFactory;->createHeaderList(Ljava/util/Map;)Ljava/util/List;

    move-result-object v1

    .line 42
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const-string v3, "client_id"

    .line 43
    invoke-interface {v2, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "grant_type"

    const-string v3, "authorization_code"

    .line 44
    invoke-interface {v2, p1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "code"

    .line 45
    invoke-interface {v2, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_0

    .line 46
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "scope"

    .line 47
    invoke-interface {v2, p0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    const-string p0, "redirect_uri"

    const-string p1, "epublishing://login"

    .line 49
    invoke-interface {v2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    invoke-static {v2}, Lde/telekom/epub/business/http/HttpURLConnectionFactory;->toPostParamsString(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    .line 52
    invoke-static {}, Lde/telekom/epub/business/http/ProxyConnector;->getInstance()Lde/telekom/epub/business/http/ProxyConnector;

    move-result-object p1

    invoke-virtual {p1, p3, v1, p0}, Lde/telekom/epub/business/http/ProxyConnector;->post(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object p0

    .line 53
    invoke-static {p0, p3, v0}, Lde/telekom/epub/business/http/HttpUtils;->checkServerResponse(Lde/telekom/epub/business/http/ServerResponse;Ljava/lang/String;Z)V

    .line 54
    invoke-virtual {p0}, Lde/telekom/epub/business/http/ServerResponse;->getResult()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static sendRequestForAccessTokenWithRefreshToken(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 59
    invoke-static {v0, v1}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 61
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "Content-Type"

    const-string v2, "application/x-www-form-urlencoded"

    .line 62
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    sget-object v1, Lde/telekom/epub/ui/types/ApplicationUrlTypes;->OAUTH_USER_AGENT:Ljava/lang/String;

    const-string v2, "User-Agent"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    invoke-static {v0}, Lde/telekom/epub/business/http/HttpURLConnectionFactory;->createHeaderList(Ljava/util/Map;)Ljava/util/List;

    move-result-object v0

    .line 66
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 67
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v2

    .line 68
    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getClientId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "client_id"

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "grant_type"

    const-string v4, "refresh_token"

    .line 69
    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    invoke-interface {v1, v4, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    invoke-static {v1}, Lde/telekom/epub/business/http/HttpURLConnectionFactory;->toPostParamsString(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    .line 73
    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlAccessToken()Ljava/lang/String;

    move-result-object v1

    .line 74
    invoke-static {}, Lde/telekom/epub/business/http/ProxyConnector;->getInstance()Lde/telekom/epub/business/http/ProxyConnector;

    move-result-object v2

    invoke-virtual {v2, v1, v0, p0}, Lde/telekom/epub/business/http/ProxyConnector;->post(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object p0

    .line 75
    invoke-static {p0, v1}, Lde/telekom/epub/business/http/HttpUtils;->checkServerResponse(Lde/telekom/epub/business/http/ServerResponse;Ljava/lang/String;)V

    .line 76
    invoke-virtual {p0}, Lde/telekom/epub/business/http/ServerResponse;->getResult()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static sendRequestRevokeRefreshToken(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 81
    invoke-static {v0, v1}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 83
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "Content-Type"

    const-string v2, "application/x-www-form-urlencoded"

    .line 84
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    sget-object v1, Lde/telekom/epub/ui/types/ApplicationUrlTypes;->OAUTH_USER_AGENT:Ljava/lang/String;

    const-string v2, "User-Agent"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    invoke-static {v0}, Lde/telekom/epub/business/http/HttpURLConnectionFactory;->createHeaderList(Ljava/util/Map;)Ljava/util/List;

    move-result-object v0

    .line 88
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 89
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v2

    .line 90
    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getClientId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "client_id"

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "token"

    .line 91
    invoke-interface {v1, v3, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "token_type"

    const-string v3, "refresh_token"

    .line 92
    invoke-interface {v1, p0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    invoke-static {v1}, Lde/telekom/epub/business/http/HttpURLConnectionFactory;->toPostParamsString(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    .line 95
    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getUrlRevokeTokenUrl()Ljava/lang/String;

    move-result-object v1

    .line 96
    invoke-static {}, Lde/telekom/epub/business/http/ProxyConnector;->getInstance()Lde/telekom/epub/business/http/ProxyConnector;

    move-result-object v2

    invoke-virtual {v2, v1, v0, p0}, Lde/telekom/epub/business/http/ProxyConnector;->post(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object p0

    .line 97
    invoke-static {p0, v1}, Lde/telekom/epub/business/http/HttpUtils;->checkServerResponse(Lde/telekom/epub/business/http/ServerResponse;Ljava/lang/String;)V

    .line 98
    invoke-virtual {p0}, Lde/telekom/epub/business/http/ServerResponse;->getResult()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
