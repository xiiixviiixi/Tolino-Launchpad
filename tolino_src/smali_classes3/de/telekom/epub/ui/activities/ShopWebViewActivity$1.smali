.class Lde/telekom/epub/ui/activities/ShopWebViewActivity$1;
.super Ljava/lang/Object;
.source "ShopWebViewActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ShopWebViewActivity;->findCommonViews()V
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

    .line 560
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$1;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 564
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$1;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$800(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 565
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$1;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$100(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$1;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$800(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$600(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$1;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$000(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/util/HashMap;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->loadUrl(Ljava/lang/String;Ljava/util/Map;)V

    .line 566
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$1;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$802(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    .line 568
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$1;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$100(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 569
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$1;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$100(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->canGoBack()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 570
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$1;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$100(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->goBack()V

    goto :goto_0

    .line 572
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$1;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$100(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$1;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$2800(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$600(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$1;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$000(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/util/HashMap;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->loadUrl(Ljava/lang/String;Ljava/util/Map;)V

    :cond_2
    :goto_0
    return-void
.end method
