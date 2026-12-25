.class Lde/telekom/epub/ui/manga/MangaDetailActivity$23;
.super Ljava/lang/Object;
.source "MangaDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaDetailActivity;->postChapterProgress(Ljava/lang/String;IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

.field final synthetic val$chId:Ljava/lang/String;

.field final synthetic val$force:Z

.field final synthetic val$pct:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaDetailActivity;Ljava/lang/String;IZ)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 985
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;->val$chId:Ljava/lang/String;

    iput p3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;->val$pct:I

    iput-boolean p4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;->val$force:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 988
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 989
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->busyChapterId:Ljava/lang/String;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_d2

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;->val$chId:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->busyChapterId:Ljava/lang/String;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$3800(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    goto/16 :goto_d2

    .line 990
    :cond_21
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->chapterProgress:Ljava/util/HashMap;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$4100(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;->val$chId:Ljava/lang/String;

    iget v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;->val$pct:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 991
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->onlineRows:Ljava/util/HashMap;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$4200(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;->val$chId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 992
    const/4 v1, 0x0

    if-eqz v0, :cond_a5

    .line 993
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    .line 994
    const-string v3, "manga_row_tag"

    invoke-static {v2, v3}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    .line 993
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 995
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    .line 996
    const-string v4, "manga_row_progress"

    invoke-static {v3, v4}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    .line 995
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 997
    iget-object v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    .line 998
    const-string v5, "manga_row_bar"

    invoke-static {v4, v5}, Lde/telekom/epub/ui/manga/MangaUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    .line 997
    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    .line 999
    if-eqz v2, :cond_77

    .line 1000
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1001
    const-string v4, "DOWNLOADING"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1003
    :cond_77
    if-eqz v3, :cond_91

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;->val$pct:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "%"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1004
    :cond_91
    if-eqz v0, :cond_a5

    .line 1005
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1006
    const/16 v2, 0x64

    iget v3, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;->val$pct:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 1009
    :cond_a5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 1010
    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;->val$force:Z

    if-nez v0, :cond_bb

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->lastProgressRefresh:J
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$4300(Lde/telekom/epub/ui/manga/MangaDetailActivity;)J

    move-result-wide v4

    sub-long v4, v2, v4

    const-wide/16 v6, 0x2bc

    cmp-long v0, v4, v6

    if-ltz v0, :cond_d1

    .line 1011
    :cond_bb
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # setter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->lastProgressRefresh:J
    invoke-static {v0, v2, v3}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$4302(Lde/telekom/epub/ui/manga/MangaDetailActivity;J)J

    .line 1012
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_d1

    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaDetailActivity$23;->this$0:Lde/telekom/epub/ui/manga/MangaDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaDetailActivity;->rootView:Landroid/view/View;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaDetailActivity;->access$1500(Lde/telekom/epub/ui/manga/MangaDetailActivity;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/EinkRefresh;->fullRefresh(Landroid/view/View;Z)V

    .line 1014
    :cond_d1
    return-void

    .line 989
    :cond_d2
    :goto_d2
    return-void
.end method
