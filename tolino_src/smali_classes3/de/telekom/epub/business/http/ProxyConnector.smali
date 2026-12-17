.class public final Lde/telekom/epub/business/http/ProxyConnector;
.super Ljava/lang/Object;
.source "ProxyConnector.java"


# static fields
.field public static final FEEDBACK_MULTIPART_NAME_JSON:Ljava/lang/String; = "feedback"

.field public static final FEEDBACK_MULTIPART_NAME_SCREENSHOT:Ljava/lang/String; = "screenshot"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final SOCKET_OPERATION_TIMEOUT:I = 0xea60

.field private static androidHttpClient:Lorg/apache/http/client/HttpClient;

.field private static instance:Lde/telekom/epub/business/http/ProxyConnector;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 84
    const-class v0, Lde/telekom/epub/business/http/ProxyConnector;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/http/ProxyConnector;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 6

    .line 162
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 163
    new-instance v0, Lorg/apache/http/conn/scheme/SchemeRegistry;

    invoke-direct {v0}, Lorg/apache/http/conn/scheme/SchemeRegistry;-><init>()V

    .line 165
    new-instance v1, Lorg/apache/http/conn/scheme/Scheme;

    invoke-static {}, Lorg/apache/http/conn/scheme/PlainSocketFactory;->getSocketFactory()Lorg/apache/http/conn/scheme/PlainSocketFactory;

    move-result-object v2

    const-string v3, "http"

    const/16 v4, 0x50

    invoke-direct {v1, v3, v2, v4}, Lorg/apache/http/conn/scheme/Scheme;-><init>(Ljava/lang/String;Lorg/apache/http/conn/scheme/SocketFactory;I)V

    invoke-virtual {v0, v1}, Lorg/apache/http/conn/scheme/SchemeRegistry;->register(Lorg/apache/http/conn/scheme/Scheme;)Lorg/apache/http/conn/scheme/Scheme;

    .line 166
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isUseSSL()Z

    move-result v1

    const/16 v2, 0x1bb

    const-string v3, "https"

    if-nez v1, :cond_0

    .line 168
    new-instance v1, Lorg/apache/http/conn/scheme/Scheme;

    new-instance v4, Lde/telekom/epub/business/http/UnsafeSSLSocketFactory;

    invoke-direct {v4}, Lde/telekom/epub/business/http/UnsafeSSLSocketFactory;-><init>()V

    invoke-direct {v1, v3, v4, v2}, Lorg/apache/http/conn/scheme/Scheme;-><init>(Ljava/lang/String;Lorg/apache/http/conn/scheme/SocketFactory;I)V

    invoke-virtual {v0, v1}, Lorg/apache/http/conn/scheme/SchemeRegistry;->register(Lorg/apache/http/conn/scheme/Scheme;)Lorg/apache/http/conn/scheme/Scheme;

    goto :goto_0

    .line 171
    :cond_0
    new-instance v1, Lorg/apache/http/conn/scheme/Scheme;

    new-instance v4, Ldavdroid/TlsSniSocketFactory;

    const v5, 0xea60

    invoke-direct {v4, v5}, Ldavdroid/TlsSniSocketFactory;-><init>(I)V

    invoke-direct {v1, v3, v4, v2}, Lorg/apache/http/conn/scheme/Scheme;-><init>(Ljava/lang/String;Lorg/apache/http/conn/scheme/SocketFactory;I)V

    invoke-virtual {v0, v1}, Lorg/apache/http/conn/scheme/SchemeRegistry;->register(Lorg/apache/http/conn/scheme/Scheme;)Lorg/apache/http/conn/scheme/Scheme;

    .line 177
    :goto_0
    new-instance v1, Lorg/apache/http/params/BasicHttpParams;

    invoke-direct {v1}, Lorg/apache/http/params/BasicHttpParams;-><init>()V

    const/16 v2, 0x1e

    .line 178
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "http.conn-manager.max-total"

    invoke-interface {v1, v4, v3}, Lorg/apache/http/params/HttpParams;->setParameter(Ljava/lang/String;Ljava/lang/Object;)Lorg/apache/http/params/HttpParams;

    .line 179
    new-instance v3, Lorg/apache/http/conn/params/ConnPerRouteBean;

    invoke-direct {v3, v2}, Lorg/apache/http/conn/params/ConnPerRouteBean;-><init>(I)V

    const-string v2, "http.conn-manager.max-per-route"

    invoke-interface {v1, v2, v3}, Lorg/apache/http/params/HttpParams;->setParameter(Ljava/lang/String;Ljava/lang/Object;)Lorg/apache/http/params/HttpParams;

    const/4 v2, 0x0

    .line 180
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "http.protocol.expect-continue"

    invoke-interface {v1, v3, v2}, Lorg/apache/http/params/HttpParams;->setParameter(Ljava/lang/String;Ljava/lang/Object;)Lorg/apache/http/params/HttpParams;

    .line 181
    sget-object v2, Lorg/apache/http/HttpVersion;->HTTP_1_1:Lorg/apache/http/HttpVersion;

    invoke-static {v1, v2}, Lorg/apache/http/params/HttpProtocolParams;->setVersion(Lorg/apache/http/params/HttpParams;Lorg/apache/http/ProtocolVersion;)V

    .line 182
    new-instance v2, Lorg/apache/http/impl/conn/tsccm/ThreadSafeClientConnManager;

    invoke-direct {v2, v1, v0}, Lorg/apache/http/impl/conn/tsccm/ThreadSafeClientConnManager;-><init>(Lorg/apache/http/params/HttpParams;Lorg/apache/http/conn/scheme/SchemeRegistry;)V

    .line 183
    new-instance v0, Lorg/apache/http/impl/client/DefaultHttpClient;

    invoke-direct {v0, v2, v1}, Lorg/apache/http/impl/client/DefaultHttpClient;-><init>(Lorg/apache/http/conn/ClientConnectionManager;Lorg/apache/http/params/HttpParams;)V

    sput-object v0, Lde/telekom/epub/business/http/ProxyConnector;->androidHttpClient:Lorg/apache/http/client/HttpClient;

    return-void
.end method

.method private addHeaders(Ljava/util/List;Lorg/apache/http/client/methods/HttpUriRequest;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/apache/http/Header;",
            ">;",
            "Lorg/apache/http/client/methods/HttpUriRequest;",
            ")V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 189
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/http/Header;

    .line 190
    invoke-interface {p2, v0}, Lorg/apache/http/client/methods/HttpUriRequest;->addHeader(Lorg/apache/http/Header;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private createStringEntity(Ljava/lang/String;)Lorg/apache/http/entity/StringEntity;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 198
    :try_start_0
    new-instance v0, Lorg/apache/http/entity/StringEntity;

    const-string v1, "UTF-8"

    invoke-direct {v0, p1, v1}, Lorg/apache/http/entity/StringEntity;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p1

    .line 200
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendException;

    invoke-direct {v0, p1}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private createUploadHeader(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lorg/apache/http/Header;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 206
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 208
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v1

    .line 209
    invoke-virtual {v1}, Lde/telekom/epub/business/TokenManager;->isAuthenticated()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 212
    invoke-virtual {v1}, Lde/telekom/epub/business/TokenManager;->getAccessToken()Ljava/lang/String;

    move-result-object v1

    .line 213
    new-instance v2, Lorg/apache/http/message/BasicHeader;

    const-string v3, "t_auth_token"

    invoke-direct {v2, v3, v1}, Lorg/apache/http/message/BasicHeader;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 214
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 215
    new-instance v1, Lorg/apache/http/message/BasicHeader;

    const-string v2, "Accept"

    const-string v3, "application/json; charset=UTF-8"

    invoke-direct {v1, v2, v3}, Lorg/apache/http/message/BasicHeader;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 216
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 217
    new-instance v1, Lorg/apache/http/message/BasicHeader;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getUniqueDeviceId()Ljava/lang/String;

    move-result-object v2

    const-string v3, "hardware_id"

    invoke-direct {v1, v3, v2}, Lorg/apache/http/message/BasicHeader;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 218
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 221
    new-instance v1, Lorg/apache/http/message/BasicHeader;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "multipart/form-data; boundary=\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\""

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "Content-Type"

    invoke-direct {v1, v2, p1}, Lorg/apache/http/message/BasicHeader;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 223
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 224
    new-instance p1, Lorg/apache/http/message/BasicHeader;

    const-string v1, "Content-Transfer-Encoding"

    const-string v2, "binary"

    invoke-direct {p1, v1, v2}, Lorg/apache/http/message/BasicHeader;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 225
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 228
    new-instance p1, Lorg/apache/http/message/BasicHeader;

    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    .line 229
    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getResellerIdStringValue()Ljava/lang/String;

    move-result-object v1

    const-string v2, "m_id"

    invoke-direct {p1, v2, v1}, Lorg/apache/http/message/BasicHeader;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 230
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 210
    :cond_0
    new-instance p1, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;

    invoke-direct {p1}, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;-><init>()V

    throw p1
.end method

.method private executeRequest(Lorg/apache/http/client/methods/HttpUriRequest;)Lde/telekom/epub/business/http/ServerResponse;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendServerException;
        }
    .end annotation

    .line 310
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_1

    .line 311
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 313
    invoke-interface {p1}, Lorg/apache/http/client/methods/HttpUriRequest;->getAllHeaders()[Lorg/apache/http/Header;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    const-string v4, ""

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v2, :cond_0

    aget-object v6, v1, v5

    .line 314
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v6}, Lorg/apache/http/Header;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v6}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    const-string v4, ","

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    .line 317
    invoke-interface {p1}, Lorg/apache/http/client/methods/HttpUriRequest;->getURI()Ljava/net/URI;

    move-result-object v2

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object v0, v1, v2

    const-string v0, "executeRequest(%s; headers: %s)"

    invoke-static {v0, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 320
    :cond_1
    :try_start_0
    sget-object v0, Lde/telekom/epub/business/http/ProxyConnector;->androidHttpClient:Lorg/apache/http/client/HttpClient;

    invoke-interface {v0, p1}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object p1

    .line 321
    invoke-direct {p0, p1}, Lde/telekom/epub/business/http/ProxyConnector;->getResponseContent(Lorg/apache/http/HttpResponse;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object p1
    :try_end_0
    .catch Lorg/apache/http/client/ClientProtocolException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 325
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 326
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendServerException;

    invoke-virtual {p1}, Ljava/io/IOException;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lde/telekom/epub/business/exceptions/BackendServerException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_1
    move-exception p1

    .line 323
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendServerException;

    invoke-virtual {p1}, Lorg/apache/http/client/ClientProtocolException;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lde/telekom/epub/business/exceptions/BackendServerException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method private executeUpload(Ljava/io/File;Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessProgressListener;Ljava/lang/String;Lorg/apache/http/client/methods/HttpPost;)Lde/telekom/epub/business/http/ServerResponse;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;,
            Lde/telekom/epub/business/exceptions/BackendException;,
            Ljava/io/FileNotFoundException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;,
            Lde/telekom/epub/business/exceptions/BackendServerException;
        }
    .end annotation

    .line 336
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    .line 337
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Boundary"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 338
    new-instance v2, Lde/telekom/epub/business/http/FileUploadEntity;

    invoke-direct {v2, p1, v0, p3, v1}, Lde/telekom/epub/business/http/FileUploadEntity;-><init>(Ljava/io/File;Ljava/util/UUID;Lde/telekom/epub/business/listener/BusinessProgressListener;Ljava/lang/String;)V

    .line 339
    invoke-virtual {v2}, Lde/telekom/epub/business/http/FileUploadEntity;->addControlPart()V

    .line 340
    invoke-virtual {v2}, Lde/telekom/epub/business/http/FileUploadEntity;->addDataPart()V

    if-eqz p4, :cond_0

    .line 342
    invoke-virtual {v2, p4}, Lde/telekom/epub/business/http/FileUploadEntity;->addIdentifierPart(Ljava/lang/String;)V

    .line 344
    :cond_0
    invoke-virtual {p5, v2}, Lorg/apache/http/client/methods/HttpPost;->setEntity(Lorg/apache/http/HttpEntity;)V

    const p1, 0x1d4c0

    .line 345
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 346
    invoke-virtual {p5}, Lorg/apache/http/client/methods/HttpPost;->getParams()Lorg/apache/http/params/HttpParams;

    move-result-object p3

    const-string p4, "http.socket.timeout"

    invoke-interface {p3, p4, p1}, Lorg/apache/http/params/HttpParams;->setParameter(Ljava/lang/String;Ljava/lang/Object;)Lorg/apache/http/params/HttpParams;

    .line 347
    invoke-direct {p0, v1}, Lde/telekom/epub/business/http/ProxyConnector;->createUploadHeader(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1, p5}, Lde/telekom/epub/business/http/ProxyConnector;->addHeaders(Ljava/util/List;Lorg/apache/http/client/methods/HttpUriRequest;)V

    .line 349
    invoke-direct {p0, p5}, Lde/telekom/epub/business/http/ProxyConnector;->executeRequest(Lorg/apache/http/client/methods/HttpUriRequest;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object p1

    .line 350
    invoke-static {p1, p2}, Lde/telekom/epub/business/http/HttpUtils;->checkServerResponse(Lde/telekom/epub/business/http/ServerResponse;Ljava/lang/String;)V

    .line 351
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 352
    sget-object p2, Lde/telekom/epub/business/http/ProxyConnector;->LOG_TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Received Response with status code: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/business/http/ServerResponse;->getStatusCode()I

    move-result p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 353
    sget-object p2, Lde/telekom/epub/business/http/ProxyConnector;->LOG_TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Received Response with message: "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/business/http/ServerResponse;->getResult()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-object p1
.end method

.method private getCashedCoverContentBody(Landroid/graphics/Bitmap;)Lorg/apache/http/entity/mime/content/ContentBody;
    .locals 3

    .line 531
    new-instance v0, Lorg/apache/commons/io/output/ByteArrayOutputStream;

    invoke-direct {v0}, Lorg/apache/commons/io/output/ByteArrayOutputStream;-><init>()V

    .line 532
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x64

    invoke-virtual {p1, v1, v2, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 533
    new-instance p1, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v0}, Lorg/apache/commons/io/output/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 534
    new-instance v0, Lorg/apache/http/entity/mime/content/InputStreamBody;

    const-string v1, "application/octet-stream"

    const-string v2, "cached_cover"

    invoke-direct {v0, p1, v1, v2}, Lorg/apache/http/entity/mime/content/InputStreamBody;-><init>(Ljava/io/InputStream;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static getInstance()Lde/telekom/epub/business/http/ProxyConnector;
    .locals 1

    .line 96
    sget-object v0, Lde/telekom/epub/business/http/ProxyConnector;->instance:Lde/telekom/epub/business/http/ProxyConnector;

    if-nez v0, :cond_0

    .line 97
    new-instance v0, Lde/telekom/epub/business/http/ProxyConnector;

    invoke-direct {v0}, Lde/telekom/epub/business/http/ProxyConnector;-><init>()V

    sput-object v0, Lde/telekom/epub/business/http/ProxyConnector;->instance:Lde/telekom/epub/business/http/ProxyConnector;

    .line 99
    :cond_0
    sget-object v0, Lde/telekom/epub/business/http/ProxyConnector;->instance:Lde/telekom/epub/business/http/ProxyConnector;

    return-object v0
.end method

.method private getResponseContent(Lorg/apache/http/HttpResponse;)Lde/telekom/epub/business/http/ServerResponse;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendServerException;
        }
    .end annotation

    .line 405
    invoke-interface {p1}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v0

    invoke-interface {v0}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result v0

    .line 406
    invoke-interface {p1}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 410
    :try_start_0
    invoke-direct {p0, v1}, Lde/telekom/epub/business/http/ProxyConnector;->isContentGzipped(Lorg/apache/http/HttpEntity;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 413
    invoke-static {v1, v2}, Lde/telekom/epub/business/http/ProxyConnector;->toStringUnGzip(Lorg/apache/http/HttpEntity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v3, "UTF-8"

    .line 415
    invoke-static {v1, v3}, Lorg/apache/http/util/EntityUtils;->toString(Lorg/apache/http/HttpEntity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 418
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendServerException;

    const-string v1, "could not retrieve the entity content as String!"

    invoke-direct {v0, v1, p1}, Lde/telekom/epub/business/exceptions/BackendServerException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_1
    const-string v1, ""

    :goto_0
    const-string v3, "Timestamp"

    .line 423
    invoke-interface {p1, v3}, Lorg/apache/http/HttpResponse;->containsHeader(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 424
    invoke-interface {p1, v3}, Lorg/apache/http/HttpResponse;->getFirstHeader(Ljava/lang/String;)Lorg/apache/http/Header;

    move-result-object v2

    .line 425
    invoke-interface {v2}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object v2

    :cond_2
    const-string v3, "Set-Cookie"

    .line 427
    invoke-interface {p1, v3}, Lorg/apache/http/HttpResponse;->containsHeader(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 428
    invoke-interface {p1, v3}, Lorg/apache/http/HttpResponse;->getFirstHeader(Ljava/lang/String;)Lorg/apache/http/Header;

    move-result-object p1

    invoke-interface {p1}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object p1

    .line 429
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v3

    invoke-virtual {v3, p1}, Lde/telekom/epub/business/TokenManager;->setjSessionId(Ljava/lang/String;)V

    .line 431
    :cond_3
    new-instance p1, Lde/telekom/epub/business/http/ServerResponse;

    invoke-direct {p1, v0, v1, v2}, Lde/telekom/epub/business/http/ServerResponse;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method

.method private isContentGzipped(Lorg/apache/http/HttpEntity;)Z
    .locals 4

    .line 436
    invoke-interface {p1}, Lorg/apache/http/HttpEntity;->getContentEncoding()Lorg/apache/http/Header;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 439
    invoke-interface {p1}, Lorg/apache/http/Header;->getName()Ljava/lang/String;

    .line 440
    invoke-interface {p1}, Lorg/apache/http/Header;->getValue()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    const-string v0, "gzip"

    .line 441
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 443
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 444
    sget-object v1, Lde/telekom/epub/business/http/ProxyConnector;->LOG_TAG:Ljava/lang/String;

    const-string v2, "contetnt is zipped."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 445
    sget-object v1, Lde/telekom/epub/business/http/ProxyConnector;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "encoding type: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method

.method public static toStringUnGzip(Lorg/apache/http/HttpEntity;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/apache/http/ParseException;
        }
    .end annotation

    if-eqz p0, :cond_4

    .line 124
    invoke-interface {p0}, Lorg/apache/http/HttpEntity;->getContent()Ljava/io/InputStream;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p0, ""

    return-object p0

    .line 128
    :cond_0
    invoke-static {p0}, Lorg/apache/http/util/EntityUtils;->getContentCharSet(Lorg/apache/http/HttpEntity;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    move-object p1, p0

    :goto_0
    if-nez p1, :cond_2

    const-string p1, "ISO-8859-1"

    .line 135
    :cond_2
    new-instance p0, Ljava/util/zip/GZIPInputStream;

    invoke-direct {p0, v0}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    .line 136
    new-instance v0, Ljava/io/InputStreamReader;

    invoke-direct {v0, p0, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    const/16 p0, 0x1000

    .line 138
    new-instance p1, Lorg/apache/http/util/CharArrayBuffer;

    invoke-direct {p1, p0}, Lorg/apache/http/util/CharArrayBuffer;-><init>(I)V

    const/16 p0, 0x400

    :try_start_0
    new-array p0, p0, [C

    .line 142
    :goto_1
    invoke-virtual {v0, p0}, Ljava/io/Reader;->read([C)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_3

    const/4 v2, 0x0

    .line 143
    invoke-virtual {p1, p0, v2, v1}, Lorg/apache/http/util/CharArrayBuffer;->append([CII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 146
    :cond_3
    invoke-virtual {v0}, Ljava/io/Reader;->close()V

    .line 148
    invoke-virtual {p1}, Lorg/apache/http/util/CharArrayBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p0

    .line 146
    invoke-virtual {v0}, Ljava/io/Reader;->close()V

    .line 147
    throw p0

    .line 122
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "HTTP entity may not be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :goto_2
    throw p0

    :goto_3
    goto :goto_2
.end method

.method private unzipContent(Lorg/apache/http/HttpEntity;)Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendServerException;
        }
    .end annotation

    const-string v0, "error occured while closing streams: "

    .line 598
    invoke-static {p1}, Lorg/apache/http/util/EntityUtils;->getContentCharSet(Lorg/apache/http/HttpEntity;)Ljava/lang/String;

    move-result-object v1

    .line 599
    invoke-interface {p1}, Lorg/apache/http/HttpEntity;->getContentLength()J

    move-result-wide v2

    const-wide/32 v4, 0x7fffffff

    cmp-long v6, v4, v2

    if-ltz v6, :cond_6

    const/4 v2, 0x0

    .line 608
    :try_start_0
    invoke-static {p1}, Landroid/net/http/AndroidHttpClient;->getUngzippedContent(Lorg/apache/http/HttpEntity;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_8
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_7
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-nez v1, :cond_0

    :try_start_1
    const-string v1, "ISO-8859-1"

    .line 612
    :cond_0
    new-instance v3, Ljava/util/zip/GZIPInputStream;

    invoke-direct {v3, p1}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_6
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_5
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 613
    :try_start_2
    new-instance v4, Ljava/io/InputStreamReader;

    invoke-direct {v4, v3, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 614
    :try_start_3
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const/16 v2, 0x400

    new-array v2, v2, [C

    .line 616
    :goto_0
    invoke-virtual {v4, v2}, Ljava/io/Reader;->read([C)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_1

    .line 617
    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append([C)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 619
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_3
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz p1, :cond_2

    .line 627
    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_2

    .line 630
    :cond_2
    :goto_1
    invoke-virtual {v3}, Ljava/util/zip/GZIPInputStream;->close()V

    .line 633
    invoke-virtual {v4}, Ljava/io/Reader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_3

    .line 636
    :goto_2
    sget-object v2, Lde/telekom/epub/business/http/ProxyConnector;->LOG_TAG:Ljava/lang/String;

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 637
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    :goto_3
    return-object v1

    :catchall_0
    move-exception v1

    goto :goto_4

    :catch_1
    move-exception v1

    goto :goto_5

    :catch_2
    move-exception v1

    goto :goto_6

    :catchall_1
    move-exception v1

    move-object v4, v2

    goto :goto_4

    :catch_3
    move-exception v1

    move-object v4, v2

    goto :goto_5

    :catch_4
    move-exception v1

    move-object v4, v2

    goto :goto_6

    :catchall_2
    move-exception v1

    move-object v3, v2

    move-object v4, v3

    :goto_4
    move-object v2, p1

    goto :goto_9

    :catch_5
    move-exception v1

    move-object v3, v2

    move-object v4, v3

    :goto_5
    move-object v2, p1

    goto :goto_7

    :catch_6
    move-exception v1

    move-object v3, v2

    move-object v4, v3

    :goto_6
    move-object v2, p1

    goto :goto_8

    :catchall_3
    move-exception v1

    move-object v3, v2

    move-object v4, v3

    goto :goto_9

    :catch_7
    move-exception v1

    move-object v3, v2

    move-object v4, v3

    .line 623
    :goto_7
    :try_start_5
    new-instance p1, Lde/telekom/epub/business/exceptions/BackendServerException;

    invoke-direct {p1, v1}, Lde/telekom/epub/business/exceptions/BackendServerException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :catch_8
    move-exception v1

    move-object v3, v2

    move-object v4, v3

    .line 621
    :goto_8
    new-instance p1, Lde/telekom/epub/business/exceptions/BackendServerException;

    invoke-direct {p1, v1}, Lde/telekom/epub/business/exceptions/BackendServerException;-><init>(Ljava/lang/Throwable;)V

    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    :catchall_4
    move-exception v1

    :goto_9
    if-eqz v2, :cond_3

    .line 627
    :try_start_6
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    goto :goto_a

    :catch_9
    move-exception p1

    goto :goto_b

    :cond_3
    :goto_a
    if-eqz v3, :cond_4

    .line 630
    invoke-virtual {v3}, Ljava/util/zip/GZIPInputStream;->close()V

    :cond_4
    if-eqz v4, :cond_5

    .line 633
    invoke-virtual {v4}, Ljava/io/Reader;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_9

    goto :goto_c

    .line 636
    :goto_b
    sget-object v2, Lde/telekom/epub/business/http/ProxyConnector;->LOG_TAG:Ljava/lang/String;

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 637
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 639
    :cond_5
    :goto_c
    throw v1

    .line 602
    :cond_6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "The length of the content is too large to store in memory"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_e

    :goto_d
    throw p1

    :goto_e
    goto :goto_d
.end method


# virtual methods
.method public delete(Ljava/lang/String;Ljava/util/List;)Lde/telekom/epub/business/http/ServerResponse;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/apache/http/Header;",
            ">;)",
            "Lde/telekom/epub/business/http/ServerResponse;"
        }
    .end annotation

    .line 243
    new-instance v0, Lorg/apache/http/client/methods/HttpDelete;

    invoke-direct {v0, p1}, Lorg/apache/http/client/methods/HttpDelete;-><init>(Ljava/lang/String;)V

    .line 244
    invoke-direct {p0, p2, v0}, Lde/telekom/epub/business/http/ProxyConnector;->addHeaders(Ljava/util/List;Lorg/apache/http/client/methods/HttpUriRequest;)V

    .line 247
    :try_start_0
    sget-object p1, Lde/telekom/epub/business/http/ProxyConnector;->androidHttpClient:Lorg/apache/http/client/HttpClient;

    invoke-interface {p1, v0}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object p1

    .line 248
    invoke-direct {p0, p1}, Lde/telekom/epub/business/http/ProxyConnector;->getResponseContent(Lorg/apache/http/HttpResponse;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object p1
    :try_end_0
    .catch Lorg/apache/http/client/ClientProtocolException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lde/telekom/epub/business/exceptions/BackendServerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 254
    invoke-virtual {p1}, Lde/telekom/epub/business/exceptions/BackendServerException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p1

    .line 252
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    :catch_2
    move-exception p1

    .line 250
    invoke-virtual {p1}, Lorg/apache/http/client/ClientProtocolException;->printStackTrace()V

    :goto_0
    const/4 p1, 0x0

    :goto_1
    return-object p1
.end method

.method public downloadBitmap(Ljava/lang/String;Ljava/lang/String;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    const-string v0, "DOWNLOAD/Bitmap -> Error: %s"

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 261
    invoke-static {v1, v2}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(ZZ)V

    .line 262
    new-instance v3, Lorg/apache/http/client/methods/HttpGet;

    invoke-direct {v3, p1}, Lorg/apache/http/client/methods/HttpGet;-><init>(Ljava/lang/String;)V

    .line 264
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v4

    invoke-virtual {v4}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getResellerIdStringValue()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    const-string v5, "m_id"

    .line 266
    invoke-interface {v3, v5, v4}, Lorg/apache/http/client/methods/HttpUriRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v4, 0x0

    .line 272
    :try_start_0
    sget-object v5, Lde/telekom/epub/business/http/ProxyConnector;->androidHttpClient:Lorg/apache/http/client/HttpClient;

    invoke-interface {v5, v3}, Lorg/apache/http/client/HttpClient;->execute(Lorg/apache/http/client/methods/HttpUriRequest;)Lorg/apache/http/HttpResponse;

    move-result-object v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v5, 0x0

    goto :goto_0

    :catch_0
    move-exception v3

    new-array v5, v2, [Ljava/lang/Object;

    .line 274
    invoke-virtual {v3}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v5, v1

    invoke-static {v0, v5}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    move-object v3, v4

    const/4 v5, 0x1

    :goto_0
    if-eqz v3, :cond_2

    new-array v6, v2, [Ljava/lang/Object;

    .line 280
    invoke-interface {v3}, Lorg/apache/http/HttpResponse;->getAllHeaders()[Lorg/apache/http/Header;

    move-result-object v7

    invoke-static {v7}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v1

    const-string v7, "DOWNLOAD/Bitmap response: Headers %s"

    invoke-static {v7, v6}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v6, v2, [Ljava/lang/Object;

    .line 281
    invoke-interface {v3}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v7

    invoke-interface {v7}, Lorg/apache/http/HttpEntity;->getContentLength()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    aput-object v7, v6, v1

    const-string v7, "DOWNLOAD/Bitmap response: entity length %s"

    invoke-static {v7, v6}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 282
    invoke-interface {v3}, Lorg/apache/http/HttpResponse;->getStatusLine()Lorg/apache/http/StatusLine;

    move-result-object v6

    invoke-interface {v6}, Lorg/apache/http/StatusLine;->getStatusCode()I

    move-result v6

    .line 283
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "DOWNLOAD/Bitmap status code was "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " for url "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " , localPath "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-array v8, v1, [Ljava/lang/Object;

    invoke-static {v7, v8}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/16 v7, 0xc8

    if-ne v6, v7, :cond_1

    .line 285
    invoke-interface {v3}, Lorg/apache/http/HttpResponse;->getEntity()Lorg/apache/http/HttpEntity;

    move-result-object v4

    goto :goto_1

    :cond_1
    new-array v3, v2, [Ljava/lang/Object;

    .line 287
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v1

    const-string v5, "DOWNLOAD/Bitmap -> Error: backend replied with status code %s"

    invoke-static {v5, v3}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v5, 0x1

    :goto_1
    if-nez v5, :cond_2

    if-eqz v4, :cond_2

    .line 292
    :try_start_1
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 293
    :try_start_2
    invoke-interface {v4, v3}, Lorg/apache/http/HttpEntity;->writeTo(Ljava/io/OutputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 294
    :try_start_3
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_3

    :catchall_0
    move-exception p2

    .line 292
    :try_start_4
    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v4

    .line 294
    :try_start_5
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v3

    :try_start_6
    invoke-virtual {p2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v4
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1

    :catch_1
    move-exception p2

    new-array v3, v2, [Ljava/lang/Object;

    .line 295
    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v1

    invoke-static {v0, v3}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 297
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_4

    :cond_2
    :goto_3
    move v2, v5

    :goto_4
    if-nez v2, :cond_3

    return-void

    .line 303
    :cond_3
    invoke-static {p1}, Lde/telekom/epub/persistence/CorruptContentManager;->putCover(Ljava/lang/String;)V

    .line 304
    new-instance p1, Lde/telekom/epub/business/exceptions/BackendServerException;

    const-string p2, "DOWNLOAD/Bitmap FAILED"

    invoke-direct {p1, p2}, Lde/telekom/epub/business/exceptions/BackendServerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public get(Ljava/lang/String;)Lde/telekom/epub/business/http/ServerResponse;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 369
    new-instance v0, Lorg/apache/http/client/methods/HttpGet;

    invoke-direct {v0, p1}, Lorg/apache/http/client/methods/HttpGet;-><init>(Ljava/lang/String;)V

    .line 370
    invoke-direct {p0, v0}, Lde/telekom/epub/business/http/ProxyConnector;->executeRequest(Lorg/apache/http/client/methods/HttpUriRequest;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object p1

    return-object p1
.end method

.method public get(Ljava/lang/String;Ljava/util/List;)Lde/telekom/epub/business/http/ServerResponse;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/apache/http/Header;",
            ">;)",
            "Lde/telekom/epub/business/http/ServerResponse;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendServerException;
        }
    .end annotation

    .line 386
    new-instance v0, Lorg/apache/http/client/methods/HttpGet;

    invoke-direct {v0, p1}, Lorg/apache/http/client/methods/HttpGet;-><init>(Ljava/lang/String;)V

    .line 387
    invoke-direct {p0, p2, v0}, Lde/telekom/epub/business/http/ProxyConnector;->addHeaders(Ljava/util/List;Lorg/apache/http/client/methods/HttpUriRequest;)V

    .line 388
    invoke-direct {p0, v0}, Lde/telekom/epub/business/http/ProxyConnector;->executeRequest(Lorg/apache/http/client/methods/HttpUriRequest;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object p1

    return-object p1
.end method

.method public get(Ljava/lang/String;Ljava/util/List;Lorg/apache/http/params/HttpParams;)Lde/telekom/epub/business/http/ServerResponse;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/apache/http/Header;",
            ">;",
            "Lorg/apache/http/params/HttpParams;",
            ")",
            "Lde/telekom/epub/business/http/ServerResponse;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 395
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "?deliverableId="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "deliverableId"

    invoke-interface {p3, p1}, Lorg/apache/http/params/HttpParams;->getParameter(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 396
    new-instance p3, Lorg/apache/http/client/methods/HttpGet;

    invoke-direct {p3, p1}, Lorg/apache/http/client/methods/HttpGet;-><init>(Ljava/lang/String;)V

    .line 398
    invoke-direct {p0, p2, p3}, Lde/telekom/epub/business/http/ProxyConnector;->addHeaders(Ljava/util/List;Lorg/apache/http/client/methods/HttpUriRequest;)V

    .line 399
    invoke-direct {p0, p3}, Lde/telekom/epub/business/http/ProxyConnector;->executeRequest(Lorg/apache/http/client/methods/HttpUriRequest;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object p1

    return-object p1
.end method

.method public patch(Ljava/lang/String;Ljava/util/List;)Lde/telekom/epub/business/http/ServerResponse;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/apache/http/Header;",
            ">;)",
            "Lde/telekom/epub/business/http/ServerResponse;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 546
    new-instance v0, Lde/telekom/epub/business/http/HttpPatch;

    invoke-direct {v0, p1}, Lde/telekom/epub/business/http/HttpPatch;-><init>(Ljava/lang/String;)V

    .line 547
    invoke-direct {p0, p2, v0}, Lde/telekom/epub/business/http/ProxyConnector;->addHeaders(Ljava/util/List;Lorg/apache/http/client/methods/HttpUriRequest;)V

    .line 548
    invoke-direct {p0, v0}, Lde/telekom/epub/business/http/ProxyConnector;->executeRequest(Lorg/apache/http/client/methods/HttpUriRequest;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object p1

    return-object p1
.end method

.method public patch(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lde/telekom/epub/business/http/ServerResponse;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/apache/http/Header;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lde/telekom/epub/business/http/ServerResponse;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 581
    new-instance v0, Lde/telekom/epub/business/http/HttpPatch;

    invoke-direct {v0, p1}, Lde/telekom/epub/business/http/HttpPatch;-><init>(Ljava/lang/String;)V

    .line 582
    invoke-direct {p0, p3}, Lde/telekom/epub/business/http/ProxyConnector;->createStringEntity(Ljava/lang/String;)Lorg/apache/http/entity/StringEntity;

    move-result-object p1

    .line 583
    invoke-direct {p0, p2, v0}, Lde/telekom/epub/business/http/ProxyConnector;->addHeaders(Ljava/util/List;Lorg/apache/http/client/methods/HttpUriRequest;)V

    .line 584
    invoke-virtual {v0, p1}, Lde/telekom/epub/business/http/HttpPatch;->setEntity(Lorg/apache/http/HttpEntity;)V

    .line 585
    invoke-direct {p0, v0}, Lde/telekom/epub/business/http/ProxyConnector;->executeRequest(Lorg/apache/http/client/methods/HttpUriRequest;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object p1

    return-object p1
.end method

.method public post(Ljava/lang/String;)Lde/telekom/epub/business/http/ServerResponse;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 461
    new-instance v0, Lorg/apache/http/client/methods/HttpPost;

    invoke-direct {v0, p1}, Lorg/apache/http/client/methods/HttpPost;-><init>(Ljava/lang/String;)V

    .line 462
    invoke-direct {p0, v0}, Lde/telekom/epub/business/http/ProxyConnector;->executeRequest(Lorg/apache/http/client/methods/HttpUriRequest;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object p1

    return-object p1
.end method

.method public post(Ljava/lang/String;Ljava/util/List;)Lde/telekom/epub/business/http/ServerResponse;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/apache/http/Header;",
            ">;)",
            "Lde/telekom/epub/business/http/ServerResponse;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 476
    new-instance v0, Lorg/apache/http/client/methods/HttpPost;

    invoke-direct {v0, p1}, Lorg/apache/http/client/methods/HttpPost;-><init>(Ljava/lang/String;)V

    .line 477
    invoke-direct {p0, p2, v0}, Lde/telekom/epub/business/http/ProxyConnector;->addHeaders(Ljava/util/List;Lorg/apache/http/client/methods/HttpUriRequest;)V

    .line 478
    invoke-direct {p0, v0}, Lde/telekom/epub/business/http/ProxyConnector;->executeRequest(Lorg/apache/http/client/methods/HttpUriRequest;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object p1

    return-object p1
.end method

.method public post(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lde/telekom/epub/business/http/ServerResponse;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/apache/http/Header;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lde/telekom/epub/business/http/ServerResponse;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 493
    new-instance v0, Lorg/apache/http/client/methods/HttpPost;

    invoke-direct {v0, p1}, Lorg/apache/http/client/methods/HttpPost;-><init>(Ljava/lang/String;)V

    .line 494
    invoke-direct {p0, p3}, Lde/telekom/epub/business/http/ProxyConnector;->createStringEntity(Ljava/lang/String;)Lorg/apache/http/entity/StringEntity;

    move-result-object p1

    .line 495
    invoke-direct {p0, p2, v0}, Lde/telekom/epub/business/http/ProxyConnector;->addHeaders(Ljava/util/List;Lorg/apache/http/client/methods/HttpUriRequest;)V

    .line 496
    invoke-virtual {v0, p1}, Lorg/apache/http/client/methods/HttpPost;->setEntity(Lorg/apache/http/HttpEntity;)V

    .line 497
    invoke-direct {p0, v0}, Lde/telekom/epub/business/http/ProxyConnector;->executeRequest(Lorg/apache/http/client/methods/HttpUriRequest;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object p1

    return-object p1
.end method

.method public postLostContent(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/business/http/ServerResponse;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/apache/http/Header;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lde/telekom/epub/business/http/ServerResponse;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 512
    new-instance v0, Lorg/apache/http/client/methods/HttpPost;

    invoke-direct {v0, p1}, Lorg/apache/http/client/methods/HttpPost;-><init>(Ljava/lang/String;)V

    .line 513
    new-instance p1, Lorg/apache/http/entity/mime/MultipartEntity;

    sget-object v1, Lorg/apache/http/entity/mime/HttpMultipartMode;->STRICT:Lorg/apache/http/entity/mime/HttpMultipartMode;

    sget-object v2, Lde/telekom/epub/business/http/HttpUtils;->MULTIPART_BOUNDARY:Ljava/lang/String;

    const-string v3, "UTF-8"

    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v3

    invoke-direct {p1, v1, v2, v3}, Lorg/apache/http/entity/mime/MultipartEntity;-><init>(Lorg/apache/http/entity/mime/HttpMultipartMode;Ljava/lang/String;Ljava/nio/charset/Charset;)V

    .line 515
    invoke-static {p3}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->isValidFile(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "application/octet-stream"

    const-string v3, "cover"

    if-eqz v1, :cond_0

    .line 516
    new-instance v1, Lorg/apache/http/entity/mime/content/FileBody;

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v4, v2}, Lorg/apache/http/entity/mime/content/FileBody;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1, v3, v1}, Lorg/apache/http/entity/mime/MultipartEntity;->addPart(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V

    goto :goto_0

    .line 519
    :cond_0
    invoke-static {p3}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->getCachedCover(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p3

    if-eqz p3, :cond_1

    .line 520
    invoke-static {p3}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;->calcCoverSizeBytes(Landroid/graphics/Bitmap;)I

    move-result v1

    if-lez v1, :cond_1

    .line 521
    invoke-direct {p0, p3}, Lde/telekom/epub/business/http/ProxyConnector;->getCashedCoverContentBody(Landroid/graphics/Bitmap;)Lorg/apache/http/entity/mime/content/ContentBody;

    move-result-object p3

    invoke-virtual {p1, v3, p3}, Lorg/apache/http/entity/mime/MultipartEntity;->addPart(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V

    .line 524
    :cond_1
    :goto_0
    new-instance p3, Lorg/apache/http/entity/mime/content/FileBody;

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p3, v1, v2}, Lorg/apache/http/entity/mime/content/FileBody;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string p4, "content"

    invoke-virtual {p1, p4, p3}, Lorg/apache/http/entity/mime/MultipartEntity;->addPart(Ljava/lang/String;Lorg/apache/http/entity/mime/content/ContentBody;)V

    .line 525
    invoke-virtual {v0, p1}, Lorg/apache/http/client/methods/HttpPost;->setEntity(Lorg/apache/http/HttpEntity;)V

    .line 526
    invoke-direct {p0, p2, v0}, Lde/telekom/epub/business/http/ProxyConnector;->addHeaders(Ljava/util/List;Lorg/apache/http/client/methods/HttpUriRequest;)V

    .line 527
    invoke-direct {p0, v0}, Lde/telekom/epub/business/http/ProxyConnector;->executeRequest(Lorg/apache/http/client/methods/HttpUriRequest;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object p1

    return-object p1
.end method

.method public put(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lde/telekom/epub/business/http/ServerResponse;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/apache/http/Header;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lde/telekom/epub/business/http/ServerResponse;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 562
    new-instance v0, Lorg/apache/http/client/methods/HttpPut;

    invoke-direct {v0, p1}, Lorg/apache/http/client/methods/HttpPut;-><init>(Ljava/lang/String;)V

    .line 563
    invoke-direct {p0, p3}, Lde/telekom/epub/business/http/ProxyConnector;->createStringEntity(Ljava/lang/String;)Lorg/apache/http/entity/StringEntity;

    move-result-object p1

    .line 564
    invoke-direct {p0, p2, v0}, Lde/telekom/epub/business/http/ProxyConnector;->addHeaders(Ljava/util/List;Lorg/apache/http/client/methods/HttpUriRequest;)V

    .line 565
    invoke-virtual {v0, p1}, Lorg/apache/http/client/methods/HttpPut;->setEntity(Lorg/apache/http/HttpEntity;)V

    .line 566
    invoke-direct {p0, v0}, Lde/telekom/epub/business/http/ProxyConnector;->executeRequest(Lorg/apache/http/client/methods/HttpUriRequest;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object p1

    return-object p1
.end method

.method public uploadToProxy(Ljava/io/File;Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessProgressListener;Ljava/lang/String;)Lde/telekom/epub/business/http/ServerResponse;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;,
            Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;
        }
    .end annotation

    .line 664
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 665
    sget-object v0, Lde/telekom/epub/business/http/ProxyConnector;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Execute upload with: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 668
    :cond_0
    new-instance v0, Lorg/apache/http/client/methods/HttpPost;

    invoke-direct {v0, p2}, Lorg/apache/http/client/methods/HttpPost;-><init>(Ljava/lang/String;)V

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, v0

    .line 671
    :try_start_0
    invoke-direct/range {v2 .. v7}, Lde/telekom/epub/business/http/ProxyConnector;->executeUpload(Ljava/io/File;Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessProgressListener;Ljava/lang/String;Lorg/apache/http/client/methods/HttpPost;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object p1
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendUnauthorizedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    goto :goto_1

    .line 673
    :catch_1
    :try_start_1
    new-instance v1, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;

    invoke-direct {v1}, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;-><init>()V

    .line 674
    invoke-virtual {v1}, Lde/telekom/epub/business/commands/login/CommandReLoginWithRefreshToken;->execute()V

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, v0

    .line 675
    invoke-direct/range {v2 .. v7}, Lde/telekom/epub/business/http/ProxyConnector;->executeUpload(Ljava/io/File;Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessProgressListener;Ljava/lang/String;Lorg/apache/http/client/methods/HttpPost;)Lde/telekom/epub/business/http/ServerResponse;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    return-object p1

    .line 678
    :goto_1
    :try_start_2
    instance-of p2, p1, Lde/telekom/epub/business/exceptions/BackendException;

    if-eqz p2, :cond_1

    .line 679
    check-cast p1, Lde/telekom/epub/business/exceptions/BackendException;

    throw p1

    .line 681
    :cond_1
    new-instance p2, Lde/telekom/epub/business/exceptions/BackendException;

    invoke-direct {p2, p1}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    throw p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 686
    :goto_2
    throw p1
.end method
