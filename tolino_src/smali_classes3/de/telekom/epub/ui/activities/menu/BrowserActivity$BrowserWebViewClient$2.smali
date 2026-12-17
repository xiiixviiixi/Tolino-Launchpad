.class Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;
.super Ljava/lang/Object;
.source "BrowserActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;

.field final synthetic val$failingUrl:Ljava/lang/String;

.field final synthetic val$view:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 614
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->val$view:Landroid/webkit/WebView;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->val$failingUrl:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 2

    .line 618
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2502(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)Z

    .line 619
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->hideProgressDialog()V

    .line 620
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->val$view:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 621
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->val$failingUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 6

    .line 628
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2502(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)Z

    .line 629
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->hideProgressDialog()V

    .line 630
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->val$view:Landroid/webkit/WebView;

    if-eqz v0, :cond_2

    .line 631
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2000(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2100(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 632
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isConnectedWithHotSpotOrPartnerNetwork()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 633
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->val$view:Landroid/webkit/WebView;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->val$failingUrl:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_0

    .line 635
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->val$view:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearView()V

    .line 636
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->val$view:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    .line 637
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->val$failingUrl:Ljava/lang/String;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2702(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 638
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->access$2800(Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;)Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->access$2800(Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_2

    .line 639
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;

    iget-object v2, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    new-instance v3, Lde/telekom/epub/ui/activities/menu/BrowserActivity$StandardDialogClickListener;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-direct {v3, v4, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$StandardDialogClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)V

    new-instance v1, Lde/telekom/epub/ui/activities/menu/BrowserActivity$StandardDialogClickListener;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$StandardDialogClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)V

    invoke-static {p1, v2, v3, v1}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionTwoButtonDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->access$2802(Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 642
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_2

    .line 643
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->access$2800(Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :cond_2
    :goto_0
    return-void
.end method
