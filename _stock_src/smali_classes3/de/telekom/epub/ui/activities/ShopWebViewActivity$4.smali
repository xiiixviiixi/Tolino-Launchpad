.class Lde/telekom/epub/ui/activities/ShopWebViewActivity$4;
.super Ljava/lang/Object;
.source "ShopWebViewActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ShopWebViewActivity;->showSpecialFirstProgressDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)V
    .locals 0

    .line 815
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$4;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 819
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$4;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$3100(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 820
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$4;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$3100(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->dismiss()V

    .line 822
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$4;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$100(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 823
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$4;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$100(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->stopLoading()V

    .line 825
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$4;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->finish()V

    return-void
.end method
