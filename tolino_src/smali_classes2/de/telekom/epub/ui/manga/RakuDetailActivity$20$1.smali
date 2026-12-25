.class Lde/telekom/epub/ui/manga/RakuDetailActivity$20$1;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$20;

.field final synthetic val$openPath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity$20;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1054
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$20;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20$1;->val$openPath:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1057
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$20;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v0

    if-eqz v0, :cond_b

    return-void

    .line 1058
    :cond_b
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$20;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->busyChapterId:Ljava/lang/String;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4400(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7e

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$20;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->val$chId:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$20;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->busyChapterId:Ljava/lang/String;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4400(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_28

    goto :goto_7e

    .line 1059
    :cond_28
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$20;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->busyChapterId:Ljava/lang/String;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4402(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 1060
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$20;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapterProgress:Ljava/util/HashMap;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$3800(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$20;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->val$chId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1061
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$20;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    const-string v1, ""

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->setStatus(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2100(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V

    .line 1062
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$20;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$20;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->val$ch:Lorg/json/JSONObject;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$20;

    iget-object v2, v2, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->val$chId:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->markOpened(Lorg/json/JSONObject;Ljava/lang/String;)V
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4600(Lde/telekom/epub/ui/manga/RakuDetailActivity;Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 1063
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$20;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->renderChapters()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$900(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    .line 1064
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$20;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1000(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_74

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$20;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1000(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1065
    :cond_74
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20$1;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$20;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$20$1;->val$openPath:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->openLocal(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4700(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V

    .line 1066
    return-void

    .line 1058
    :cond_7e
    :goto_7e
    return-void
.end method
