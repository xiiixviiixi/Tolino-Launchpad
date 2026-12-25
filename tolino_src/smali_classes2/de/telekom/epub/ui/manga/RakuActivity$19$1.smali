.class Lde/telekom/epub/ui/manga/RakuActivity$19$1;
.super Ljava/lang/Object;
.source "RakuActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuActivity$19;->onResult(Ljava/util/HashMap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/RakuActivity$19;

.field final synthetic val$entries:Ljava/util/HashMap;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuActivity$19;Ljava/util/HashMap;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 745
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$19;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuActivity$19$1;->val$entries:Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 748
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$19;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$000(Lde/telekom/epub/ui/manga/RakuActivity;)Z

    move-result v0

    if-nez v0, :cond_7c

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$19;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_7c

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$19;

    iget v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$19;->val$pageGen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$19;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/RakuActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->loadGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$1000(Lde/telekom/epub/ui/manga/RakuActivity;)I

    move-result v1

    if-eq v0, v1, :cond_23

    goto :goto_7c

    .line 749
    :cond_23
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$19$1;->val$entries:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_65

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 750
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$19;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/RakuActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->discoverRows:Ljava/util/HashMap;
    invoke-static {v2}, Lde/telekom/epub/ui/manga/RakuActivity;->access$2300(Lde/telekom/epub/ui/manga/RakuActivity;)Ljava/util/HashMap;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 751
    if-nez v1, :cond_4a

    goto :goto_2d

    .line 752
    :cond_4a
    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    .line 753
    instance-of v3, v2, Lorg/json/JSONObject;

    if-nez v3, :cond_53

    goto :goto_2d

    .line 754
    :cond_53
    check-cast v2, Lorg/json/JSONObject;

    .line 755
    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$19;

    iget-object v3, v3, Lde/telekom/epub/ui/manga/RakuActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    const-string v4, "title"

    const-string v5, "Unknown title"

    invoke-static {v2, v4, v5}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    # invokes: Lde/telekom/epub/ui/manga/RakuActivity;->bindDiscoverRow(Landroid/view/View;Lorg/json/JSONObject;Ljava/lang/String;)V
    invoke-static {v3, v1, v2, v4}, Lde/telekom/epub/ui/manga/RakuActivity;->access$2400(Lde/telekom/epub/ui/manga/RakuActivity;Landroid/view/View;Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 756
    goto :goto_2d

    .line 757
    :cond_65
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$19;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$100(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_7b

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$19$1;->this$1:Lde/telekom/epub/ui/manga/RakuActivity$19;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuActivity$19;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuActivity;->access$100(Lde/telekom/epub/ui/manga/RakuActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 758
    :cond_7b
    return-void

    .line 748
    :cond_7c
    :goto_7c
    return-void
.end method
