.class Lde/telekom/epub/ui/zlib/ZlibActivity$13$1$1;
.super Ljava/lang/Object;
.source "ZlibActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;->onProgress(IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;

.field final synthetic val$percent:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 498
    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1$1;->this$2:Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;

    iput p2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1$1;->val$percent:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 501
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1$1;->this$2:Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$100(Lde/telekom/epub/ui/zlib/ZlibActivity;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 502
    :cond_d
    iget v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1$1;->val$percent:I

    const-string v1, "%"

    if-ltz v0, :cond_27

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1$1;->val$percent:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_29

    :cond_27
    const-string v0, "WAIT"

    .line 503
    :goto_29
    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1$1;->this$2:Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;

    iget-object v2, v2, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v2, v2, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->actions:Ljava/util/HashMap;
    invoke-static {v2}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$300(Lde/telekom/epub/ui/zlib/ZlibActivity;)Ljava/util/HashMap;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1$1;->this$2:Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;

    iget-object v3, v3, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v3, v3, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->val$id:Ljava/lang/String;

    invoke-virtual {v2, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 504
    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1$1;->this$2:Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;

    iget-object v2, v2, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v2, v2, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    iget-object v3, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1$1;->this$2:Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;

    iget-object v3, v3, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v3, v3, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->val$id:Ljava/lang/String;

    # invokes: Lde/telekom/epub/ui/zlib/ZlibActivity;->updateAction(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v2, v3, v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$2300(Lde/telekom/epub/ui/zlib/ZlibActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 505
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1$1;->this$2:Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->searchStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_af

    .line 506
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1$1;->this$2:Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->searchStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1$1;->val$percent:I

    const-string v3, "Downloading "

    if-ltz v2, :cond_8f

    .line 507
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1$1;->this$2:Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;

    iget-object v3, v3, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v3, v3, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->val$title:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1$1;->val$percent:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_ac

    .line 508
    :cond_8f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1$1;->this$2:Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;

    iget-object v2, v2, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v2, v2, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->val$title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 506
    :goto_ac
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 510
    :cond_af
    iget v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1$1;->val$percent:I

    if-ltz v0, :cond_c5

    rem-int/lit8 v0, v0, 0x19

    if-nez v0, :cond_c5

    .line 511
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1$1;->this$2:Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$13$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$13;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$13;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/zlib/ZlibUi;->fullRefresh(Landroid/view/View;Z)V

    .line 513
    :cond_c5
    return-void
.end method
