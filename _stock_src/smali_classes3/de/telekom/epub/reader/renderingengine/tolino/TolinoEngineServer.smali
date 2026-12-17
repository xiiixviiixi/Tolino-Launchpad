.class public final Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;
.super Ljava/lang/Object;
.source "TolinoEngineServer.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$OnEngineSent;,
        Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTolinoEngineServer.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TolinoEngineServer.kt\nde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,411:1\n1547#2:412\n1618#2,3:413\n*S KotlinDebug\n*F\n+ 1 TolinoEngineServer.kt\nde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer\n*L\n361#1:412\n361#1:413,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0004\u0018\u00002\u00020\u0001:\u0002\u0013\u0014B1\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\n\u00a2\u0006\u0002\u0010\u000bJ\u0006\u0010\u0010\u001a\u00020\u0011J\u0006\u0010\u0012\u001a\u00020\u0011R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;",
        "",
        "host",
        "",
        "port",
        "",
        "bookPath",
        "assets",
        "Landroid/content/res/AssetManager;",
        "decryptor",
        "Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;",
        "(Ljava/lang/String;ILjava/lang/String;Landroid/content/res/AssetManager;Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;)V",
        "httpServer",
        "Lcom/koushikdutta/async/http/server/AsyncHttpServer;",
        "server",
        "Lcom/koushikdutta/async/AsyncServer;",
        "start",
        "",
        "stop",
        "LcpDecrypt",
        "OnEngineSent",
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
.field private final assets:Landroid/content/res/AssetManager;

.field private final bookPath:Ljava/lang/String;

.field private final decryptor:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;

.field private final httpServer:Lcom/koushikdutta/async/http/server/AsyncHttpServer;

.field private final port:I

.field private final server:Lcom/koushikdutta/async/AsyncServer;


# direct methods
.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;Landroid/content/res/AssetManager;Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;)V
    .locals 1

    const-string v0, "host"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bookPath"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "assets"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 348
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 350
    iput p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->port:I

    .line 351
    iput-object p3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->bookPath:Ljava/lang/String;

    .line 352
    iput-object p4, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->assets:Landroid/content/res/AssetManager;

    .line 353
    iput-object p5, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->decryptor:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;

    .line 355
    new-instance p2, Lcom/koushikdutta/async/http/server/AsyncHttpServer;

    invoke-direct {p2}, Lcom/koushikdutta/async/http/server/AsyncHttpServer;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->httpServer:Lcom/koushikdutta/async/http/server/AsyncHttpServer;

    .line 356
    new-instance p2, Lcom/koushikdutta/async/AsyncServer;

    invoke-direct {p2, p1}, Lcom/koushikdutta/async/AsyncServer;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->server:Lcom/koushikdutta/async/AsyncServer;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;ILjava/lang/String;Landroid/content/res/AssetManager;Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 6

    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    const/4 p5, 0x0

    :cond_0
    move-object v5, p5

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 348
    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;-><init>(Ljava/lang/String;ILjava/lang/String;Landroid/content/res/AssetManager;Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;)V

    return-void
.end method

.method public static synthetic lambda$743qA6RrIeDOSRwbHXKOQCJ7qOE(Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->start$lambda-2(Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;)V

    return-void
.end method

.method public static synthetic lambda$HFgaJCDL6nPGhdW_POIYuIZfmZM(Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->start$lambda-1(Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;)V

    return-void
.end method

.method private static final start$lambda-1(Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;)V
    .locals 2

    .line 385
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const-string v1, "Requested invalid file:\n"

    invoke-static {v1, p0}, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ltimber/log/Timber$Forest;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    const/16 p0, 0x194

    .line 386
    invoke-interface {p1, p0}, Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;->code(I)Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;

    const-string p0, "Not Found"

    .line 387
    invoke-interface {p1, p0}, Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;->send(Ljava/lang/String;)V

    return-void
.end method

.method private static final start$lambda-2(Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;)V
    .locals 2

    .line 391
    sget-object p1, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-interface {p0}, Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;->getPath()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-string p0, "httpServer.post: %s"

    invoke-virtual {p1, p0, v0}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final start()V
    .locals 10

    .line 360
    new-instance v0, Ljava/io/File;

    const-string v1, "/system/fonts/"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 361
    invoke-static {v0}, Lde/telekom/epub/utils/KotlinUtilsKt;->listDirRecursive(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 412
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 413
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 414
    check-cast v2, Ljava/io/File;

    .line 361
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 415
    :cond_0
    check-cast v1, Ljava/util/List;

    .line 362
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    .line 363
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "font"

    .line 364
    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$start$1;

    invoke-direct {v3, v2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$start$1;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 369
    :cond_1
    new-instance v1, Lde/telekom/epub/reader/renderingengine/tolino/LoggingCallback;

    new-instance v2, Lde/telekom/epub/reader/renderingengine/tolino/EngineRequestCallback;

    iget-object v3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->assets:Landroid/content/res/AssetManager;

    invoke-direct {v2, v3}, Lde/telekom/epub/reader/renderingengine/tolino/EngineRequestCallback;-><init>(Landroid/content/res/AssetManager;)V

    check-cast v2, Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;

    invoke-direct {v1, v2}, Lde/telekom/epub/reader/renderingengine/tolino/LoggingCallback;-><init>(Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;)V

    .line 370
    new-instance v2, Lde/telekom/epub/reader/renderingengine/tolino/LoggingCallback;

    new-instance v3, Lde/telekom/epub/reader/renderingengine/tolino/BookRequestCallback;

    iget-object v4, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->bookPath:Ljava/lang/String;

    iget-object v5, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->decryptor:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;

    invoke-direct {v3, v4, v5}, Lde/telekom/epub/reader/renderingengine/tolino/BookRequestCallback;-><init>(Ljava/lang/String;Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;)V

    check-cast v3, Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;

    invoke-direct {v2, v3}, Lde/telekom/epub/reader/renderingengine/tolino/LoggingCallback;-><init>(Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;)V

    .line 371
    new-instance v3, Lde/telekom/epub/reader/renderingengine/tolino/LoggingCallback;

    new-instance v4, Lde/telekom/epub/reader/renderingengine/tolino/WhitelistRequestCallback;

    invoke-direct {v4, v0}, Lde/telekom/epub/reader/renderingengine/tolino/WhitelistRequestCallback;-><init>(Ljava/util/Map;)V

    check-cast v4, Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;

    invoke-direct {v3, v4}, Lde/telekom/epub/reader/renderingengine/tolino/LoggingCallback;-><init>(Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;)V

    .line 373
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->httpServer:Lcom/koushikdutta/async/http/server/AsyncHttpServer;

    check-cast v1, Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;

    const-string v4, "^/reader/.*"

    invoke-virtual {v0, v4, v1}, Lcom/koushikdutta/async/http/server/AsyncHttpServer;->get(Ljava/lang/String;Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;)V

    .line 374
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->httpServer:Lcom/koushikdutta/async/http/server/AsyncHttpServer;

    check-cast v2, Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;

    const-string v5, "^/sdcard/.*"

    invoke-virtual {v0, v5, v2}, Lcom/koushikdutta/async/http/server/AsyncHttpServer;->get(Ljava/lang/String;Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;)V

    .line 375
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->httpServer:Lcom/koushikdutta/async/http/server/AsyncHttpServer;

    const-string v6, "^/storage/emulated/0/.tolino/.*"

    invoke-virtual {v0, v6, v2}, Lcom/koushikdutta/async/http/server/AsyncHttpServer;->get(Ljava/lang/String;Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;)V

    .line 376
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->httpServer:Lcom/koushikdutta/async/http/server/AsyncHttpServer;

    const-string v7, "^/storage/emulated/0/Books/.*"

    invoke-virtual {v0, v7, v2}, Lcom/koushikdutta/async/http/server/AsyncHttpServer;->get(Ljava/lang/String;Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;)V

    .line 377
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->httpServer:Lcom/koushikdutta/async/http/server/AsyncHttpServer;

    check-cast v3, Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;

    const-string v8, "^/system/fonts/.*"

    invoke-virtual {v0, v8, v3}, Lcom/koushikdutta/async/http/server/AsyncHttpServer;->get(Ljava/lang/String;Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;)V

    .line 378
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->httpServer:Lcom/koushikdutta/async/http/server/AsyncHttpServer;

    const-string v9, "HEAD"

    invoke-virtual {v0, v9, v4, v1}, Lcom/koushikdutta/async/http/server/AsyncHttpServer;->addAction(Ljava/lang/String;Ljava/lang/String;Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;)V

    .line 379
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->httpServer:Lcom/koushikdutta/async/http/server/AsyncHttpServer;

    invoke-virtual {v0, v9, v5, v2}, Lcom/koushikdutta/async/http/server/AsyncHttpServer;->addAction(Ljava/lang/String;Ljava/lang/String;Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;)V

    .line 380
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->httpServer:Lcom/koushikdutta/async/http/server/AsyncHttpServer;

    invoke-virtual {v0, v9, v6, v2}, Lcom/koushikdutta/async/http/server/AsyncHttpServer;->addAction(Ljava/lang/String;Ljava/lang/String;Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;)V

    .line 381
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->httpServer:Lcom/koushikdutta/async/http/server/AsyncHttpServer;

    invoke-virtual {v0, v9, v7, v2}, Lcom/koushikdutta/async/http/server/AsyncHttpServer;->addAction(Ljava/lang/String;Ljava/lang/String;Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;)V

    .line 382
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->httpServer:Lcom/koushikdutta/async/http/server/AsyncHttpServer;

    invoke-virtual {v0, v9, v8, v3}, Lcom/koushikdutta/async/http/server/AsyncHttpServer;->addAction(Ljava/lang/String;Ljava/lang/String;Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;)V

    .line 384
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->httpServer:Lcom/koushikdutta/async/http/server/AsyncHttpServer;

    sget-object v1, Lde/telekom/epub/reader/renderingengine/tolino/-$$Lambda$TolinoEngineServer$HFgaJCDL6nPGhdW_POIYuIZfmZM;->INSTANCE:Lde/telekom/epub/reader/renderingengine/tolino/-$$Lambda$TolinoEngineServer$HFgaJCDL6nPGhdW_POIYuIZfmZM;

    const-string v2, ".*"

    invoke-virtual {v0, v2, v1}, Lcom/koushikdutta/async/http/server/AsyncHttpServer;->get(Ljava/lang/String;Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;)V

    .line 390
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->httpServer:Lcom/koushikdutta/async/http/server/AsyncHttpServer;

    sget-object v1, Lde/telekom/epub/reader/renderingengine/tolino/-$$Lambda$TolinoEngineServer$743qA6RrIeDOSRwbHXKOQCJ7qOE;->INSTANCE:Lde/telekom/epub/reader/renderingengine/tolino/-$$Lambda$TolinoEngineServer$743qA6RrIeDOSRwbHXKOQCJ7qOE;

    invoke-virtual {v0, v2, v1}, Lcom/koushikdutta/async/http/server/AsyncHttpServer;->post(Ljava/lang/String;Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;)V

    .line 394
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->httpServer:Lcom/koushikdutta/async/http/server/AsyncHttpServer;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->server:Lcom/koushikdutta/async/AsyncServer;

    iget v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->port:I

    invoke-virtual {v0, v1, v2}, Lcom/koushikdutta/async/http/server/AsyncHttpServer;->listen(Lcom/koushikdutta/async/AsyncServer;I)Lcom/koushikdutta/async/AsyncServerSocket;

    return-void
.end method

.method public final stop()V
    .locals 1

    .line 399
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->server:Lcom/koushikdutta/async/AsyncServer;

    invoke-virtual {v0}, Lcom/koushikdutta/async/AsyncServer;->stop()V

    .line 400
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->httpServer:Lcom/koushikdutta/async/http/server/AsyncHttpServer;

    invoke-virtual {v0}, Lcom/koushikdutta/async/http/server/AsyncHttpServer;->stop()V

    return-void
.end method
