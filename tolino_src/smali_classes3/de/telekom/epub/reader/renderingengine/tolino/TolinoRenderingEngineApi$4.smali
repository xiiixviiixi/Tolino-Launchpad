.class Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$4;
.super Ljava/lang/Object;
.source "TolinoRenderingEngineApi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;->openPage(Landroid/webkit/WebView;Landroid/content/Context;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

.field final synthetic val$activityContext:Landroid/content/Context;

.field final synthetic val$pagenum:I

.field final synthetic val$viewPort:I

.field final synthetic val$wv:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;Landroid/content/Context;IILandroid/webkit/WebView;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$4;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

    iput-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$4;->val$activityContext:Landroid/content/Context;

    iput p3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$4;->val$pagenum:I

    iput p4, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$4;->val$viewPort:I

    iput-object p5, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$4;->val$wv:Landroid/webkit/WebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 67
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$4;->val$activityContext:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "Skipped openPage() because reader was already closed!"

    .line 68
    invoke-static {v1, v0}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 71
    iget v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$4;->val$pagenum:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    iget v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$4;->val$viewPort:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v1, "window.reader.getPage( %s, %s);"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 72
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$4;->val$wv:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "window.reader.getPage("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$4;->val$pagenum:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$4;->val$viewPort:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ");"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method
