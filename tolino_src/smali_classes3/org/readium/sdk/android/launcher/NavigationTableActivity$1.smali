.class Lorg/readium/sdk/android/launcher/NavigationTableActivity$1;
.super Ljava/lang/Object;
.source "NavigationTableActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/readium/sdk/android/launcher/NavigationTableActivity;->setListViewContent(Landroid/widget/ListView;Lorg/readium/sdk/android/components/navigation/NavigationTable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/readium/sdk/android/launcher/NavigationTableActivity;

.field final synthetic val$navigationElements:Ljava/util/List;

.field final synthetic val$navigationTable:Lorg/readium/sdk/android/components/navigation/NavigationTable;


# direct methods
.method constructor <init>(Lorg/readium/sdk/android/launcher/NavigationTableActivity;Ljava/util/List;Lorg/readium/sdk/android/components/navigation/NavigationTable;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lorg/readium/sdk/android/launcher/NavigationTableActivity$1;->this$0:Lorg/readium/sdk/android/launcher/NavigationTableActivity;

    iput-object p2, p0, Lorg/readium/sdk/android/launcher/NavigationTableActivity$1;->val$navigationElements:Ljava/util/List;

    iput-object p3, p0, Lorg/readium/sdk/android/launcher/NavigationTableActivity$1;->val$navigationTable:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 99
    iget-object p1, p0, Lorg/readium/sdk/android/launcher/NavigationTableActivity$1;->val$navigationElements:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/readium/sdk/android/components/navigation/NavigationElement;

    .line 100
    instance-of p2, p1, Lorg/readium/sdk/android/components/navigation/NavigationPoint;

    if-eqz p2, :cond_0

    .line 101
    move-object p2, p1

    check-cast p2, Lorg/readium/sdk/android/components/navigation/NavigationPoint;

    .line 102
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Open webview at : "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lorg/readium/sdk/android/components/navigation/NavigationPoint;->getContent()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string p4, "NavigationTableActivity"

    invoke-static {p4, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    new-instance p3, Landroid/content/Intent;

    iget-object p5, p0, Lorg/readium/sdk/android/launcher/NavigationTableActivity$1;->this$0:Lorg/readium/sdk/android/launcher/NavigationTableActivity;

    const-class v0, Lorg/readium/sdk/android/launcher/WebViewActivity;

    invoke-direct {p3, p5, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 p5, 0x10000000

    .line 104
    invoke-virtual {p3, p5}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 105
    iget-object p5, p0, Lorg/readium/sdk/android/launcher/NavigationTableActivity$1;->this$0:Lorg/readium/sdk/android/launcher/NavigationTableActivity;

    iget-wide v0, p5, Lorg/readium/sdk/android/launcher/NavigationTableActivity;->containerId:J

    const-string p5, "container_id"

    invoke-virtual {p3, p5, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 106
    new-instance p5, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    invoke-direct {p5}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;-><init>()V

    invoke-virtual {p2}, Lorg/readium/sdk/android/components/navigation/NavigationPoint;->getContent()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lorg/readium/sdk/android/launcher/NavigationTableActivity$1;->val$navigationTable:Lorg/readium/sdk/android/components/navigation/NavigationTable;

    invoke-virtual {v0}, Lorg/readium/sdk/android/components/navigation/NavigationTable;->getSourceHref()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p5, p2, v0}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->fromContentUrl(Ljava/lang/String;Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    move-result-object p2

    invoke-virtual {p2}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->build()Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    move-result-object p2

    :try_start_0
    const-string p5, "openPageRequestData"

    .line 108
    invoke-virtual {p2}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->toJSON()Lorg/json/JSONObject;

    move-result-object p2

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p5, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 109
    iget-object p2, p0, Lorg/readium/sdk/android/launcher/NavigationTableActivity$1;->this$0:Lorg/readium/sdk/android/launcher/NavigationTableActivity;

    invoke-virtual {p2, p3}, Lorg/readium/sdk/android/launcher/NavigationTableActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 111
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, ""

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p4, p3, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 114
    :cond_0
    :goto_0
    iget-object p2, p0, Lorg/readium/sdk/android/launcher/NavigationTableActivity$1;->this$0:Lorg/readium/sdk/android/launcher/NavigationTableActivity;

    invoke-static {p2}, Lorg/readium/sdk/android/launcher/NavigationTableActivity;->access$000(Lorg/readium/sdk/android/launcher/NavigationTableActivity;)Landroid/content/Context;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "this is item "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/readium/sdk/android/components/navigation/NavigationElement;->getTitle()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x0

    invoke-static {p2, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 115
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
