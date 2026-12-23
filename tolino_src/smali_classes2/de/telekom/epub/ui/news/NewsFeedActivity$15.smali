.class Lde/telekom/epub/ui/news/NewsFeedActivity$15;
.super Ljava/lang/Object;
.source "NewsFeedActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/news/NewsFeedActivity;->renderTimeline()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/news/NewsFeedActivity;)V
    .registers 2

    .line 650
    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$15;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 653
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$15;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->timelinePendingLayout:Z
    invoke-static {v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$000(Lde/telekom/epub/ui/news/NewsFeedActivity;)Z

    move-result v0

    if-eqz v0, :cond_44

    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$15;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->isTimeline()Z
    invoke-static {v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$100(Lde/telekom/epub/ui/news/NewsFeedActivity;)Z

    move-result v0

    if-eqz v0, :cond_44

    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$15;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;
    invoke-static {v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$200(Lde/telekom/epub/ui/news/NewsFeedActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_44

    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$15;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    .line 654
    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineRows:Landroid/widget/LinearLayout;
    invoke-static {v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$500(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v0

    if-lez v0, :cond_44

    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$15;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineRows:Landroid/widget/LinearLayout;
    invoke-static {v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$500(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    if-lez v0, :cond_44

    .line 655
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$15;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->timelinePendingLayout:Z
    invoke-static {v0, v1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$002(Lde/telekom/epub/ui/news/NewsFeedActivity;Z)Z

    .line 656
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$15;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->renderTimeline()V
    invoke-static {v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$300(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    .line 657
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$15;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->updatePager()V
    invoke-static {v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$400(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    .line 659
    :cond_44
    return-void
.end method
