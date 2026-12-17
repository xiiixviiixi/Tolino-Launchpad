.class public Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;
.super Ljava/lang/Object;
.source "WebViewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/readium/sdk/android/launcher/WebViewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "EpubInterface"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;


# direct methods
.method public constructor <init>(Lorg/readium/sdk/android/launcher/WebViewActivity;)V
    .locals 0

    .line 682
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBookmarkData(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 797
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v1, Lorg/readium/sdk/android/launcher/R$string;->add_bookmark:I

    .line 798
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 800
    new-instance v1, Landroid/widget/EditText;

    iget-object v2, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    invoke-direct {v1, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const v2, 0x1020003

    .line 801
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setId(I)V

    .line 802
    sget v2, Lorg/readium/sdk/android/launcher/R$string;->title:I

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(I)V

    .line 803
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 804
    new-instance v2, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$5;

    invoke-direct {v2, p0, v1, p1}, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$5;-><init>(Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;Landroid/widget/EditText;Ljava/lang/String;)V

    const p1, 0x104000a

    invoke-virtual {v0, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/high16 p1, 0x1040000

    const/4 v1, 0x0

    .line 826
    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 827
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public onContentLoaded()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "WebViewActivity"

    const-string v1, "onContentLoaded"

    .line 742
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onIsMediaOverlayAvailable(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 754
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onIsMediaOverlayAvailable:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebViewActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 755
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    const-string v1, "true"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    invoke-static {v0, p1}, Lorg/readium/sdk/android/launcher/WebViewActivity;->access$802(Lorg/readium/sdk/android/launcher/WebViewActivity;Z)Z

    .line 757
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    new-instance v0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$3;

    invoke-direct {v0, p0}, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$3;-><init>(Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;)V

    invoke-virtual {p1, v0}, Lorg/readium/sdk/android/launcher/WebViewActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onMediaOverlayStatusChanged(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 768
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onMediaOverlayStatusChanged:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebViewActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "isPlaying"

    .line 772
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-le v0, v1, :cond_1

    .line 773
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    const-string v2, "\"isPlaying\":true"

    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    if-le p1, v1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {v0, p1}, Lorg/readium/sdk/android/launcher/WebViewActivity;->access$902(Lorg/readium/sdk/android/launcher/WebViewActivity;Z)Z

    .line 776
    :cond_1
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    new-instance v0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$4;

    invoke-direct {v0, p0}, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$4;-><init>(Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;)V

    invoke-virtual {p1, v0}, Lorg/readium/sdk/android/launcher/WebViewActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onPageLoaded()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "WebViewActivity"

    const-string v1, "onPageLoaded"

    .line 748
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onPaginationChanged(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 687
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onPaginationChanged: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebViewActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 690
    :try_start_0
    invoke-static {p1}, Lorg/readium/sdk/android/launcher/model/PaginationInfo;->fromJson(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/PaginationInfo;

    move-result-object p1

    .line 691
    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/model/PaginationInfo;->getOpenPages()Ljava/util/List;

    move-result-object p1

    .line 692
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 693
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/readium/sdk/android/launcher/model/Page;

    .line 694
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    new-instance v2, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$1;

    invoke-direct {v2, p0, p1}, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$1;-><init>(Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;Lorg/readium/sdk/android/launcher/model/Page;)V

    invoke-virtual {v0, v2}, Lorg/readium/sdk/android/launcher/WebViewActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 711
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public onReaderInitialized()V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "WebViewActivity"

    const-string v1, "onReaderInitialized"

    .line 724
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 727
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "openPageRequestData: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    invoke-static {v2}, Lorg/readium/sdk/android/launcher/WebViewActivity;->access$500(Lorg/readium/sdk/android/launcher/WebViewActivity;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 729
    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    new-instance v1, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$2;

    invoke-direct {v1, p0}, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$2;-><init>(Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;)V

    invoke-virtual {v0, v1}, Lorg/readium/sdk/android/launcher/WebViewActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onSettingsApplied()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "WebViewActivity"

    const-string v1, "onSettingsApplied"

    .line 718
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
