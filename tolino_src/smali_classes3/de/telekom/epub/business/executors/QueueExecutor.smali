.class public final Lde/telekom/epub/business/executors/QueueExecutor;
.super Ljava/lang/Object;
.source "QueueExecutor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/executors/QueueExecutor$PriotizedThreadFactory;,
        Lde/telekom/epub/business/executors/QueueExecutor$CommandCallable;,
        Lde/telekom/epub/business/executors/QueueExecutor$CleanThread;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private cleanThread:Lde/telekom/epub/business/executors/QueueExecutor$CleanThread;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lde/telekom/epub/business/executors/QueueExecutor<",
            "TT;>.CleanThread;"
        }
    .end annotation
.end field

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

    .line 120
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/business/executors/QueueExecutor;-><init>(II)V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 9

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 108
    iput-object v0, p0, Lde/telekom/epub/business/executors/QueueExecutor;->completionService:Ljava/util/concurrent/ExecutorCompletionService;

    const/4 v1, -0x1

    if-ne p1, v1, :cond_0

    .line 138
    new-instance p1, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {p1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    move-object v8, p1

    goto :goto_0

    .line 140
    :cond_0
    new-instance v1, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v1, p1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    move-object v8, v1

    .line 143
    :goto_0
    new-instance p1, Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v3, 0x1

    const-wide/16 v5, 0x0

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    move-object v2, p1

    move v4, p2

    invoke-direct/range {v2 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    .line 146
    new-instance p2, Ljava/util/concurrent/ThreadPoolExecutor$DiscardOldestPolicy;

    invoke-direct {p2}, Ljava/util/concurrent/ThreadPoolExecutor$DiscardOldestPolicy;-><init>()V

    invoke-virtual {p1, p2}, Ljava/util/concurrent/ThreadPoolExecutor;->setRejectedExecutionHandler(Ljava/util/concurrent/RejectedExecutionHandler;)V

    .line 147
    new-instance p2, Lde/telekom/epub/business/executors/QueueExecutor$PriotizedThreadFactory;

    invoke-direct {p2, p0, v0}, Lde/telekom/epub/business/executors/QueueExecutor$PriotizedThreadFactory;-><init>(Lde/telekom/epub/business/executors/QueueExecutor;Lde/telekom/epub/business/executors/QueueExecutor$1;)V

    invoke-virtual {p1, p2}, Ljava/util/concurrent/ThreadPoolExecutor;->setThreadFactory(Ljava/util/concurrent/ThreadFactory;)V

    .line 149
    new-instance p2, Ljava/util/concurrent/ExecutorCompletionService;

    invoke-direct {p2, p1}, Ljava/util/concurrent/ExecutorCompletionService;-><init>(Ljava/util/concurrent/Executor;)V

    iput-object p2, p0, Lde/telekom/epub/business/executors/QueueExecutor;->completionService:Ljava/util/concurrent/ExecutorCompletionService;

    .line 151
    new-instance p1, Lde/telekom/epub/business/executors/QueueExecutor$CleanThread;

    invoke-direct {p1, p0, v0}, Lde/telekom/epub/business/executors/QueueExecutor$CleanThread;-><init>(Lde/telekom/epub/business/executors/QueueExecutor;Lde/telekom/epub/business/executors/QueueExecutor$1;)V

    iput-object p1, p0, Lde/telekom/epub/business/executors/QueueExecutor;->cleanThread:Lde/telekom/epub/business/executors/QueueExecutor$CleanThread;

    .line 152
    invoke-virtual {p1}, Lde/telekom/epub/business/executors/QueueExecutor$CleanThread;->start()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/business/executors/QueueExecutor;)Ljava/util/concurrent/ExecutorCompletionService;
    .locals 0

    .line 31
    iget-object p0, p0, Lde/telekom/epub/business/executors/QueueExecutor;->completionService:Ljava/util/concurrent/ExecutorCompletionService;

    return-object p0
.end method


# virtual methods
.method public addRequest(Lde/telekom/epub/business/commands/Command;Lde/telekom/epub/business/listener/BusinessBaseListener;)Ljava/util/concurrent/Future;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/commands/Command<",
            "TT;>;",
            "Lde/telekom/epub/business/listener/BusinessBaseListener<",
            "TT;>;)",
            "Ljava/util/concurrent/Future<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 169
    new-instance v0, Lde/telekom/epub/business/executors/QueueExecutor$CommandCallable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Lde/telekom/epub/business/executors/QueueExecutor$CommandCallable;-><init>(Lde/telekom/epub/business/executors/QueueExecutor;Lde/telekom/epub/business/commands/Command;Lde/telekom/epub/business/listener/BusinessBaseListener;Lde/telekom/epub/business/executors/QueueExecutor$1;)V

    .line 170
    iget-object p1, p0, Lde/telekom/epub/business/executors/QueueExecutor;->completionService:Ljava/util/concurrent/ExecutorCompletionService;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ExecutorCompletionService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p1

    return-object p1
.end method
