.class Lde/telekom/epub/ui/activities/DictionaryDownloader$1;
.super Ljava/lang/Object;
.source "DictionaryDownloader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/DictionaryDownloader;->download(Landroid/content/Context;Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;Lde/telekom/epub/ui/activities/DictionaryDownloader$Listener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$h:Landroid/os/Handler;

.field final synthetic val$item:Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

.field final synthetic val$listener:Lde/telekom/epub/ui/activities/DictionaryDownloader$Listener;


# direct methods
.method constructor <init>(Landroid/content/Context;Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;Landroid/os/Handler;Lde/telekom/epub/ui/activities/DictionaryDownloader$Listener;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 87
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1;->val$app:Landroid/content/Context;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1;->val$item:Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1;->val$h:Landroid/os/Handler;

    iput-object p4, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1;->val$listener:Lde/telekom/epub/ui/activities/DictionaryDownloader$Listener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 89
    const-string v0, "TOLINO_NATIVE"

    .line 92
    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1;->val$app:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "dict-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1;->val$item:Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

    iget-object v5, v5, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;->id:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".tar.gz.part"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 93
    iget-object v3, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1;->val$item:Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

    new-instance v4, Lde/telekom/epub/ui/activities/DictionaryDownloader$1$1;

    invoke-direct {v4, p0}, Lde/telekom/epub/ui/activities/DictionaryDownloader$1$1;-><init>(Lde/telekom/epub/ui/activities/DictionaryDownloader$1;)V

    # invokes: Lde/telekom/epub/ui/activities/DictionaryDownloader;->downloadToFile(Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;Ljava/io/File;Lde/telekom/epub/ui/activities/DictionaryDownloader$Listener;)V
    invoke-static {v3, v2, v4}, Lde/telekom/epub/ui/activities/DictionaryDownloader;->access$000(Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;Ljava/io/File;Lde/telekom/epub/ui/activities/DictionaryDownloader$Listener;)V

    .line 102
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V
    :try_end_3a
    .catchall {:try_start_3 .. :try_end_3a} :catchall_81

    .line 104
    :try_start_3a
    iget-object v4, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1;->val$item:Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

    # invokes: Lde/telekom/epub/ui/activities/DictionaryDownloader;->installTarGz(Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;Ljava/io/File;Ljava/util/List;)V
    invoke-static {v4, v2, v3}, Lde/telekom/epub/ui/activities/DictionaryDownloader;->access$100(Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;Ljava/io/File;Ljava/util/List;)V
    :try_end_3f
    .catchall {:try_start_3a .. :try_end_3f} :catchall_64

    .line 105
    nop

    .line 106
    const/4 v4, 0x1

    :try_start_41
    const-string v5, "installed"

    .line 107
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "dictionary downloaded id="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1;->val$item:Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

    iget-object v7, v7, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;->id:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5d
    .catchall {:try_start_41 .. :try_end_5d} :catchall_62

    .line 112
    :try_start_5d
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_60
    .catchall {:try_start_5d .. :try_end_60} :catchall_7f

    .line 113
    nop

    .line 117
    goto :goto_ac

    .line 108
    :catchall_62
    move-exception v5

    goto :goto_66

    :catchall_64
    move-exception v5

    const/4 v4, 0x0

    .line 109
    :goto_66
    nop

    :goto_67
    :try_start_67
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    if-ge v1, v6, :cond_79

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_67

    .line 110
    :cond_79
    throw v5
    :try_end_7a
    .catchall {:try_start_67 .. :try_end_7a} :catchall_7a

    .line 112
    :catchall_7a
    move-exception v1

    :try_start_7b
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 113
    throw v1
    :try_end_7f
    .catchall {:try_start_7b .. :try_end_7f} :catchall_7f

    .line 114
    :catchall_7f
    move-exception v1

    goto :goto_84

    :catchall_81
    move-exception v2

    move-object v1, v2

    const/4 v4, 0x0

    .line 115
    :goto_84
    # invokes: Lde/telekom/epub/ui/activities/DictionaryDownloader;->friendly(Ljava/lang/Throwable;)Ljava/lang/String;
    invoke-static {v1}, Lde/telekom/epub/ui/activities/DictionaryDownloader;->access$200(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v5

    .line 116
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dictionary download failed id="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1;->val$item:Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/DictionaryDownloader$Item;->id:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " err="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    :goto_ac
    nop

    .line 119
    nop

    .line 120
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DictionaryDownloader$1;->val$h:Landroid/os/Handler;

    new-instance v1, Lde/telekom/epub/ui/activities/DictionaryDownloader$1$2;

    invoke-direct {v1, p0, v4, v5}, Lde/telekom/epub/ui/activities/DictionaryDownloader$1$2;-><init>(Lde/telekom/epub/ui/activities/DictionaryDownloader$1;ZLjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 123
    return-void
.end method
