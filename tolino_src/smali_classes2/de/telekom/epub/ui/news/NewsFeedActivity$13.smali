.class Lde/telekom/epub/ui/news/NewsFeedActivity$13;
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

    .line 390
    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    iput p2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->val$gen:I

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

    .line 393
    iget v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->val$gen:I

    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->loadGen:I
    invoke-static {v1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$1700(Lde/telekom/epub/ui/news/NewsFeedActivity;)I

    move-result v1

    if-eq v0, v1, :cond_b

    return-void

    .line 394
    :cond_b
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->loading:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$1802(Lde/telekom/epub/ui/news/NewsFeedActivity;Z)Z

    .line 395
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    if-eqz p1, :cond_16

    goto :goto_1b

    :cond_16
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    :goto_1b
    # setter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;
    invoke-static {v0, p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$202(Lde/telekom/epub/ui/news/NewsFeedActivity;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    .line 396
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    const/4 v0, 0x0

    # setter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineStartsCache:[I
    invoke-static {p1, v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$1902(Lde/telekom/epub/ui/news/NewsFeedActivity;[I)[I

    .line 397
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # setter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->timelinePendingLayout:Z
    invoke-static {p1, v1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$002(Lde/telekom/epub/ui/news/NewsFeedActivity;Z)Z

    .line 398
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # setter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->page:I
    invoke-static {p1, v1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$902(Lde/telekom/epub/ui/news/NewsFeedActivity;I)I

    .line 399
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$200(Lde/telekom/epub/ui/news/NewsFeedActivity;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    const/16 v0, 0x8

    if-eqz p1, :cond_7a

    .line 400
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->pageView:Landroid/view/View;
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2000(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_4d

    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->pageView:Landroid/view/View;
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2000(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 401
    :cond_4d
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->gridPage:Landroid/widget/LinearLayout;
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2100(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    if-eqz p1, :cond_5e

    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->gridPage:Landroid/widget/LinearLayout;
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2100(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 402
    :cond_5e
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->timelinePage:Landroid/view/View;
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2200(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_6f

    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->timelinePage:Landroid/view/View;
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2200(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 403
    :cond_6f
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    if-eqz p2, :cond_74

    goto :goto_76

    :cond_74
    const-string p2, "No articles found."

    :goto_76
    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->showStatus(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2300(Lde/telekom/epub/ui/news/NewsFeedActivity;Ljava/lang/String;)V

    goto :goto_c3

    .line 405
    :cond_7a
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->statusView:Landroid/widget/TextView;
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2400(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_8b

    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->statusView:Landroid/widget/TextView;
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2400(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 406
    :cond_8b
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->isTimeline()Z
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$100(Lde/telekom/epub/ui/news/NewsFeedActivity;)Z

    move-result p1

    .line 407
    iget-object p2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->pageView:Landroid/view/View;
    invoke-static {p2}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2000(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_a8

    iget-object p2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->pageView:Landroid/view/View;
    invoke-static {p2}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2000(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/view/View;

    move-result-object p2

    if-eqz p1, :cond_a4

    const/16 v2, 0x8

    goto :goto_a5

    :cond_a4
    const/4 v2, 0x0

    :goto_a5
    invoke-virtual {p2, v2}, Landroid/view/View;->setVisibility(I)V

    .line 408
    :cond_a8
    iget-object p2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->timelinePage:Landroid/view/View;
    invoke-static {p2}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2200(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_be

    iget-object p2, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->timelinePage:Landroid/view/View;
    invoke-static {p2}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2200(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/view/View;

    move-result-object p2

    if-eqz p1, :cond_b9

    goto :goto_bb

    :cond_b9
    const/16 v1, 0x8

    :goto_bb
    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 409
    :cond_be
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->renderPage()V
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$2500(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    .line 411
    :goto_c3
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$13;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->updatePager()V
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$400(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    .line 412
    return-void
.end method
