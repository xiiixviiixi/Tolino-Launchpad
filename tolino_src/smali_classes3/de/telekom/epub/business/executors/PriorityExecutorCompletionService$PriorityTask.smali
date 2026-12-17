.class final Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask;
.super Ljava/util/concurrent/FutureTask;
.source "PriorityExecutorCompletionService.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PriorityTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/concurrent/FutureTask<",
        "TT;>;",
        "Ljava/lang/Comparable<",
        "Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask<",
        "TT;>;>;"
    }
.end annotation


# instance fields
.field private final priority:I


# direct methods
.method public constructor <init>(ILjava/lang/Runnable;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Runnable;",
            "TT;)V"
        }
    .end annotation

    .line 62
    invoke-direct {p0, p2, p3}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/lang/Runnable;Ljava/lang/Object;)V

    .line 64
    iput p1, p0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask;->priority:I

    return-void
.end method

.method public constructor <init>(ILjava/util/concurrent/Callable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/concurrent/Callable<",
            "TT;>;)V"
        }
    .end annotation

    .line 55
    invoke-direct {p0, p2}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 57
    iput p1, p0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask;->priority:I

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask;)I
    .locals 0

    .line 49
    iget p0, p0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask;->priority:I

    return p0
.end method


# virtual methods
.method public compareTo(Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask;)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask<",
            "TT;>;)I"
        }
    .end annotation

    .line 71
    iget p1, p1, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask;->priority:I

    iget v0, p0, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask;->priority:I

    sub-int/2addr p1, v0

    int-to-long v0, p1

    const-wide/16 v2, 0x0

    cmp-long p1, v2, v0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    cmp-long p1, v2, v0

    if-lez p1, :cond_1

    const/4 p1, -0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    :goto_0
    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 49
    check-cast p1, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask;

    invoke-virtual {p0, p1}, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask;->compareTo(Lde/telekom/epub/business/executors/PriorityExecutorCompletionService$PriorityTask;)I

    move-result p1

    return p1
.end method
