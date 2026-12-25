.class Lde/telekom/epub/ui/news/FeedRepository$1$3;
.super Ljava/lang/Object;
.source "FeedRepository.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/news/FeedRepository$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/news/FeedRepository$1;

.field final synthetic val$error:Ljava/lang/String;

.field final synthetic val$items:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/news/FeedRepository$1;Ljava/util/ArrayList;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 296
    iput-object p1, p0, Lde/telekom/epub/ui/news/FeedRepository$1$3;->this$0:Lde/telekom/epub/ui/news/FeedRepository$1;

    iput-object p2, p0, Lde/telekom/epub/ui/news/FeedRepository$1$3;->val$items:Ljava/util/ArrayList;

    iput-object p3, p0, Lde/telekom/epub/ui/news/FeedRepository$1$3;->val$error:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 299
    iget-object v0, p0, Lde/telekom/epub/ui/news/FeedRepository$1$3;->this$0:Lde/telekom/epub/ui/news/FeedRepository$1;

    iget-object v0, v0, Lde/telekom/epub/ui/news/FeedRepository$1;->val$callback:Lde/telekom/epub/ui/news/FeedRepository$LoadCallback;

    iget-object v1, p0, Lde/telekom/epub/ui/news/FeedRepository$1$3;->val$items:Ljava/util/ArrayList;

    iget-object v2, p0, Lde/telekom/epub/ui/news/FeedRepository$1$3;->val$error:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lde/telekom/epub/ui/news/FeedRepository$LoadCallback;->onResult(Ljava/util/ArrayList;Ljava/lang/String;)V

    .line 300
    return-void
.end method
