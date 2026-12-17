.class public Lde/telekom/epub/skoti/webview/SkotiWebView;
.super Lde/telekom/epub/ui/views/ScrollDisabledWebView;
.source "SkotiWebView.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 12
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;-><init>(Landroid/content/Context;)V

    .line 13
    invoke-direct {p0}, Lde/telekom/epub/skoti/webview/SkotiWebView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 18
    invoke-direct {p0}, Lde/telekom/epub/skoti/webview/SkotiWebView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 23
    invoke-direct {p0}, Lde/telekom/epub/skoti/webview/SkotiWebView;->init()V

    return-void
.end method

.method private init()V
    .locals 2

    .line 30
    invoke-virtual {p0}, Lde/telekom/epub/skoti/webview/SkotiWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    .line 33
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 36
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    const/4 v1, 0x0

    .line 39
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 42
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAppCacheEnabled(Z)V

    const/4 v1, 0x2

    .line 43
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    return-void
.end method
