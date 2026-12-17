.class Lcom/hughes/android/dictionary/MyWebView$1;
.super Landroid/webkit/WebViewClient;
.source "MyWebView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hughes/android/dictionary/MyWebView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hughes/android/dictionary/MyWebView;


# direct methods
.method constructor <init>(Lcom/hughes/android/dictionary/MyWebView;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/hughes/android/dictionary/MyWebView$1;->this$0:Lcom/hughes/android/dictionary/MyWebView;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 1

    .line 32
    invoke-static {p2}, Lcom/hughes/android/dictionary/engine/HtmlEntry;->isQuickdicUrl(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 33
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Handling Quickdic URL: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "MyWebView"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 35
    invoke-static {p2, p1}, Lcom/hughes/android/dictionary/engine/HtmlEntry;->quickdicUrlToIntent(Ljava/lang/String;Landroid/content/Intent;)V

    .line 36
    iget-object p2, p0, Lcom/hughes/android/dictionary/MyWebView$1;->this$0:Lcom/hughes/android/dictionary/MyWebView;

    iget-object p2, p2, Lcom/hughes/android/dictionary/MyWebView;->activity:Lcom/hughes/android/dictionary/HtmlDisplayActivity;

    const/4 v0, -0x1

    invoke-virtual {p2, v0, p1}, Lcom/hughes/android/dictionary/HtmlDisplayActivity;->setResult(ILandroid/content/Intent;)V

    .line 37
    iget-object p1, p0, Lcom/hughes/android/dictionary/MyWebView$1;->this$0:Lcom/hughes/android/dictionary/MyWebView;

    iget-object p1, p1, Lcom/hughes/android/dictionary/MyWebView;->activity:Lcom/hughes/android/dictionary/HtmlDisplayActivity;

    invoke-virtual {p1}, Lcom/hughes/android/dictionary/HtmlDisplayActivity;->finish()V

    const/4 p1, 0x1

    return p1

    .line 41
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
