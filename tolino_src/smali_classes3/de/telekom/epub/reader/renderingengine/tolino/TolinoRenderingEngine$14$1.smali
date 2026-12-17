.class Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14$1;
.super Ljava/lang/Object;
.source "TolinoRenderingEngine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14;->onDogearUpdate(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14;

.field final synthetic val$isDelete:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14;Z)V
    .locals 0

    .line 881
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14$1;->this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14;

    iput-boolean p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14$1;->val$isDelete:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 884
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14$1;->this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14;

    iget-object v0, v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14$1;->this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14;

    iget-object v1, v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14;->val$listener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;

    invoke-static {v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$300(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    .line 885
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14$1;->this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14;

    iget-object v0, v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    iget-boolean v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14$1;->val$isDelete:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$3302(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Z)Z

    return-void
.end method
