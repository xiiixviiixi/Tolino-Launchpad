.class Lde/telekom/epub/business/executors/PriorityQueueExecutor$CommandCallable;
.super Ljava/lang/Object;
.source "PriorityQueueExecutor.java"

# interfaces
.implements Ljava/util/concurrent/Callable;
.implements Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$Prioritized;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/executors/PriorityQueueExecutor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CommandCallable"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "TV;>;",
        "Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$Prioritized;"
    }
.end annotation


# instance fields
.field private baseListener:Lde/telekom/epub/business/listener/BusinessBaseListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lde/telekom/epub/business/listener/BusinessBaseListener<",
            "TV;>;"
        }
    .end annotation
.end field

.field private command:Lde/telekom/epub/business/commands/Command;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lde/telekom/epub/business/commands/Command<",
            "TV;>;"
        }
    .end annotation
.end field

.field private priority:I


# direct methods
.method private constructor <init>(ILde/telekom/epub/business/commands/Command;Lde/telekom/epub/business/listener/BusinessBaseListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lde/telekom/epub/business/commands/Command<",
            "TV;>;",
            "Lde/telekom/epub/business/listener/BusinessBaseListener<",
            "TV;>;)V"
        }
    .end annotation

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 36
    iput-object v0, p0, Lde/telekom/epub/business/executors/PriorityQueueExecutor$CommandCallable;->command:Lde/telekom/epub/business/commands/Command;

    .line 38
    iput-object v0, p0, Lde/telekom/epub/business/executors/PriorityQueueExecutor$CommandCallable;->baseListener:Lde/telekom/epub/business/listener/BusinessBaseListener;

    const/4 v0, 0x0

    .line 40
    iput v0, p0, Lde/telekom/epub/business/executors/PriorityQueueExecutor$CommandCallable;->priority:I

    .line 44
    iput-object p2, p0, Lde/telekom/epub/business/executors/PriorityQueueExecutor$CommandCallable;->command:Lde/telekom/epub/business/commands/Command;

    .line 45
    iput-object p3, p0, Lde/telekom/epub/business/executors/PriorityQueueExecutor$CommandCallable;->baseListener:Lde/telekom/epub/business/listener/BusinessBaseListener;

    .line 46
    iput p1, p0, Lde/telekom/epub/business/executors/PriorityQueueExecutor$CommandCallable;->priority:I

    return-void
.end method

.method synthetic constructor <init>(ILde/telekom/epub/business/commands/Command;Lde/telekom/epub/business/listener/BusinessBaseListener;Lde/telekom/epub/business/executors/PriorityQueueExecutor$1;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/business/executors/PriorityQueueExecutor$CommandCallable;-><init>(ILde/telekom/epub/business/commands/Command;Lde/telekom/epub/business/listener/BusinessBaseListener;)V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 53
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/business/executors/PriorityQueueExecutor$CommandCallable;->command:Lde/telekom/epub/business/commands/Command;

    invoke-interface {v0}, Lde/telekom/epub/business/commands/Command;->executeCommand()Ljava/lang/Object;

    move-result-object v0

    .line 54
    iget-object v1, p0, Lde/telekom/epub/business/executors/PriorityQueueExecutor$CommandCallable;->baseListener:Lde/telekom/epub/business/listener/BusinessBaseListener;

    invoke-interface {v1, v0}, Lde/telekom/epub/business/listener/BusinessBaseListener;->onCallFinished(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 56
    iget-object v1, p0, Lde/telekom/epub/business/executors/PriorityQueueExecutor$CommandCallable;->baseListener:Lde/telekom/epub/business/listener/BusinessBaseListener;

    invoke-interface {v1, v0}, Lde/telekom/epub/business/listener/BusinessBaseListener;->onCallFailed(Ljava/lang/Throwable;)V

    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getPriority()I
    .locals 1

    .line 64
    iget v0, p0, Lde/telekom/epub/business/executors/PriorityQueueExecutor$CommandCallable;->priority:I

    return v0
.end method
