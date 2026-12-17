.class Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$NetworkConnectionCheckListener;
.super Ljava/lang/Object;
.source "ShopSelectionWebViewActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NetworkConnectionCheckListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;

.field private final url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;Ljava/lang/String;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p2, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$NetworkConnectionCheckListener;->url:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 2

    .line 55
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->showProgressDialog(ZZ)V

    .line 56
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->access$000(Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$NetworkConnectionCheckListener;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 1

    .line 63
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/ShopSelectionWebViewActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void
.end method
