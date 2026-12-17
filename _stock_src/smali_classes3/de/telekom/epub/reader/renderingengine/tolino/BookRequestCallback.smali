.class final Lde/telekom/epub/reader/renderingengine/tolino/BookRequestCallback;
.super Ljava/lang/Object;
.source "TolinoEngineServer.kt"

# interfaces
.implements Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTolinoEngineServer.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TolinoEngineServer.kt\nde/telekom/epub/reader/renderingengine/tolino/BookRequestCallback\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,411:1\n1#2:412\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0002\u0010\u0006J\u0018\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cH\u0016J2\u0010\r\u001a\u00020\u00082\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u000e\u001a\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u00032\u0006\u0010\u0010\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0002J<\u0010\u0011\u001a\u00020\u00082\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u00152\u0006\u0010\u000f\u001a\u00020\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0017"
    }
    d2 = {
        "Lde/telekom/epub/reader/renderingengine/tolino/BookRequestCallback;",
        "Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;",
        "bookPath",
        "",
        "decryptor",
        "Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;",
        "(Ljava/lang/String;Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;)V",
        "onRequest",
        "",
        "request",
        "Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;",
        "response",
        "Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;",
        "sendFileFromZip",
        "uri",
        "mime",
        "archiveFile",
        "sendRanged",
        "book",
        "Ljava/io/RandomAccessFile;",
        "start",
        "",
        "end",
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
.field private final bookPath:Ljava/lang/String;

.field private final decryptor:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;)V
    .locals 1

    const-string v0, "bookPath"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 214
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 215
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/BookRequestCallback;->bookPath:Ljava/lang/String;

    .line 216
    iput-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/BookRequestCallback;->decryptor:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;

    return-void
.end method

.method private final sendFileFromZip(Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;)V
    .locals 6

    const-string v0, "UTF-8"

    .line 281
    invoke-static {p4, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 284
    :try_start_0
    new-instance v2, Ljava/util/zip/ZipFile;

    invoke-direct {v2, p2}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V

    .line 285
    invoke-virtual {v2, v0}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v3

    .line 286
    invoke-virtual {v2, v3}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v4

    if-nez v3, :cond_1

    .line 289
    sget-object p1, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "TENG requested invalid file "

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, " from zip "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p2, 0x21

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-array p3, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p2, p3}, Ltimber/log/Timber$Forest;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 290
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V

    if-nez v4, :cond_0

    goto :goto_0

    .line 291
    :cond_0
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    :goto_0
    return-void

    .line 295
    :cond_1
    invoke-static {v4}, Lorg/apache/commons/io/IOUtils;->toByteArray(Ljava/io/InputStream;)[B

    move-result-object p4

    if-eqz p5, :cond_2

    const-string v3, "data"

    .line 297
    invoke-static {p4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p5, p4, v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;->decrypt([BLjava/lang/String;)[B

    move-result-object p4

    .line 300
    :cond_2
    sget-object p5, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Serving "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " from "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " as epub+zip, "

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p2, p4

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " bytes"

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p5, p2, v0}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 301
    invoke-interface {p1, p3, p4}, Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;->send(Ljava/lang/String;[B)V

    .line 302
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 303
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 305
    sget-object p2, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-array p3, v1, [Ljava/lang/Object;

    const-string p4, "sendFileFromZip failed"

    invoke-virtual {p2, p4, p3}, Ltimber/log/Timber$Forest;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 306
    sget-object p2, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {p2, p1}, Ltimber/log/Timber$Forest;->e(Ljava/lang/Throwable;)V

    :goto_1
    return-void
.end method

.method private final sendRanged(Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;Ljava/io/RandomAccessFile;IILjava/lang/String;Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;)V
    .locals 9

    .line 319
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 320
    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    sub-int/2addr p4, p3

    add-int/lit8 p4, p4, 0x1

    int-to-long v7, p4

    .line 322
    sget-object v2, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    int-to-long v3, p3

    move-wide v5, v7

    invoke-virtual/range {v1 .. v6}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object p2

    const/16 p3, 0x800

    new-array p4, p3, [B

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 327
    :cond_0
    invoke-virtual {p2}, Ljava/nio/MappedByteBuffer;->hasRemaining()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 328
    invoke-virtual {p2}, Ljava/nio/MappedByteBuffer;->remaining()I

    move-result v3

    invoke-static {v3, p3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 329
    invoke-virtual {p2, p4, v1, v3}, Ljava/nio/MappedByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 330
    invoke-virtual {v0, p4, v1, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    add-int/2addr v2, v3

    int-to-long v3, v2

    cmp-long v5, v3, v7

    if-ltz v5, :cond_0

    .line 336
    :cond_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    if-eqz p6, :cond_2

    const-string p3, "outBytes"

    .line 338
    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p3, 0x2

    const/4 p4, 0x0

    invoke-static {p6, p2, p4, p3, p4}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt$DefaultImpls;->decrypt$default(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;[BLjava/lang/String;ILjava/lang/Object;)[B

    move-result-object p2

    .line 340
    :cond_2
    invoke-interface {p1, p5, p2}, Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;->send(Ljava/lang/String;[B)V

    return-void
.end method

.method static synthetic sendRanged$default(Lde/telekom/epub/reader/renderingengine/tolino/BookRequestCallback;Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;Ljava/io/RandomAccessFile;IILjava/lang/String;Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;ILjava/lang/Object;)V
    .locals 7

    and-int/lit8 p7, p7, 0x20

    if-eqz p7, :cond_0

    const/4 p6, 0x0

    :cond_0
    move-object v6, p6

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    .line 311
    invoke-direct/range {v0 .. v6}, Lde/telekom/epub/reader/renderingengine/tolino/BookRequestCallback;->sendRanged(Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;Ljava/io/RandomAccessFile;IILjava/lang/String;Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;)V

    return-void
.end method


# virtual methods
.method public onRequest(Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;)V
    .locals 17

    move-object/from16 v9, p0

    move-object/from16 v1, p2

    const-string v0, "request"

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "response"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 222
    sget-object v0, Lde/telekom/epub/reader/renderingengine/tolino/HeaderGenerator;->INSTANCE:Lde/telekom/epub/reader/renderingengine/tolino/HeaderGenerator;

    invoke-interface/range {p1 .. p1}, Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;->getPath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "request.path"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lde/telekom/epub/reader/renderingengine/tolino/HeaderGenerator;->decodePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 224
    iget-object v0, v9, Lde/telekom/epub/reader/renderingengine/tolino/BookRequestCallback;->bookPath:Ljava/lang/String;

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 225
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    const-string v5, "Engine tried requesting wrong book"

    invoke-virtual {v0, v5, v4}, Ltimber/log/Timber$Forest;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    const/16 v0, 0x194

    .line 226
    invoke-interface {v1, v0}, Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;->code(I)Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;

    const-string v0, "Not Found"

    .line 227
    invoke-interface {v1, v0}, Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;->send(Ljava/lang/String;)V

    .line 231
    :cond_0
    sget-object v0, Lde/telekom/epub/reader/renderingengine/tolino/HeaderGenerator;->INSTANCE:Lde/telekom/epub/reader/renderingengine/tolino/HeaderGenerator;

    invoke-virtual {v0, v3, v1}, Lde/telekom/epub/reader/renderingengine/tolino/HeaderGenerator;->setHeaders(Ljava/lang/String;Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_1

    return-void

    .line 235
    :cond_1
    invoke-interface/range {p1 .. p1}, Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;->getHeaders()Lcom/koushikdutta/async/http/Headers;

    move-result-object v0

    const-string v4, "Range"

    invoke-virtual {v0, v4}, Lcom/koushikdutta/async/http/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 237
    new-instance v10, Ljava/io/RandomAccessFile;

    const-string v4, "r"

    invoke-direct {v10, v3, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 238
    invoke-interface/range {p2 .. p2}, Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;->getHeaders()Lcom/koushikdutta/async/http/Headers;

    move-result-object v4

    const-string v6, "Accept-Ranges"

    const-string v7, "bytes"

    invoke-virtual {v4, v6, v7}, Lcom/koushikdutta/async/http/Headers;->set(Ljava/lang/String;Ljava/lang/String;)Lcom/koushikdutta/async/http/Headers;

    .line 239
    move-object v4, v0

    check-cast v4, Ljava/lang/CharSequence;

    const/16 v12, 0x3d

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x6

    const/16 v16, 0x0

    move-object v11, v4

    invoke-static/range {v11 .. v16}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    const/16 v12, 0x2d

    .line 240
    invoke-static/range {v11 .. v16}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v7

    .line 239
    invoke-virtual {v0, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    const-string v7, "(this as java.lang.Strin\u2026ing(startIndex, endIndex)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    .line 241
    invoke-static/range {v11 .. v16}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v4, "(this as java.lang.String).substring(startIndex)"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    const/4 v4, -0x1

    if-nez v6, :cond_2

    goto :goto_0

    .line 243
    :cond_2
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-eq v7, v4, :cond_3

    :goto_0
    const/16 v4, 0xce

    .line 244
    invoke-interface {v1, v4}, Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;->code(I)Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;

    .line 245
    invoke-virtual {v10}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v7

    .line 246
    invoke-interface/range {p2 .. p2}, Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;->getHeaders()Lcom/koushikdutta/async/http/Headers;

    move-result-object v4

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "bytes "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v12, 0x2d

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v12, 0x2f

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "Content-Range"

    invoke-virtual {v4, v8, v7}, Lcom/koushikdutta/async/http/Headers;->set(Ljava/lang/String;Ljava/lang/String;)Lcom/koushikdutta/async/http/Headers;

    .line 249
    :cond_3
    invoke-interface/range {p1 .. p1}, Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;->getHeaders()Lcom/koushikdutta/async/http/Headers;

    move-result-object v2

    const-string v4, "filename"

    invoke-virtual {v2, v4}, Lcom/koushikdutta/async/http/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 252
    iget-object v6, v9, Lde/telekom/epub/reader/renderingengine/tolino/BookRequestCallback;->decryptor:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object v2, v3

    move-object v3, v5

    move-object v5, v6

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/reader/renderingengine/tolino/BookRequestCallback;->sendFileFromZip(Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;)V

    goto :goto_1

    :cond_4
    const-string v2, "start"

    .line 255
    invoke-static {v6, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const-string v2, "end"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v6, 0x0

    const/16 v7, 0x20

    const/4 v8, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object v2, v10

    invoke-static/range {v0 .. v8}, Lde/telekom/epub/reader/renderingengine/tolino/BookRequestCallback;->sendRanged$default(Lde/telekom/epub/reader/renderingengine/tolino/BookRequestCallback;Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;Ljava/io/RandomAccessFile;IILjava/lang/String;Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;ILjava/lang/Object;)V

    .line 257
    :goto_1
    invoke-virtual {v10}, Ljava/io/RandomAccessFile;->close()V

    goto :goto_3

    .line 260
    :cond_5
    new-instance v0, Ljava/io/BufferedInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    check-cast v2, Ljava/io/InputStream;

    invoke-direct {v0, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 261
    iget-object v2, v9, Lde/telekom/epub/reader/renderingengine/tolino/BookRequestCallback;->decryptor:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;

    if-eqz v2, :cond_6

    .line 262
    move-object v3, v0

    check-cast v3, Ljava/io/InputStream;

    invoke-static {v3}, Lorg/apache/commons/io/IOUtils;->toByteArray(Ljava/io/InputStream;)[B

    move-result-object v3

    const-string v4, "toByteArray(stream)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v2, v3, v5, v4, v5}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt$DefaultImpls;->decrypt$default(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;[BLjava/lang/String;ILjava/lang/Object;)[B

    move-result-object v2

    .line 263
    new-instance v3, Ljava/io/BufferedInputStream;

    new-instance v4, Ljava/io/ByteArrayInputStream;

    invoke-direct {v4, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    check-cast v4, Ljava/io/InputStream;

    invoke-direct {v3, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    check-cast v3, Ljava/io/InputStream;

    array-length v2, v2

    int-to-long v4, v2

    invoke-interface {v1, v3, v4, v5}, Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;->sendStream(Ljava/io/InputStream;J)V

    goto :goto_2

    .line 265
    :cond_6
    move-object v2, v0

    check-cast v2, Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->available()I

    move-result v3

    int-to-long v3, v3

    invoke-interface {v1, v2, v3, v4}, Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;->sendStream(Ljava/io/InputStream;J)V

    .line 267
    :goto_2
    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->close()V

    :goto_3
    return-void
.end method
