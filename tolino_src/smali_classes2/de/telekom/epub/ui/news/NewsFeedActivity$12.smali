.class Lde/telekom/epub/ui/news/NewsFeedActivity$12;
.super Ljava/lang/Object;
.source "NewsFeedActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/news/FeedSettingsDialog$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/news/NewsFeedActivity;->openSettings()V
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

    .line 365
    iput-object p1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFeedsChanged()V
    .registers 3

    .line 368
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->categories:Ljava/util/ArrayList;
    invoke-static {v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$1500(Lde/telekom/epub/ui/news/NewsFeedActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 369
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # getter for: Lde/telekom/epub/ui/news/NewsFeedActivity;->categories:Ljava/util/ArrayList;
    invoke-static {v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$1500(Lde/telekom/epub/ui/news/NewsFeedActivity;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/news/FeedRepository;->categories(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 370
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->rebuildPills()V
    invoke-static {v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$1600(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    .line 371
    iget-object v0, p0, Lde/telekom/epub/ui/news/NewsFeedActivity$12;->this$0:Lde/telekom/epub/ui/news/NewsFeedActivity;

    # invokes: Lde/telekom/epub/ui/news/NewsFeedActivity;->startLoad()V
    invoke-static {v0}, Lde/telekom/epub/ui/news/NewsFeedActivity;->access$600(Lde/telekom/epub/ui/news/NewsFeedActivity;)V

    .line 372
    return-void
.end method
