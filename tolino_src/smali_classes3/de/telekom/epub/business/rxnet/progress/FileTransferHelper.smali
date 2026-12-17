.class public final Lde/telekom/epub/business/rxnet/progress/FileTransferHelper;
.super Ljava/lang/Object;
.source "FileTransferHelper.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFileTransferHelper.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FileTransferHelper.kt\nde/telekom/epub/business/rxnet/progress/FileTransferHelper\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,47:1\n1#2:48\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0006\n\u0000\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\"\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u00042\u0006\u0010\u0006\u001a\u00020\u00072\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\u0007H\u0007J,\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0008\u0010\r\u001a\u0004\u0018\u00010\u00072\u0010\u0008\u0002\u0010\u000e\u001a\n\u0012\u0004\u0012\u00020\u0010\u0018\u00010\u000fH\u0002\u00a8\u0006\u0011"
    }
    d2 = {
        "Lde/telekom/epub/business/rxnet/progress/FileTransferHelper;",
        "",
        "()V",
        "downloadScreenshot",
        "Lio/reactivex/rxjava3/core/Observable;",
        "Lokhttp3/ResponseBody;",
        "downloadUrl",
        "",
        "savePath",
        "writeFile",
        "",
        "inputString",
        "Ljava/io/InputStream;",
        "filePath",
        "emitter",
        "Lio/reactivex/rxjava3/core/FlowableEmitter;",
        "",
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


# static fields
.field public static final INSTANCE:Lde/telekom/epub/business/rxnet/progress/FileTransferHelper;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/business/rxnet/progress/FileTransferHelper;

    invoke-direct {v0}, Lde/telekom/epub/business/rxnet/progress/FileTransferHelper;-><init>()V

    sput-object v0, Lde/telekom/epub/business/rxnet/progress/FileTransferHelper;->INSTANCE:Lde/telekom/epub/business/rxnet/progress/FileTransferHelper;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final downloadScreenshot(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Lokhttp3/ResponseBody;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "downloadUrl"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 15
    check-cast v0, Ljava/util/HashMap;

    invoke-static {p0, v0}, Lde/telekom/epub/business/rxnet/files/FileApiClient;->createMultipartGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/files/FileApiInterface;

    move-result-object v0

    .line 16
    invoke-interface {v0, p0}, Lde/telekom/epub/business/rxnet/files/FileApiInterface;->downloadFile(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    .line 17
    new-instance v0, Lde/telekom/epub/business/rxnet/progress/-$$Lambda$FileTransferHelper$N_EcZLQJfNTQLNEe74rnj7vqPnM;

    invoke-direct {v0, p1}, Lde/telekom/epub/business/rxnet/progress/-$$Lambda$FileTransferHelper$N_EcZLQJfNTQLNEe74rnj7vqPnM;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lio/reactivex/rxjava3/core/Observable;->doOnNext(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    const-string p1, "createMultipartGenericCl\u2026byteStream(), savePath) }"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public static synthetic downloadScreenshot$default(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;
    .locals 0

    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 13
    :cond_0
    invoke-static {p0, p1}, Lde/telekom/epub/business/rxnet/progress/FileTransferHelper;->downloadScreenshot(Ljava/lang/String;Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method private static final downloadScreenshot$lambda-0(Ljava/lang/String;Lokhttp3/ResponseBody;)V
    .locals 6

    .line 17
    sget-object v0, Lde/telekom/epub/business/rxnet/progress/FileTransferHelper;->INSTANCE:Lde/telekom/epub/business/rxnet/progress/FileTransferHelper;

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v1

    const-string p1, "resp.byteStream()"

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v5, 0x0

    move-object v2, p0

    invoke-static/range {v0 .. v5}, Lde/telekom/epub/business/rxnet/progress/FileTransferHelper;->writeFile$default(Lde/telekom/epub/business/rxnet/progress/FileTransferHelper;Ljava/io/InputStream;Ljava/lang/String;Lio/reactivex/rxjava3/core/FlowableEmitter;ILjava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$N_EcZLQJfNTQLNEe74rnj7vqPnM(Ljava/lang/String;Lokhttp3/ResponseBody;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/business/rxnet/progress/FileTransferHelper;->downloadScreenshot$lambda-0(Ljava/lang/String;Lokhttp3/ResponseBody;)V

    return-void
.end method

.method private final writeFile(Ljava/io/InputStream;Ljava/lang/String;Lio/reactivex/rxjava3/core/FlowableEmitter;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "Ljava/lang/String;",
            "Lio/reactivex/rxjava3/core/FlowableEmitter<",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_5

    .line 21
    move-object v1, p2

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_5

    .line 22
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 23
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 24
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 28
    :cond_1
    :try_start_0
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v1, 0x400

    new-array v1, v1, [B

    .line 31
    :goto_1
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_2

    .line 32
    invoke-virtual {p2, v1, v0, v2}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_1

    .line 34
    :cond_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 35
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    if-nez p3, :cond_3

    goto :goto_2

    .line 39
    :cond_3
    check-cast p1, Ljava/lang/Throwable;

    invoke-interface {p3, p1}, Lio/reactivex/rxjava3/core/FlowableEmitter;->onError(Ljava/lang/Throwable;)V

    goto :goto_2

    :catch_1
    move-exception p1

    if-nez p3, :cond_4

    goto :goto_2

    .line 37
    :cond_4
    check-cast p1, Ljava/lang/Throwable;

    invoke-interface {p3, p1}, Lio/reactivex/rxjava3/core/FlowableEmitter;->onError(Ljava/lang/Throwable;)V

    goto :goto_2

    .line 42
    :cond_5
    sget-object p1, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-array p2, v0, [Ljava/lang/Object;

    const-string p3, "transfer -> path not provided, skipping save to disk"

    invoke-virtual {p1, p3, p2}, Ltimber/log/Timber$Forest;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_2
    return-void
.end method

.method static synthetic writeFile$default(Lde/telekom/epub/business/rxnet/progress/FileTransferHelper;Ljava/io/InputStream;Ljava/lang/String;Lio/reactivex/rxjava3/core/FlowableEmitter;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 20
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/business/rxnet/progress/FileTransferHelper;->writeFile(Ljava/io/InputStream;Ljava/lang/String;Lio/reactivex/rxjava3/core/FlowableEmitter;)V

    return-void
.end method
