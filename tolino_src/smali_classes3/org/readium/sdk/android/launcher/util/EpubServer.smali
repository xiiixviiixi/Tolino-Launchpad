.class public Lorg/readium/sdk/android/launcher/util/EpubServer;
.super Ljava/lang/Object;
.source "EpubServer.java"

# interfaces
.implements Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/readium/sdk/android/launcher/util/EpubServer$DataPreProcessor;
    }
.end annotation


# static fields
.field public static final HTTP_HOST:Ljava/lang/String; = "127.0.0.1"

.field public static final HTTP_PORT:I = 0x1f90

.field public static final MIME_TYPES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "EpubServer"


# instance fields
.field private final criticalSectionSynchronizedLock:Ljava/lang/Object;

.field private final dataPreProcessor:Lorg/readium/sdk/android/launcher/util/EpubServer$DataPreProcessor;

.field mAsyncServer:Lcom/koushikdutta/async/AsyncServer;

.field private final mHTTPDateFormat:Ljava/text/SimpleDateFormat;

.field mHostName:Ljava/lang/String;

.field mHttpServer:Lcom/koushikdutta/async/http/server/AsyncHttpServer;

.field private final mPackage:Lorg/readium/sdk/android/Package;

.field mPortNumber:I

.field private final quiet:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 87
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "html"

    const-string v2, "application/xhtml+xml"

    .line 88
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "xhtml"

    .line 89
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "xml"

    const-string v2, "application/xml"

    .line 90
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "htm"

    const-string v2, "text/html"

    .line 91
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "css"

    const-string v2, "text/css"

    .line 92
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "java"

    const-string v2, "text/x-java-source, text/java"

    .line 93
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "txt"

    const-string v2, "text/plain"

    .line 94
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "asc"

    .line 95
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "gif"

    const-string v2, "image/gif"

    .line 96
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "jpg"

    const-string v2, "image/jpeg"

    .line 97
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "jpeg"

    .line 98
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "png"

    const-string v2, "image/png"

    .line 99
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "mp3"

    const-string v2, "audio/mpeg"

    .line 100
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "m3u"

    const-string v2, "audio/mpeg-url"

    .line 101
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "mp4"

    const-string v2, "video/mp4"

    .line 102
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "ogv"

    const-string v2, "video/ogg"

    .line 103
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "flv"

    const-string v2, "video/x-flv"

    .line 104
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "mov"

    const-string v2, "video/quicktime"

    .line 105
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "swf"

    const-string v2, "application/x-shockwave-flash"

    .line 106
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "js"

    const-string v2, "application/javascript"

    .line 107
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "pdf"

    const-string v2, "application/pdf"

    .line 108
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "doc"

    const-string v2, "application/msword"

    .line 109
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "ogg"

    const-string v2, "application/x-ogg"

    .line 110
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "zip"

    const-string v2, "application/octet-stream"

    .line 111
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "exe"

    .line 112
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "class"

    .line 113
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "webm"

    const-string v2, "video/webm"

    .line 114
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lorg/readium/sdk/android/launcher/util/EpubServer;->MIME_TYPES:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILorg/readium/sdk/android/Package;ZLorg/readium/sdk/android/launcher/util/EpubServer$DataPreProcessor;)V
    .locals 1

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 158
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lorg/readium/sdk/android/launcher/util/EpubServer;->criticalSectionSynchronizedLock:Ljava/lang/Object;

    .line 126
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/util/EpubServer;->mHostName:Ljava/lang/String;

    .line 127
    iput p2, p0, Lorg/readium/sdk/android/launcher/util/EpubServer;->mPortNumber:I

    .line 128
    iput-object p3, p0, Lorg/readium/sdk/android/launcher/util/EpubServer;->mPackage:Lorg/readium/sdk/android/Package;

    .line 129
    iput-boolean p4, p0, Lorg/readium/sdk/android/launcher/util/EpubServer;->quiet:Z

    .line 130
    iput-object p5, p0, Lorg/readium/sdk/android/launcher/util/EpubServer;->dataPreProcessor:Lorg/readium/sdk/android/launcher/util/EpubServer$DataPreProcessor;

    .line 131
    new-instance p1, Lcom/koushikdutta/async/http/server/AsyncHttpServer;

    invoke-direct {p1}, Lcom/koushikdutta/async/http/server/AsyncHttpServer;-><init>()V

    iput-object p1, p0, Lorg/readium/sdk/android/launcher/util/EpubServer;->mHttpServer:Lcom/koushikdutta/async/http/server/AsyncHttpServer;

    .line 132
    new-instance p1, Lcom/koushikdutta/async/AsyncServer;

    invoke-direct {p1}, Lcom/koushikdutta/async/AsyncServer;-><init>()V

    iput-object p1, p0, Lorg/readium/sdk/android/launcher/util/EpubServer;->mAsyncServer:Lcom/koushikdutta/async/AsyncServer;

    .line 133
    new-instance p1, Ljava/text/SimpleDateFormat;

    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string p3, "EEE, dd MMM yyyy HH:mm:ss z"

    invoke-direct {p1, p3, p2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object p1, p0, Lorg/readium/sdk/android/launcher/util/EpubServer;->mHTTPDateFormat:Ljava/text/SimpleDateFormat;

    const-string p2, "GMT"

    .line 135
    invoke-static {p2}, Lj$/util/DesugarTimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 137
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/util/EpubServer;->mHttpServer:Lcom/koushikdutta/async/http/server/AsyncHttpServer;

    const-string p2, ".*"

    invoke-virtual {p1, p2, p0}, Lcom/koushikdutta/async/http/server/AsyncHttpServer;->get(Ljava/lang/String;Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;)V

    return-void
.end method


# virtual methods
.method getPackage()Lorg/readium/sdk/android/Package;
    .locals 1

    .line 141
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/util/EpubServer;->mPackage:Lorg/readium/sdk/android/Package;

    return-object v0
.end method

.method public onRequest(Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;)V
    .locals 12

    .line 164
    invoke-interface {p1}, Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 166
    iget-boolean v1, p0, Lorg/readium/sdk/android/launcher/util/EpubServer;->quiet:Z

    if-nez v1, :cond_1

    const-string v1, "EpubServer"

    .line 167
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1}, Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;->getMethod()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    invoke-interface {p1}, Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;->getHeaders()Lcom/koushikdutta/async/http/Headers;

    move-result-object v1

    invoke-virtual {v1}, Lcom/koushikdutta/async/http/Headers;->getMultiMap()Lcom/koushikdutta/async/http/Multimap;

    move-result-object v1

    invoke-virtual {v1}, Lcom/koushikdutta/async/http/Multimap;->keySet()Ljava/util/Set;

    move-result-object v1

    .line 170
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 171
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 172
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "EpubServer"

    .line 173
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  HDR: \'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\' = \'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 174
    invoke-interface {p1}, Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;->getHeaders()Lcom/koushikdutta/async/http/Headers;

    move-result-object v5

    invoke-virtual {v5, v2}, Lcom/koushikdutta/async/http/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\'"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 173
    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 176
    :cond_0
    invoke-interface {p1}, Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;->getQuery()Lcom/koushikdutta/async/http/Multimap;

    move-result-object v1

    invoke-virtual {v1}, Lcom/koushikdutta/async/http/Multimap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 177
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 178
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "EpubServer"

    .line 179
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  PRM: \'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\' = \'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 180
    invoke-interface {p1}, Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;->getQuery()Lcom/koushikdutta/async/http/Multimap;

    move-result-object v5

    invoke-virtual {v5, v2}, Lcom/koushikdutta/async/http/Multimap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "\'"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 179
    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_1
    const-string v1, "http://127.0.0.1:8080/"

    .line 185
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_2

    const/16 v1, 0x16

    .line 186
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :cond_2
    const-string v1, "/"

    .line 187
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :cond_3
    const/16 v1, 0x3f

    .line 189
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v3, 0x0

    if-ltz v1, :cond_4

    .line 191
    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_4
    const/16 v1, 0x23

    .line 194
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_5

    .line 196
    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 199
    :cond_5
    invoke-virtual {p0}, Lorg/readium/sdk/android/launcher/util/EpubServer;->getPackage()Lorg/readium/sdk/android/Package;

    move-result-object v1

    .line 202
    iget-object v4, p0, Lorg/readium/sdk/android/launcher/util/EpubServer;->criticalSectionSynchronizedLock:Ljava/lang/Object;

    monitor-enter v4

    .line 203
    :try_start_0
    invoke-virtual {v1, v0}, Lorg/readium/sdk/android/Package;->getArchiveInfoSize(Ljava/lang/String;)I

    move-result v5

    .line 204
    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-gtz v5, :cond_6

    const/16 p1, 0x194

    .line 207
    invoke-interface {p2, p1}, Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;->code(I)Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;

    const-string p1, "Error 404, file not found."

    .line 208
    invoke-interface {p2, p1}, Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;->send(Ljava/lang/String;)V

    return-void

    :cond_6
    const/16 v4, 0x2e

    .line 213
    invoke-virtual {v0, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    const/4 v6, 0x0

    if-ltz v4, :cond_7

    .line 215
    sget-object v7, Lorg/readium/sdk/android/launcher/util/EpubServer;->MIME_TYPES:Ljava/util/Map;

    add-int/2addr v4, v2

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v7, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    goto :goto_2

    :cond_7
    move-object v4, v6

    :goto_2
    if-nez v4, :cond_8

    const-string v4, "application/octet-stream"

    .line 221
    :cond_8
    invoke-virtual {v1, v0}, Lorg/readium/sdk/android/Package;->getManifestItem(Ljava/lang/String;)Lorg/readium/sdk/android/ManifestItem;

    move-result-object v7

    if-eqz v7, :cond_9

    .line 222
    invoke-virtual {v7}, Lorg/readium/sdk/android/ManifestItem;->getMediaType()Ljava/lang/String;

    move-result-object v6

    :cond_9
    const-string v8, "application/xhtml+xml"

    .line 223
    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_a

    const-string v8, "application/xml"

    .line 224
    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_a

    if-eqz v6, :cond_a

    .line 225
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_a

    move-object v4, v6

    .line 229
    :cond_a
    invoke-virtual {v1, v0}, Lorg/readium/sdk/android/Package;->getResourceAtRelativePath(Ljava/lang/String;)Lorg/readium/sdk/android/PackageResource;

    move-result-object v1

    const-string v6, "text/html"

    .line 231
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_c

    const-string v6, "application/xhtml+xml"

    .line 232
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b

    goto :goto_3

    :cond_b
    const/4 v6, 0x0

    goto :goto_4

    :cond_c
    :goto_3
    const/4 v6, 0x1

    .line 234
    :goto_4
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v8

    .line 235
    invoke-virtual {v8}, Ljava/util/Calendar;->clone()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Calendar;

    const/4 v10, 0x5

    const/16 v11, 0xa

    .line 236
    invoke-virtual {v9, v10, v11}, Ljava/util/Calendar;->add(II)V

    .line 239
    invoke-interface {p2}, Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;->getHeaders()Lcom/koushikdutta/async/http/Headers;

    move-result-object v9

    const-string v10, "Cache-control"

    const-string v11, "no-cache, no-store, must-revalidate"

    invoke-virtual {v9, v10, v11}, Lcom/koushikdutta/async/http/Headers;->add(Ljava/lang/String;Ljava/lang/String;)Lcom/koushikdutta/async/http/Headers;

    .line 240
    invoke-interface {p2}, Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;->getHeaders()Lcom/koushikdutta/async/http/Headers;

    move-result-object v9

    const-string v10, "Pragma"

    const-string v11, "no-cache"

    invoke-virtual {v9, v10, v11}, Lcom/koushikdutta/async/http/Headers;->add(Ljava/lang/String;Ljava/lang/String;)Lcom/koushikdutta/async/http/Headers;

    .line 241
    invoke-interface {p2}, Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;->getHeaders()Lcom/koushikdutta/async/http/Headers;

    move-result-object v9

    const-string v10, "Last-Modified"

    iget-object v11, p0, Lorg/readium/sdk/android/launcher/util/EpubServer;->mHTTPDateFormat:Ljava/text/SimpleDateFormat;

    invoke-virtual {v8}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v8

    invoke-virtual {v11, v8}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v10, v8}, Lcom/koushikdutta/async/http/Headers;->add(Ljava/lang/String;Ljava/lang/String;)Lcom/koushikdutta/async/http/Headers;

    .line 243
    invoke-interface {p2}, Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;->getHeaders()Lcom/koushikdutta/async/http/Headers;

    move-result-object v8

    const-string v9, "Expires"

    const-string v10, "0"

    invoke-virtual {v8, v9, v10}, Lcom/koushikdutta/async/http/Headers;->add(Ljava/lang/String;Ljava/lang/String;)Lcom/koushikdutta/async/http/Headers;

    if-eqz v6, :cond_e

    .line 247
    invoke-virtual {v1}, Lorg/readium/sdk/android/PackageResource;->readDataFull()[B

    move-result-object p1

    .line 249
    iget-object v1, p0, Lorg/readium/sdk/android/launcher/util/EpubServer;->dataPreProcessor:Lorg/readium/sdk/android/launcher/util/EpubServer$DataPreProcessor;

    invoke-interface {v1, p1, v4, v0, v7}, Lorg/readium/sdk/android/launcher/util/EpubServer$DataPreProcessor;->handle([BLjava/lang/String;Ljava/lang/String;Lorg/readium/sdk/android/ManifestItem;)[B

    move-result-object v0

    if-eqz v0, :cond_d

    move-object p1, v0

    .line 254
    :cond_d
    invoke-interface {p2, v4}, Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;->setContentType(Ljava/lang/String;)V

    .line 255
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    array-length p1, p1

    int-to-long v1, p1

    invoke-interface {p2, v0, v1, v2}, Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;->sendStream(Ljava/io/InputStream;J)V

    goto/16 :goto_6

    .line 258
    :cond_e
    invoke-interface {p1}, Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;->getHeaders()Lcom/koushikdutta/async/http/Headers;

    move-result-object v0

    const-string v4, "range"

    invoke-virtual {v0, v4}, Lcom/koushikdutta/async/http/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_f

    goto :goto_5

    :cond_f
    const/4 v2, 0x0

    .line 261
    :goto_5
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/util/EpubServer;->criticalSectionSynchronizedLock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_1
    const-string v3, "EpubServer"

    .line 262
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "NEW STREAM:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    invoke-virtual {v1, v2}, Lorg/readium/sdk/android/PackageResource;->getInputStream(Z)Ljava/io/InputStream;

    move-result-object p1

    check-cast p1, Lorg/readium/sdk/android/util/ResourceInputStream;

    .line 266
    invoke-virtual {v1}, Lorg/readium/sdk/android/PackageResource;->getContentLength()I

    move-result v1

    if-eq v1, v5, :cond_10

    const-string v3, "EpubServer"

    .line 268
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "UPDATED CONTENT LENGTH! "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "<--"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    :cond_10
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 273
    new-instance v0, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;

    iget-object v1, p0, Lorg/readium/sdk/android/launcher/util/EpubServer;->criticalSectionSynchronizedLock:Ljava/lang/Object;

    invoke-direct {v0, p1, v2, v1}, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;-><init>(Lorg/readium/sdk/android/util/ResourceInputStream;ZLjava/lang/Object;)V

    .line 276
    :try_start_2
    invoke-virtual {v0}, Lorg/readium/sdk/android/launcher/util/ByteRangeInputStream;->available()I

    move-result p1

    int-to-long v1, p1

    invoke-interface {p2, v0, v1, v2}, Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;->sendStream(Ljava/io/InputStream;J)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_6

    :catch_0
    move-exception p1

    const/16 v0, 0x1f4

    .line 278
    invoke-interface {p2, v0}, Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;->code(I)Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;

    .line 279
    invoke-interface {p2}, Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;->end()V

    const-string p2, "EpubServer"

    .line 280
    invoke-virtual {p1}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_6
    return-void

    :catchall_0
    move-exception p1

    .line 271
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1

    :catchall_1
    move-exception p1

    .line 204
    :try_start_4
    monitor-exit v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_8

    :goto_7
    throw p1

    :goto_8
    goto :goto_7
.end method

.method public startServer()V
    .locals 4

    .line 146
    :try_start_0
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/util/EpubServer;->mAsyncServer:Lcom/koushikdutta/async/AsyncServer;

    iget-object v1, p0, Lorg/readium/sdk/android/launcher/util/EpubServer;->mHostName:Ljava/lang/String;

    invoke-static {v1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v1

    iget v2, p0, Lorg/readium/sdk/android/launcher/util/EpubServer;->mPortNumber:I

    iget-object v3, p0, Lorg/readium/sdk/android/launcher/util/EpubServer;->mHttpServer:Lcom/koushikdutta/async/http/server/AsyncHttpServer;

    .line 147
    invoke-virtual {v3}, Lcom/koushikdutta/async/http/server/AsyncHttpServer;->getListenCallback()Lcom/koushikdutta/async/callback/ListenCallback;

    move-result-object v3

    .line 146
    invoke-virtual {v0, v1, v2, v3}, Lcom/koushikdutta/async/AsyncServer;->listen(Ljava/net/InetAddress;ILcom/koushikdutta/async/callback/ListenCallback;)Lcom/koushikdutta/async/AsyncServerSocket;
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 149
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/net/UnknownHostException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "EpubServer"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public stop()V
    .locals 1

    .line 154
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/util/EpubServer;->mHttpServer:Lcom/koushikdutta/async/http/server/AsyncHttpServer;

    invoke-virtual {v0}, Lcom/koushikdutta/async/http/server/AsyncHttpServer;->stop()V

    .line 155
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/util/EpubServer;->mAsyncServer:Lcom/koushikdutta/async/AsyncServer;

    invoke-virtual {v0}, Lcom/koushikdutta/async/AsyncServer;->stop()V

    return-void
.end method
