.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->onPaginationChanged(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

.field final synthetic val$page:Lorg/readium/sdk/android/launcher/model/Page;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;Lorg/readium/sdk/android/launcher/model/Page;)V
    .locals 0

    .line 2508
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->val$page:Lorg/readium/sdk/android/launcher/model/Page;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 2510
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1200(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/Package;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->val$page:Lorg/readium/sdk/android/launcher/model/Page;

    .line 2511
    invoke-virtual {v1}, Lorg/readium/sdk/android/launcher/model/Page;->getIdref()Ljava/lang/String;

    move-result-object v1

    .line 2510
    invoke-virtual {v0, v1}, Lorg/readium/sdk/android/Package;->getSpineItem(Ljava/lang/String;)Lorg/readium/sdk/android/SpineItem;

    move-result-object v0

    .line 2513
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v0}, Lorg/readium/sdk/android/SpineItem;->getIdRef()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3602(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 2514
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v0}, Lorg/readium/sdk/android/SpineItem;->getHref()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$4902(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 2515
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->val$page:Lorg/readium/sdk/android/launcher/model/Page;

    invoke-virtual {v2}, Lorg/readium/sdk/android/launcher/model/Page;->getSpineItemPageIndex()I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$5002(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;I)I

    .line 2516
    invoke-virtual {v0}, Lorg/readium/sdk/android/SpineItem;->getEndPage()I

    move-result v1

    invoke-virtual {v0}, Lorg/readium/sdk/android/SpineItem;->getStartPage()I

    move-result v2

    sub-int/2addr v1, v2

    add-int/2addr v1, v3

    .line 2518
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->val$page:Lorg/readium/sdk/android/launcher/model/Page;

    invoke-virtual {v2}, Lorg/readium/sdk/android/launcher/model/Page;->getSpineItemPageCount()I

    move-result v2

    if-eqz v2, :cond_0

    .line 2519
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v2, v2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->val$page:Lorg/readium/sdk/android/launcher/model/Page;

    invoke-virtual {v4}, Lorg/readium/sdk/android/launcher/model/Page;->getSpineItemPageCount()I

    move-result v4

    invoke-static {v2, v4}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$5102(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;I)I

    int-to-double v4, v1

    .line 2521
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->val$page:Lorg/readium/sdk/android/launcher/model/Page;

    invoke-virtual {v2}, Lorg/readium/sdk/android/launcher/model/Page;->getSpineItemPageIndex()I

    move-result v2

    int-to-double v6, v2

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v6, v8

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v6

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->val$page:Lorg/readium/sdk/android/launcher/model/Page;

    invoke-virtual {v2}, Lorg/readium/sdk/android/launcher/model/Page;->getSpineItemPageCount()I

    move-result v2

    int-to-double v6, v2

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v2, v4

    .line 2524
    iget-object v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v0}, Lorg/readium/sdk/android/SpineItem;->getStartPage()I

    move-result v5

    add-int/2addr v5, v2

    sub-int/2addr v5, v3

    invoke-static {v4, v5}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3802(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;I)I

    .line 2525
    iget-object v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    sub-int/2addr v1, v2

    invoke-static {v4, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$5202(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;I)I

    .line 2527
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1702(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z

    .line 2528
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1200(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/Package;

    move-result-object v1

    invoke-virtual {v1}, Lorg/readium/sdk/android/Package;->getSpineItems()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/readium/sdk/android/SpineItem;

    invoke-virtual {v1}, Lorg/readium/sdk/android/SpineItem;->getIdRef()Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v4}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3600(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->val$page:Lorg/readium/sdk/android/launcher/model/Page;

    invoke-virtual {v1}, Lorg/readium/sdk/android/launcher/model/Page;->getSpineItemIndex()I

    move-result v1

    if-nez v1, :cond_1

    .line 2529
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v1, v3}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1702(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z

    .line 2530
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$5300(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/ui/views/TelekomTextView;

    move-result-object v1

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    goto :goto_0

    .line 2532
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$5300(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/ui/views/TelekomTextView;

    move-result-object v1

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    .line 2534
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1500(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    move-result-object v1

    invoke-virtual {v1}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->getCFIForPage()V

    .line 2537
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$5300(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/ui/views/TelekomTextView;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v4}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getCurrentPageNumber()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " / "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v4, v4, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v4}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getPageCount()D

    move-result-wide v4

    double-to-int v4, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 2538
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1200(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/Package;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/readium/sdk/android/SpineItem;->isFixedLayout(Lorg/readium/sdk/android/Package;)Z

    move-result v0

    .line 2539
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1100(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1100(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 2540
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1100(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 2541
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1100(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V

    .line 2544
    :cond_2
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "readium2ss onPaginationChanged "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->val$page:Lorg/readium/sdk/android/launcher/model/Page;

    invoke-virtual {v3}, Lorg/readium/sdk/android/launcher/model/Page;->getSpineItemIndex()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->val$page:Lorg/readium/sdk/android/launcher/model/Page;

    .line 2545
    invoke-virtual {v4}, Lorg/readium/sdk/android/launcher/model/Page;->getSpineItemPageIndex()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->val$page:Lorg/readium/sdk/android/launcher/model/Page;

    .line 2546
    invoke-virtual {v4}, Lorg/readium/sdk/android/launcher/model/Page;->getSpineItemPageCount()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->val$page:Lorg/readium/sdk/android/launcher/model/Page;

    .line 2547
    invoke-virtual {v3}, Lorg/readium/sdk/android/launcher/model/Page;->getIdref()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2544
    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2551
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$5400(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 2552
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$5500(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    .line 2554
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$5402(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z

    .line 2555
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->loadHighlights(I)V

    .line 2557
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$5600(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3600(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 2558
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3600(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$5602(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 2559
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getCurrentChapterCfi()V

    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$4;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->onPageChanged(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    return-void
.end method
