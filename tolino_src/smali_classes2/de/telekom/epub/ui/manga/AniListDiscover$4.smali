.class Lde/telekom/epub/ui/manga/AniListDiscover$4;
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

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$q:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/ui/manga/AniListDiscover$SuggestCallback;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 85
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListDiscover$4;->val$key:Ljava/lang/String;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/AniListDiscover$4;->val$q:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/ui/manga/AniListDiscover$4;->val$cb:Lde/telekom/epub/ui/manga/AniListDiscover$SuggestCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 88
    nop

    .line 89
    # getter for: Lde/telekom/epub/ui/manga/AniListDiscover;->SUGGEST_CACHE:Ljava/util/HashMap;
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListDiscover;->access$000()Ljava/util/HashMap;

    move-result-object v0

    monitor-enter v0

    .line 90
    :try_start_6
    # getter for: Lde/telekom/epub/ui/manga/AniListDiscover;->SUGGEST_CACHE:Ljava/util/HashMap;
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListDiscover;->access$000()Ljava/util/HashMap;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/AniListDiscover$4;->val$key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 91
    if-eqz v1, :cond_1a

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v1, v2

    .line 92
    :cond_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_6 .. :try_end_1b} :catchall_82

    .line 93
    if-nez v1, :cond_7a

    .line 94
    nop

    .line 96
    :try_start_1e
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListDiscover$4;->val$q:Ljava/lang/String;

    const/16 v1, 0xa

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/AniListClient;->suggest(Ljava/lang/String;I)Ljava/util/ArrayList;

    move-result-object v0
    :try_end_26
    .catch Lde/telekom/epub/ui/manga/AniListClient$AniListException; {:try_start_1e .. :try_end_26} :catch_29

    .line 97
    nop

    .line 101
    const/4 v1, 0x1

    goto :goto_4c

    .line 98
    :catch_29
    move-exception v0

    .line 99
    const-string v1, "TOLINO_ANILIST"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "suggest failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 102
    :goto_4c
    if-eqz v1, :cond_79

    .line 103
    # getter for: Lde/telekom/epub/ui/manga/AniListDiscover;->SUGGEST_CACHE:Ljava/util/HashMap;
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListDiscover;->access$000()Ljava/util/HashMap;

    move-result-object v1

    monitor-enter v1

    .line 104
    :try_start_53
    # getter for: Lde/telekom/epub/ui/manga/AniListDiscover;->SUGGEST_CACHE:Ljava/util/HashMap;
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListDiscover;->access$000()Ljava/util/HashMap;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    move-result v2

    const/16 v3, 0x64

    if-le v2, v3, :cond_66

    # getter for: Lde/telekom/epub/ui/manga/AniListDiscover;->SUGGEST_CACHE:Ljava/util/HashMap;
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListDiscover;->access$000()Ljava/util/HashMap;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/HashMap;->clear()V

    .line 105
    :cond_66
    # getter for: Lde/telekom/epub/ui/manga/AniListDiscover;->SUGGEST_CACHE:Ljava/util/HashMap;
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListDiscover;->access$000()Ljava/util/HashMap;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/manga/AniListDiscover$4;->val$key:Ljava/lang/String;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    monitor-exit v1

    goto :goto_79

    :catchall_76
    move-exception v0

    monitor-exit v1
    :try_end_78
    .catchall {:try_start_53 .. :try_end_78} :catchall_76

    throw v0

    .line 109
    :cond_79
    :goto_79
    move-object v1, v0

    :cond_7a
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListDiscover$4;->val$cb:Lde/telekom/epub/ui/manga/AniListDiscover$SuggestCallback;

    if-eqz v0, :cond_81

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/manga/AniListDiscover$SuggestCallback;->onResult(Ljava/util/ArrayList;)V

    .line 110
    :cond_81
    return-void

    .line 92
    :catchall_82
    move-exception v1

    :try_start_83
    monitor-exit v0
    :try_end_84
    .catchall {:try_start_83 .. :try_end_84} :catchall_82

    throw v1
.end method
