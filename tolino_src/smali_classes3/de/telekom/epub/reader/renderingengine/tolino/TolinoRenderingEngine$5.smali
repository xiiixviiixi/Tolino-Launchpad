.class Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$5;
.super Ljava/lang/Object;
.source "TolinoRenderingEngine.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->getDefaultPageRenderCallback(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

.field final synthetic val$listener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 0

    .line 357
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    iput-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$5;->val$listener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBookmarkInfo(Ljava/lang/String;)V
    .locals 1

    .line 368
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$400(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Ljava/lang/String;)V

    .line 369
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$200(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 370
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$5;->val$listener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;

    invoke-static {p1, v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$300(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    :cond_0
    return-void
.end method

.method public onLastPage()V
    .locals 3

    .line 384
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$5;->val$listener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;

    new-instance v1, Ljava/lang/Exception;

    const-string v2, "AlreadyLastPageException"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;->renderingFailed(Ljava/lang/Exception;)V

    return-void
.end method

.method public onPageInfo(Ljava/lang/String;)V
    .locals 1

    .line 360
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$100(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Ljava/lang/String;)V

    .line 361
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$200(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 362
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$5;->val$listener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;

    invoke-static {p1, v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$300(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    :cond_0
    return-void
.end method

.method public onWordcountInfo(Ljava/lang/String;)V
    .locals 1

    .line 376
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$500(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Ljava/lang/String;)V

    .line 377
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$200(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 378
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$5;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$5;->val$listener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;

    invoke-static {p1, v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$300(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    :cond_0
    return-void
.end method
