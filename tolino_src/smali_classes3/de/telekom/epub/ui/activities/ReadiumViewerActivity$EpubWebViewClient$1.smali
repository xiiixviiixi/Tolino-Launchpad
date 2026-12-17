.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubWebViewClient$1;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubWebViewClient;->evaluateJavascript(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubWebViewClient;

.field final synthetic val$script:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubWebViewClient;Ljava/lang/String;)V
    .locals 0

    .line 1880
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubWebViewClient$1;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubWebViewClient;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubWebViewClient$1;->val$script:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1883
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "WebView evaluateJavascript: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubWebViewClient$1;->val$script:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\nWebView loadUrl() API"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1884
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubWebViewClient$1;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubWebViewClient;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1100(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "javascript:var exec = function(){\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubWebViewClient$1;->val$script:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n}; exec();"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method
