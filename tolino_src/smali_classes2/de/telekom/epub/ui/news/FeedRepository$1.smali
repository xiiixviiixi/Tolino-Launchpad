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

    .line 204
    iput-object p1, p0, Lde/telekom/epub/ui/news/FeedRepository$1;->val$app:Landroid/content/Context;

    iput-object p2, p0, Lde/telekom/epub/ui/news/FeedRepository$1;->val$category:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/ui/news/FeedRepository$1;->val$callback:Lde/telekom/epub/ui/news/FeedRepository$LoadCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 18

    .line 207
    move-object/from16 v7, p0

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 208
    nop

    .line 209
    nop

    .line 210
    iget-object v0, v7, Lde/telekom/epub/ui/news/FeedRepository$1;->val$app:Landroid/content/Context;

    # invokes: Lde/telekom/epub/ui/news/FeedRepository;->isOnline(Landroid/content/Context;)Z
    invoke-static {v0}, Lde/telekom/epub/ui/news/FeedRepository;->access$000(Landroid/content/Context;)Z

    move-result v9

    .line 211
    iget-object v0, v7, Lde/telekom/epub/ui/news/FeedRepository$1;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/news/FeedRepository;->allFeeds(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v0

    .line 212
    iget-object v1, v7, Lde/telekom/epub/ui/news/FeedRepository$1;->val$category:Ljava/lang/String;

    invoke-static {v1}, Lde/telekom/epub/ui/news/FeedRepository;->normalizeCategory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 213
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 214
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_24
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_54

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/news/Feed;

    .line 215
    iget-object v3, v2, Lde/telekom/epub/ui/news/Feed;->category:Ljava/lang/String;

    invoke-static {v3}, Lde/telekom/epub/ui/news/FeedRepository;->normalizeCategory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 216
    const-string v4, "ALL"

    iget-object v5, v7, Lde/telekom/epub/ui/news/FeedRepository$1;->val$category:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_49

    .line 218
    const-string v4, "Today in History"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_50

    goto :goto_24

    .line 219
    :cond_49
    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_50

    .line 220
    goto :goto_24

    .line 222
    :cond_50
    invoke-virtual {v10, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 223
    goto :goto_24

    .line 224
    :cond_54
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-string v11, "TOLINO_NEWS"

    const/4 v1, 0x1

    const/4 v12, 0x0

    if-gt v0, v1, :cond_b8

    .line 225
    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_64
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lde/telekom/epub/ui/news/Feed;

    .line 226
    new-array v0, v1, [Z

    aput-boolean v12, v0, v12

    .line 228
    :try_start_75
    iget-object v6, v7, Lde/telekom/epub/ui/news/FeedRepository$1;->val$app:Landroid/content/Context;

    # invokes: Lde/telekom/epub/ui/news/FeedRepository;->loadFeed(Landroid/content/Context;Lde/telekom/epub/ui/news/Feed;Z[Z)Ljava/util/ArrayList;
    invoke-static {v6, v5, v9, v0}, Lde/telekom/epub/ui/news/FeedRepository;->access$100(Landroid/content/Context;Lde/telekom/epub/ui/news/Feed;Z[Z)Ljava/util/ArrayList;

    move-result-object v6

    .line 229
    if-eqz v6, :cond_8d

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-lez v10, :cond_8d

    .line 230
    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 231
    aget-boolean v0, v0, v12
    :try_end_88
    .catchall {:try_start_75 .. :try_end_88} :catchall_90

    if-eqz v0, :cond_8f

    add-int/lit8 v4, v4, 0x1

    goto :goto_8f

    .line 233
    :cond_8d
    add-int/lit8 v3, v3, 0x1

    .line 238
    :cond_8f
    :goto_8f
    goto :goto_b5

    .line 235
    :catchall_90
    move-exception v0

    .line 236
    add-int/lit8 v3, v3, 0x1

    .line 237
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "feed failed "

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v5, v5, Lde/telekom/epub/ui/news/Feed;->url:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ": "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 239
    :goto_b5
    goto :goto_64

    :cond_b6
    goto/16 :goto_126

    .line 242
    :cond_b8
    nop

    .line 243
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v13, v0, [Z

    .line 244
    new-instance v14, Ljava/util/ArrayList;

    .line 245
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-direct {v14, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 246
    const/4 v0, 0x0

    :goto_c9
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_f2

    .line 247
    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lde/telekom/epub/ui/news/Feed;

    .line 248
    nop

    .line 249
    # getter for: Lde/telekom/epub/ui/news/FeedRepository;->FETCH:Ljava/util/concurrent/ExecutorService;
    invoke-static {}, Lde/telekom/epub/ui/news/FeedRepository;->access$200()Ljava/util/concurrent/ExecutorService;

    move-result-object v15

    new-instance v6, Lde/telekom/epub/ui/news/FeedRepository$1$1;

    move-object v1, v6

    move-object/from16 v2, p0

    move v4, v9

    move-object v5, v13

    move-object v12, v6

    move v6, v0

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/ui/news/FeedRepository$1$1;-><init>(Lde/telekom/epub/ui/news/FeedRepository$1;Lde/telekom/epub/ui/news/Feed;Z[ZI)V

    invoke-interface {v15, v12}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v1

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 246
    add-int/lit8 v0, v0, 0x1

    const/4 v12, 0x0

    goto :goto_c9

    .line 264
    :cond_f2
    const/4 v1, 0x0

    const/4 v12, 0x0

    const/16 v16, 0x0

    :goto_f6
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v12, v0, :cond_123

    .line 266
    :try_start_fc
    invoke-virtual {v14, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Future;

    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 267
    if-eqz v0, :cond_11a

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_11a

    .line 268
    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 269
    aget-boolean v0, v13, v12
    :try_end_115
    .catchall {:try_start_fc .. :try_end_115} :catchall_11d

    if-eqz v0, :cond_11c

    add-int/lit8 v1, v1, 0x1

    goto :goto_11c

    .line 271
    :cond_11a
    add-int/lit8 v16, v16, 0x1

    .line 275
    :cond_11c
    :goto_11c
    goto :goto_120

    .line 273
    :catchall_11d
    move-exception v0

    .line 274
    add-int/lit8 v16, v16, 0x1

    .line 264
    :goto_120
    add-int/lit8 v12, v12, 0x1

    goto :goto_f6

    :cond_123
    move v4, v1

    move/from16 v3, v16

    .line 278
    :goto_126
    new-instance v0, Lde/telekom/epub/ui/news/FeedRepository$1$2;

    invoke-direct {v0, v7}, Lde/telekom/epub/ui/news/FeedRepository$1$2;-><init>(Lde/telekom/epub/ui/news/FeedRepository$1;)V

    invoke-static {v8, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 286
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_13c

    .line 287
    if-lez v3, :cond_139

    .line 288
    const-string v0, "Could not load news. Check Wi-Fi and tap the refresh icon."

    goto :goto_13b

    .line 289
    :cond_139
    const-string v0, "No articles found."

    :goto_13b
    goto :goto_13d

    .line 291
    :cond_13c
    const/4 v0, 0x0

    .line 293
    :goto_13d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "load "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v7, Lde/telekom/epub/ui/news/FeedRepository$1;->val$category:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " items="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " failed="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " cached="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 295
    if-eqz v0, :cond_186

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " error="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_188

    :cond_186
    const-string v2, ""

    :goto_188
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 293
    invoke-static {v11, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    # getter for: Lde/telekom/epub/ui/news/FeedRepository;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lde/telekom/epub/ui/news/FeedRepository;->access$300()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/news/FeedRepository$1$3;

    invoke-direct {v2, v7, v8, v0}, Lde/telekom/epub/ui/news/FeedRepository$1$3;-><init>(Lde/telekom/epub/ui/news/FeedRepository$1;Ljava/util/ArrayList;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 302
    return-void
.end method
