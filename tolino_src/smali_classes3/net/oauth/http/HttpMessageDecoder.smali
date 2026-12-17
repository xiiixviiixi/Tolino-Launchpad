.class public Lnet/oauth/http/HttpMessageDecoder;
.super Lnet/oauth/http/HttpResponseMessage;
.source "HttpMessageDecoder.java"


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static final ACCEPTED:Ljava/lang/String; = "gzip,deflate"

.field public static final DEFLATE:Ljava/lang/String; = "deflate"

.field public static final GZIP:Ljava/lang/String; = "gzip"


# instance fields
.field private final in:Lnet/oauth/http/HttpResponseMessage;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(Lnet/oauth/http/HttpResponseMessage;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    iget-object v0, p1, Lnet/oauth/http/HttpResponseMessage;->method:Ljava/lang/String;

    iget-object v1, p1, Lnet/oauth/http/HttpResponseMessage;->url:Ljava/net/URL;

    invoke-direct {p0, v0, v1}, Lnet/oauth/http/HttpResponseMessage;-><init>(Ljava/lang/String;Ljava/net/URL;)V

    .line 67
    iget-object v0, p0, Lnet/oauth/http/HttpMessageDecoder;->headers:Ljava/util/List;

    iget-object v1, p1, Lnet/oauth/http/HttpResponseMessage;->headers:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const-string v0, "Content-Encoding"

    .line 68
    invoke-virtual {p0, v0}, Lnet/oauth/http/HttpMessageDecoder;->removeHeaders(Ljava/lang/String;)Ljava/lang/String;

    const-string v0, "Content-Length"

    .line 69
    invoke-virtual {p0, v0}, Lnet/oauth/http/HttpMessageDecoder;->removeHeaders(Ljava/lang/String;)Ljava/lang/String;

    .line 70
    invoke-virtual {p1}, Lnet/oauth/http/HttpResponseMessage;->getBody()Ljava/io/InputStream;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v1, "gzip"

    if-ne p2, v1, :cond_0

    .line 73
    new-instance p2, Ljava/util/zip/GZIPInputStream;

    invoke-direct {p2, v0}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    :goto_0
    move-object v0, p2

    goto :goto_1

    :cond_0
    const-string v1, "deflate"

    if-ne p2, v1, :cond_1

    .line 75
    new-instance p2, Ljava/util/zip/InflaterInputStream;

    invoke-direct {p2, v0}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;)V

    goto :goto_0

    .line 80
    :cond_1
    :goto_1
    iput-object v0, p0, Lnet/oauth/http/HttpMessageDecoder;->body:Ljava/io/InputStream;

    .line 81
    iput-object p1, p0, Lnet/oauth/http/HttpMessageDecoder;->in:Lnet/oauth/http/HttpResponseMessage;

    return-void
.end method

.method public static decode(Lnet/oauth/http/HttpResponseMessage;)Lnet/oauth/http/HttpResponseMessage;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 39
    invoke-static {p0}, Lnet/oauth/http/HttpMessageDecoder;->getEncoding(Lnet/oauth/http/HttpMessage;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 41
    new-instance v1, Lnet/oauth/http/HttpMessageDecoder;

    invoke-direct {v1, p0, v0}, Lnet/oauth/http/HttpMessageDecoder;-><init>(Lnet/oauth/http/HttpResponseMessage;Ljava/lang/String;)V

    return-object v1

    :cond_0
    return-object p0
.end method

.method private static getEncoding(Lnet/oauth/http/HttpMessage;)Ljava/lang/String;
    .locals 2

    const-string v0, "Content-Encoding"

    .line 52
    invoke-virtual {p0, v0}, Lnet/oauth/http/HttpMessage;->getHeader(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    const-string v0, "gzip"

    .line 55
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "x-gzip"

    .line 56
    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "deflate"

    .line 58
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    :goto_0
    return-object v0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public dump(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    iget-object v0, p0, Lnet/oauth/http/HttpMessageDecoder;->in:Lnet/oauth/http/HttpResponseMessage;

    invoke-virtual {v0, p1}, Lnet/oauth/http/HttpResponseMessage;->dump(Ljava/util/Map;)V

    return-void
.end method

.method public getStatusCode()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    iget-object v0, p0, Lnet/oauth/http/HttpMessageDecoder;->in:Lnet/oauth/http/HttpResponseMessage;

    invoke-virtual {v0}, Lnet/oauth/http/HttpResponseMessage;->getStatusCode()I

    move-result v0

    return v0
.end method
