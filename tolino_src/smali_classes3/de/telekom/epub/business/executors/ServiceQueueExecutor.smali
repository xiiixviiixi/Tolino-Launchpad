.class public final Lde/telekom/epub/business/executors/ServiceQueueExecutor;
.super Ljava/lang/Object;
.source "ServiceQueueExecutor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/executors/ServiceQueueExecutor$PriotizedThreadFactory;,
        Lde/telekom/epub/business/executors/ServiceQueueExecutor$CommandCallable;,
        Lde/telekom/epub/business/executors/ServiceQueueExecutor$CleanThread;
    }
.end annotation


# instance fields
.field private cleanThread:Lde/telekom/epub/business/executors/ServiceQueueExecutor$CleanThread;

.field private completionService:Ljava/util/concurrent/ExecutorCompletionService;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ExecutorCompletionService<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(I)V
    .locals 1

    const/4 v0, -0x1

    .line 119
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/business/executors/ServiceQueueExecutor;-><init>(II)V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 9

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 108
    iput-object v0, p0, Lde/telekom/epub/business/executors/ServiceQueueExecutor;->completionService:Ljava/util/concurrent/ExecutorCompletionService;

    const/4 v1, -0x1

    if-ne p1, v1, :cond_0

    .line 136
    new-instance p1, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {p1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    move-object v8, p1

    goto :goto_0

    .line 138
    :cond_0
    new-instance v1, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v1, p1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    move-object v8, v1

    .line 141
    :goto_0
    new-instance p1, Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v3, 0x1

    const-wide/16 v5, 0x0

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    move-object v2, p1

    move v4, p2

    invoke-direct/range {v2 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    .line 144
    new-instance p2, Ljava/util/concurrent/ThreadPoolExecutor$DiscardOldestPolicy;

    invoke-direct {p2}, Ljava/util/concurrent/ThreadPoolExecutor$DiscardOldestPolicy;-><init>()V

    invoke-virtual {p1, p2}, Ljava/util/concurrent/ThreadPoolExecutor;->setRejectedExecutionHandler(Ljava/util/concurrent/RejectedExecutionHandler;)V

    .line 145
    new-instance p2, Lde/telekom/epub/business/executors/ServiceQueueExecutor$PriotizedThreadFactory;

    invoke-direct {p2, p0, v0}, Lde/telekom/epub/business/executors/ServiceQueueExecutor$PriotizedThreadFactory;-><init>(Lde/telekom/epub/business/executors/ServiceQueueExecutor;Lde/telekom/epub/business/executors/ServiceQueueExecutor$1;)V

    invoke-virtual {p1, p2}, Ljava/util/concurrent/ThreadPoolExecutor;->setThreadFactory(Ljava/util/concurrent/ThreadFactory;)V

    .line 146
    new-instance p2, Ljava/util/concurrent/ExecutorCompletionService;

    invoke-direct {p2, p1}, Ljava/util/concurrent/ExecutorCompletionService;-><init>(Ljava/util/concurrent/Executor;)V

    iput-object p2, p0, Lde/telekom/epub/business/executors/ServiceQueueExecutor;->completionService:Ljava/util/concurrent/ExecutorCompletionService;

    .line 147
    new-instance p1, Lde/telekom/epub/business/executors/ServiceQueueExecutor$CleanThread;

    invoke-direct {p1, p0, v0}, Lde/telekom/epub/business/executors/ServiceQueueExecutor$CleanThread;-><init>(Lde/telekom/epub/business/executors/ServiceQueueExecutor;Lde/telekom/epub/business/executors/ServiceQueueExecutor$1;)V

    iput-object p1, p0, Lde/telekom/epub/business/executors/ServiceQueueExecutor;->cleanThread:Lde/telekom/epub/business/executors/ServiceQueueExecutor$CleanThread;

    .line 148
    invoke-virtual {p1}, Lde/telekom/epub/business/executors/ServiceQueueExecutor$CleanThread;->start()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/business/executors/ServiceQueueExecutor;)Ljava/util/concurrent/ExecutorCompletionService;
    .locals 0

    .line 30
    iget-object p0, p0, Lde/telekom/epub/business/executors/ServiceQueueExecutor;->completionService:Ljava/util/concurrent/ExecutorCompletionService;

    return-object p0
.end method


# virtual methods
.method public addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;)Ljava/util/concurrent/Future;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/commands/ServiceCommand;",
            "Lde/telekom/epub/business/listener/BusinessServiceListener;",
            ")",
            "Ljava/util/concurrent/Future<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 163
    new-instance v0, Lde/telekom/epub/business/executors/ServiceQueueExecutor$CommandCallable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Lde/telekom/epub/business/executors/ServiceQueueExecutor$CommandCallable;-><init>(Lde/telekom/epub/business/executors/ServiceQueueExecutor;Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Lde/telekom/epub/business/executors/ServiceQueueExecutor$1;)V

    .line 164
    iget-object p1, p0, Lde/telekom/epub/business/executors/ServiceQueueExecutor;->completionService:Ljava/util/concurrent/ExecutorCompletionService;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ExecutorCompletionService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p1

    return-object p1
.end method
