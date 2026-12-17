.class final Lde/telekom/epub/reader/renderingengine/tolino/EngineRequestCallback;
.super Ljava/lang/Object;
.source "TolinoEngineServer.kt"

# interfaces
.implements Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0003\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0018\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R \u0010\u0007\u001a\u0014\u0012\u0004\u0012\u00020\t\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u000b0\n0\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0012"
    }
    d2 = {
        "Lde/telekom/epub/reader/renderingengine/tolino/EngineRequestCallback;",
        "Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;",
        "assets",
        "Landroid/content/res/AssetManager;",
        "(Landroid/content/res/AssetManager;)V",
        "handler",
        "Lde/telekom/epub/reader/renderingengine/tolino/WhitelistRequestCallback;",
        "whitelist",
        "",
        "",
        "Lkotlin/Function0;",
        "Ljava/io/BufferedInputStream;",
        "onRequest",
        "",
        "request",
        "Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;",
        "response",
        "Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;",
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

.field private final handler:Lde/telekom/epub/reader/renderingengine/tolino/WhitelistRequestCallback;

.field private final whitelist:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/io/BufferedInputStream;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/res/AssetManager;)V
    .locals 1

    const-string v0, "assets"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 154
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/EngineRequestCallback;->assets:Landroid/content/res/AssetManager;

    .line 159
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast p1, Ljava/util/Map;

    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/EngineRequestCallback;->whitelist:Ljava/util/Map;

    .line 179
    new-instance v0, Lde/telekom/epub/reader/renderingengine/tolino/WhitelistRequestCallback;

    invoke-direct {v0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/WhitelistRequestCallback;-><init>(Ljava/util/Map;)V

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/EngineRequestCallback;->handler:Lde/telekom/epub/reader/renderingengine/tolino/WhitelistRequestCallback;

    return-void
.end method


# virtual methods
.method public onRequest(Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;)V
    .locals 6

    const-string v0, "request"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "response"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 184
    sget-object v0, Lde/telekom/epub/reader/renderingengine/tolino/HeaderGenerator;->INSTANCE:Lde/telekom/epub/reader/renderingengine/tolino/HeaderGenerator;

    invoke-interface {p1}, Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;->getPath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "request.path"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/HeaderGenerator;->decodePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 190
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/EngineRequestCallback;->whitelist:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "/reader/"

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    .line 191
    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v5, ".."

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v1, v5, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 194
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/EngineRequestCallback;->assets:Landroid/content/res/AssetManager;

    const-string v2, "webreader"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 195
    invoke-static {v1}, Lorg/apache/commons/io/IOUtils;->toByteArray(Ljava/io/InputStream;)[B

    move-result-object v1

    .line 196
    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/EngineRequestCallback;->whitelist:Ljava/util/Map;

    new-instance v3, Lde/telekom/epub/reader/renderingengine/tolino/EngineRequestCallback$onRequest$1;

    invoke-direct {v3, v1}, Lde/telekom/epub/reader/renderingengine/tolino/EngineRequestCallback$onRequest$1;-><init>([B)V

    invoke-interface {v2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 192
    :cond_1
    :goto_0
    sget-object v1, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const-string v3, "TENG requested invalid reader file: "

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ltimber/log/Timber$Forest;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 203
    :cond_2
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/EngineRequestCallback;->handler:Lde/telekom/epub/reader/renderingengine/tolino/WhitelistRequestCallback;

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/reader/renderingengine/tolino/WhitelistRequestCallback;->onRequest(Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;)V

    return-void
.end method
