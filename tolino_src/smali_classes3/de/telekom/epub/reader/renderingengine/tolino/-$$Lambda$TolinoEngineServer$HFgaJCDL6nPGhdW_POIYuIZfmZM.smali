.class public final synthetic Lde/telekom/epub/reader/renderingengine/tolino/-$$Lambda$TolinoEngineServer$HFgaJCDL6nPGhdW_POIYuIZfmZM;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/koushikdutta/async/http/server/HttpServerRequestCallback;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/reader/renderingengine/tolino/-$$Lambda$TolinoEngineServer$HFgaJCDL6nPGhdW_POIYuIZfmZM;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/reader/renderingengine/tolino/-$$Lambda$TolinoEngineServer$HFgaJCDL6nPGhdW_POIYuIZfmZM;

    invoke-direct {v0}, Lde/telekom/epub/reader/renderingengine/tolino/-$$Lambda$TolinoEngineServer$HFgaJCDL6nPGhdW_POIYuIZfmZM;-><init>()V

    sput-object v0, Lde/telekom/epub/reader/renderingengine/tolino/-$$Lambda$TolinoEngineServer$HFgaJCDL6nPGhdW_POIYuIZfmZM;->INSTANCE:Lde/telekom/epub/reader/renderingengine/tolino/-$$Lambda$TolinoEngineServer$HFgaJCDL6nPGhdW_POIYuIZfmZM;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onRequest(Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;)V
    .locals 0

    invoke-static {p1, p2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->lambda$HFgaJCDL6nPGhdW_POIYuIZfmZM(Lcom/koushikdutta/async/http/server/AsyncHttpServerRequest;Lcom/koushikdutta/async/http/server/AsyncHttpServerResponse;)V

    return-void
.end method
