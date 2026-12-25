.class Lde/telekom/epub/ui/manga/RakuDetailActivity$28$4;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$28;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity$28;)V
    .registers 2

    .line 1461
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$4;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$28;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1464
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$4;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$28;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v0

    if-nez v0, :cond_67

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$4;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$28;

    iget v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$4;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$28;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$5400(Lde/telekom/epub/ui/manga/RakuDetailActivity;)I

    move-result v1

    if-eq v0, v1, :cond_19

    goto :goto_67

    .line 1465
    :cond_19
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$4;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$28;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllBusy:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$5302(Lde/telekom/epub/ui/manga/RakuDetailActivity;Z)Z

    .line 1466
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$4;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$28;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllButton:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$5600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_38

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$4;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$28;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->downloadAllButton:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$5600(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v2, "DOWNLOAD ALL"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1467
    :cond_38
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$4;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$28;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapterProgress:Ljava/util/HashMap;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$3800(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 1468
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$4;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$28;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->renderChapters()V
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$900(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V

    .line 1469
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$4;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$28;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1000(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_5f

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$4;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$28;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1000(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1470
    :cond_5f
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28$4;->this$1:Lde/telekom/epub/ui/manga/RakuDetailActivity$28;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/RakuDetailActivity$28;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->loadAll(Z)V
    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$5700(Lde/telekom/epub/ui/manga/RakuDetailActivity;Z)V

    .line 1471
    return-void

    .line 1464
    :cond_67
    :goto_67
    return-void
.end method
