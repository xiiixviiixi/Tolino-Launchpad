.class Lde/telekom/epub/ui/manga/AniListAuth$Session$4;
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


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/AniListAuth$Session;)V
    .registers 2

    .line 372
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session$4;->this$0:Lde/telekom/epub/ui/manga/AniListAuth$Session;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 375
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session$4;->this$0:Lde/telekom/epub/ui/manga/AniListAuth$Session;

    # getter for: Lde/telekom/epub/ui/manga/AniListAuth$Session;->listener:Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->access$300(Lde/telekom/epub/ui/manga/AniListAuth$Session;)Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListAuth$Session$4;->this$0:Lde/telekom/epub/ui/manga/AniListAuth$Session;

    # getter for: Lde/telekom/epub/ui/manga/AniListAuth$Session;->listener:Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListAuth$Session;->access$300(Lde/telekom/epub/ui/manga/AniListAuth$Session;)Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;->onChecking()V

    .line 376
    :cond_11
    return-void
.end method
