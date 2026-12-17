.class Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$4;
.super Ljava/lang/Object;
.source "BrowserActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;

.field final synthetic val$handler:Landroid/webkit/SslErrorHandler;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;Landroid/webkit/SslErrorHandler;)V
    .locals 0

    .line 709
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$4;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$4;->val$handler:Landroid/webkit/SslErrorHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 712
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$4;->val$handler:Landroid/webkit/SslErrorHandler;

    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->cancel()V

    .line 713
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$4;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TolinoWebView;

    move-result-object p2

    const-string v0, "http://www.google.de"

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/views/TolinoWebView;->loadUrl(Ljava/lang/String;)V

    .line 714
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
