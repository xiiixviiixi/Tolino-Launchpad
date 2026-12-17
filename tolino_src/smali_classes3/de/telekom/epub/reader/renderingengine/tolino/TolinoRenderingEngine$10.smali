.class Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$10;
.super Ljava/lang/Object;
.source "TolinoRenderingEngine.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$InjectionCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->getJsInterface(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;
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

    .line 737
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$10;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public injegt(Ljava/lang/String;)V
    .locals 2

    .line 740
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$10;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$1500(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$10$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$10$1;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$10;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
