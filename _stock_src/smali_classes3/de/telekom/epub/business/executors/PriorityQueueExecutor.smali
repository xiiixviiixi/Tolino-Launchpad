.class public final Lde/telekom/epub/business/executors/PriorityQueueExecutor;
.super Ljava/lang/Object;
.source "PriorityQueueExecutor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/executors/PriorityQueueExecutor$TakeThread;,
        Lde/telekom/epub/business/executors/PriorityQueueExecutor$CommandCallable;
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


# static fields
.field public static final MAX_CURRENT_PRIORITY:I = 0x7ffffffe

.field public static final MAX_PRIORITY:I = 0x7fffffff


# instance fields
.field private completionService:Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lde/telekom/epub/business/executors/PriorityExecutorCompletionService<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 10

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 93
    iput-object v0, p0, Lde/telekom/epub/business/executors/PriorityQueueExecutor;->completionService:Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;

    .line 100
    new-instance v9, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/PriorityBlockingQueue;

    new-instance v1, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTaskComparator;

    invoke-direct {v1}, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTaskComparator;-><init>()V

    const/16 v2, 0xa

    invoke-direct {v7, v2, v1}, Ljava/util/concurrent/PriorityBlockingQueue;-><init>(ILjava/util/Comparator;)V

    .line 101
    invoke-static {}, Ljava/util/concurrent/Executors;->defaultThreadFactory()Ljava/util/concurrent/ThreadFactory;

    move-result-object v8

    const/4 v2, 0x1

    const/4 v3, 0x1

    const-wide/16 v4, 0x0

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    .line 102
    new-instance v1, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;

    invoke-direct {v1, v9}, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;-><init>(Ljava/util/concurrent/AbstractExecutorService;)V

    iput-object v1, p0, Lde/telekom/epub/business/executors/PriorityQueueExecutor;->completionService:Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;

    .line 103
    new-instance v1, Lde/telekom/epub/business/executors/PriorityQueueExecutor$TakeThread;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/business/executors/PriorityQueueExecutor$TakeThread;-><init>(Lde/telekom/epub/business/executors/PriorityQueueExecutor;Lde/telekom/epub/business/executors/PriorityQueueExecutor$1;)V

    invoke-virtual {v1}, Lde/telekom/epub/business/executors/PriorityQueueExecutor$TakeThread;->start()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/business/executors/PriorityQueueExecutor;)Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;
    .locals 0

    .line 28
    iget-object p0, p0, Lde/telekom/epub/business/executors/PriorityQueueExecutor;->completionService:Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;

    return-object p0
.end method


# virtual methods
.method public addRequest(ILde/telekom/epub/business/commands/Command;Lde/telekom/epub/business/listener/BusinessBaseListener;)Ljava/util/concurrent/Future;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lde/telekom/epub/business/commands/Command<",
            "TT;>;",
            "Lde/telekom/epub/business/listener/BusinessBaseListener<",
            "TT;>;)",
            "Ljava/util/concurrent/Future<",
            "TT;>;"
        }
    .end annotation

    const v0, 0x7ffffffe

    if-ne p1, v0, :cond_0

    .line 123
    iget-object p1, p0, Lde/telekom/epub/business/executors/PriorityQueueExecutor;->completionService:Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;

    invoke-virtual {p1}, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->getMaxPriorityInQueue()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    .line 126
    :cond_0
    new-instance v0, Lde/telekom/epub/business/executors/PriorityQueueExecutor$CommandCallable;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p2, p3, v1}, Lde/telekom/epub/business/executors/PriorityQueueExecutor$CommandCallable;-><init>(ILde/telekom/epub/business/commands/Command;Lde/telekom/epub/business/listener/BusinessBaseListener;Lde/telekom/epub/business/executors/PriorityQueueExecutor$1;)V

    .line 127
    iget-object p1, p0, Lde/telekom/epub/business/executors/PriorityQueueExecutor;->completionService:Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;

    invoke-virtual {p1, v0}, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p1

    return-object p1
.end method
