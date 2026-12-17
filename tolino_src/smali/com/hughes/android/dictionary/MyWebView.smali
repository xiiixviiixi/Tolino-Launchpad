.class public Lcom/hughes/android/dictionary/MyWebView;
.super Landroid/webkit/WebView;
.source "MyWebView.java"


# static fields
.field static final LOG:Ljava/lang/String; = "MyWebView"


# instance fields
.field activity:Lcom/hughes/android/dictionary/HtmlDisplayActivity;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 26
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/MyWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 27
    invoke-virtual {p0}, Lcom/hughes/android/dictionary/MyWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 29
    new-instance p1, Lcom/hughes/android/dictionary/MyWebView$1;

    invoke-direct {p1, p0}, Lcom/hughes/android/dictionary/MyWebView$1;-><init>(Lcom/hughes/android/dictionary/MyWebView;)V

    .line 44
    invoke-virtual {p0, p1}, Lcom/hughes/android/dictionary/MyWebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    return-void
.end method


# virtual methods
.method public onCreateContextMenu(Landroid/view/ContextMenu;)V
    .locals 0

    .line 49
    invoke-super {p0, p1}, Landroid/webkit/WebView;->onCreateContextMenu(Landroid/view/ContextMenu;)V

    return-void
.end method
