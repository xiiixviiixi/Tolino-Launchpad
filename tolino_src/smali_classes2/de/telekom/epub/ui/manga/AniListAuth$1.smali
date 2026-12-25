.class Lde/telekom/epub/ui/manga/AniListAuth$1;
.super Ljava/lang/Object;
.source "AniListAuth.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/AniListAuth;->checkViewerAsync(Ljava/lang/String;Lde/telekom/epub/ui/manga/AniListAuth$ViewerCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Lde/telekom/epub/ui/manga/AniListAuth$ViewerCallback;

.field final synthetic val$rawToken:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Lde/telekom/epub/ui/manga/AniListAuth$ViewerCallback;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 151
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListAuth$1;->val$rawToken:Ljava/lang/String;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/AniListAuth$1;->val$cb:Lde/telekom/epub/ui/manga/AniListAuth$ViewerCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 154
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListAuth$1;->val$rawToken:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListAuth;->checkViewerBlocking(Ljava/lang/String;)Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;

    move-result-object v0

    .line 155
    # getter for: Lde/telekom/epub/ui/manga/AniListAuth;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListAuth;->access$000()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/manga/AniListAuth$1$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/manga/AniListAuth$1$1;-><init>(Lde/telekom/epub/ui/manga/AniListAuth$1;Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 161
    return-void
.end method
