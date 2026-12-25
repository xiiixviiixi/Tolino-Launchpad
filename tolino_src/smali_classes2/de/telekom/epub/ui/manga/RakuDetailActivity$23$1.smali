.class Lde/telekom/epub/ui/manga/RakuDetailActivity$23$1;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity$23;->onResult(Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$23;

.field final synthetic val$entry:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity$23;Lorg/json/JSONObject;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1155
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$23$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$23;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$23$1;->val$entry:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1158
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$23$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$23;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$23;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_56

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$23$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$23;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$23;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_56

    .line 1159
    :cond_15
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$23$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$23;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$23;->val$title:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$23$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$23;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$23;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->aniTitle:Ljava/lang/String;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4800(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_28

    return-void

    .line 1160
    :cond_28
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$23$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$23;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$23;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$23$1;->val$entry:Lorg/json/JSONObject;

    # setter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->aniMeta:Lorg/json/JSONObject;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4902(Lde/telekom/epub/ui/manga/RakuDetailActivity;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 1161
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$23$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$23;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$23;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->bindInfo()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2700(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    .line 1162
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$23$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$23;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$23;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->bindDetailCover()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    .line 1163
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$23$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$23;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$23;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1000(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_55

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$23$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$23;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$23;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1000(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1164
    :cond_55
    return-void

    .line 1158
    :cond_56
    :goto_56
    return-void
.end method
