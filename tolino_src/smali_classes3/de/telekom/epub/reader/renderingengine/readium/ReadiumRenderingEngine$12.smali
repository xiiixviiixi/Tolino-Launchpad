.class Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$12;
.super Ljava/lang/Object;
.source "ReadiumRenderingEngine.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$WebViewCallback;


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

    .line 703
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$12;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public evaluateJavascript(Ljava/lang/String;)V
    .locals 2

    .line 706
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$12;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1900(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$12$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$12$1;-><init>(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$12;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
