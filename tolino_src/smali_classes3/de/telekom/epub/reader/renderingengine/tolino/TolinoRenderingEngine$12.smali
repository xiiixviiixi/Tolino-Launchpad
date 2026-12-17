.class Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$12;
.super Ljava/lang/Object;
.source "TolinoRenderingEngine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->handleOrientation(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)V
    .locals 0

    .line 815
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$12;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 818
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$12;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$2900(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Landroid/widget/FrameLayout;

    move-result-object v0

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$12;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$2700(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)I

    move-result v2

    iget-object v3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$12;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v3}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$2800(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 819
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$12;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1400(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Landroid/webkit/WebView;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$12;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$2700(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)I

    move-result v2

    iget-object v3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$12;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v3}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$2800(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
