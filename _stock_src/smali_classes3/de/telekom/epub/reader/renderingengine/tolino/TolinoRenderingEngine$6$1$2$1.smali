.class Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$2$1;
.super Ljava/lang/Object;
.source "TolinoRenderingEngine.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$2;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$2;)V
    .locals 0

    .line 442
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$2$1;->this$3:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public pageRendered(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 2

    .line 445
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$2$1;->this$3:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$2;

    iget-object v0, v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$2;->this$2:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;

    iget-object v0, v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;->this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;

    iget-object v0, v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$902(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Z)Z

    .line 446
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$2$1;->this$3:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$2;

    iget-object v0, v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$2;->this$2:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;

    iget-object v0, v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;->this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;

    iget-object v0, v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1100(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$2$1;->this$3:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$2;

    iget-object v1, v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$2;->this$2:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;

    iget-object v1, v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;->this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;

    iget-object v1, v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1000(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)I

    move-result v1

    invoke-interface {v0, p1, v1, p2}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;->onContentOpened(Lde/telekom/epub/reader/model/Pagination;ILandroid/graphics/Bitmap;)V

    return-void
.end method

.method public renderingFailed(Ljava/lang/Exception;)V
    .locals 0

    .line 451
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method
