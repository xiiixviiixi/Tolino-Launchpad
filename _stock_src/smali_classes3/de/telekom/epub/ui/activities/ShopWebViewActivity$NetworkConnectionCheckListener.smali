.class Lde/telekom/epub/ui/activities/ShopWebViewActivity$NetworkConnectionCheckListener;
.super Ljava/lang/Object;
.source "ShopWebViewActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ShopWebViewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NetworkConnectionCheckListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

.field private final url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity;Ljava/lang/String;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    iput-object p2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$NetworkConnectionCheckListener;->url:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public hasNetworkConnection()V
    .locals 3

    .line 101
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$100(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Lde/telekom/epub/ui/views/ScrollDisabledWebView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$NetworkConnectionCheckListener;->url:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->access$000(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)Ljava/util/HashMap;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/views/ScrollDisabledWebView;->loadUrl(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 1

    .line 107
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$NetworkConnectionCheckListener;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void
.end method
