.class Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;
.super Ljava/lang/Object;
.source "TolinoRenderingEngine.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$FontsRegisteredCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->pageRendered(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;)V
    .locals 0

    .line 419
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;->this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFontsRegistered()V
    .locals 4

    .line 422
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;->this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;

    iget-object v0, v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1300(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;->this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;

    iget-object v1, v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    new-instance v2, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$1;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;)V

    invoke-static {v1, v2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1200(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->setPageInfoCallback(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;)V

    .line 436
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;->this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;

    iget-object v0, v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$800(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Landroid/os/Handler;

    move-result-object v0

    if-nez v0, :cond_0

    .line 437
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;->this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;

    iget-object v0, v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    invoke-static {v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$802(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Landroid/os/Handler;)Landroid/os/Handler;

    .line 439
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;->this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;

    iget-object v0, v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    new-instance v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1$2;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;)V

    invoke-static {v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$702(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    .line 457
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;->this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;

    iget-object v0, v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$800(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;->this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;

    iget-object v1, v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$700(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 458
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;->this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;

    iget-object v0, v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1700(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;->this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;

    iget-object v1, v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1400(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Landroid/webkit/WebView;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;->this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;

    iget-object v2, v2, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1500(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;->this$1:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;

    iget-object v3, v3, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v3}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1600(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;->updateViewingSettings(Landroid/webkit/WebView;Landroid/content/Context;Lde/telekom/epub/reader/model/ViewingConfig;)V

    return-void
.end method
