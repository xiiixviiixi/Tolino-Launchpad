.class Lde/telekom/epub/ui/manga/RakuDetailActivity$18;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity;->postProgress(Ljava/lang/String;IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

.field final synthetic val$chId:Ljava/lang/String;

.field final synthetic val$force:Z

.field final synthetic val$pct:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;IZ)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 870
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$18;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$18;->val$chId:Ljava/lang/String;

    iput p3, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$18;->val$pct:I

    iput-boolean p4, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$18;->val$force:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 873
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$18;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1300(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 874
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$18;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapterProgress:Ljava/util/HashMap;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$3800(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$18;->val$chId:Ljava/lang/String;

    iget v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$18;->val$pct:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 875
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$18;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$18;->val$chId:Ljava/lang/String;

    iget v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$18;->val$pct:I

    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->applyRowProgress(Ljava/lang/String;I)V
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$3900(Lde/telekom/epub/ui/manga/RakuDetailActivity;Ljava/lang/String;I)V

    .line 876
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 877
    iget-boolean v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$18;->val$force:Z

    if-nez v2, :cond_39

    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$18;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->lastProgressRefresh:J
    invoke-static {v2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4000(Lde/telekom/epub/ui/manga/RakuDetailActivity;)J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1f4

    cmp-long v6, v2, v4

    if-ltz v6, :cond_50

    .line 878
    :cond_39
    iget-object v2, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$18;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # setter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->lastProgressRefresh:J
    invoke-static {v2, v0, v1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$4002(Lde/telekom/epub/ui/manga/RakuDetailActivity;J)J

    .line 879
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$18;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1000(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_50

    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$18;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$1000(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 881
    :cond_50
    return-void
.end method
