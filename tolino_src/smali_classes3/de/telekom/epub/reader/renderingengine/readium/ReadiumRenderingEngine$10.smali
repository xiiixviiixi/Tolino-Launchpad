.class Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$10;
.super Ljava/lang/Object;
.source "ReadiumRenderingEngine.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$PackageInfo;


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

    .line 681
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$10;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBasePath()Ljava/lang/String;
    .locals 1

    .line 684
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$10;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$2100(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lorg/readium/sdk/android/Package;

    move-result-object v0

    invoke-virtual {v0}, Lorg/readium/sdk/android/Package;->getBasePath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getManifestItem(Ljava/lang/String;)Lorg/readium/sdk/android/ManifestItem;
    .locals 1

    .line 689
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$10;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$2100(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lorg/readium/sdk/android/Package;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/readium/sdk/android/Package;->getManifestItem(Ljava/lang/String;)Lorg/readium/sdk/android/ManifestItem;

    move-result-object p1

    return-object p1
.end method
