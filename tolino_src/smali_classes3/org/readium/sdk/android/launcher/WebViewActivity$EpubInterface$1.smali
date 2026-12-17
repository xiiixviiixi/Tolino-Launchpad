.class Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$1;
.super Ljava/lang/Object;
.source "WebViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->onPaginationChanged(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;

.field final synthetic val$page:Lorg/readium/sdk/android/launcher/model/Page;


# direct methods
.method constructor <init>(Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;Lorg/readium/sdk/android/launcher/model/Page;)V
    .locals 0

    .line 694
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$1;->this$1:Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;

    iput-object p2, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$1;->val$page:Lorg/readium/sdk/android/launcher/model/Page;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 696
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$1;->this$1:Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;

    iget-object v0, v0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    invoke-static {v0}, Lorg/readium/sdk/android/launcher/WebViewActivity;->access$400(Lorg/readium/sdk/android/launcher/WebViewActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$1;->this$1:Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;

    iget-object v1, v1, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    sget v2, Lorg/readium/sdk/android/launcher/R$string;->page_x_of_y:I

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$1;->val$page:Lorg/readium/sdk/android/launcher/model/Page;

    .line 697
    invoke-virtual {v4}, Lorg/readium/sdk/android/launcher/model/Page;->getSpineItemPageIndex()I

    move-result v4

    const/4 v5, 0x1

    add-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v6, 0x0

    aput-object v4, v3, v6

    iget-object v4, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$1;->val$page:Lorg/readium/sdk/android/launcher/model/Page;

    .line 698
    invoke-virtual {v4}, Lorg/readium/sdk/android/launcher/model/Page;->getSpineItemPageCount()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    .line 696
    invoke-virtual {v1, v2, v3}, Lorg/readium/sdk/android/launcher/WebViewActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 699
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$1;->this$1:Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;

    iget-object v0, v0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    invoke-static {v0}, Lorg/readium/sdk/android/launcher/WebViewActivity;->access$300(Lorg/readium/sdk/android/launcher/WebViewActivity;)Lorg/readium/sdk/android/Package;

    move-result-object v0

    iget-object v1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$1;->val$page:Lorg/readium/sdk/android/launcher/model/Page;

    .line 700
    invoke-virtual {v1}, Lorg/readium/sdk/android/launcher/model/Page;->getIdref()Ljava/lang/String;

    move-result-object v1

    .line 699
    invoke-virtual {v0, v1}, Lorg/readium/sdk/android/Package;->getSpineItem(Ljava/lang/String;)Lorg/readium/sdk/android/SpineItem;

    move-result-object v0

    .line 701
    iget-object v1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$1;->this$1:Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;

    iget-object v1, v1, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    .line 702
    invoke-static {v1}, Lorg/readium/sdk/android/launcher/WebViewActivity;->access$300(Lorg/readium/sdk/android/launcher/WebViewActivity;)Lorg/readium/sdk/android/Package;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/readium/sdk/android/SpineItem;->isFixedLayout(Lorg/readium/sdk/android/Package;)Z

    move-result v0

    .line 703
    iget-object v1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$1;->this$1:Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;

    iget-object v1, v1, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    invoke-static {v1}, Lorg/readium/sdk/android/launcher/WebViewActivity;->access$100(Lorg/readium/sdk/android/launcher/WebViewActivity;)Landroid/webkit/WebView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 705
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$1;->this$1:Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;

    iget-object v0, v0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    invoke-static {v0}, Lorg/readium/sdk/android/launcher/WebViewActivity;->access$100(Lorg/readium/sdk/android/launcher/WebViewActivity;)Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 706
    invoke-virtual {v0, v6}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V

    return-void
.end method
