.class Lorg/readium/sdk/android/launcher/BookmarksActivity$1;
.super Ljava/lang/Object;
.source "BookmarksActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/android/launcher/BookmarksActivity;->setListViewContent(Landroid/widget/ListView;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/readium/sdk/android/launcher/BookmarksActivity;

.field final synthetic val$bookmarks:Ljava/util/List;


# direct methods
.method constructor <init>(Lorg/readium/sdk/android/launcher/BookmarksActivity;Ljava/util/List;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity$1;->this$0:Lorg/readium/sdk/android/launcher/BookmarksActivity;

    iput-object p2, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity$1;->val$bookmarks:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 87
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity$1;->val$bookmarks:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/readium/sdk/android/launcher/model/Bookmark;

    .line 88
    new-instance p2, Landroid/content/Intent;

    iget-object p3, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity$1;->this$0:Lorg/readium/sdk/android/launcher/BookmarksActivity;

    invoke-static {p3}, Lorg/readium/sdk/android/launcher/BookmarksActivity;->access$000(Lorg/readium/sdk/android/launcher/BookmarksActivity;)Landroid/content/Context;

    move-result-object p3

    const-class p4, Lorg/readium/sdk/android/launcher/WebViewActivity;

    invoke-direct {p2, p3, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 p3, 0x10000000

    .line 89
    invoke-virtual {p2, p3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 90
    iget-object p3, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity$1;->this$0:Lorg/readium/sdk/android/launcher/BookmarksActivity;

    invoke-static {p3}, Lorg/readium/sdk/android/launcher/BookmarksActivity;->access$100(Lorg/readium/sdk/android/launcher/BookmarksActivity;)J

    move-result-wide p3

    const-string p5, "container_id"

    invoke-virtual {p2, p5, p3, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 91
    new-instance p3, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    invoke-direct {p3}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;-><init>()V

    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/model/Bookmark;->getIdref()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/model/Bookmark;->getContentCfi()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p4, p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->fromIdrefAndCfi(Ljava/lang/String;Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->build()Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    move-result-object p1

    :try_start_0
    const-string p3, "openPageRequestData"

    .line 93
    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->toJSON()Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 94
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/BookmarksActivity$1;->this$0:Lorg/readium/sdk/android/launcher/BookmarksActivity;

    invoke-virtual {p1, p2}, Lorg/readium/sdk/android/launcher/BookmarksActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 96
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, ""

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "BookmarksActivity"

    invoke-static {p3, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method
