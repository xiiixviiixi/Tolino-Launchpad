.class Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11$1;
.super Ljava/lang/Object;
.source "TolinoRenderingEngine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;->updateViewerSettings(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;

.field final synthetic val$onPageRendered:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 0

    .line 774
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11$1;->this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;

    iput-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11$1;->val$onPageRendered:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 777
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11$1;->this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;

    iget-object v0, v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11$1;->val$onPageRendered:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;

    invoke-static {v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$300(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    return-void
.end method
