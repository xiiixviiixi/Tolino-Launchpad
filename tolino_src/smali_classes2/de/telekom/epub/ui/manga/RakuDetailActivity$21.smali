.class Lde/telekom/epub/ui/manga/RakuDetailActivity$21;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity;->finishChapterDownload(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

.field final synthetic val$ch:Lorg/json/JSONObject;

.field final synthetic val$chId:Ljava/lang/String;

.field final synthetic val$error:Ljava/lang/String;

.field final synthetic val$path:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1074
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->val$chId:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->val$path:Ljava/lang/String;

    iput-object p4, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->val$ch:Lorg/json/JSONObject;

    iput-object p5, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->val$error:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1077
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 1078
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->val$chId:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->busyChapterId:Ljava/lang/String;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4400(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    return-void

    .line 1079
    :cond_18
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->busyChapterId:Ljava/lang/String;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4402(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 1080
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapterProgress:Ljava/util/HashMap;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$3800(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->val$chId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1081
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->val$path:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_64

    .line 1083
    :try_start_2e
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->val$ch:Lorg/json/JSONObject;

    const-string v2, "downloaded"

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1084
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->val$ch:Lorg/json/JSONObject;

    const-string v2, "read"

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_3d
    .catchall {:try_start_2e .. :try_end_3d} :catchall_3e

    .line 1086
    goto :goto_3f

    .line 1085
    :catchall_3e
    move-exception v0

    .line 1087
    :goto_3f
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    const-string v2, ""

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->setStatus(Ljava/lang/String;)V
    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2100(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V

    .line 1088
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->renderChapters()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$900(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    .line 1089
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1000(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_5c

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1000(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1090
    :cond_5c
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->val$path:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->openLocal(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4700(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V

    goto :goto_98

    .line 1092
    :cond_64
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Chapter failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->val$error:Ljava/lang/String;

    if-nez v3, :cond_77

    const-string v3, "unknown error"

    :cond_77
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->setStatus(Ljava/lang/String;)V
    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$2100(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;)V

    .line 1093
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->renderChapters()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$900(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    .line 1094
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1000(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_98

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$21;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1000(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1096
    :cond_98
    :goto_98
    return-void
.end method
