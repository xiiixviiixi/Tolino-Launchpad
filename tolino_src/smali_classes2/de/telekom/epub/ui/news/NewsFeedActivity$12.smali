.class Lde/telekom/epub/ui/news/NewsFeedActivity$12;
.super Ljava/lang/Object;
.source "NewsFeedActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/news/FeedRepository$LoadCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/news/NewsFeedActivity;->startLoad()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

.field final synthetic val$gen:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/news/NewsFeedActivity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 371
    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    iput p2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->val$gen:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Ljava/util/ArrayList;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/news/NewsItem;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 374
    iget v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->loadGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$1700(Lde/telekom/epub/ui/news/NewsFeedActivity;)I

    move-result v1

    if-eq v0, v1, :cond_b

    return-void

    .line 375
    :cond_b
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->loading:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$1802(Lde/telekom/epub/ui/news/NewsFeedActivity;Z)Z

    .line 376
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    if-eqz p1, :cond_16

    goto :goto_1b

    :cond_16
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    :goto_1b
    # setter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;
    invoke-static {v0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$202(Lde/telekom/epub/ui/news/NewsFeedActivity;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 377
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->resetTimelineCaches()V
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$1900(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    .line 378
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # setter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->timelinePendingLayout:Z
    invoke-static {p1, v1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$002(Lde/telekom/epub/ui/news/NewsFeedActivity;Z)Z

    .line 379
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # setter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->page:I
    invoke-static {p1, v1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$902(Lde/telekom/epub/ui/news/NewsFeedActivity;I)I

    .line 380
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$200(Lde/telekom/epub/ui/news/NewsFeedActivity;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    const/16 v0, 0x8

    if-eqz p1, :cond_79

    .line 381
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->pageView:Landroid/view/View;
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2000(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_4c

    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->pageView:Landroid/view/View;
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2000(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 382
    :cond_4c
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->gridPage:Landroid/widget/LinearLayout;
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2100(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    if-eqz p1, :cond_5d

    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->gridPage:Landroid/widget/LinearLayout;
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2100(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 383
    :cond_5d
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->timelinePage:Landroid/view/View;
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2200(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_6e

    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->timelinePage:Landroid/view/View;
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2200(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 384
    :cond_6e
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    if-eqz p2, :cond_73

    goto :goto_75

    :cond_73
    const-string p2, "No articles found."

    :goto_75
    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->showStatus(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2300(Lde/telekom/epub/ui/news/NewsFeedActivity;Ljava/lang/String;)V

    goto :goto_c2

    .line 386
    :cond_79
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->statusView:Landroid/widget/TextView;
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2400(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_8a

    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->statusView:Landroid/widget/TextView;
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2400(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 387
    :cond_8a
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->isTimeline()Z
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$100(Lde/telekom/epub/ui/news/NewsFeedActivity;)Z

    move-result p1

    .line 388
    iget-object p2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->pageView:Landroid/view/View;
    invoke-static {p2}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2000(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_a7

    iget-object p2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->pageView:Landroid/view/View;
    invoke-static {p2}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2000(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/view/View;

    move-result-object p2

    if-eqz p1, :cond_a3

    const/16 v2, 0x8

    goto :goto_a4

    :cond_a3
    const/4 v2, 0x0

    :goto_a4
    invoke-virtual {p2, v2}, Landroid/view/View;->setVisibility(I)V

    .line 389
    :cond_a7
    iget-object p2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->timelinePage:Landroid/view/View;
    invoke-static {p2}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2200(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_bd

    iget-object p2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->timelinePage:Landroid/view/View;
    invoke-static {p2}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2200(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/view/View;

    move-result-object p2

    if-eqz p1, :cond_b8

    goto :goto_ba

    :cond_b8
    const/16 v1, 0x8

    :goto_ba
    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 390
    :cond_bd
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->renderPage()V
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2500(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    .line 392
    :goto_c2
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->updatePager()V
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$400(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    .line 393
    return-void
.end method
