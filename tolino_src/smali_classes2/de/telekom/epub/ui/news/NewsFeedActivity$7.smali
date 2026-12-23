.class Lde/telekom/epub/ui/news/NewsFeedActivity$7;
.super Ljava/lang/Object;
.source "NewsFeedActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 248
    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$7;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 251
    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$7;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->page:I
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$900(Lde/telekom/epub/ui/news/NewsFeedActivity;)I

    move-result p1

    if-nez p1, :cond_24

    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$7;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$200(Lde/telekom/epub/ui/news/NewsFeedActivity;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_24

    iget-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$7;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->items:Ljava/util/ArrayList;
    invoke-static {p1}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$200(Lde/telekom/epub/ui/news/NewsFeedActivity;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/news/NewsItem;

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->openReader(Lde/telekom/epub/ui/news/NewsItem;)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$1000(Lde/telekom/epub/ui/news/NewsFeedActivity;Lde/telekom/epub/ui/news/NewsItem;)V

    .line 252
    :cond_24
    return-void
.end method
