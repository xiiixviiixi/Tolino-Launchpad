.class Lde/telekom/epub/ui/manga/AniListSync$2;
.super Ljava/lang/Object;
.source "AniListSync.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/AniListSync;->fetchMetadataAsync(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;ZLde/telekom/epub/ui/manga/AniListSync$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Lde/telekom/epub/ui/manga/AniListSync$Callback;

.field final synthetic val$cleanTitle:Ljava/lang/String;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$dir:Ljava/io/File;

.field final synthetic val$force:Z

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;ZLjava/lang/String;Lde/telekom/epub/ui/manga/AniListSync$Callback;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 103
    iput-object p1, p0, Lde/telekom/epub/ui/manga/AniListSync$2;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lde/telekom/epub/ui/manga/AniListSync$2;->val$dir:Ljava/io/File;

    iput-object p3, p0, Lde/telekom/epub/ui/manga/AniListSync$2;->val$cleanTitle:Ljava/lang/String;

    iput-boolean p4, p0, Lde/telekom/epub/ui/manga/AniListSync$2;->val$force:Z

    iput-object p5, p0, Lde/telekom/epub/ui/manga/AniListSync$2;->val$key:Ljava/lang/String;

    iput-object p6, p0, Lde/telekom/epub/ui/manga/AniListSync$2;->val$cb:Lde/telekom/epub/ui/manga/AniListSync$Callback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 106
    nop

    .line 108
    :try_start_1
    iget-object v0, p0, Lde/telekom/epub/ui/manga/AniListSync$2;->val$context:Landroid/content/Context;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListSync$2;->val$dir:Ljava/io/File;

    iget-object v2, p0, Lde/telekom/epub/ui/manga/AniListSync$2;->val$cleanTitle:Ljava/lang/String;

    iget-boolean v3, p0, Lde/telekom/epub/ui/manga/AniListSync$2;->val$force:Z

    # invokes: Lde/telekom/epub/ui/manga/AniListSync;->fetchMetadataBlocking(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Z)Z
    invoke-static {v0, v1, v2, v3}, Lde/telekom/epub/ui/manga/AniListSync;->access$000(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Z)Z

    move-result v0
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_20

    .line 112
    # getter for: Lde/telekom/epub/ui/manga/AniListSync;->IN_FLIGHT:Ljava/util/HashSet;
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListSync;->access$100()Ljava/util/HashSet;

    move-result-object v1

    monitor-enter v1

    .line 113
    :try_start_12
    # getter for: Lde/telekom/epub/ui/manga/AniListSync;->IN_FLIGHT:Ljava/util/HashSet;
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListSync;->access$100()Ljava/util/HashSet;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/manga/AniListSync$2;->val$key:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 114
    monitor-exit v1

    .line 115
    goto :goto_49

    .line 114
    :catchall_1d
    move-exception v0

    monitor-exit v1
    :try_end_1f
    .catchall {:try_start_12 .. :try_end_1f} :catchall_1d

    throw v0

    .line 109
    :catchall_20
    move-exception v0

    .line 110
    :try_start_21
    const-string v1, "TOLINO_ANILIST"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "metadata fetch failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_39
    .catchall {:try_start_21 .. :try_end_39} :catchall_57

    .line 112
    # getter for: Lde/telekom/epub/ui/manga/AniListSync;->IN_FLIGHT:Ljava/util/HashSet;
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListSync;->access$100()Ljava/util/HashSet;

    move-result-object v0

    monitor-enter v0

    .line 113
    :try_start_3e
    # getter for: Lde/telekom/epub/ui/manga/AniListSync;->IN_FLIGHT:Ljava/util/HashSet;
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListSync;->access$100()Ljava/util/HashSet;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/manga/AniListSync$2;->val$key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 114
    monitor-exit v0
    :try_end_48
    .catchall {:try_start_3e .. :try_end_48} :catchall_54

    .line 115
    const/4 v0, 0x0

    .line 116
    :goto_49
    nop

    .line 117
    iget-object v1, p0, Lde/telekom/epub/ui/manga/AniListSync$2;->val$cb:Lde/telekom/epub/ui/manga/AniListSync$Callback;

    if-eqz v1, :cond_53

    .line 119
    :try_start_4e
    invoke-interface {v1, v0}, Lde/telekom/epub/ui/manga/AniListSync$Callback;->onDone(Z)V
    :try_end_51
    .catchall {:try_start_4e .. :try_end_51} :catchall_52

    .line 121
    goto :goto_53

    .line 120
    :catchall_52
    move-exception v0

    .line 123
    :cond_53
    :goto_53
    return-void

    .line 114
    :catchall_54
    move-exception v1

    :try_start_55
    monitor-exit v0
    :try_end_56
    .catchall {:try_start_55 .. :try_end_56} :catchall_54

    throw v1

    .line 112
    :catchall_57
    move-exception v0

    # getter for: Lde/telekom/epub/ui/manga/AniListSync;->IN_FLIGHT:Ljava/util/HashSet;
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListSync;->access$100()Ljava/util/HashSet;

    move-result-object v1

    monitor-enter v1

    .line 113
    :try_start_5d
    # getter for: Lde/telekom/epub/ui/manga/AniListSync;->IN_FLIGHT:Ljava/util/HashSet;
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListSync;->access$100()Ljava/util/HashSet;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/manga/AniListSync$2;->val$key:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 114
    monitor-exit v1
    :try_end_67
    .catchall {:try_start_5d .. :try_end_67} :catchall_68

    .line 115
    throw v0

    .line 114
    :catchall_68
    move-exception v0

    :try_start_69
    monitor-exit v1
    :try_end_6a
    .catchall {:try_start_69 .. :try_end_6a} :catchall_68

    throw v0
.end method
