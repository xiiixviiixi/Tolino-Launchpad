.class public Lorg/readium/sdk/lcp/NetProvider;
.super Ljava/lang/Object;
.source "NetProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/readium/sdk/lcp/NetProvider$CancelRequest;
    }
.end annotation


# instance fields
.field private activity:Landroid/app/Activity;

.field private context:Landroid/content/Context;

.field private requests:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/koushikdutta/async/future/Future<",
            "Lcom/koushikdutta/ion/Response<",
            "Ljava/io/InputStream;",
            ">;>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/app/Activity;)V
    .locals 0

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    iput-object p1, p0, Lorg/readium/sdk/lcp/NetProvider;->context:Landroid/content/Context;

    .line 80
    iput-object p2, p0, Lorg/readium/sdk/lcp/NetProvider;->activity:Landroid/app/Activity;

    .line 82
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lorg/readium/sdk/lcp/NetProvider;->requests:Ljava/util/Map;

    return-void
.end method

.method static synthetic access$000(Lorg/readium/sdk/lcp/NetProvider;)Ljava/util/Map;
    .locals 0

    .line 56
    iget-object p0, p0, Lorg/readium/sdk/lcp/NetProvider;->requests:Ljava/util/Map;

    return-object p0
.end method


# virtual methods
.method public cancel(J)V
    .locals 3

    .line 202
    iget-object v0, p0, Lorg/readium/sdk/lcp/NetProvider;->requests:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 206
    :cond_0
    new-instance v0, Lorg/readium/sdk/lcp/NetProvider$CancelRequest;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/readium/sdk/lcp/NetProvider$CancelRequest;-><init>(Lorg/readium/sdk/lcp/NetProvider;Lorg/readium/sdk/lcp/NetProvider$1;)V

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Long;

    const/4 v2, 0x0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Lorg/readium/sdk/lcp/NetProvider$CancelRequest;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public download(Ljava/lang/String;Ljava/lang/String;JJ)V
    .locals 2

    .line 87
    new-instance v0, Lorg/readium/sdk/lcp/NetProviderCallback;

    invoke-direct {v0, p5, p6, p3, p4}, Lorg/readium/sdk/lcp/NetProviderCallback;-><init>(JJ)V

    if-eqz p2, :cond_0

    .line 89
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p5

    if-eqz p5, :cond_1

    .line 90
    :cond_0
    iget-object p5, p0, Lorg/readium/sdk/lcp/NetProvider;->context:Landroid/content/Context;

    invoke-virtual {p5}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p5

    :try_start_0
    const-string p6, "readium_TEMP_download"

    const-string v1, ".tmp"

    .line 93
    invoke-static {p6, v1, p5}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object p5

    .line 94
    invoke-virtual {p5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p5

    .line 96
    invoke-virtual {p5}, Ljava/io/IOException;->printStackTrace()V

    .line 131
    :cond_1
    :goto_0
    iget-object p5, p0, Lorg/readium/sdk/lcp/NetProvider;->context:Landroid/content/Context;

    invoke-static {p5}, Lcom/koushikdutta/ion/Ion;->with(Landroid/content/Context;)Lcom/koushikdutta/ion/builder/LoadBuilder;

    move-result-object p5

    const-string p6, "GET"

    .line 132
    invoke-interface {p5, p6, p1}, Lcom/koushikdutta/ion/builder/LoadBuilder;->load(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const/4 p5, 0x2

    const-string p6, "Readium Ion"

    .line 133
    invoke-interface {p1, p6, p5}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setLogging(Ljava/lang/String;I)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object p1

    check-cast p1, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const/16 p5, 0x1770

    .line 136
    invoke-interface {p1, p5}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setTimeout(I)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object p1

    check-cast p1, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    .line 141
    invoke-interface {p1, v0}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->progress(Lcom/koushikdutta/ion/ProgressCallback;)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object p1

    check-cast p1, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    .line 144
    invoke-interface {p1}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->asInputStream()Lcom/koushikdutta/ion/future/ResponseFuture;

    move-result-object p1

    .line 145
    invoke-interface {p1}, Lcom/koushikdutta/ion/future/ResponseFuture;->withResponse()Lcom/koushikdutta/async/future/Future;

    move-result-object p1

    new-instance p5, Lorg/readium/sdk/lcp/NetProvider$1;

    invoke-direct {p5, p0, v0, p2}, Lorg/readium/sdk/lcp/NetProvider$1;-><init>(Lorg/readium/sdk/lcp/NetProvider;Lorg/readium/sdk/lcp/NetProviderCallback;Ljava/lang/String;)V

    .line 148
    invoke-interface {p1, p5}, Lcom/koushikdutta/async/future/Future;->setCallback(Lcom/koushikdutta/async/future/FutureCallback;)Lcom/koushikdutta/async/future/Future;

    move-result-object p1

    .line 191
    iget-object p2, p0, Lorg/readium/sdk/lcp/NetProvider;->requests:Ljava/util/Map;

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-interface {p2, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
