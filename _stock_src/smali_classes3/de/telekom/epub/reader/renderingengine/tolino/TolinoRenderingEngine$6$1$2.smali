.class Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$2;
.super Ljava/lang/Object;
.source "TolinoRenderingEngine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;->onFontsRegistered()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;)V
    .locals 0

    .line 439
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$2;->this$2:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 442
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$2;->this$2:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;

    iget-object v0, v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;->this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;

    iget-object v0, v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    new-instance v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$2$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$2$1;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$2;)V

    invoke-static {v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$300(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    return-void
.end method
