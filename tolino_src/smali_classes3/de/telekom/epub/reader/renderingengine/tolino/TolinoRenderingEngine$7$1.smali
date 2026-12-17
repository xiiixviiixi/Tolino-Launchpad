.class Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7$1;
.super Ljava/lang/Object;
.source "TolinoRenderingEngine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;->finishedRepositionin()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;)V
    .locals 0

    .line 569
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7$1;->this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 572
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7$1;->this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;

    iget-object v0, v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;->val$listener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;

    invoke-interface {v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;->repositioned()V

    return-void
.end method
