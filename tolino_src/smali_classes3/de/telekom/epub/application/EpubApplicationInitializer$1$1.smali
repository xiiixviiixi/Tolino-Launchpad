.class Lde/telekom/epub/application/EpubApplicationInitializer$1$1;
.super Ljava/lang/Object;
.source "EpubApplicationInitializer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/application/EpubApplicationInitializer$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/application/EpubApplicationInitializer$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/application/EpubApplicationInitializer$1;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lde/telekom/epub/application/EpubApplicationInitializer$1$1;->this$1:Lde/telekom/epub/application/EpubApplicationInitializer$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method disableUsbShare()V
    .locals 3

    .line 108
    iget-object v0, p0, Lde/telekom/epub/application/EpubApplicationInitializer$1$1;->this$1:Lde/telekom/epub/application/EpubApplicationInitializer$1;

    iget-object v0, v0, Lde/telekom/epub/application/EpubApplicationInitializer$1;->val$ctx:Landroid/content/Context;

    const-string v1, "storage"

    .line 109
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/storage/StorageManager;

    if-eqz v0, :cond_0

    .line 111
    new-instance v1, Lde/telekom/epub/utils/reflection/ProxyStorageManager;

    new-instance v2, Lde/telekom/epub/application/EpubApplicationInitializer$1$1$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/application/EpubApplicationInitializer$1$1$1;-><init>(Lde/telekom/epub/application/EpubApplicationInitializer$1$1;)V

    invoke-direct {v1, v0, v2}, Lde/telekom/epub/utils/reflection/ProxyStorageManager;-><init>(Landroid/os/storage/StorageManager;Lde/telekom/epub/utils/reflection/ProxyStorageEventListener;)V

    .line 121
    invoke-static {}, Lde/telekom/epub/application/EpubApplicationInitializer;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v2, "disable UMS..."

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    :try_start_0
    invoke-virtual {v1}, Lde/telekom/epub/utils/reflection/ProxyStorageManager;->disableUsbMassStorage()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 125
    invoke-static {}, Lde/telekom/epub/application/EpubApplicationInitializer;->access$000()Ljava/lang/String;

    move-result-object v1

    const-string v2, "disable UMS failed..."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public run()V
    .locals 5

    .line 134
    iget-object v0, p0, Lde/telekom/epub/application/EpubApplicationInitializer$1$1;->this$1:Lde/telekom/epub/application/EpubApplicationInitializer$1;

    iget-object v0, v0, Lde/telekom/epub/application/EpubApplicationInitializer$1;->this$0:Lde/telekom/epub/application/EpubApplicationInitializer;

    invoke-static {v0}, Lde/telekom/epub/application/EpubApplicationInitializer;->access$100(Lde/telekom/epub/application/EpubApplicationInitializer;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    const/4 v4, 0x0

    :catch_0
    :cond_0
    :goto_0
    :try_start_0
    const-string v1, "mounted"

    .line 135
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_1

    const/4 v1, 0x2

    if-ge v4, v1, :cond_1

    add-int/lit8 v4, v4, 0x1

    .line 137
    :try_start_1
    invoke-static {}, Lde/telekom/epub/application/EpubApplicationInitializer;->access$000()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "waiting for internal storage to be mounted... is:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v1, 0x1f4

    .line 138
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 140
    invoke-static {}, Lde/telekom/epub/application/Globals;->evaluateHardwareConfigProperties()V

    .line 141
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_SD_CARD_SLOT_DEVICE()Z

    move-result v1

    if-nez v1, :cond_0

    .line 142
    invoke-virtual {p0}, Lde/telekom/epub/application/EpubApplicationInitializer$1$1;->disableUsbShare()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 148
    :cond_1
    :try_start_2
    iget-object v1, p0, Lde/telekom/epub/application/EpubApplicationInitializer$1$1;->this$1:Lde/telekom/epub/application/EpubApplicationInitializer$1;

    iget-object v1, v1, Lde/telekom/epub/application/EpubApplicationInitializer$1;->this$0:Lde/telekom/epub/application/EpubApplicationInitializer;

    invoke-static {v1}, Lde/telekom/epub/application/EpubApplicationInitializer;->access$100(Lde/telekom/epub/application/EpubApplicationInitializer;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 149
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method
