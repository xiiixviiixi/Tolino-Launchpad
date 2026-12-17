.class public final Lde/telekom/epub/business/HttpTransferManager;
.super Ljava/lang/Object;
.source "HttpTransferManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/HttpTransferManager$QueueEntry;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000R\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u00020\u0001:\u0001\u001cB\u0005\u00a2\u0006\u0002\u0010\u0002J&\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0015J\u0006\u0010\u0016\u001a\u00020\u0017J\"\u0010\u0018\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u001b\u001a\u00020\u0011H\u0002R\u0016\u0010\u0003\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00050\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000b\u00a8\u0006\u001d"
    }
    d2 = {
        "Lde/telekom/epub/business/HttpTransferManager;",
        "",
        "()V",
        "currentJob",
        "Ljava/util/concurrent/atomic/AtomicReference;",
        "Lde/telekom/epub/business/HttpTransferManager$QueueEntry;",
        "queue",
        "Ljava/util/concurrent/ArrayBlockingQueue;",
        "thread",
        "Ljava/lang/Thread;",
        "getThread",
        "()Ljava/lang/Thread;",
        "addDownload",
        "Lde/telekom/epub/business/HttpTransferHandle;",
        "url",
        "",
        "outputPath",
        "Ljava/io/File;",
        "headers",
        "Lokhttp3/Headers;",
        "priority",
        "",
        "cancelNonPriority",
        "",
        "findEntry",
        "type",
        "Lde/telekom/epub/business/TransferType;",
        "path",
        "QueueEntry",
        "ePub_V200_eInk_api19Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field private final currentJob:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lde/telekom/epub/business/HttpTransferManager$QueueEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final queue:Ljava/util/concurrent/ArrayBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ArrayBlockingQueue<",
            "Lde/telekom/epub/business/HttpTransferManager$QueueEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final thread:Ljava/lang/Thread;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 181
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 195
    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    const/16 v1, 0x800

    invoke-direct {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lde/telekom/epub/business/HttpTransferManager;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 196
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lde/telekom/epub/business/HttpTransferManager;->currentJob:Ljava/util/concurrent/atomic/AtomicReference;

    .line 198
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/business/-$$Lambda$HttpTransferManager$mM4NDHx-sGWCFs-Cj0Tb3JrCAYg;

    invoke-direct {v1, p0}, Lde/telekom/epub/business/-$$Lambda$HttpTransferManager$mM4NDHx-sGWCFs-Cj0Tb3JrCAYg;-><init>(Lde/telekom/epub/business/HttpTransferManager;)V

    .line 223
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v2

    invoke-interface {v2}, Lkotlin/reflect/KClass;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    .line 198
    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Lde/telekom/epub/business/HttpTransferManager;->thread:Ljava/lang/Thread;

    .line 226
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private final findEntry(Lde/telekom/epub/business/TransferType;Ljava/lang/String;Ljava/io/File;)Lde/telekom/epub/business/HttpTransferManager$QueueEntry;
    .locals 4

    .line 250
    iget-object v0, p0, Lde/telekom/epub/business/HttpTransferManager;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    monitor-enter v0

    .line 251
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/business/HttpTransferManager;->currentJob:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;

    if-eqz v1, :cond_0

    .line 252
    invoke-virtual {v1, p1, p2, p3}, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->isSame(Lde/telekom/epub/business/TransferType;Ljava/lang/String;Ljava/io/File;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    .line 253
    monitor-exit v0

    return-object v1

    .line 256
    :cond_0
    :try_start_1
    iget-object v1, p0, Lde/telekom/epub/business/HttpTransferManager;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/ArrayBlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;

    .line 257
    invoke-virtual {v2, p1, p2, p3}, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->isSame(Lde/telekom/epub/business/TransferType;Ljava/lang/String;Ljava/io/File;)Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_1

    .line 258
    monitor-exit v0

    return-object v2

    .line 261
    :cond_2
    :try_start_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 250
    monitor-exit v0

    const/4 p1, 0x0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit v0

    goto :goto_1

    :goto_0
    throw p1

    :goto_1
    goto :goto_0
.end method

.method public static synthetic lambda$mM4NDHx-sGWCFs-Cj0Tb3JrCAYg(Lde/telekom/epub/business/HttpTransferManager;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/HttpTransferManager;->thread$lambda-0(Lde/telekom/epub/business/HttpTransferManager;)V

    return-void
.end method

.method private static final thread$lambda-0(Lde/telekom/epub/business/HttpTransferManager;)V
    .locals 4

    const-string/jumbo v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 200
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/business/HttpTransferManager;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;

    .line 201
    iget-object v1, p0, Lde/telekom/epub/business/HttpTransferManager;->currentJob:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    const/4 v1, 0x0

    .line 205
    :try_start_0
    invoke-virtual {v0}, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->getJob()Lde/telekom/epub/business/Job;

    move-result-object v2

    invoke-interface {v2}, Lde/telekom/epub/business/Job;->execute()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v2

    goto :goto_2

    :catch_0
    move-exception v2

    .line 207
    :try_start_1
    invoke-virtual {v0}, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->getJob()Lde/telekom/epub/business/Job;

    move-result-object v3

    invoke-interface {v3}, Lde/telekom/epub/business/Job;->isAborted()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 212
    :goto_1
    invoke-virtual {v0}, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->getJob()Lde/telekom/epub/business/Job;

    move-result-object v2

    invoke-interface {v2}, Lde/telekom/epub/business/Job;->isAborted()Z

    move-result v2

    if-nez v2, :cond_0

    .line 216
    invoke-virtual {v0}, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->getJob()Lde/telekom/epub/business/Job;

    move-result-object v2

    invoke-interface {v2}, Lde/telekom/epub/business/Job;->progress()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v2

    invoke-virtual {v2}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->onComplete()V

    goto :goto_3

    .line 213
    :cond_0
    new-instance v2, Lde/telekom/epub/business/TransferAborted;

    invoke-direct {v2}, Lde/telekom/epub/business/TransferAborted;-><init>()V

    throw v2

    .line 208
    :cond_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 218
    :goto_2
    :try_start_2
    invoke-virtual {v0}, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->getJob()Lde/telekom/epub/business/Job;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/business/Job;->progress()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v0

    invoke-virtual {v0, v2}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->onError(Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 220
    :goto_3
    iget-object v0, p0, Lde/telekom/epub/business/HttpTransferManager;->currentJob:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    goto :goto_0

    :catchall_1
    move-exception v0

    iget-object p0, p0, Lde/telekom/epub/business/HttpTransferManager;->currentJob:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {p0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    goto :goto_5

    :goto_4
    throw v0

    :goto_5
    goto :goto_4
.end method


# virtual methods
.method public final addDownload(Ljava/lang/String;Ljava/io/File;Lokhttp3/Headers;Z)Lde/telekom/epub/business/HttpTransferHandle;
    .locals 8

    const-string/jumbo v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "outputPath"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "headers"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 282
    sget-object v0, Lde/telekom/epub/business/TransferType;->Download:Lde/telekom/epub/business/TransferType;

    invoke-direct {p0, v0, p1, p2}, Lde/telekom/epub/business/HttpTransferManager;->findEntry(Lde/telekom/epub/business/TransferType;Ljava/lang/String;Ljava/io/File;)Lde/telekom/epub/business/HttpTransferManager$QueueEntry;

    move-result-object v0

    if-eqz v0, :cond_1

    if-eqz p4, :cond_0

    const/4 p1, 0x1

    .line 285
    invoke-virtual {v0, p1}, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->setPriority(Z)V

    .line 288
    :cond_0
    invoke-virtual {v0}, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->getHandle()Lde/telekom/epub/business/HttpTransferHandle;

    move-result-object p1

    return-object p1

    .line 291
    :cond_1
    new-instance v0, Lde/telekom/epub/business/DownloadJob;

    invoke-direct {v0, p1, p2, p3}, Lde/telekom/epub/business/DownloadJob;-><init>(Ljava/lang/String;Ljava/io/File;Lokhttp3/Headers;)V

    .line 292
    new-instance p3, Lde/telekom/epub/business/HttpTransferHandle;

    move-object v2, v0

    check-cast v2, Lde/telekom/epub/business/Job;

    invoke-direct {p3, v2}, Lde/telekom/epub/business/HttpTransferHandle;-><init>(Lde/telekom/epub/business/Job;)V

    .line 293
    new-instance v0, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;

    sget-object v3, Lde/telekom/epub/business/TransferType;->Download:Lde/telekom/epub/business/TransferType;

    move-object v1, v0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move v7, p4

    invoke-direct/range {v1 .. v7}, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;-><init>(Lde/telekom/epub/business/Job;Lde/telekom/epub/business/TransferType;Ljava/lang/String;Ljava/io/File;Lde/telekom/epub/business/HttpTransferHandle;Z)V

    .line 295
    iget-object p1, p0, Lde/telekom/epub/business/HttpTransferManager;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ArrayBlockingQueue;->add(Ljava/lang/Object;)Z

    return-object p3
.end method

.method public final cancelNonPriority()V
    .locals 4

    .line 235
    iget-object v0, p0, Lde/telekom/epub/business/HttpTransferManager;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    monitor-enter v0

    .line 236
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/business/HttpTransferManager;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/ArrayBlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;

    .line 237
    invoke-virtual {v2}, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->getPriority()Z

    move-result v3

    if-nez v3, :cond_0

    .line 238
    invoke-virtual {v2}, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->getJob()Lde/telekom/epub/business/Job;

    move-result-object v2

    invoke-interface {v2}, Lde/telekom/epub/business/Job;->abort()V

    goto :goto_0

    .line 242
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/business/HttpTransferManager;->currentJob:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;

    if-eqz v1, :cond_2

    .line 243
    invoke-virtual {v1}, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->getPriority()Z

    move-result v2

    if-nez v2, :cond_2

    .line 244
    invoke-virtual {v1}, Lde/telekom/epub/business/HttpTransferManager$QueueEntry;->getJob()Lde/telekom/epub/business/Job;

    move-result-object v1

    invoke-interface {v1}, Lde/telekom/epub/business/Job;->abort()V

    .line 246
    :cond_2
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 235
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method

.method public final getThread()Ljava/lang/Thread;
    .locals 1

    .line 198
    iget-object v0, p0, Lde/telekom/epub/business/HttpTransferManager;->thread:Ljava/lang/Thread;

    return-object v0
.end method
