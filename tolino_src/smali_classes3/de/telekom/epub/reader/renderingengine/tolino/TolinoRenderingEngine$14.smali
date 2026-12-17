.class Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14;
.super Ljava/lang/Object;
.source "TolinoRenderingEngine.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$DogearUpdateCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->getDogearCallback(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$DogearUpdateCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

.field final synthetic val$listener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 0

    .line 871
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    iput-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14;->val$listener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDogearUpdate(Ljava/lang/String;Z)V
    .locals 3

    .line 875
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$3102(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Z)Z

    .line 877
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;

    invoke-static {v0, p1, p2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->access$3200(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Ljava/lang/String;Z)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 879
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 881
    :goto_0
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14$1;

    invoke-direct {v0, p0, p2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14$1;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14;Z)V

    const-wide/16 v1, 0x12c

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
