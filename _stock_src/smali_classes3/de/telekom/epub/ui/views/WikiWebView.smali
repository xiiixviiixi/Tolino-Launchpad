.class public Lde/telekom/epub/ui/views/WikiWebView;
.super Lde/telekom/epub/ui/views/TolinoWebView;
.source "WikiWebView.java"


# static fields
.field static final LOG:Ljava/lang/String; = "MyWebView"


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/views/TolinoWebView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 23
    new-instance p1, Lde/telekom/epub/ui/views/WikiWebView$1;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/views/WikiWebView$1;-><init>(Lde/telekom/epub/ui/views/WikiWebView;)V

    .line 39
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/WikiWebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    return-void
.end method
