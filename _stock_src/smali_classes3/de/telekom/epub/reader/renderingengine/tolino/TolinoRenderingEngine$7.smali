.class Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;
.super Ljava/lang/Object;
.source "TolinoRenderingEngine.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->repositionEngine(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

.field final synthetic val$listener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;)V
    .locals 0

    .line 538
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    iput-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;->val$listener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private finishedRepositionin()V
    .locals 2

    .line 568
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1300(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->setPageInfoCallback(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;)V

    .line 569
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7$1;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 575
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$2002(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Z)Z

    .line 576
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$2102(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Z)Z

    .line 577
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$2202(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Z)Z

    return-void
.end method


# virtual methods
.method public onBookmarkInfo(Ljava/lang/String;)V
    .locals 1

    .line 549
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$400(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Ljava/lang/String;)V

    .line 550
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$200(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 551
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;->finishedRepositionin()V

    :cond_0
    return-void
.end method

.method public onLastPage()V
    .locals 0

    return-void
.end method

.method public onPageInfo(Ljava/lang/String;)V
    .locals 1

    .line 541
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$100(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Ljava/lang/String;)V

    .line 542
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$200(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 543
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;->finishedRepositionin()V

    :cond_0
    return-void
.end method

.method public onWordcountInfo(Ljava/lang/String;)V
    .locals 1

    .line 557
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$500(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Ljava/lang/String;)V

    .line 558
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$200(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 559
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;->finishedRepositionin()V

    :cond_0
    return-void
.end method
