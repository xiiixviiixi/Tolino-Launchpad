.class Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebViewClient$1;
.super Ljava/lang/Object;
.source "WebViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebViewClient;->evaluateJavascript(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebViewClient;

.field final synthetic val$script:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebViewClient;Ljava/lang/String;)V
    .locals 0

    .line 428
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebViewClient$1;->this$1:Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebViewClient;

    iput-object p2, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebViewClient$1;->val$script:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 433
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "WebView evaluateJavascript: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebViewClient$1;->val$script:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebViewActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 435
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x13

    if-lt v0, v2, :cond_0

    const-string v0, "WebView evaluateJavascript KitKat+ API"

    .line 438
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 440
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebViewClient$1;->this$1:Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebViewClient;

    iget-object v0, v0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebViewClient;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    invoke-static {v0}, Lorg/readium/sdk/android/launcher/WebViewActivity;->access$100(Lorg/readium/sdk/android/launcher/WebViewActivity;)Landroid/webkit/WebView;

    move-result-object v0

    iget-object v1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebViewClient$1;->val$script:Ljava/lang/String;

    new-instance v2, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebViewClient$1$1;

    invoke-direct {v2, p0}, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebViewClient$1$1;-><init>(Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebViewClient$1;)V

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    goto :goto_0

    :cond_0
    const-string v0, "WebView loadUrl() API"

    .line 453
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 455
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebViewClient$1;->this$1:Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebViewClient;

    iget-object v0, v0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebViewClient;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    invoke-static {v0}, Lorg/readium/sdk/android/launcher/WebViewActivity;->access$100(Lorg/readium/sdk/android/launcher/WebViewActivity;)Landroid/webkit/WebView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "javascript:var exec = function(){\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubWebViewClient$1;->val$script:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n}; exec();"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
