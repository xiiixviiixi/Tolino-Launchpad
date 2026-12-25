.class Lde/telekom/epub/ui/manga/MangaOnline$2;
.super Ljava/lang/Object;
.source "MangaOnline.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaOnline;->startProbe()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 176
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaOnline$2;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 179
    nop

    .line 180
    nop

    .line 182
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_5
    new-instance v3, Ljava/net/Socket;

    invoke-direct {v3}, Ljava/net/Socket;-><init>()V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_25

    .line 183
    :try_start_a
    new-instance v2, Ljava/net/InetSocketAddress;

    const-string v4, "graphql.anilist.co"

    const/16 v5, 0x1bb

    invoke-direct {v2, v4, v5}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v4, 0xbb8

    invoke-virtual {v3, v2, v4}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V
    :try_end_18
    .catchall {:try_start_a .. :try_end_18} :catchall_22

    .line 185
    nop

    .line 188
    nop

    .line 190
    :try_start_1a
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_1d
    .catchall {:try_start_1a .. :try_end_1d} :catchall_1e

    .line 192
    :goto_1d
    goto :goto_20

    .line 191
    :catchall_1e
    move-exception v2

    goto :goto_1d

    .line 195
    :goto_20
    const/4 v2, 0x1

    goto :goto_2f

    .line 186
    :catchall_22
    move-exception v2

    move-object v2, v3

    goto :goto_26

    :catchall_25
    move-exception v3

    .line 188
    :goto_26
    if-eqz v2, :cond_2e

    .line 190
    :try_start_28
    invoke-virtual {v2}, Ljava/net/Socket;->close()V
    :try_end_2b
    .catchall {:try_start_28 .. :try_end_2b} :catchall_2c

    .line 192
    :goto_2b
    goto :goto_2e

    .line 191
    :catchall_2c
    move-exception v2

    goto :goto_2b

    .line 195
    :cond_2e
    :goto_2e
    const/4 v2, 0x0

    :goto_2f
    iget-object v3, p0, Lde/telekom/epub/ui/manga/MangaOnline$2;->val$context:Landroid/content/Context;

    invoke-static {v3}, Lde/telekom/epub/ui/manga/MangaOnline;->isNetworkConnected(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_3b

    if-eqz v2, :cond_3b

    const/4 v2, 0x1

    goto :goto_3c

    :cond_3b
    const/4 v2, 0x0

    .line 196
    :goto_3c
    nop

    .line 197
    # getter for: Lde/telekom/epub/ui/manga/MangaOnline;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lde/telekom/epub/ui/manga/MangaOnline;->access$100()Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    .line 198
    :try_start_42
    # setter for: Lde/telekom/epub/ui/manga/MangaOnline;->probing:Z
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaOnline;->access$202(Z)Z

    .line 199
    # setter for: Lde/telekom/epub/ui/manga/MangaOnline;->lastProbeOnline:Z
    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaOnline;->access$302(Z)Z

    .line 200
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    # setter for: Lde/telekom/epub/ui/manga/MangaOnline;->lastProbeAt:J
    invoke-static {v4, v5}, Lde/telekom/epub/ui/manga/MangaOnline;->access$402(J)J

    .line 201
    # getter for: Lde/telekom/epub/ui/manga/MangaOnline;->onlineState:Ljava/lang/Boolean;
    invoke-static {}, Lde/telekom/epub/ui/manga/MangaOnline;->access$500()Ljava/lang/Boolean;

    move-result-object v4

    if-eqz v4, :cond_62

    # getter for: Lde/telekom/epub/ui/manga/MangaOnline;->onlineState:Ljava/lang/Boolean;
    invoke-static {}, Lde/telekom/epub/ui/manga/MangaOnline;->access$500()Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eq v4, v2, :cond_60

    goto :goto_62

    :cond_60
    const/4 v0, 0x0

    goto :goto_6a

    .line 202
    :cond_62
    :goto_62
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    # setter for: Lde/telekom/epub/ui/manga/MangaOnline;->onlineState:Ljava/lang/Boolean;
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaOnline;->access$502(Ljava/lang/Boolean;)Ljava/lang/Boolean;

    .line 203
    nop

    .line 205
    :goto_6a
    monitor-exit v3
    :try_end_6b
    .catchall {:try_start_42 .. :try_end_6b} :catchall_71

    .line 206
    if-eqz v0, :cond_70

    # invokes: Lde/telekom/epub/ui/manga/MangaOnline;->notifyListeners()V
    invoke-static {}, Lde/telekom/epub/ui/manga/MangaOnline;->access$600()V

    .line 207
    :cond_70
    return-void

    .line 205
    :catchall_71
    move-exception v0

    :try_start_72
    monitor-exit v3
    :try_end_73
    .catchall {:try_start_72 .. :try_end_73} :catchall_71

    goto :goto_75

    :goto_74
    throw v0

    :goto_75
    goto :goto_74
.end method
