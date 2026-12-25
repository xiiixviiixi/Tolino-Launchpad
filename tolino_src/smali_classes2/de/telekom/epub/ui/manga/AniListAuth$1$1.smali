.class Lde/telekom/epub/ui/manga/AniListAuth$1$1;
.super Ljava/lang/Object;
.source "AniListAuth.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/AniListAuth$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/AniListAuth$1;

.field final synthetic val$result:Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/AniListAuth$1;Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 155
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListAuth$1$1;->this$0:Lde/telekom/epub/ui/manga/AniListAuth$1;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/AniListAuth$1$1;->val$result:Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 158
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListAuth$1$1;->this$0:Lde/telekom/epub/ui/manga/AniListAuth$1;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListAuth$1;->val$cb:Lde/telekom/epub/ui/manga/AniListAuth$ViewerCallback;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListAuth$1$1;->this$0:Lde/telekom/epub/ui/manga/AniListAuth$1;

    iget-object v0, v0, Lde/telekom/epub/ui/manga/AniListAuth$1;->val$cb:Lde/telekom/epub/ui/manga/AniListAuth$ViewerCallback;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListAuth$1$1;->val$result:Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/manga/AniListAuth$ViewerCallback;->onResult(Lde/telekom/epub/ui/manga/AniListAuth$ViewerResult;)V

    .line 159
    :cond_f
    return-void
.end method
