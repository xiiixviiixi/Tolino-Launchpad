.class Lde/telekom/epub/ui/hardcover/HardcoverSync$1;
.super Ljava/lang/Object;
.source "HardcoverSync.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/hardcover/HardcoverSync;->runAsync(Landroid/content/Context;Lde/telekom/epub/ui/hardcover/HardcoverSync$Listener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$listener:Lde/telekom/epub/ui/hardcover/HardcoverSync$Listener;

.field final synthetic val$main:Landroid/os/Handler;


# direct methods
.method constructor <init>(Landroid/content/Context;Lde/telekom/epub/ui/hardcover/HardcoverSync$Listener;Landroid/os/Handler;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 70
    iput-object p1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSync$1;->val$app:Landroid/content/Context;

    iput-object p2, p0, Lde/telekom/epub/ui/hardcover/HardcoverSync$1;->val$listener:Lde/telekom/epub/ui/hardcover/HardcoverSync$Listener;

    iput-object p3, p0, Lde/telekom/epub/ui/hardcover/HardcoverSync$1;->val$main:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 75
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/hardcover/HardcoverSync$1;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lde/telekom/epub/ui/hardcover/HardcoverSync;->runBlocking(Landroid/content/Context;)Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    .line 81
    goto :goto_4e

    .line 76
    :catchall_7
    move-exception v0

    .line 77
    new-instance v1, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;

    invoke-direct {v1}, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;-><init>()V

    .line 78
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_18

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1c

    :cond_18
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    :goto_1c
    iput-object v2, v1, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->error:Ljava/lang/String;

    .line 79
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Sync failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v1, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->error:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;->summary:Ljava/lang/String;

    .line 80
    const-string v2, "TOLINO_HARDCOVER"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "sync crashed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v0, v1

    .line 82
    :goto_4e
    # getter for: Lde/telekom/epub/ui/hardcover/HardcoverSync;->RUN_LOCK:Ljava/lang/Object;
    invoke-static {}, Lde/telekom/epub/ui/hardcover/HardcoverSync;->access$000()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 83
    const/4 v2, 0x0

    :try_start_54
    # setter for: Lde/telekom/epub/ui/hardcover/HardcoverSync;->running:Z
    invoke-static {v2}, Lde/telekom/epub/ui/hardcover/HardcoverSync;->access$102(Z)Z

    .line 84
    monitor-exit v1
    :try_end_58
    .catchall {:try_start_54 .. :try_end_58} :catchall_68

    .line 85
    nop

    .line 86
    iget-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSync$1;->val$listener:Lde/telekom/epub/ui/hardcover/HardcoverSync$Listener;

    if-eqz v1, :cond_67

    .line 87
    iget-object v1, p0, Lde/telekom/epub/ui/hardcover/HardcoverSync$1;->val$main:Landroid/os/Handler;

    new-instance v2, Lde/telekom/epub/ui/hardcover/HardcoverSync$1$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/hardcover/HardcoverSync$1$1;-><init>(Lde/telekom/epub/ui/hardcover/HardcoverSync$1;Lde/telekom/epub/ui/hardcover/HardcoverSync$Result;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 97
    :cond_67
    return-void

    .line 84
    :catchall_68
    move-exception v0

    :try_start_69
    monitor-exit v1
    :try_end_6a
    .catchall {:try_start_69 .. :try_end_6a} :catchall_68

    throw v0
.end method
