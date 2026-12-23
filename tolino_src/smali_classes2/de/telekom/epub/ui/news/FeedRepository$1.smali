.class Lde/telekom/epub/ui/news/FeedRepository$1;
.super Ljava/lang/Object;
.source "FeedRepository.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/news/FeedRepository;->load(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/ui/news/FeedRepository$LoadCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$callback:Lde/telekom/epub/ui/news/FeedRepository$LoadCallback;

.field final synthetic val$category:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/ui/news/FeedRepository$LoadCallback;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 237
    iput-object p1, p0, Lde/telekom/epub/ui/news/FeedRepository$1;->val$app:Landroid/content/Context;

    iput-object p2, p0, Lde/telekom/epub/ui/news/FeedRepository$1;->val$category:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/ui/news/FeedRepository$1;->val$callback:Lde/telekom/epub/ui/news/FeedRepository$LoadCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    .line 240
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 241
    nop

    .line 242
    nop

    .line 243
    iget-object v1, p0, Lde/telekom/epub/ui/news/FeedRepository$1;->val$app:Landroid/content/Context;

    # invokes: Lde/telekom/epub/ui/news/FeedRepository;->isOnline(Landroid/content/Context;)Z
    invoke-static {v1}, Lde/telekom/epub/ui/news/FeedRepository;->access$000(Landroid/content/Context;)Z

    move-result v1

    .line 244
    iget-object v2, p0, Lde/telekom/epub/ui/news/FeedRepository$1;->val$app:Landroid/content/Context;

    invoke-static {v2}, Lde/telekom/epub/ui/news/FeedRepository;->allFeeds(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v2

    .line 245
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const-string v7, "TOLINO_NEWS"

    if-eqz v6, :cond_94

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lde/telekom/epub/ui/news/Feed;

    .line 246
    iget-object v8, v6, Lde/telekom/epub/ui/news/Feed;->category:Ljava/lang/String;

    invoke-static {v8}, Lde/telekom/epub/ui/news/FeedRepository;->normalizeCategory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 247
    const-string v9, "ALL"

    iget-object v10, p0, Lde/telekom/epub/ui/news/FeedRepository$1;->val$category:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_41

    .line 249
    const-string v9, "Today in History"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4e

    goto :goto_1a

    .line 250
    :cond_41
    iget-object v9, p0, Lde/telekom/epub/ui/news/FeedRepository$1;->val$category:Ljava/lang/String;

    invoke-static {v9}, Lde/telekom/epub/ui/news/FeedRepository;->normalizeCategory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_4e

    .line 251
    goto :goto_1a

    .line 253
    :cond_4e
    const/4 v8, 0x1

    new-array v8, v8, [Z

    aput-boolean v3, v8, v3

    .line 255
    :try_start_53
    iget-object v9, p0, Lde/telekom/epub/ui/news/FeedRepository$1;->val$app:Landroid/content/Context;

    # invokes: Lde/telekom/epub/ui/news/FeedRepository;->loadFeed(Landroid/content/Context;Lde/telekom/epub/ui/news/Feed;Z[Z)Ljava/util/ArrayList;
    invoke-static {v9, v6, v1, v8}, Lde/telekom/epub/ui/news/FeedRepository;->access$100(Landroid/content/Context;Lde/telekom/epub/ui/news/Feed;Z[Z)Ljava/util/ArrayList;

    move-result-object v9

    .line 256
    if-eqz v9, :cond_6b

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-lez v10, :cond_6b

    .line 257
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 258
    aget-boolean v6, v8, v3
    :try_end_66
    .catchall {:try_start_53 .. :try_end_66} :catchall_6e

    if-eqz v6, :cond_6d

    add-int/lit8 v5, v5, 0x1

    goto :goto_6d

    .line 260
    :cond_6b
    add-int/lit8 v4, v4, 0x1

    .line 265
    :cond_6d
    :goto_6d
    goto :goto_93

    .line 262
    :catchall_6e
    move-exception v8

    .line 263
    add-int/lit8 v4, v4, 0x1

    .line 264
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "feed failed "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v6, v6, Lde/telekom/epub/ui/news/Feed;->url:Ljava/lang/String;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, ": "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    :goto_93
    goto :goto_1a

    .line 267
    :cond_94
    new-instance v1, Lde/telekom/epub/ui/news/FeedRepository$1$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/news/FeedRepository$1$1;-><init>(Lde/telekom/epub/ui/news/FeedRepository$1;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 275
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_aa

    .line 276
    if-lez v4, :cond_a7

    .line 277
    const-string v1, "Could not load news. Check Wi-Fi and tap the refresh icon."

    goto :goto_a9

    .line 278
    :cond_a7
    const-string v1, "No articles found."

    :goto_a9
    goto :goto_ab

    .line 280
    :cond_aa
    const/4 v1, 0x0

    .line 282
    :goto_ab
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "load "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/news/FeedRepository$1;->val$category:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " items="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " failed="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " cached="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 284
    if-eqz v1, :cond_f4

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " error="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_f6

    :cond_f4
    const-string v3, ""

    :goto_f6
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 282
    invoke-static {v7, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    # getter for: Lde/telekom/epub/ui/news/FeedRepository;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lde/telekom/epub/ui/news/FeedRepository;->access$200()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lde/telekom/epub/ui/news/FeedRepository$1$2;

    invoke-direct {v3, p0, v0, v1}, Lde/telekom/epub/ui/news/FeedRepository$1$2;-><init>(Lde/telekom/epub/ui/news/FeedRepository$1;Ljava/util/ArrayList;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 291
    return-void
.end method
