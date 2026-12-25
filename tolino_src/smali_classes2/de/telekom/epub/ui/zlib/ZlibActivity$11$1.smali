.class Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;
.super Ljava/lang/Object;
.source "ZlibActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/zlib/ZlibActivity$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

.field final synthetic val$res:Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/zlib/ZlibActivity$11;Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 353
    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iput-object p2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->val$res:Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 356
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->busySearch:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1702(Lde/telekom/epub/ui/zlib/ZlibActivity;Z)Z

    .line 357
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$100(Lde/telekom/epub/ui/zlib/ZlibActivity;)Z

    move-result v0

    if-eqz v0, :cond_13

    return-void

    .line 358
    :cond_13
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->searchButton:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1800(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lde/telekom/epub/ui/zlib/ZlibUi;->setEnabledLook(Landroid/view/View;Z)V

    .line 359
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->books:Ljava/util/ArrayList;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$200(Lde/telekom/epub/ui/zlib/ZlibActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 360
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->actions:Ljava/util/HashMap;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$300(Lde/telekom/epub/ui/zlib/ZlibActivity;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 361
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # setter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->page:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$402(Lde/telekom/epub/ui/zlib/ZlibActivity;I)I

    .line 362
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->val$res:Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;->error:Ljava/lang/String;

    const/16 v2, 0x8

    if-eqz v0, :cond_a7

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->val$res:Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;->error:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_a7

    .line 363
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->searchStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_67

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->searchStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v3, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->val$res:Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;

    iget-object v3, v3, Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;->error:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 364
    :cond_67
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->listView:Landroid/widget/LinearLayout;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1900(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_7c

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->listView:Landroid/widget/LinearLayout;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1900(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 365
    :cond_7c
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->bottomBar:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$2000(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_91

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->bottomBar:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$2000(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 366
    :cond_91
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_a6

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/zlib/ZlibUi;->fullRefresh(Landroid/view/View;Z)V

    .line 367
    :cond_a6
    return-void

    .line 369
    :cond_a7
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->val$res:Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;->books:Lorg/json/JSONArray;

    .line 370
    if-eqz v0, :cond_d6

    .line 371
    const/4 v3, 0x0

    :goto_ae
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_d6

    .line 372
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 373
    if-eqz v4, :cond_d3

    const-string v5, "id"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_d3

    .line 374
    iget-object v5, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v5, v5, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->books:Ljava/util/ArrayList;
    invoke-static {v5}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$200(Lde/telekom/epub/ui/zlib/ZlibActivity;)Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 371
    :cond_d3
    add-int/lit8 v3, v3, 0x1

    goto :goto_ae

    .line 378
    :cond_d6
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->books:Ljava/util/ArrayList;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$200(Lde/telekom/epub/ui/zlib/ZlibActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_141

    .line 379
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->searchStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_116

    .line 380
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->searchStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "No books found for \""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v4, v4, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->val$query:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\"."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 382
    :cond_116
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->listView:Landroid/widget/LinearLayout;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1900(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_12b

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->listView:Landroid/widget/LinearLayout;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1900(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 383
    :cond_12b
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->bottomBar:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$2000(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_18a

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->bottomBar:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$2000(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_18a

    .line 385
    :cond_141
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->searchStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_183

    .line 386
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->searchStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v3, v3, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->books:Ljava/util/ArrayList;
    invoke-static {v3}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$200(Lde/telekom/epub/ui/zlib/ZlibActivity;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " results for \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v3, v3, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->val$query:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\". Tap a book to download."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 389
    :cond_183
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # invokes: Lde/telekom/epub/ui/zlib/ZlibActivity;->renderPage()V
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$2100(Lde/telekom/epub/ui/zlib/ZlibActivity;)V

    .line 391
    :cond_18a
    :goto_18a
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_19f

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$11;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/zlib/ZlibUi;->fullRefresh(Landroid/view/View;Z)V

    .line 392
    :cond_19f
    return-void
.end method
