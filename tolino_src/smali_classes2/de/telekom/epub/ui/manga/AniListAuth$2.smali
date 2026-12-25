.class Lde/telekom/epub/ui/manga/AniListAuth$2;
.super Ljava/lang/Object;
.source "AniListAuth.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/AniListAuth;->postError(Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$listener:Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;

.field final synthetic val$message:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 225
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListAuth$2;->val$listener:Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/AniListAuth$2;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 228
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListAuth$2;->val$listener:Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;

    if-eqz v0, :cond_9

    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListAuth$2;->val$message:Ljava/lang/String;

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/manga/AniListAuth$LoginListener;->onError(Ljava/lang/String;)V

    .line 229
    :cond_9
    return-void
.end method
