.class Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$5;
.super Ljava/lang/Object;
.source "TolinoRenderingEngineApi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;->getChapterInfo(Landroid/webkit/WebView;Landroid/content/Context;Landroid/webkit/ValueCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

.field final synthetic val$activityContext:Landroid/content/Context;

.field final synthetic val$jsCallback:Landroid/webkit/ValueCallback;

.field final synthetic val$wv:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;Landroid/content/Context;Landroid/webkit/WebView;Landroid/webkit/ValueCallback;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$5;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

    iput-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$5;->val$activityContext:Landroid/content/Context;

    iput-object p3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$5;->val$wv:Landroid/webkit/WebView;

    iput-object p4, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$5;->val$jsCallback:Landroid/webkit/ValueCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 81
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$5;->val$activityContext:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "Skipped getChapterInfo() because reader was already closed!"

    .line 82
    invoke-static {v1, v0}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_0
    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "window.reader.getTableOfContents(true);"

    .line 85
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 86
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$5;->val$wv:Landroid/webkit/WebView;

    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$5;->val$jsCallback:Landroid/webkit/ValueCallback;

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method
