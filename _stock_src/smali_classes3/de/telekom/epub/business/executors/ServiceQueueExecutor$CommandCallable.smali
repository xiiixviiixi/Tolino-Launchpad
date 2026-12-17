.class Lde/telekom/epub/business/executors/ServiceQueueExecutor$CommandCallable;
.super Ljava/lang/Object;
.source "ServiceQueueExecutor.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/executors/ServiceQueueExecutor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CommandCallable"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field private serviceCommand:Lde/telekom/epub/business/commands/ServiceCommand;

.field private serviceListener:Lde/telekom/epub/business/listener/BusinessServiceListener;

.field final synthetic this$0:Lde/telekom/epub/business/executors/ServiceQueueExecutor;


# direct methods
.method private constructor <init>(Lde/telekom/epub/business/executors/ServiceQueueExecutor;Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lde/telekom/epub/business/executors/ServiceQueueExecutor$CommandCallable;->this$0:Lde/telekom/epub/business/executors/ServiceQueueExecutor;

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 69
    iput-object p1, p0, Lde/telekom/epub/business/executors/ServiceQueueExecutor$CommandCallable;->serviceCommand:Lde/telekom/epub/business/commands/ServiceCommand;

    .line 70
    iput-object p1, p0, Lde/telekom/epub/business/executors/ServiceQueueExecutor$CommandCallable;->serviceListener:Lde/telekom/epub/business/listener/BusinessServiceListener;

    .line 75
    iput-object p2, p0, Lde/telekom/epub/business/executors/ServiceQueueExecutor$CommandCallable;->serviceCommand:Lde/telekom/epub/business/commands/ServiceCommand;

    .line 76
    iput-object p3, p0, Lde/telekom/epub/business/executors/ServiceQueueExecutor$CommandCallable;->serviceListener:Lde/telekom/epub/business/listener/BusinessServiceListener;

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/business/executors/ServiceQueueExecutor;Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Lde/telekom/epub/business/executors/ServiceQueueExecutor$1;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/business/executors/ServiceQueueExecutor$CommandCallable;-><init>(Lde/telekom/epub/business/executors/ServiceQueueExecutor;Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 67
    invoke-virtual {p0}, Lde/telekom/epub/business/executors/ServiceQueueExecutor$CommandCallable;->call()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/Void;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 82
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/business/executors/ServiceQueueExecutor$CommandCallable;->serviceCommand:Lde/telekom/epub/business/commands/ServiceCommand;

    invoke-interface {v0}, Lde/telekom/epub/business/commands/ServiceCommand;->execute()V

    .line 83
    iget-object v0, p0, Lde/telekom/epub/business/executors/ServiceQueueExecutor$CommandCallable;->serviceListener:Lde/telekom/epub/business/listener/BusinessServiceListener;

    invoke-interface {v0}, Lde/telekom/epub/business/listener/BusinessServiceListener;->onCallFinished()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 85
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 86
    iget-object v1, p0, Lde/telekom/epub/business/executors/ServiceQueueExecutor$CommandCallable;->serviceListener:Lde/telekom/epub/business/listener/BusinessServiceListener;

    invoke-interface {v1, v0}, Lde/telekom/epub/business/listener/BusinessServiceListener;->onCallFailed(Ljava/lang/Throwable;)V

    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method
