.class Lde/telekom/epub/business/executors/QueueExecutor$CleanThread;
.super Ljava/lang/Thread;
.source "QueueExecutor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/executors/QueueExecutor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CleanThread"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/business/executors/QueueExecutor;


# direct methods
.method private constructor <init>(Lde/telekom/epub/business/executors/QueueExecutor;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lde/telekom/epub/business/executors/QueueExecutor$CleanThread;->this$0:Lde/telekom/epub/business/executors/QueueExecutor;

    .line 43
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const-string p1, "CleanThread"

    .line 44
    invoke-virtual {p0, p1}, Lde/telekom/epub/business/executors/QueueExecutor$CleanThread;->setName(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 45
    invoke-virtual {p0, p1}, Lde/telekom/epub/business/executors/QueueExecutor$CleanThread;->setPriority(I)V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/business/executors/QueueExecutor;Lde/telekom/epub/business/executors/QueueExecutor$1;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lde/telekom/epub/business/executors/QueueExecutor$CleanThread;-><init>(Lde/telekom/epub/business/executors/QueueExecutor;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 53
    :goto_0
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/business/executors/QueueExecutor$CleanThread;->this$0:Lde/telekom/epub/business/executors/QueueExecutor;

    invoke-static {v0}, Lde/telekom/epub/business/executors/QueueExecutor;->access$000(Lde/telekom/epub/business/executors/QueueExecutor;)Ljava/util/concurrent/ExecutorCompletionService;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/ExecutorCompletionService;->take()Ljava/util/concurrent/Future;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 55
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    goto :goto_0
.end method
