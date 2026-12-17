.class Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$7;
.super Ljava/lang/Object;
.source "TolinoRenderingEngineApi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;->initUserFonts(Landroid/webkit/WebView;Landroid/content/Context;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

.field final synthetic val$activityContext:Landroid/content/Context;

.field final synthetic val$fontUris:Ljava/util/List;

.field final synthetic val$wv:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;Landroid/content/Context;Ljava/util/List;Landroid/webkit/WebView;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$7;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

    iput-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$7;->val$activityContext:Landroid/content/Context;

    iput-object p3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$7;->val$fontUris:Ljava/util/List;

    iput-object p4, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$7;->val$wv:Landroid/webkit/WebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 109
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$7;->val$activityContext:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "Skipped initUserFonts() because reader was already closed!"

    .line 110
    invoke-static {v1, v0}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 113
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "var obj = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$7;->this$0:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

    iget-object v3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$7;->val$fontUris:Ljava/util/List;

    invoke-static {v2, v3}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;->access$000(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "; window.reader.registerFontFamily(obj);"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    .line 114
    invoke-static {v0, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 115
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi$7;->val$wv:Landroid/webkit/WebView;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method
