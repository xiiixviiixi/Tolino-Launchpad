.class Lde/telekom/epub/ui/manga/AniListAuth$Session$2;
.super Ljava/lang/Object;
.source "AniListAuth.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/AniListAuth$Session;->serve()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/AniListAuth$Session;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/AniListAuth$Session;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 297
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session$2;->this$0:Lde/telekom/epub/ui/manga/AniListAuth$Session;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session$2;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 300
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session$2;->this$0:Lde/telekom/epub/ui/manga/AniListAuth$Session;

    # getter for: Lde/telekom/epub/ui/manga/AniListAuth$Session;->listener:Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->access$300(Lde/telekom/epub/ui/manga/AniListAuth$Session;)Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;

    move-result-object v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session$2;->this$0:Lde/telekom/epub/ui/manga/AniListAuth$Session;

    # getter for: Lde/telekom/epub/ui/manga/AniListAuth$Session;->connected:Z
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->access$400(Lde/telekom/epub/ui/manga/AniListAuth$Session;)Z

    move-result v0

    if-nez v0, :cond_1b

    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session$2;->this$0:Lde/telekom/epub/ui/manga/AniListAuth$Session;

    # getter for: Lde/telekom/epub/ui/manga/AniListAuth$Session;->listener:Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->access$300(Lde/telekom/epub/ui/manga/AniListAuth$Session;)Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session$2;->val$url:Ljava/lang/String;

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;->onStarted(Ljava/lang/String;)V

    .line 301
    :cond_1b
    return-void
.end method
