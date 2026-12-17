.class Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$11;
.super Ljava/lang/Object;
.source "ReadiumRenderingEngine.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$AssetCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->getReadiumWebViewClient()Landroid/webkit/WebViewClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)V
    .locals 0

    .line 692
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$11;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAsset(Ljava/lang/String;)Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 695
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$11;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1900(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method

.method public getFontType()Lde/telekom/epub/ui/types/FontType;
    .locals 1

    .line 700
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$11;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$2300(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/reader/menu/FontSettings;->getFontByName(Ljava/lang/String;)Lde/telekom/epub/ui/types/FontType;

    move-result-object v0

    return-object v0
.end method
