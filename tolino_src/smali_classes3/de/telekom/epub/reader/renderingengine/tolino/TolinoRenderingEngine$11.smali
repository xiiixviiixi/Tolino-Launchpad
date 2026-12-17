.class Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;
.super Ljava/lang/Object;
.source "TolinoRenderingEngine.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/IRenderingEngine$ViewingSettingsHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->getViewingSettingsHandler()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$ViewingSettingsHandler;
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

    .line 761
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getViewingConfig()Lde/telekom/epub/reader/model/ViewingConfig;
    .locals 1

    .line 788
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$2600(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    return-object v0
.end method

.method public updateViewerSettings(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 3

    .line 764
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0, p1, p2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$2400(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)Z

    move-result v0

    .line 765
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v1, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1602(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Lde/telekom/epub/reader/model/ViewingConfig;)Lde/telekom/epub/reader/model/ViewingConfig;

    if-nez v0, :cond_2

    .line 767
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1300(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v1, p2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1200(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->setPageInfoCallback(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;)V

    .line 768
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$2002(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Z)Z

    .line 769
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$2500(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)V

    .line 770
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$800(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Landroid/os/Handler;

    move-result-object v0

    if-nez v0, :cond_0

    .line 771
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    invoke-static {v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$802(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Landroid/os/Handler;)Landroid/os/Handler;

    .line 773
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$700(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Ljava/lang/Runnable;

    move-result-object v0

    if-nez v0, :cond_1

    .line 774
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    new-instance v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11$1;

    invoke-direct {v1, p0, p2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11$1;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    invoke-static {v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$702(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    .line 781
    :cond_1
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {p2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$800(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Landroid/os/Handler;

    move-result-object p2

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$700(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Ljava/lang/Runnable;

    move-result-object v0

    const-wide/16 v1, 0xbb8

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 782
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {p2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1700(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

    move-result-object p2

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1400(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Landroid/webkit/WebView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1500(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p2, v0, v1, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;->updateViewingSettings(Landroid/webkit/WebView;Landroid/content/Context;Lde/telekom/epub/reader/model/ViewingConfig;)V

    :cond_2
    return-void
.end method
