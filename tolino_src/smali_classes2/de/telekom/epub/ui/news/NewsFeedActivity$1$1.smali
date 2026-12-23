.class Lde/telekom/epub/ui/news/NewsFeedActivity$1$1;
.super Ljava/lang/Object;
.source "NewsFeedActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/news/NewsFeedActivity$1;->onLayoutChange(Landroid/view/View;IIIIIIII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/news/NewsFeedActivity$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/news/NewsFeedActivity$1;)V
    .registers 2

    .line 147
    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$1$1;->this$1:Lde/telekom/epub/ui/news/NewsFeedActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 150
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$1$1;->this$1:Lde/telekom/epub/ui/news/NewsFeedActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/news/NewsFeedActivity$1;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->isTimeline()Z
    invoke-static {v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$100(Lde/telekom/epub/ui/news/NewsFeedActivity;)Z

    move-result v0

    if-eqz v0, :cond_26

    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$1$1;->this$1:Lde/telekom/epub/ui/news/NewsFeedActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/news/NewsFeedActivity$1;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;
    invoke-static {v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$200(Lde/telekom/epub/ui/news/NewsFeedActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_26

    .line 151
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$1$1;->this$1:Lde/telekom/epub/ui/news/NewsFeedActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/news/NewsFeedActivity$1;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->renderTimeline()V
    invoke-static {v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$300(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    .line 152
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$1$1;->this$1:Lde/telekom/epub/ui/news/NewsFeedActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/news/NewsFeedActivity$1;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->updatePager()V
    invoke-static {v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$400(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    .line 154
    :cond_26
    return-void
.end method
