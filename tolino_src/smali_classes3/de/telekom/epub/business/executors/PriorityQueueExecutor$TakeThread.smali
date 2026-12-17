.class Lde/telekom/epub/business/executors/PriorityQueueExecutor$TakeThread;
.super Ljava/lang/Thread;
.source "PriorityQueueExecutor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/executors/PriorityQueueExecutor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TakeThread"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/business/executors/PriorityQueueExecutor;


# direct methods
.method private constructor <init>(Lde/telekom/epub/business/executors/PriorityQueueExecutor;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lde/telekom/epub/business/executors/PriorityQueueExecutor$TakeThread;->this$0:Lde/telekom/epub/business/executors/PriorityQueueExecutor;

    const-string p1, "TakeThread"

    .line 71
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 72
    invoke-virtual {p0, p1}, Lde/telekom/epub/business/executors/PriorityQueueExecutor$TakeThread;->setPriority(I)V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/business/executors/PriorityQueueExecutor;Lde/telekom/epub/business/executors/PriorityQueueExecutor$1;)V
    .locals 0

    .line 68
    invoke-direct {p0, p1}, Lde/telekom/epub/business/executors/PriorityQueueExecutor$TakeThread;-><init>(Lde/telekom/epub/business/executors/PriorityQueueExecutor;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 80
    :goto_0
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/business/executors/PriorityQueueExecutor$TakeThread;->this$0:Lde/telekom/epub/business/executors/PriorityQueueExecutor;

    invoke-static {v0}, Lde/telekom/epub/business/executors/PriorityQueueExecutor;->access$000(Lde/telekom/epub/business/executors/PriorityQueueExecutor;)Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/executors/PriorityExecutorCompletionService;->take()Ljava/util/concurrent/Future;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 82
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    goto :goto_0
.end method
