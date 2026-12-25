.class Lde/telekom/epub/ui/manga/MangaOnline$3;
.super Ljava/lang/Object;
.source "MangaOnline.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaOnline;->notifyListeners()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$copy:Ljava/util/ArrayList;

.field final synthetic val$value:Z


# direct methods
.method constructor <init>(Ljava/util/ArrayList;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 221
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaOnline$3;->val$copy:Ljava/util/ArrayList;

    iput-boolean p2, p0, Lde/telekom/epub/ui/manga/MangaOnline$3;->val$value:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 224
    # getter for: Lde/telekom/epub/ui/manga/MangaOnline;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lde/telekom/epub/ui/manga/MangaOnline;->access$100()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 225
    :try_start_5
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaOnline$3;->val$copy:Ljava/util/ArrayList;

    # getter for: Lde/telekom/epub/ui/manga/MangaOnline;->LISTENERS:Ljava/util/ArrayList;
    invoke-static {}, Lde/telekom/epub/ui/manga/MangaOnline;->access$700()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->retainAll(Ljava/util/Collection;)Z

    .line 226
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_5 .. :try_end_f} :catchall_2b

    .line 227
    const/4 v0, 0x0

    :goto_10
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaOnline$3;->val$copy:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_2a

    .line 229
    :try_start_18
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaOnline$3;->val$copy:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/manga/MangaOnline$Listener;

    iget-boolean v2, p0, Lde/telekom/epub/ui/manga/MangaOnline$3;->val$value:Z

    invoke-interface {v1, v2}, Lde/telekom/epub/ui/manga/MangaOnline$Listener;->onOnlineChanged(Z)V
    :try_end_25
    .catchall {:try_start_18 .. :try_end_25} :catchall_26

    .line 231
    goto :goto_27

    .line 230
    :catchall_26
    move-exception v1

    .line 227
    :goto_27
    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    .line 233
    :cond_2a
    return-void

    .line 226
    :catchall_2b
    move-exception v1

    :try_start_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_2b

    goto :goto_2f

    :goto_2e
    throw v1

    :goto_2f
    goto :goto_2e
.end method
