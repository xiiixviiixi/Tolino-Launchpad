.class Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;
.super Ljava/lang/Object;
.source "ZlibActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/zlib/ZlibActivity$13;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

.field final synthetic val$fin:Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/zlib/ZlibActivity$13;Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 523
    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iput-object p2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->val$fin:Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 526
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->downloading:Ljava/util/HashSet;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$2400(Lde/telekom/epub/ui/zlib/ZlibActivity;)Ljava/util/HashSet;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v1, v1, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->val$id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 527
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$100(Lde/telekom/epub/ui/zlib/ZlibActivity;)Z

    move-result v0

    if-eqz v0, :cond_1a

    return-void

    .line 528
    :cond_1a
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->val$fin:Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;->error:Ljava/lang/String;

    if-eqz v0, :cond_74

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->val$fin:Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;->error:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2b

    goto :goto_74

    .line 537
    :cond_2b
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->actions:Ljava/util/HashMap;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$300(Lde/telekom/epub/ui/zlib/ZlibActivity;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v1, v1, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->val$id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 538
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v1, v1, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->val$id:Ljava/lang/String;

    const-string v2, "DOWNLOAD"

    # invokes: Lde/telekom/epub/ui/zlib/ZlibActivity;->updateAction(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$2300(Lde/telekom/epub/ui/zlib/ZlibActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 539
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->searchStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_d7

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->searchStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Download failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->val$fin:Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;

    iget-object v2, v2, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;->error:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_d7

    .line 529
    :cond_74
    :goto_74
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->saved:Ljava/util/HashSet;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$2500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Ljava/util/HashSet;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v1, v1, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->val$id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 530
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->actions:Ljava/util/HashMap;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$300(Lde/telekom/epub/ui/zlib/ZlibActivity;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v1, v1, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->val$id:Ljava/lang/String;

    const-string v2, "SAVED"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 531
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v1, v1, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->val$id:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/zlib/ZlibActivity;->updateAction(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$2300(Lde/telekom/epub/ui/zlib/ZlibActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 532
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->searchStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_d7

    .line 533
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->searchStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Saved: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->val$fin:Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;

    iget-object v2, v2, Lde/telekom/epub/ui/zlib/ZlibClient$DownloadResult;->filename:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/storage/sdcard1/Books"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 541
    :cond_d7
    :goto_d7
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_ed

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$2;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/zlib/ZlibUi;->fullRefresh(Landroid/view/View;Z)V

    .line 542
    :cond_ed
    return-void
.end method
