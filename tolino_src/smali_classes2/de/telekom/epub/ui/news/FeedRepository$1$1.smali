.class Lde/telekom/epub/ui/news/FeedRepository$1$1;
.super Ljava/lang/Object;
.source "FeedRepository.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/news/FeedRepository$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/util/ArrayList<",
        "Lde/telekom/epub/ui/news/NewsItem;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/news/FeedRepository$1;

.field final synthetic val$f:Lde/telekom/epub/ui/news/Feed;

.field final synthetic val$idx:I

.field final synthetic val$onlineNow:Z

.field final synthetic val$usedCaches:[Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/news/FeedRepository$1;Lde/telekom/epub/ui/news/Feed;Z[ZI)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 249
    iput-object p1, p0, Lde/telekom/epub/ui/news/FeedRepository$1$1;->this$0:Lde/telekom/epub/ui/news/FeedRepository$1;

    iput-object p2, p0, Lde/telekom/epub/ui/news/FeedRepository$1$1;->val$f:Lde/telekom/epub/ui/news/Feed;

    iput-boolean p3, p0, Lde/telekom/epub/ui/news/FeedRepository$1$1;->val$onlineNow:Z

    iput-object p4, p0, Lde/telekom/epub/ui/news/FeedRepository$1$1;->val$usedCaches:[Z

    iput p5, p0, Lde/telekom/epub/ui/news/FeedRepository$1$1;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 249
    invoke-virtual {p0}, Lde/telekom/epub/ui/news/FeedRepository$1$1;->call()Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/util/ArrayList;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/news/NewsItem;",
            ">;"
        }
    .end annotation

    .line 252
    const/4 v0, 0x1

    new-array v0, v0, [Z

    const/4 v1, 0x0

    aput-boolean v1, v0, v1

    .line 254
    :try_start_6
    iget-object v2, p0, Lde/telekom/epub/ui/news/FeedRepository$1$1;->this$0:Lde/telekom/epub/ui/news/FeedRepository$1;

    iget-object v2, v2, Lde/telekom/epub/ui/news/FeedRepository$1;->val$app:Landroid/content/Context;

    iget-object v3, p0, Lde/telekom/epub/ui/news/FeedRepository$1$1;->val$f:Lde/telekom/epub/ui/news/Feed;

    iget-boolean v4, p0, Lde/telekom/epub/ui/news/FeedRepository$1$1;->val$onlineNow:Z

    # invokes: Lde/telekom/epub/ui/news/FeedRepository;->loadFeed(Landroid/content/Context;Lde/telekom/epub/ui/news/Feed;Z[Z)Ljava/util/ArrayList;
    invoke-static {v2, v3, v4, v0}, Lde/telekom/epub/ui/news/FeedRepository;->access$100(Landroid/content/Context;Lde/telekom/epub/ui/news/Feed;Z[Z)Ljava/util/ArrayList;

    move-result-object v2

    .line 255
    iget-object v3, p0, Lde/telekom/epub/ui/news/FeedRepository$1$1;->val$usedCaches:[Z

    iget v4, p0, Lde/telekom/epub/ui/news/FeedRepository$1$1;->val$idx:I

    aget-boolean v0, v0, v1

    aput-boolean v0, v3, v4
    :try_end_1a
    .catchall {:try_start_6 .. :try_end_1a} :catchall_1b

    .line 256
    return-object v2

    .line 257
    :catchall_1b
    move-exception v0

    .line 258
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "feed failed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/news/FeedRepository$1$1;->val$f:Lde/telekom/epub/ui/news/Feed;

    iget-object v2, v2, Lde/telekom/epub/ui/news/Feed;->url:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_NEWS"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    const/4 v0, 0x0

    return-object v0
.end method
