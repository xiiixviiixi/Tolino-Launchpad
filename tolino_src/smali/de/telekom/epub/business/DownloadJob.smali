.class final Lde/telekom/epub/business/DownloadJob;
.super Ljava/lang/Object;
.source "HttpTransferManager.kt"

# interfaces
.implements Lde/telekom/epub/business/Job;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHttpTransferManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HttpTransferManager.kt\nde/telekom/epub/business/DownloadJob\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,300:1\n1#2:301\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0002\u0010\u0008J\u0008\u0010\u0010\u001a\u00020\u0011H\u0016J\u0008\u0010\u0012\u001a\u00020\u0011H\u0016J\u0008\u0010\u0013\u001a\u00020\u0014H\u0016J\u000e\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\r0\u000cH\u0016J\u0008\u0010\u0015\u001a\u00020\nH\u0002R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\r0\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0016"
    }
    d2 = {
        "Lde/telekom/epub/business/DownloadJob;",
        "Lde/telekom/epub/business/Job;",
        "url",
        "",
        "outputPath",
        "Ljava/io/File;",
        "headers",
        "Lokhttp3/Headers;",
        "(Ljava/lang/String;Ljava/io/File;Lokhttp3/Headers;)V",
        "call",
        "Lokhttp3/Call;",
        "progress",
        "Lio/reactivex/rxjava3/subjects/ReplaySubject;",
        "Lde/telekom/epub/business/TransferProgress;",
        "socketTimeoutSec",
        "",
        "abort",
        "",
        "execute",
        "isAborted",
        "",
        "request",
        "ePub_V200_eInk_api19Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field private final call:Lokhttp3/Call;

.field private final headers:Lokhttp3/Headers;

.field private final outputPath:Ljava/io/File;

.field private final progress:Lio/reactivex/rxjava3/subjects/ReplaySubject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/rxjava3/subjects/ReplaySubject<",
            "Lde/telekom/epub/business/TransferProgress;",
            ">;"
        }
    .end annotation
.end field

.field private final socketTimeoutSec:J

.field private final url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/io/File;Lokhttp3/Headers;)V
    .locals 1

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "outputPath"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lde/telekom/epub/business/DownloadJob;->url:Ljava/lang/String;

    .line 45
    iput-object p2, p0, Lde/telekom/epub/business/DownloadJob;->outputPath:Ljava/io/File;

    .line 46
    iput-object p3, p0, Lde/telekom/epub/business/DownloadJob;->headers:Lokhttp3/Headers;

    .line 49
    invoke-direct {p0}, Lde/telekom/epub/business/DownloadJob;->request()Lokhttp3/Call;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/business/DownloadJob;->call:Lokhttp3/Call;

    .line 50
    invoke-static {}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->create()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object p1

    const-string p2, "create()"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lde/telekom/epub/business/DownloadJob;->progress:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    const-wide/16 p1, 0x3c

    .line 51
    iput-wide p1, p0, Lde/telekom/epub/business/DownloadJob;->socketTimeoutSec:J

    return-void
.end method

.method private final request()Lokhttp3/Call;
    .locals 6

    .line 53
    new-instance v0, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v0}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    const/4 v1, 0x1

    .line 54
    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->followRedirects(Z)Lokhttp3/OkHttpClient$Builder;

    .line 65
    iget-wide v1, p0, Lde/telekom/epub/business/DownloadJob;->socketTimeoutSec:J

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    .line 66
    iget-wide v1, p0, Lde/telekom/epub/business/DownloadJob;->socketTimeoutSec:J

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    .line 67
    iget-wide v1, p0, Lde/telekom/epub/business/DownloadJob;->socketTimeoutSec:J

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    .line 68
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    .line 69
    new-instance v1, Lokhttp3/Headers$Builder;

    invoke-direct {v1}, Lokhttp3/Headers$Builder;-><init>()V

    .line 70
    iget-object v2, p0, Lde/telekom/epub/business/DownloadJob;->headers:Lokhttp3/Headers;

    if-eqz v2, :cond_0

    .line 71
    invoke-virtual {v1, v2}, Lokhttp3/Headers$Builder;->addAll(Lokhttp3/Headers;)Lokhttp3/Headers$Builder;

    .line 74
    :cond_0
    iget-object v2, p0, Lde/telekom/epub/business/DownloadJob;->outputPath:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 75
    iget-object v2, p0, Lde/telekom/epub/business/DownloadJob;->outputPath:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    .line 76
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "bytes="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v2, 0x2d

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Range"

    .line 77
    invoke-virtual {v1, v3, v2}, Lokhttp3/Headers$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Headers$Builder;

    .line 80
    :cond_1
    new-instance v2, Lokhttp3/Request$Builder;

    invoke-direct {v2}, Lokhttp3/Request$Builder;-><init>()V

    .line 81
    iget-object v3, p0, Lde/telekom/epub/business/DownloadJob;->url:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 82
    invoke-virtual {v1}, Lokhttp3/Headers$Builder;->build()Lokhttp3/Headers;

    move-result-object v1

    invoke-virtual {v2, v1}, Lokhttp3/Request$Builder;->headers(Lokhttp3/Headers;)Lokhttp3/Request$Builder;

    .line 83
    invoke-virtual {v2}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v1

    .line 85
    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    const-string v1, "client.newCall(request)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public abort()V
    .locals 1

    .line 168
    iget-object v0, p0, Lde/telekom/epub/business/DownloadJob;->call:Lokhttp3/Call;

    invoke-interface {v0}, Lokhttp3/Call;->cancel()V

    return-void
.end method

.method public execute()V
    .locals 11

    const/4 v0, 0x0

    .line 91
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/business/DownloadJob;->call:Lokhttp3/Call;

    invoke-interface {v1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 103
    invoke-virtual {v1}, Lokhttp3/Response;->code()I

    move-result v2

    const/16 v3, 0xc8

    if-eq v2, v3, :cond_4

    const/16 v3, 0xce

    const/4 v4, 0x1

    if-eq v2, v3, :cond_3

    const/16 v3, 0x1a0

    if-eq v2, v3, :cond_2

    .line 118
    sget-object v2, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v1}, Lokhttp3/Response;->code()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v0

    invoke-virtual {v1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    const/4 v5, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->bytes()[B

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v5, Ljava/lang/String;

    sget-object v6, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v0, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    :cond_1
    :goto_0
    aput-object v5, v3, v4

    const/4 v0, 0x2

    invoke-virtual {v1}, Lokhttp3/Response;->message()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v0

    const-string v0, "OkHttp: Response code is: %s \nresponse body is: %s \nmessage is: %s"

    invoke-virtual {v2, v0, v3}, Ltimber/log/Timber$Forest;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 119
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendServerException;

    invoke-virtual {v1}, Lokhttp3/Response;->code()I

    move-result v1

    const-string v2, "Request failed"

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/business/exceptions/BackendServerException;-><init>(ILjava/lang/String;)V

    throw v0

    .line 114
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/business/DownloadJob;->outputPath:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 115
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Failed to continue previous download"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 106
    :cond_3
    new-instance v2, Ljava/io/FileOutputStream;

    iget-object v3, p0, Lde/telekom/epub/business/DownloadJob;->outputPath:Ljava/io/File;

    invoke-direct {v2, v3, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    goto :goto_1

    .line 110
    :cond_4
    new-instance v2, Ljava/io/FileOutputStream;

    iget-object v3, p0, Lde/telekom/epub/business/DownloadJob;->outputPath:Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 119
    :goto_1
    check-cast v2, Ljava/io/OutputStream;

    .line 103
    new-instance v3, Ljava/io/BufferedOutputStream;

    const/high16 v4, 0x100000

    invoke-direct {v3, v2, v4}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    .line 124
    invoke-virtual {v1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    if-eqz v1, :cond_9

    .line 125
    invoke-virtual {v1}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v2

    new-array v4, v4, [B

    .line 129
    invoke-virtual {v1}, Lokhttp3/ResponseBody;->contentLength()J

    move-result-wide v5

    .line 132
    iget-object v1, p0, Lde/telekom/epub/business/DownloadJob;->progress:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    new-instance v7, Lde/telekom/epub/business/TransferProgress;

    const-wide/16 v8, 0x0

    invoke-direct {v7, v8, v9, v5, v6}, Lde/telekom/epub/business/TransferProgress;-><init>(JJ)V

    invoke-virtual {v1, v7}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->onNext(Ljava/lang/Object;)V

    const/4 v1, 0x0

    const/4 v7, 0x0

    .line 137
    :cond_5
    :goto_2
    :try_start_1
    iget-object v8, p0, Lde/telekom/epub/business/DownloadJob;->call:Lokhttp3/Call;

    invoke-interface {v8}, Lokhttp3/Call;->isCanceled()Z

    move-result v8

    if-nez v8, :cond_7

    .line 138
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v8

    const/4 v9, -0x1

    if-ne v8, v9, :cond_6

    goto :goto_3

    :cond_6
    add-int/2addr v1, v8

    .line 145
    invoke-virtual {v3, v4, v0, v8}, Ljava/io/BufferedOutputStream;->write([BII)V

    const v8, 0x186a0

    add-int/2addr v8, v7

    if-le v1, v8, :cond_5

    .line 149
    iget-object v7, p0, Lde/telekom/epub/business/DownloadJob;->progress:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    .line 150
    new-instance v8, Lde/telekom/epub/business/TransferProgress;

    int-to-long v9, v1

    invoke-direct {v8, v9, v10, v5, v6}, Lde/telekom/epub/business/TransferProgress;-><init>(JJ)V

    .line 149
    invoke-virtual {v7, v8}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->onNext(Ljava/lang/Object;)V

    move v7, v1

    goto :goto_2

    .line 156
    :cond_7
    :goto_3
    iget-object v0, p0, Lde/telekom/epub/business/DownloadJob;->progress:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    new-instance v4, Lde/telekom/epub/business/TransferProgress;

    int-to-long v7, v1

    invoke-direct {v4, v7, v8, v5, v6}, Lde/telekom/epub/business/TransferProgress;-><init>(JJ)V

    invoke-virtual {v0, v4}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->onNext(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 158
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 159
    invoke-virtual {v3}, Ljava/io/BufferedOutputStream;->close()V

    .line 162
    iget-object v0, p0, Lde/telekom/epub/business/DownloadJob;->call:Lokhttp3/Call;

    invoke-interface {v0}, Lokhttp3/Call;->isCanceled()Z

    move-result v0

    if-nez v0, :cond_8

    return-void

    .line 163
    :cond_8
    new-instance v0, Lde/telekom/epub/business/TransferAborted;

    invoke-direct {v0}, Lde/telekom/epub/business/TransferAborted;-><init>()V

    throw v0

    :catchall_0
    move-exception v0

    .line 158
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 159
    invoke-virtual {v3}, Ljava/io/BufferedOutputStream;->close()V

    throw v0

    .line 124
    :cond_9
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Response body was null"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_0
    move-exception v1

    .line 93
    iget-object v2, p0, Lde/telekom/epub/business/DownloadJob;->call:Lokhttp3/Call;

    invoke-interface {v2}, Lokhttp3/Call;->isCanceled()Z

    move-result v2

    if-eqz v2, :cond_a

    .line 95
    sget-object v1, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-array v0, v0, [Ljava/lang/Object;

    const-string v2, "IOException in execute of httptransfermanager"

    invoke-virtual {v1, v2, v0}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 96
    new-instance v0, Lde/telekom/epub/business/TransferAborted;

    invoke-direct {v0}, Lde/telekom/epub/business/TransferAborted;-><init>()V

    throw v0

    .line 99
    :cond_a
    goto :goto_5

    :goto_4
    throw v1

    :goto_5
    goto :goto_4
.end method

.method public isAborted()Z
    .locals 1

    .line 172
    iget-object v0, p0, Lde/telekom/epub/business/DownloadJob;->call:Lokhttp3/Call;

    invoke-interface {v0}, Lokhttp3/Call;->isCanceled()Z

    move-result v0

    return v0
.end method

.method public progress()Lio/reactivex/rxjava3/subjects/ReplaySubject;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/rxjava3/subjects/ReplaySubject<",
            "Lde/telekom/epub/business/TransferProgress;",
            ">;"
        }
    .end annotation

    .line 176
    iget-object v0, p0, Lde/telekom/epub/business/DownloadJob;->progress:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    return-object v0
.end method
