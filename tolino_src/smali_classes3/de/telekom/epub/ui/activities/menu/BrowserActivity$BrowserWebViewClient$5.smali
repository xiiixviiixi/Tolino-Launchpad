.class Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$5;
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

    .line 716
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$5;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$5;->val$handler:Landroid/webkit/SslErrorHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 719
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 720
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$5;->val$handler:Landroid/webkit/SslErrorHandler;

    invoke-virtual {p1}, Landroid/webkit/SslErrorHandler;->proceed()V

    return-void
.end method
