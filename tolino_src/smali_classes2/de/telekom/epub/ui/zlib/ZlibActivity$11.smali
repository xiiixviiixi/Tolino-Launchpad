.class Lde/telekom/epub/ui/zlib/ZlibActivity$11;
.super Ljava/lang/Object;
.source "ZlibActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/zlib/ZlibActivity;->doSearch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$query:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/zlib/ZlibActivity;Landroid/content/Context;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 341
    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->val$app:Landroid/content/Context;

    iput-object p3, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->val$query:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 346
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->val$app:Landroid/content/Context;

    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->val$query:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/zlib/ZlibClient;->search(Landroid/content/Context;Ljava/lang/String;I)Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;

    move-result-object v0
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    .line 351
    goto :goto_4d

    .line 347
    :catchall_a
    move-exception v0

    .line 348
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "search failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TOLINO_ZLIB"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 349
    new-instance v1, Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;

    invoke-direct {v1}, Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;-><init>()V

    .line 350
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Search failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_3e

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_42

    :cond_3e
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_42
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;->error:Ljava/lang/String;

    move-object v0, v1

    .line 352
    :goto_4d
    nop

    .line 353
    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$11;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->handler:Landroid/os/Handler;
    invoke-static {v1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$1600(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/zlib/ZlibActivity$11$1;-><init>(Lde/telekom/epub/ui/zlib/ZlibActivity$11;Lde/telekom/epub/ui/zlib/ZlibClient$SearchResult;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 394
    return-void
.end method
