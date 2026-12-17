.class Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$5;
.super Ljava/lang/Object;
.source "WebViewActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->getBookmarkData(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;

.field final synthetic val$bookmarkData:Ljava/lang/String;

.field final synthetic val$editText:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;Landroid/widget/EditText;Ljava/lang/String;)V
    .locals 0

    .line 805
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$5;->this$1:Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;

    iput-object p2, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$5;->val$editText:Landroid/widget/EditText;

    iput-object p3, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$5;->val$bookmarkData:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 810
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$5;->val$editText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 812
    :try_start_0
    new-instance p2, Lorg/json/JSONObject;

    iget-object v0, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$5;->val$bookmarkData:Ljava/lang/String;

    invoke-direct {p2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 814
    invoke-static {}, Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;->getInstance()Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;

    move-result-object v0

    iget-object v1, p0, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface$5;->this$1:Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;

    iget-object v1, v1, Lorg/readium/sdk/android/launcher/WebViewActivity$EpubInterface;->this$0:Lorg/readium/sdk/android/launcher/WebViewActivity;

    .line 815
    invoke-static {v1}, Lorg/readium/sdk/android/launcher/WebViewActivity;->access$1000(Lorg/readium/sdk/android/launcher/WebViewActivity;)Lorg/readium/sdk/android/Container;

    move-result-object v1

    invoke-virtual {v1}, Lorg/readium/sdk/android/Container;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "idref"

    .line 817
    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "contentCFI"

    .line 819
    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 814
    invoke-virtual {v0, v1, p1, v2, p2}, Lorg/readium/sdk/android/launcher/model/BookmarkDatabase;->addBookmark(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 821
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, ""

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "WebViewActivity"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method
