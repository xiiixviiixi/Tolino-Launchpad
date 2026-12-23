.class Lde/telekom/epub/ui/activities/NativeReaderPreloader$1;
.super Ljava/lang/Object;
.source "NativeReaderPreloader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderPreloader;->scheduleWarm(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 93
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderPreloader$1;->val$app:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 97
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderPreloader$1;->val$app:Landroid/content/Context;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderPreloader;->ensureEngine(Landroid/content/Context;II)Lde/telekom/epub/ui/activities/NativeEpubEngine;
    invoke-static {v1, v0, v0}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->access$000(Landroid/content/Context;II)Lde/telekom/epub/ui/activities/NativeEpubEngine;
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_13

    .line 101
    # getter for: Lde/telekom/epub/ui/activities/NativeReaderPreloader;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->access$100()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 102
    :try_start_b
    # setter for: Lde/telekom/epub/ui/activities/NativeReaderPreloader;->warmScheduled:Z
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->access$202(Z)Z

    .line 103
    monitor-exit v1

    .line 104
    :goto_f
    goto :goto_25

    .line 103
    :catchall_10
    move-exception v0

    monitor-exit v1
    :try_end_12
    .catchall {:try_start_b .. :try_end_12} :catchall_10

    throw v0

    .line 98
    :catchall_13
    move-exception v1

    .line 99
    :try_start_14
    const-string v2, "TOLINO_NATIVE"

    const-string v3, "warm failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1b
    .catchall {:try_start_14 .. :try_end_1b} :catchall_29

    .line 101
    # getter for: Lde/telekom/epub/ui/activities/NativeReaderPreloader;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->access$100()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 102
    :try_start_20
    # setter for: Lde/telekom/epub/ui/activities/NativeReaderPreloader;->warmScheduled:Z
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->access$202(Z)Z

    .line 103
    monitor-exit v1

    goto :goto_f

    .line 105
    :goto_25
    return-void

    .line 103
    :catchall_26
    move-exception v0

    monitor-exit v1
    :try_end_28
    .catchall {:try_start_20 .. :try_end_28} :catchall_26

    throw v0

    .line 101
    :catchall_29
    move-exception v1

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderPreloader;->LOCK:Ljava/lang/Object;
    invoke-static {}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->access$100()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 102
    :try_start_2f
    # setter for: Lde/telekom/epub/ui/activities/NativeReaderPreloader;->warmScheduled:Z
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderPreloader;->access$202(Z)Z

    .line 103
    monitor-exit v2
    :try_end_33
    .catchall {:try_start_2f .. :try_end_33} :catchall_34

    .line 104
    throw v1

    .line 103
    :catchall_34
    move-exception v0

    :try_start_35
    monitor-exit v2
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_34

    goto :goto_38

    :goto_37
    throw v0

    :goto_38
    goto :goto_37
.end method
