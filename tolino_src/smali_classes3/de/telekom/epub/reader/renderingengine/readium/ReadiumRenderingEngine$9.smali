.class Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$9;
.super Ljava/lang/Object;
.source "ReadiumRenderingEngine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->loadJS(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

.field final synthetic val$s:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;Ljava/lang/String;)V
    .locals 0

    .line 670
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$9;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    iput-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$9;->val$s:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 673
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$9;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1000(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Landroid/webkit/WebView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$9;->val$s:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method
