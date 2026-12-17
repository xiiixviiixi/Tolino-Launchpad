.class Lorg/readium/sdk/android/launcher/SpineItemsActivity$1;
.super Ljava/lang/Object;
.source "SpineItemsActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/android/launcher/SpineItemsActivity;->setListViewContent(Landroid/widget/ListView;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/readium/sdk/android/launcher/SpineItemsActivity;

.field final synthetic val$list:Ljava/util/List;

.field final synthetic val$spineItems:Ljava/util/List;


# direct methods
.method constructor <init>(Lorg/readium/sdk/android/launcher/SpineItemsActivity;Ljava/util/List;Ljava/util/List;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/SpineItemsActivity$1;->this$0:Lorg/readium/sdk/android/launcher/SpineItemsActivity;

    iput-object p2, p0, Lorg/readium/sdk/android/launcher/SpineItemsActivity$1;->val$list:Ljava/util/List;

    iput-object p3, p0, Lorg/readium/sdk/android/launcher/SpineItemsActivity$1;->val$spineItems:Ljava/util/List;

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

    .line 102
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/SpineItemsActivity$1;->this$0:Lorg/readium/sdk/android/launcher/SpineItemsActivity;

    invoke-static {p1}, Lorg/readium/sdk/android/launcher/SpineItemsActivity;->access$000(Lorg/readium/sdk/android/launcher/SpineItemsActivity;)Landroid/content/Context;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "this is item "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p4, p0, Lorg/readium/sdk/android/launcher/SpineItemsActivity$1;->val$list:Ljava/util/List;

    invoke-interface {p4, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 p4, 0x0

    invoke-static {p1, p2, p4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 103
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 104
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lorg/readium/sdk/android/launcher/SpineItemsActivity$1;->this$0:Lorg/readium/sdk/android/launcher/SpineItemsActivity;

    const-class p4, Lorg/readium/sdk/android/launcher/WebViewActivity;

    invoke-direct {p1, p2, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 p2, 0x10000000

    .line 105
    invoke-virtual {p1, p2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 106
    iget-object p2, p0, Lorg/readium/sdk/android/launcher/SpineItemsActivity$1;->this$0:Lorg/readium/sdk/android/launcher/SpineItemsActivity;

    invoke-static {p2}, Lorg/readium/sdk/android/launcher/SpineItemsActivity;->access$100(Lorg/readium/sdk/android/launcher/SpineItemsActivity;)J

    move-result-wide p4

    const-string p2, "container_id"

    invoke-virtual {p1, p2, p4, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 108
    new-instance p2, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    invoke-direct {p2}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;-><init>()V

    iget-object p4, p0, Lorg/readium/sdk/android/launcher/SpineItemsActivity$1;->val$spineItems:Ljava/util/List;

    invoke-interface {p4, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/readium/sdk/android/SpineItem;

    invoke-virtual {p3}, Lorg/readium/sdk/android/SpineItem;->getIdRef()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->fromIdref(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    move-result-object p2

    invoke-virtual {p2}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->build()Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    move-result-object p2

    :try_start_0
    const-string p3, "openPageRequestData"

    .line 110
    invoke-virtual {p2}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->toJSON()Lorg/json/JSONObject;

    move-result-object p2

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 111
    iget-object p2, p0, Lorg/readium/sdk/android/launcher/SpineItemsActivity$1;->this$0:Lorg/readium/sdk/android/launcher/SpineItemsActivity;

    invoke-virtual {p2, p1}, Lorg/readium/sdk/android/launcher/SpineItemsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 113
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, ""

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "SpineItemsActivity"

    invoke-static {p3, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method
