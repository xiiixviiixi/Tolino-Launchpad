.class Lde/telekom/epub/ui/manga/AniListDiscover$3;
.super Ljava/lang/Object;
.source "AniListDiscover.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/AniListDiscover;->suggestAsync(Ljava/lang/String;Lde/telekom/epub/ui/manga/AniListDiscover$SuggestCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Lde/telekom/epub/ui/manga/AniListDiscover$SuggestCallback;

.field final synthetic val$empty:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/AniListDiscover$SuggestCallback;Ljava/util/ArrayList;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 76
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListDiscover$3;->val$cb:Lde/telekom/epub/ui/manga/AniListDiscover$SuggestCallback;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/AniListDiscover$3;->val$empty:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 79
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListDiscover$3;->val$cb:Lde/telekom/epub/ui/manga/AniListDiscover$SuggestCallback;

    if-eqz v0, :cond_9

    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListDiscover$3;->val$empty:Ljava/util/ArrayList;

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/manga/AniListDiscover$SuggestCallback;->onResult(Ljava/util/ArrayList;)V

    .line 80
    :cond_9
    return-void
.end method
