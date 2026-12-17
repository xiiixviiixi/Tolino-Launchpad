.class Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$2;
.super Ljava/lang/Object;
.source "ReadiumRenderingEngine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->handleOrientation(Lde/telekom/epub/reader/model/ViewingConfig;)V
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

    .line 213
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$2;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 216
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$2;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$900(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Landroid/widget/FrameLayout;

    move-result-object v0

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$2;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v2}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$700(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)I

    move-result v2

    iget-object v3, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$2;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v3}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$800(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 217
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$2;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$1000(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Landroid/webkit/WebView;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$2;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v2}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$700(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)I

    move-result v2

    iget-object v3, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$2;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    invoke-static {v3}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->access$800(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
