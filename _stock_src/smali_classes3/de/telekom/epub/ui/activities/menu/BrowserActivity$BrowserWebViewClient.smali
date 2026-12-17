.class Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;
.super Landroid/webkit/WebViewClient;
.source "BrowserActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/BrowserActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BrowserWebViewClient"
.end annotation


# instance fields
.field private errorCount:I

.field private errorDialog:Landroid/app/Dialog;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V
    .locals 0

    .line 475
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    const/4 p1, 0x0

    .line 477
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->errorDialog:Landroid/app/Dialog;

    const/4 p1, 0x0

    .line 478
    iput p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->errorCount:I

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Lde/telekom/epub/ui/activities/menu/BrowserActivity$1;)V
    .locals 0

    .line 475
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V

    return-void
.end method

.method static synthetic access$2800(Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;)Landroid/app/Dialog;
    .locals 0

    .line 475
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->errorDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$2802(Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 475
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->errorDialog:Landroid/app/Dialog;

    return-object p1
.end method

.method private getJsToInject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 482
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "javascript:(function() {var injectscript = document.createElement(\"script\");injectscript.text=\"function storeCredentialsAndSubmit(actionString){document.getElementById(\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\').setAttribute(\'action\', actionString);storage.saveUsernamePassword(document.getElementById(\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\').value, document.getElementById(\'"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\').value, window.location.href"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ""

    .line 489
    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, ",document.getElementById(\'"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\').value"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_0
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ");setTimeout(function(){document.getElementById(\'"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\').submit()}, 10);};\";document.body.appendChild(injectscript);var actionString = \'\\\'\' + document.getElementById(\'"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\').action + \'\\\'\';document.getElementById(\'"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\').setAttribute(\'action\', \'javascript:storeCredentialsAndSubmit(\'+actionString+\')\');})()"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private isEmudhraRelated(Landroid/net/http/SslError;)Z
    .locals 4

    .line 659
    invoke-virtual {p1}, Landroid/net/http/SslError;->getCertificate()Landroid/net/http/SslCertificate;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 662
    :cond_0
    invoke-virtual {p1}, Landroid/net/http/SslCertificate;->getIssuedBy()Landroid/net/http/SslCertificate$DName;

    move-result-object p1

    if-nez p1, :cond_1

    return v0

    .line 665
    :cond_1
    invoke-virtual {p1}, Landroid/net/http/SslCertificate$DName;->getCName()Ljava/lang/String;

    move-result-object v1

    .line 666
    invoke-virtual {p1}, Landroid/net/http/SslCertificate$DName;->getOName()Ljava/lang/String;

    move-result-object p1

    .line 668
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    if-nez v1, :cond_2

    move-object v1, v3

    :cond_2
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p1, :cond_3

    move-object p1, v3

    :cond_3
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 669
    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "emudhra"

    .line 671
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "emsign"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_5

    :cond_4
    const/4 v0, 0x1

    :cond_5
    return v0
.end method


# virtual methods
.method public getJsToInject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 500
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "javascript:(function() {var injectscript = document.createElement(\"script\");injectscript.text=\"function storeCredentialsAndSubmit(actionString){document.getElementById(\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\').setAttribute(\'action\', actionString);storage.saveUsernamePassword(document.getElementById(\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\').value, document.getElementById(\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\').value, window.location.href"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ""

    .line 507
    invoke-virtual {p6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v2, v1

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ",document.getElementById(\'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\').value"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ");setTimeout(function(){document.getElementById(\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\').submit()}, 10);};\";document.body.appendChild(injectscript);var actionString = \'\\\'\' + document.getElementById(\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\').action + \'\\\'\';document.getElementById(\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\').setAttribute(\'action\', \'javascript:storeCredentialsAndSubmit(\'+actionString+\')\');loginObject.setupLib("

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ");document.getElementById(\'"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\').value = \'"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\';document.getElementById(\'"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\';"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 517
    invoke-virtual {p6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    goto :goto_1

    :cond_1
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "document.getElementById(\'"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "})()"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 8

    .line 523
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2300(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2400(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2500(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 524
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string v2, "BrowserWebViewClient, onPageFinished: %s"

    .line 525
    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 526
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1402(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)Z

    .line 527
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->hideProgressDialog()V

    .line 528
    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 529
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$600(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z

    move-result v0

    const-string v2, ""

    if-eqz v0, :cond_0

    .line 530
    invoke-virtual {p1}, Landroid/webkit/WebView;->stopLoading()V

    .line 531
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->progressChanged(I)V

    .line 532
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$700(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TelekomEditText;

    move-result-object p1

    invoke-virtual {p1, v2}, Lde/telekom/epub/ui/views/TelekomEditText;->setText(Ljava/lang/CharSequence;)V

    .line 533
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$700(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TelekomEditText;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TelekomEditText;->requestFocus()Z

    return-void

    .line 536
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1100(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V

    .line 537
    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1802(Ljava/lang/String;)Ljava/lang/String;

    .line 538
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2600(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/lang/String;)V

    .line 539
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/lang/String;)Z

    move-result v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1500(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)V

    .line 540
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->progressChanged(I)V

    .line 541
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$300(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Landroid/widget/FrameLayout;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 542
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$700(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TelekomEditText;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TelekomEditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    .line 543
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$200(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Landroid/widget/FrameLayout;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 545
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TolinoWebView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TolinoWebView;->requestFocus()Z

    .line 547
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->getDomain(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 548
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->apm:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {p2, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isSupportedDomain(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 549
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->apm:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {p2, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBrowserCredentials(Ljava/lang/String;)Lde/telekom/epub/ui/activities/menu/BrowserCredential;

    move-result-object p1

    .line 551
    iget-object p2, p1, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->username:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 552
    iget-object p2, p1, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->formId:Ljava/lang/String;

    iget-object v0, p1, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->usernameId:Ljava/lang/String;

    iget-object v1, p1, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->passwordId:Ljava/lang/String;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->extraId:Ljava/lang/String;

    invoke-direct {p0, p2, v0, v1, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->getJsToInject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 554
    :cond_2
    iget-object v1, p1, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->formId:Ljava/lang/String;

    iget-object v2, p1, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->usernameId:Ljava/lang/String;

    iget-object v3, p1, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->username:Ljava/lang/String;

    iget-object v4, p1, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->passwordId:Ljava/lang/String;

    iget-object v5, p1, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->password:Ljava/lang/String;

    iget-object v6, p1, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->extraId:Ljava/lang/String;

    iget-object v7, p1, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->extra:Ljava/lang/String;

    move-object v0, p0

    invoke-virtual/range {v0 .. v7}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->getJsToInject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 556
    :goto_0
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Lde/telekom/epub/ui/views/TolinoWebView;

    move-result-object p2

    new-instance v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$1;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;)V

    invoke-virtual {p2, p1, v0}, Lde/telekom/epub/ui/views/TolinoWebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_3
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 4

    .line 571
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2500(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$600(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const-string v3, "BrowserWebViewClient, onPageStarted: %s"

    .line 572
    invoke-static {v3, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 573
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2300(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2400(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 574
    iput v2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->errorCount:I

    .line 575
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1, p2}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isUrlAShopUrl(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p3, 0x0

    .line 576
    invoke-static {p3}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1802(Ljava/lang/String;)Ljava/lang/String;

    .line 577
    iget-object p3, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p3, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2302(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)Z

    .line 578
    invoke-virtual {p1}, Landroid/webkit/WebView;->stopLoading()V

    .line 579
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->hideProgressDialog()V

    .line 580
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p1, p2}, Lde/telekom/epub/ui/utils/ActivitySwitcher;->startShopFromBrowser(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 582
    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    .line 583
    iget-object p3, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p3}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$200(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Landroid/widget/FrameLayout;

    move-result-object p3

    const/16 v1, 0x8

    invoke-virtual {p3, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 584
    iget-object p3, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p3}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$300(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Landroid/widget/FrameLayout;

    move-result-object p3

    invoke-virtual {p3, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 585
    invoke-virtual {p1}, Landroid/webkit/WebView;->requestFocus()Z

    .line 586
    iget-object p3, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p3, p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2600(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/lang/String;)V

    .line 587
    iget-object p3, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p3, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1402(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)Z

    .line 588
    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1802(Ljava/lang/String;)Ljava/lang/String;

    .line 589
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$1100(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V

    .line 590
    invoke-virtual {p1}, Landroid/webkit/WebView;->requestFocus()Z

    :cond_1
    :goto_0
    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p4, v0, v1

    .line 603
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v1, 0x2

    aput-object p3, v0, v1

    const-string v1, "onReceivedError: %s errorCode: %s description: %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 604
    invoke-super {p0, p1, p2, p3, p4}, Landroid/webkit/WebViewClient;->onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V

    const/4 p3, -0x7

    if-eq p2, p3, :cond_0

    .line 605
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isWifiConnected()Z

    move-result p2

    if-nez p2, :cond_1

    .line 607
    :cond_0
    iget p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->errorCount:I

    if-ge p2, v2, :cond_1

    add-int/2addr p2, v2

    .line 608
    iput p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->errorCount:I

    .line 610
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p2, v2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2502(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)Z

    .line 612
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2100(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z

    move-result p2

    .line 613
    iget-object p3, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-virtual {p3, v2, v2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->showProgressDialog(ZZ)V

    .line 614
    iget-object p3, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    new-instance v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;

    invoke-direct {v0, p0, p1, p4}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$2;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;Landroid/webkit/WebView;Ljava/lang/String;)V

    invoke-static {p3, v2, p2, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2900(Lde/telekom/epub/ui/activities/menu/BrowserActivity;ZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;)V

    :cond_1
    return-void
.end method

.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    const-string v6, "ssl error: %s"

    .line 676
    invoke-static {v6, v4}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    .line 677
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/SslError;->getPrimaryError()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-virtual/range {p3 .. p3}, Landroid/net/http/SslError;->getUrl()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v3

    invoke-virtual/range {p3 .. p3}, Landroid/net/http/SslError;->getCertificate()Landroid/net/http/SslCertificate;

    move-result-object v6

    const/4 v7, 0x2

    aput-object v6, v4, v7

    const-string v6, "ssl error: primary=%d url=%s cert=%s"

    invoke-static {v6, v4}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 679
    iget-object v4, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-virtual {v4}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->isFinishing()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 680
    invoke-virtual/range {p2 .. p2}, Landroid/webkit/SslErrorHandler;->cancel()V

    return-void

    .line 685
    :cond_0
    invoke-direct {v0, v2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->isEmudhraRelated(Landroid/net/http/SslError;)Z

    move-result v4

    const v6, 0x7f0e0180

    const v7, 0x7f0e0431

    const-string v8, ")"

    const-string v9, " (URL: https://"

    const-string v10, " "

    if-eqz v4, :cond_1

    new-array v3, v3, [Ljava/lang/Object;

    .line 686
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/SslError;->getUrl()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    const-string v4, "eMudhra-related SSL error detected, blocking connection. url=%s"

    invoke-static {v4, v3}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 688
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static/range {p3 .. p3}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->sslErrorToString(Landroid/net/http/SslError;)I

    move-result v5

    invoke-virtual {v4, v5}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->getText(I)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 689
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/SslError;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 690
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 691
    iget-object v9, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-virtual {v9, v7}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->getString(I)Ljava/lang/String;

    move-result-object v10

    const/4 v12, 0x0

    const/4 v13, 0x0

    iget-object v2, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    .line 692
    invoke-virtual {v2, v6}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->getString(I)Ljava/lang/String;

    move-result-object v14

    new-instance v15, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$3;

    invoke-direct {v15, v0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$3;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;Landroid/webkit/SslErrorHandler;)V

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    .line 691
    invoke-static/range {v9 .. v18}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v1

    .line 699
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    return-void

    .line 703
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static/range {p3 .. p3}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->sslErrorToString(Landroid/net/http/SslError;)I

    move-result v5

    invoke-virtual {v4, v5}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->getText(I)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    const v5, 0x7f0e05ac

    .line 704
    invoke-virtual {v4, v5}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 705
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/SslError;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 706
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 707
    iget-object v9, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-virtual {v9, v7}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->getString(I)Ljava/lang/String;

    move-result-object v10

    const/4 v12, 0x0

    const/4 v13, 0x0

    iget-object v2, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    .line 708
    invoke-virtual {v2, v6}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->getString(I)Ljava/lang/String;

    move-result-object v14

    iget-object v2, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    const v3, 0x7f0e05ab

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->getString(I)Ljava/lang/String;

    move-result-object v15

    new-instance v2, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$4;

    invoke-direct {v2, v0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$4;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;Landroid/webkit/SslErrorHandler;)V

    new-instance v3, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$5;

    invoke-direct {v3, v0, v1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient$5;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;Landroid/webkit/SslErrorHandler;)V

    const/16 v18, 0x1

    const/16 v19, 0x1

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v16, v2

    move-object/from16 v17, v3

    .line 707
    invoke-static/range {v9 .. v21}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v1

    .line 722
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 5

    .line 728
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0, p2}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->canHandleUrl(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 732
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2500(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_7

    .line 733
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2300(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$2400(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Z

    move-result v0

    if-nez v0, :cond_7

    new-array v0, v2, [Ljava/lang/Object;

    aput-object p2, v0, v1

    const-string v3, "shouldOverrideUrlLoading: %s"

    .line 734
    invoke-static {v3, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v0, "?"

    .line 736
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, p2

    .line 738
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "."

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v4}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 739
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    sget-object v0, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v0}, Lde/telekom/epub/business/types/DocumentType;->getMimeType()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$3000(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 740
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v4}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 741
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    sget-object v0, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v0}, Lde/telekom/epub/business/types/DocumentType;->getMimeType()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$3000(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 742
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v4}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 743
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    sget-object v0, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v0}, Lde/telekom/epub/business/types/DocumentType;->getMimeType()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$3000(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 744
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v4}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 745
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    sget-object v0, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v0}, Lde/telekom/epub/business/types/DocumentType;->getMimeType()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$3000(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 746
    :cond_5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v3}, Lde/telekom/epub/business/types/DocumentType;->getFileExt()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 747
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$BrowserWebViewClient;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    sget-object v0, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v0}, Lde/telekom/epub/business/types/DocumentType;->getMimeType()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$3000(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 749
    :cond_6
    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_7
    :goto_1
    return v2
.end method
