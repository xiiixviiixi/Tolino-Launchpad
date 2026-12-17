.class Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;
.super Ljava/lang/Object;
.source "TolinoRenderingEngine.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->initEngine()V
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

    .line 415
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public pageRendered(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V
    .locals 2

    .line 418
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$600(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)V

    .line 419
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1300(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;

    move-result-object p1

    new-instance p2, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;

    invoke-direct {p2, p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6$1;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;)V

    invoke-virtual {p1, p2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->setOnFontsRegisteredListener(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$FontsRegisteredCallback;)V

    .line 461
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1700(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {p2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1400(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Landroid/webkit/WebView;

    move-result-object p2

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1500(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1800(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {p1, p2, v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;->initUserFonts(Landroid/webkit/WebView;Landroid/content/Context;Ljava/util/List;)V

    .line 462
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1700(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {p2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1400(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Landroid/webkit/WebView;

    move-result-object p2

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1500(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1900(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Landroid/webkit/ValueCallback;

    move-result-object v1

    invoke-virtual {p1, p2, v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;->getChapterInfo(Landroid/webkit/WebView;Landroid/content/Context;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method public renderingFailed(Ljava/lang/Exception;)V
    .locals 0

    .line 467
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method
