.class Lde/telekom/epub/ui/manga/MangaDetailActivity$24;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->finishChapterDownload(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

.field final synthetic val$chId:Ljava/lang/String;

.field final synthetic val$error:Ljava/lang/String;

.field final synthetic val$path:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1019
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;->val$chId:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;->val$path:Ljava/lang/String;

    iput-object p4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;->val$error:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1022
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 1023
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->busyChapterId:Ljava/lang/String;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_9a

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;->val$chId:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->busyChapterId:Ljava/lang/String;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    goto/16 :goto_9a

    .line 1024
    :cond_21
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->busyChapterId:Ljava/lang/String;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3802(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 1025
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->chapterProgress:Ljava/util/HashMap;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$4100(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;->val$chId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1026
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;->val$path:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_65

    .line 1027
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineRows:Ljava/util/HashMap;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$4200(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;->val$chId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1028
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    const-string v2, "Downloaded. The chapter is now in the DOWNLOADED tab."

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->setStatusText(Ljava/lang/String;)V
    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3000(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;)V

    .line 1029
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->loadSeries()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$4400(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 1030
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->renderAvailable()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3100(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 1031
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_99

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    goto :goto_99

    .line 1033
    :cond_65
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Chapter failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;->val$error:Ljava/lang/String;

    if-nez v3, :cond_78

    const-string v3, "unknown error"

    :cond_78
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->setStatusText(Ljava/lang/String;)V
    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3000(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;)V

    .line 1034
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaDetailActivity;->renderAvailable()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3100(Lde/telekom/epub/ui/manga/MangaDetailActivity;)V

    .line 1035
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_99

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$24;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1037
    :cond_99
    :goto_99
    return-void

    .line 1023
    :cond_9a
    :goto_9a
    return-void
.end method
