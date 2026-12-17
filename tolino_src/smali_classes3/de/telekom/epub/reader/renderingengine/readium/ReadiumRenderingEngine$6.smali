.class Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$6;
.super Ljava/lang/Object;
.source "ReadiumRenderingEngine.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->repositionEngine(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

.field final synthetic val$listener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;)V
    .locals 0

    .line 415
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;

    iput-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$6;->val$listener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public pageRendered(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 418
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    .line 419
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$6;->val$listener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;

    invoke-interface {p1}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;->repositioned()V

    return-void
.end method

.method public renderingFailed(Ljava/lang/Exception;)V
    .locals 0

    .line 424
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method
