.class Lde/telekom/epub/ui/manga/AniListAuth$Session$5;
.super Ljava/lang/Object;
.source "AniListAuth.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/AniListAuth$Session;->handleClient(Ljava/net/Socket;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/AniListAuth$Session;

.field final synthetic val$result:Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/AniListAuth$Session;Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 396
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session$5;->this$0:Lde/telekom/epub/ui/manga/AniListAuth$Session;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session$5;->val$result:Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 399
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session$5;->this$0:Lde/telekom/epub/ui/manga/AniListAuth$Session;

    # getter for: Lde/telekom/epub/ui/manga/AniListAuth$Session;->listener:Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->access$300(Lde/telekom/epub/ui/manga/AniListAuth$Session;)Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;

    move-result-object v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session$5;->this$0:Lde/telekom/epub/ui/manga/AniListAuth$Session;

    # getter for: Lde/telekom/epub/ui/manga/AniListAuth$Session;->listener:Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->access$300(Lde/telekom/epub/ui/manga/AniListAuth$Session;)Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session$5;->val$result:Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;

    iget-object v1, v1, Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;->name:Ljava/lang/String;

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;->onConnected(Ljava/lang/String;)V

    .line 400
    :cond_15
    return-void
.end method
