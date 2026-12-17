.class Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient$1;
.super Ljava/lang/Object;
.source "SearchActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;->shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;

.field final synthetic val$params:Landroid/os/Bundle;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;Landroid/os/Bundle;)V
    .locals 0

    .line 449
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient$1;->this$1:Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient$1;->val$params:Landroid/os/Bundle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 7

    .line 453
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient$1;->val$params:Landroid/os/Bundle;

    const-string v1, "extractdownloadurl"

    .line 454
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 455
    iget-object v1, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient$1;->val$params:Landroid/os/Bundle;

    const-string v2, "extractcoverurl"

    .line 456
    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 457
    iget-object v2, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient$1;->val$params:Landroid/os/Bundle;

    const-string v3, "extractdeliverableid"

    .line 458
    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 459
    iget-object v3, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient$1;->val$params:Landroid/os/Bundle;

    const-string v4, "extractpurchaseurl"

    .line 460
    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 461
    new-instance v4, Landroid/content/Intent;

    iget-object v5, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient$1;->this$1:Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;

    iget-object v5, v5, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    const-class v6, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    invoke-direct {v4, v5, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v5, "de.telekom.epub.intent.ACTION_OPEN_EXTRACT"

    .line 462
    invoke-virtual {v4, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v5, "de.telekom.epub.intent.EXTRA_EXTRACT_DOWNLOAD_URL"

    .line 463
    invoke-virtual {v4, v5, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "de.telekom.epub.intent.EXTRA_EXTRACT_COVER_URL"

    .line 464
    invoke-virtual {v4, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "de.telekom.epub.intent.EXTRA_EXTRACT_PURCHASE_URL"

    .line 465
    invoke-virtual {v4, v0, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "de.telekom.epub.intent.EXTRA_EXTRACT_DELIVERABLE_ID"

    .line 466
    invoke-virtual {v4, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 468
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient$1;->this$1:Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-virtual {v0, v4}, Lde/telekom/epub/ui/activities/SearchActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 1

    .line 474
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient$1;->this$1:Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/SearchActivity$SearchWebViewClient;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/SearchActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void
.end method
