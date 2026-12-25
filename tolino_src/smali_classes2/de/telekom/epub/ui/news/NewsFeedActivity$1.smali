.class Lde/telekom/epub/ui/news/NewsFeedActivity$1;
.super Ljava/lang/Object;
.source "NewsFeedActivity.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/news/NewsFeedActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 137
    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$1;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 141
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$1;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->timelinePendingLayout:Z
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$000(Lde/telekom/epub/ui/news/NewsFeedActivity;)Z

    move-result p1

    if-eqz p1, :cond_36

    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$1;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->isTimeline()Z
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$100(Lde/telekom/epub/ui/news/NewsFeedActivity;)Z

    move-result p1

    if-eqz p1, :cond_36

    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$1;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$200(Lde/telekom/epub/ui/news/NewsFeedActivity;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_36

    sub-int/2addr p4, p2

    if-lez p4, :cond_36

    sub-int/2addr p5, p3

    if-lez p5, :cond_36

    .line 143
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$1;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    const/4 p2, 0x0

    # setter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->timelinePendingLayout:Z
    invoke-static {p1, p2}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$002(Lde/telekom/epub/ui/news/NewsFeedActivity;Z)Z

    .line 144
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$1;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->timelineRows:Landroid/widget/LinearLayout;
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$500(Lde/telekom/epub/ui/news/NewsFeedActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    new-instance p2, Lde/telekom/epub/ui/news/NewsFeedActivity$1$1;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/news/NewsFeedActivity$1$1;-><init>(Lde/telekom/epub/ui/news/NewsFeedActivity$1;)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    .line 154
    :cond_36
    return-void
.end method
