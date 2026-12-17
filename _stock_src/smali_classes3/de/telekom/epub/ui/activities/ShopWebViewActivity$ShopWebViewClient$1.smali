.class Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient$1;
.super Ljava/lang/Object;
.source "ShopWebViewActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;)V
    .locals 0

    .line 413
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient$1;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 416
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient$1;->this$1:Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/ShopWebViewActivity$ShopWebViewClient;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->finish()V

    return-void
.end method
