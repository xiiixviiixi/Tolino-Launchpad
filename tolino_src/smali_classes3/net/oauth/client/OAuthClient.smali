.class public Lnet/oauth/client/OAuthClient;
.super Ljava/lang/Object;
.source "OAuthClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/oauth/client/OAuthClient$ParameterStyle;
    }
.end annotation


# static fields
.field public static final ACCEPT_ENCODING:Ljava/lang/String; = "HTTP.header.Accept-Encoding"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field protected static final CONTENT_LENGTH:Ljava/lang/String; = "Content-Length"

.field protected static final DELETE:Ljava/lang/String; = "DELETE"

.field public static final PARAMETER_STYLE:Ljava/lang/String; = "parameterStyle"

.field protected static final POST:Ljava/lang/String; = "POST"

.field protected static final PUT:Ljava/lang/String; = "PUT"


# instance fields
.field private http:Lnet/oauth/http/HttpClient;

.field protected final httpParameters:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lnet/oauth/http/HttpClient;)V
    .locals 2

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lnet/oauth/client/OAuthClient;->httpParameters:Ljava/util/Map;

    .line 66
    iput-object p1, p0, Lnet/oauth/client/OAuthClient;->http:Lnet/oauth/http/HttpClient;

    .line 67
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const-string v1, "followRedirects"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public access(Lnet/oauth/OAuthMessage;Lnet/oauth/ParameterStyle;)Lnet/oauth/client/OAuthResponseMessage;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 316
    invoke-static {p1, p2}, Lnet/oauth/http/HttpMessage;->newRequest(Lnet/oauth/OAuthMessage;Lnet/oauth/ParameterStyle;)Lnet/oauth/http/HttpMessage;

    move-result-object p1

    .line 317
    iget-object p2, p0, Lnet/oauth/client/OAuthClient;->http:Lnet/oauth/http/HttpClient;

    iget-object v0, p0, Lnet/oauth/client/OAuthClient;->httpParameters:Ljava/util/Map;

    invoke-interface {p2, p1, v0}, Lnet/oauth/http/HttpClient;->execute(Lnet/oauth/http/HttpMessage;Ljava/util/Map;)Lnet/oauth/http/HttpResponseMessage;

    move-result-object p1

    .line 318
    invoke-static {p1}, Lnet/oauth/http/HttpMessageDecoder;->decode(Lnet/oauth/http/HttpResponseMessage;)Lnet/oauth/http/HttpResponseMessage;

    move-result-object p1

    .line 319
    new-instance p2, Lnet/oauth/client/OAuthResponseMessage;

    invoke-direct {p2, p1}, Lnet/oauth/client/OAuthResponseMessage;-><init>(Lnet/oauth/http/HttpResponseMessage;)V

    return-object p2
.end method

.method public access(Lnet/oauth/OAuthMessage;Lnet/oauth/client/OAuthClient$ParameterStyle;)Lnet/oauth/client/OAuthResponseMessage;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 352
    invoke-virtual {p2}, Lnet/oauth/client/OAuthClient$ParameterStyle;->getReplacement()Lnet/oauth/ParameterStyle;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lnet/oauth/client/OAuthClient;->access(Lnet/oauth/OAuthMessage;Lnet/oauth/ParameterStyle;)Lnet/oauth/client/OAuthResponseMessage;

    move-result-object p1

    return-object p1
.end method

.method public getAccessToken(Lnet/oauth/OAuthAccessor;Ljava/lang/String;Ljava/util/Collection;)Lnet/oauth/OAuthMessage;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lnet/oauth/OAuthAccessor;",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "+",
            "Ljava/util/Map$Entry;",
            ">;)",
            "Lnet/oauth/OAuthMessage;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lnet/oauth/OAuthException;,
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .line 220
    iget-object v0, p1, Lnet/oauth/OAuthAccessor;->requestToken:Ljava/lang/String;

    const-string v1, "oauth_token"

    if-eqz v0, :cond_1

    if-nez p3, :cond_0

    const/4 p3, 0x2

    new-array p3, p3, [Ljava/lang/String;

    const/4 v0, 0x0

    aput-object v1, p3, v0

    const/4 v0, 0x1

    .line 222
    iget-object v2, p1, Lnet/oauth/OAuthAccessor;->requestToken:Ljava/lang/String;

    aput-object v2, p3, v0

    invoke-static {p3}, Lnet/oauth/OAuth;->newList([Ljava/lang/String;)Ljava/util/List;

    move-result-object p3

    goto :goto_0

    .line 223
    :cond_0
    invoke-static {p3}, Lnet/oauth/OAuth;->newMap(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 224
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 225
    new-instance p3, Lnet/oauth/OAuth$Parameter;

    iget-object v2, p1, Lnet/oauth/OAuthAccessor;->requestToken:Ljava/lang/String;

    invoke-direct {p3, v1, v2}, Lnet/oauth/OAuth$Parameter;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object p3, v0

    .line 230
    :cond_1
    :goto_0
    iget-object v0, p1, Lnet/oauth/OAuthAccessor;->consumer:Lnet/oauth/OAuthConsumer;

    iget-object v0, v0, Lnet/oauth/OAuthConsumer;->serviceProvider:Lnet/oauth/OAuthServiceProvider;

    iget-object v0, v0, Lnet/oauth/OAuthServiceProvider;->accessTokenURL:Ljava/lang/String;

    .line 229
    invoke-virtual {p0, p1, p2, v0, p3}, Lnet/oauth/client/OAuthClient;->invoke(Lnet/oauth/OAuthAccessor;Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;)Lnet/oauth/OAuthMessage;

    move-result-object p2

    const-string p3, "oauth_token_secret"

    .line 231
    filled-new-array {v1, p3}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lnet/oauth/OAuthMessage;->requireParameters([Ljava/lang/String;)V

    .line 232
    invoke-virtual {p2, v1}, Lnet/oauth/OAuthMessage;->getParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lnet/oauth/OAuthAccessor;->accessToken:Ljava/lang/String;

    .line 233
    invoke-virtual {p2, p3}, Lnet/oauth/OAuthMessage;->getParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p1, Lnet/oauth/OAuthAccessor;->tokenSecret:Ljava/lang/String;

    return-object p2
.end method

.method public getHttpClient()Lnet/oauth/http/HttpClient;
    .locals 1

    .line 78
    iget-object v0, p0, Lnet/oauth/client/OAuthClient;->http:Lnet/oauth/http/HttpClient;

    return-object v0
.end method

.method public getHttpParameters()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 87
    iget-object v0, p0, Lnet/oauth/client/OAuthClient;->httpParameters:Ljava/util/Map;

    return-object v0
.end method

.method public getRequestToken(Lnet/oauth/OAuthAccessor;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lnet/oauth/OAuthException;,
            Ljava/net/URISyntaxException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 104
    invoke-virtual {p0, p1, v0}, Lnet/oauth/client/OAuthClient;->getRequestToken(Lnet/oauth/OAuthAccessor;Ljava/lang/String;)V

    return-void
.end method

.method public getRequestToken(Lnet/oauth/OAuthAccessor;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lnet/oauth/OAuthException;,
            Ljava/net/URISyntaxException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 124
    invoke-virtual {p0, p1, p2, v0}, Lnet/oauth/client/OAuthClient;->getRequestToken(Lnet/oauth/OAuthAccessor;Ljava/lang/String;Ljava/util/Collection;)V

    return-void
.end method

.method public getRequestToken(Lnet/oauth/OAuthAccessor;Ljava/lang/String;Ljava/util/Collection;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lnet/oauth/OAuthAccessor;",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "+",
            "Ljava/util/Map$Entry;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lnet/oauth/OAuthException;,
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .line 148
    invoke-virtual {p0, p1, p2, p3}, Lnet/oauth/client/OAuthClient;->getRequestTokenResponse(Lnet/oauth/OAuthAccessor;Ljava/lang/String;Ljava/util/Collection;)Lnet/oauth/OAuthMessage;

    return-void
.end method

.method public getRequestTokenResponse(Lnet/oauth/OAuthAccessor;Ljava/lang/String;Ljava/util/Collection;)Lnet/oauth/OAuthMessage;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lnet/oauth/OAuthAccessor;",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "+",
            "Ljava/util/Map$Entry;",
            ">;)",
            "Lnet/oauth/OAuthMessage;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lnet/oauth/OAuthException;,
            Ljava/net/URISyntaxException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 173
    iput-object v0, p1, Lnet/oauth/OAuthAccessor;->accessToken:Ljava/lang/String;

    .line 174
    iput-object v0, p1, Lnet/oauth/OAuthAccessor;->tokenSecret:Ljava/lang/String;

    const-string v0, "oauth_accessor_secret"

    .line 179
    invoke-virtual {p1, v0}, Lnet/oauth/OAuthAccessor;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1

    if-nez p3, :cond_0

    .line 181
    new-instance p3, Ljava/util/ArrayList;

    const/4 v2, 0x1

    .line 182
    invoke-direct {p3, v2}, Ljava/util/ArrayList;-><init>(I)V

    goto :goto_0

    .line 183
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object p3, v2

    .line 184
    :goto_0
    new-instance v2, Lnet/oauth/OAuth$Parameter;

    .line 185
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v0, v1}, Lnet/oauth/OAuth$Parameter;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    invoke-interface {p3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 191
    :cond_1
    iget-object v0, p1, Lnet/oauth/OAuthAccessor;->consumer:Lnet/oauth/OAuthConsumer;

    iget-object v0, v0, Lnet/oauth/OAuthConsumer;->serviceProvider:Lnet/oauth/OAuthServiceProvider;

    iget-object v0, v0, Lnet/oauth/OAuthServiceProvider;->requestTokenURL:Ljava/lang/String;

    .line 190
    invoke-virtual {p0, p1, p2, v0, p3}, Lnet/oauth/client/OAuthClient;->invoke(Lnet/oauth/OAuthAccessor;Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;)Lnet/oauth/OAuthMessage;

    move-result-object p2

    const-string p3, "oauth_token"

    .line 192
    invoke-virtual {p2, p3}, Lnet/oauth/OAuthMessage;->getParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lnet/oauth/OAuthAccessor;->requestToken:Ljava/lang/String;

    const-string v0, "oauth_token_secret"

    .line 193
    invoke-virtual {p2, v0}, Lnet/oauth/OAuthMessage;->getParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lnet/oauth/OAuthAccessor;->tokenSecret:Ljava/lang/String;

    .line 194
    filled-new-array {p3, v0}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lnet/oauth/OAuthMessage;->requireParameters([Ljava/lang/String;)V

    return-object p2
.end method

.method public invoke(Lnet/oauth/OAuthAccessor;Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;)Lnet/oauth/OAuthMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lnet/oauth/OAuthAccessor;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "+",
            "Ljava/util/Map$Entry;",
            ">;)",
            "Lnet/oauth/OAuthMessage;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lnet/oauth/OAuthException;,
            Ljava/net/URISyntaxException;
        }
    .end annotation

    .line 252
    invoke-virtual {p1, p2, p3, p4}, Lnet/oauth/OAuthAccessor;->newRequestMessage(Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;)Lnet/oauth/OAuthMessage;

    move-result-object p2

    .line 253
    iget-object p3, p1, Lnet/oauth/OAuthAccessor;->consumer:Lnet/oauth/OAuthConsumer;

    const-string p4, "HTTP.header.Accept-Encoding"

    invoke-virtual {p3, p4}, Lnet/oauth/OAuthConsumer;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    if-eqz p3, :cond_0

    .line 255
    invoke-virtual {p2}, Lnet/oauth/OAuthMessage;->getHeaders()Ljava/util/List;

    move-result-object p4

    new-instance v0, Lnet/oauth/OAuth$Parameter;

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v1, "Accept-Encoding"

    invoke-direct {v0, v1, p3}, Lnet/oauth/OAuth$Parameter;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 257
    :cond_0
    iget-object p1, p1, Lnet/oauth/OAuthAccessor;->consumer:Lnet/oauth/OAuthConsumer;

    const-string p3, "parameterStyle"

    invoke-virtual {p1, p3}, Lnet/oauth/OAuthConsumer;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_1

    .line 258
    sget-object p1, Lnet/oauth/ParameterStyle;->BODY:Lnet/oauth/ParameterStyle;

    goto :goto_0

    .line 259
    :cond_1
    const-class p3, Lnet/oauth/ParameterStyle;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p1

    check-cast p1, Lnet/oauth/ParameterStyle;

    .line 260
    :goto_0
    invoke-virtual {p0, p2, p1}, Lnet/oauth/client/OAuthClient;->invoke(Lnet/oauth/OAuthMessage;Lnet/oauth/ParameterStyle;)Lnet/oauth/OAuthMessage;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Lnet/oauth/OAuthAccessor;Ljava/lang/String;Ljava/util/Collection;)Lnet/oauth/OAuthMessage;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lnet/oauth/OAuthAccessor;",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "+",
            "Ljava/util/Map$Entry;",
            ">;)",
            "Lnet/oauth/OAuthMessage;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lnet/oauth/OAuthException;,
            Ljava/net/URISyntaxException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 290
    invoke-virtual {p0, p1, v0, p2, p3}, Lnet/oauth/client/OAuthClient;->invoke(Lnet/oauth/OAuthAccessor;Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;)Lnet/oauth/OAuthMessage;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Lnet/oauth/OAuthMessage;Lnet/oauth/ParameterStyle;)Lnet/oauth/OAuthMessage;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lnet/oauth/OAuthException;
        }
    .end annotation

    .line 304
    invoke-virtual {p0, p1, p2}, Lnet/oauth/client/OAuthClient;->access(Lnet/oauth/OAuthMessage;Lnet/oauth/ParameterStyle;)Lnet/oauth/client/OAuthResponseMessage;

    move-result-object p1

    .line 305
    invoke-virtual {p1}, Lnet/oauth/client/OAuthResponseMessage;->getHttpResponse()Lnet/oauth/http/HttpResponseMessage;

    move-result-object p2

    invoke-virtual {p2}, Lnet/oauth/http/HttpResponseMessage;->getStatusCode()I

    move-result p2

    div-int/lit8 p2, p2, 0x64

    const/4 v0, 0x2

    if-ne p2, v0, :cond_0

    return-object p1

    .line 306
    :cond_0
    invoke-virtual {p1}, Lnet/oauth/client/OAuthResponseMessage;->toOAuthProblemException()Lnet/oauth/OAuthProblemException;

    move-result-object p1

    throw p1
.end method

.method public invoke(Lnet/oauth/OAuthMessage;Lnet/oauth/client/OAuthClient$ParameterStyle;)Lnet/oauth/OAuthMessage;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lnet/oauth/OAuthException;
        }
    .end annotation

    .line 346
    invoke-virtual {p2}, Lnet/oauth/client/OAuthClient$ParameterStyle;->getReplacement()Lnet/oauth/ParameterStyle;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lnet/oauth/client/OAuthClient;->invoke(Lnet/oauth/OAuthMessage;Lnet/oauth/ParameterStyle;)Lnet/oauth/OAuthMessage;

    move-result-object p1

    return-object p1
.end method

.method public setHttpClient(Lnet/oauth/http/HttpClient;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lnet/oauth/client/OAuthClient;->http:Lnet/oauth/http/HttpClient;

    return-void
.end method
