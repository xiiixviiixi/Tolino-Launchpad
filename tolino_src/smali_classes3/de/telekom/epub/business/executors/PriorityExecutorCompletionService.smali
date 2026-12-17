.class public Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;
.super Ljava/lang/Object;
.source "PriorityExecutorCompletionService.java"

# interfaces
.implements Ljava/util/concurrent/CompletionService;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTaskComparator;,
        Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask;,
        Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$Prioritized;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/CompletionService<",
        "TV;>;"
    }
.end annotation


# instance fields
.field private final completionQueue:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/util/concurrent/Future<",
            "TV;>;>;"
        }
    .end annotation
.end field

.field private final executor:Ljava/util/concurrent/AbstractExecutorService;

.field private maxPriorityInQueue:I


# direct methods
.method public constructor <init>(Ljava/util/concurrent/AbstractExecutorService;)V
    .locals 1

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 94
    iput v0, p0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->maxPriorityInQueue:I

    if-eqz p1, :cond_0

    .line 110
    iput-object p1, p0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->executor:Ljava/util/concurrent/AbstractExecutorService;

    .line 111
    new-instance p1, Ljava/util/concurrent/PriorityBlockingQueue;

    invoke-direct {p1}, Ljava/util/concurrent/PriorityBlockingQueue;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->completionQueue:Ljava/util/concurrent/BlockingQueue;

    return-void

    .line 108
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter \'executor\' has not to be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Ljava/util/concurrent/AbstractExecutorService;Ljava/util/concurrent/BlockingQueue;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/AbstractExecutorService;",
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/util/concurrent/Future<",
            "TV;>;>;)V"
        }
    .end annotation

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 94
    iput v0, p0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->maxPriorityInQueue:I

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 133
    iput-object p1, p0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->executor:Ljava/util/concurrent/AbstractExecutorService;

    .line 134
    iput-object p2, p0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->completionQueue:Ljava/util/concurrent/BlockingQueue;

    return-void

    .line 131
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Parameter \'executor\' and \'completionQueue\' has not to be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private resetMaxPriority()V
    .locals 1

    .line 203
    iget-object v0, p0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->completionQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 204
    iput v0, p0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->maxPriorityInQueue:I

    :cond_0
    return-void
.end method


# virtual methods
.method public getMaxPriorityInQueue()I
    .locals 1

    .line 142
    iget v0, p0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->maxPriorityInQueue:I

    return v0
.end method

.method protected newTaskFor(Ljava/lang/Runnable;Ljava/lang/Object;)Ljava/util/concurrent/FutureTask;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Runnable;",
            "TV;)",
            "Ljava/util/concurrent/FutureTask<",
            "TV;>;"
        }
    .end annotation

    .line 173
    instance-of v0, p1, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$Prioritized;

    if-eqz v0, :cond_0

    .line 174
    new-instance v0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask;

    move-object v1, p1

    check-cast v1, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$Prioritized;

    invoke-interface {v1}, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$Prioritized;->getPriority()I

    move-result v1

    invoke-direct {v0, v1, p1, p2}, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask;-><init>(ILjava/lang/Runnable;Ljava/lang/Object;)V

    .line 175
    iget p1, p0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->maxPriorityInQueue:I

    invoke-static {v0}, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask;->access$000(Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask;)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->maxPriorityInQueue:I

    return-object v0

    .line 178
    :cond_0
    new-instance v0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p1, p2}, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask;-><init>(ILjava/lang/Runnable;Ljava/lang/Object;)V

    return-object v0
.end method

.method protected newTaskFor(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/FutureTask;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Callable<",
            "TV;>;)",
            "Ljava/util/concurrent/FutureTask<",
            "TV;>;"
        }
    .end annotation

    .line 154
    instance-of v0, p1, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$Prioritized;

    if-eqz v0, :cond_0

    .line 155
    new-instance v0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask;

    move-object v1, p1

    check-cast v1, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$Prioritized;

    invoke-interface {v1}, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$Prioritized;->getPriority()I

    move-result v1

    invoke-direct {v0, v1, p1}, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask;-><init>(ILjava/util/concurrent/Callable;)V

    .line 156
    iget p1, p0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->maxPriorityInQueue:I

    invoke-static {v0}, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask;->access$000(Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask;)I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->maxPriorityInQueue:I

    return-object v0

    .line 159
    :cond_0
    new-instance v0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p1}, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask;-><init>(ILjava/util/concurrent/Callable;)V

    return-object v0
.end method

.method public poll()Ljava/util/concurrent/Future;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/Future<",
            "TV;>;"
        }
    .end annotation

    .line 186
    iget-object v0, p0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->completionQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Future;

    .line 187
    invoke-direct {p0}, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->resetMaxPriority()V

    return-object v0
.end method

.method public poll(JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/Future;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/concurrent/TimeUnit;",
            ")",
            "Ljava/util/concurrent/Future<",
            "TV;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 195
    iget-object v0, p0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->completionQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0, p1, p2, p3}, Ljava/util/concurrent/BlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/Future;

    .line 196
    invoke-direct {p0}, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->resetMaxPriority()V

    return-object p1
.end method

.method public submit(Ljava/lang/Runnable;Ljava/lang/Object;)Ljava/util/concurrent/Future;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Runnable;",
            "TV;)",
            "Ljava/util/concurrent/Future<",
            "TV;>;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 227
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->newTaskFor(Ljava/lang/Runnable;Ljava/lang/Object;)Ljava/util/concurrent/FutureTask;

    move-result-object p1

    .line 228
    iget-object p2, p0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->executor:Ljava/util/concurrent/AbstractExecutorService;

    invoke-virtual {p2, p1}, Ljava/util/concurrent/AbstractExecutorService;->execute(Ljava/lang/Runnable;)V

    return-object p1

    .line 225
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Parameter \'task\' has not to be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Callable<",
            "TV;>;)",
            "Ljava/util/concurrent/Future<",
            "TV;>;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 215
    invoke-virtual {p0, p1}, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->newTaskFor(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/FutureTask;

    move-result-object p1

    .line 216
    iget-object v0, p0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->executor:Ljava/util/concurrent/AbstractExecutorService;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/AbstractExecutorService;->execute(Ljava/lang/Runnable;)V

    return-object p1

    .line 213
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter \'task\' has not to be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public take()Ljava/util/concurrent/Future;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/Future<",
            "TV;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 236
    iget-object v0, p0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->completionQueue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Future;

    .line 237
    invoke-direct {p0}, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->resetMaxPriority()V

    return-object v0
.end method
