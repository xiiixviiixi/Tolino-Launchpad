.class public final Lde/telekom/epub/business/rxnet/progress/ProgressEmittingRequestBody;
.super Lokhttp3/RequestBody;
.source "ProgressEmittingRequestBody.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\u0008\u0010\u000f\u001a\u00020\u000cH\u0016J\u0008\u0010\u0010\u001a\u00020\u0003H\u0016J\u0010\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014H\u0016R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R#\u0010\t\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\u000c0\u000b0\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000e\u00a8\u0006\u0015"
    }
    d2 = {
        "Lde/telekom/epub/business/rxnet/progress/ProgressEmittingRequestBody;",
        "Lokhttp3/RequestBody;",
        "mediaType",
        "Lokhttp3/MediaType;",
        "file",
        "Ljava/io/File;",
        "(Lokhttp3/MediaType;Ljava/io/File;)V",
        "getFile",
        "()Ljava/io/File;",
        "progressSubject",
        "Lio/reactivex/rxjava3/subjects/ReplaySubject;",
        "Lkotlin/Pair;",
        "",
        "getProgressSubject",
        "()Lio/reactivex/rxjava3/subjects/ReplaySubject;",
        "contentLength",
        "contentType",
        "writeTo",
        "",
        "sink",
        "Lokio/BufferedSink;",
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
.field private final file:Ljava/io/File;

.field private final mediaType:Lokhttp3/MediaType;

.field private final progressSubject:Lio/reactivex/rxjava3/subjects/ReplaySubject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/rxjava3/subjects/ReplaySubject<",
            "Lkotlin/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lokhttp3/MediaType;Ljava/io/File;)V
    .locals 1

    const-string v0, "mediaType"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "file"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    invoke-direct {p0}, Lokhttp3/RequestBody;-><init>()V

    .line 11
    iput-object p1, p0, Lde/telekom/epub/business/rxnet/progress/ProgressEmittingRequestBody;->mediaType:Lokhttp3/MediaType;

    iput-object p2, p0, Lde/telekom/epub/business/rxnet/progress/ProgressEmittingRequestBody;->file:Ljava/io/File;

    .line 13
    invoke-static {}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->create()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object p1

    const-string p2, "create()"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lde/telekom/epub/business/rxnet/progress/ProgressEmittingRequestBody;->progressSubject:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    return-void
.end method


# virtual methods
.method public contentLength()J
    .locals 2

    .line 16
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/progress/ProgressEmittingRequestBody;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    return-wide v0
.end method

.method public contentType()Lokhttp3/MediaType;
    .locals 1

    .line 15
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/progress/ProgressEmittingRequestBody;->mediaType:Lokhttp3/MediaType;

    return-object v0
.end method

.method public final getFile()Ljava/io/File;
    .locals 1

    .line 11
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/progress/ProgressEmittingRequestBody;->file:Ljava/io/File;

    return-object v0
.end method

.method public final getProgressSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/rxjava3/subjects/ReplaySubject<",
            "Lkotlin/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation

    .line 13
    iget-object v0, p0, Lde/telekom/epub/business/rxnet/progress/ProgressEmittingRequestBody;->progressSubject:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    return-object v0
.end method

.method public writeTo(Lokio/BufferedSink;)V
    .locals 10

    const-string/jumbo v0, "sink"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    new-instance v0, Ljava/io/FileInputStream;

    iget-object v1, p0, Lde/telekom/epub/business/rxnet/progress/ProgressEmittingRequestBody;->file:Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 v1, 0x100000

    new-array v1, v1, [B

    .line 22
    iget-object v2, p0, Lde/telekom/epub/business/rxnet/progress/ProgressEmittingRequestBody;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    .line 26
    :goto_0
    :try_start_0
    invoke-virtual {v0, v1}, Ljava/io/FileInputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-ne v6, v7, :cond_0

    goto :goto_1

    :cond_0
    int-to-long v7, v6

    add-long/2addr v4, v7

    const/4 v7, 0x0

    .line 32
    invoke-interface {p1, v1, v7, v6}, Lokio/BufferedSink;->write([BII)Lokio/BufferedSink;

    .line 34
    iget-object v6, p0, Lde/telekom/epub/business/rxnet/progress/ProgressEmittingRequestBody;->progressSubject:Lio/reactivex/rxjava3/subjects/ReplaySubject;

    new-instance v7, Lkotlin/Pair;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v6, v7}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->onNext(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    .line 37
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 40
    :goto_1
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    return-void

    :goto_2
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method
