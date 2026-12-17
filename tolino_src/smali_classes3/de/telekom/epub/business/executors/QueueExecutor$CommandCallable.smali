.class Lde/telekom/epub/business/executors/QueueExecutor$CommandCallable;
.super Ljava/lang/Object;
.source "QueueExecutor.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/executors/QueueExecutor;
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
.field private baseListener:Lde/telekom/epub/business/listener/BusinessBaseListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lde/telekom/epub/business/listener/BusinessBaseListener<",
            "TT;>;"
        }
    .end annotation
.end field

.field private command:Lde/telekom/epub/business/commands/Command;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lde/telekom/epub/business/commands/Command<",
            "TT;>;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lde/telekom/epub/business/executors/QueueExecutor;


# direct methods
.method private constructor <init>(Lde/telekom/epub/business/executors/QueueExecutor;Lde/telekom/epub/business/commands/Command;Lde/telekom/epub/business/listener/BusinessBaseListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/commands/Command<",
            "TT;>;",
            "Lde/telekom/epub/business/listener/BusinessBaseListener<",
            "TT;>;)V"
        }
    .end annotation

    .line 74
    iput-object p1, p0, Lde/telekom/epub/business/executors/QueueExecutor$CommandCallable;->this$0:Lde/telekom/epub/business/executors/QueueExecutor;

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 70
    iput-object p1, p0, Lde/telekom/epub/business/executors/QueueExecutor$CommandCallable;->command:Lde/telekom/epub/business/commands/Command;

    .line 71
    iput-object p1, p0, Lde/telekom/epub/business/executors/QueueExecutor$CommandCallable;->baseListener:Lde/telekom/epub/business/listener/BusinessBaseListener;

    .line 76
    iput-object p2, p0, Lde/telekom/epub/business/executors/QueueExecutor$CommandCallable;->command:Lde/telekom/epub/business/commands/Command;

    .line 77
    iput-object p3, p0, Lde/telekom/epub/business/executors/QueueExecutor$CommandCallable;->baseListener:Lde/telekom/epub/business/listener/BusinessBaseListener;

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/business/executors/QueueExecutor;Lde/telekom/epub/business/commands/Command;Lde/telekom/epub/business/listener/BusinessBaseListener;Lde/telekom/epub/business/executors/QueueExecutor$1;)V
    .locals 0

    .line 68
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/business/executors/QueueExecutor$CommandCallable;-><init>(Lde/telekom/epub/business/executors/QueueExecutor;Lde/telekom/epub/business/commands/Command;Lde/telekom/epub/business/listener/BusinessBaseListener;)V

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

    .line 68
    invoke-virtual {p0}, Lde/telekom/epub/business/executors/QueueExecutor$CommandCallable;->call()Ljava/lang/Void;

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

    .line 83
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/business/executors/QueueExecutor$CommandCallable;->command:Lde/telekom/epub/business/commands/Command;

    invoke-interface {v0}, Lde/telekom/epub/business/commands/Command;->executeCommand()Ljava/lang/Object;

    move-result-object v0

    .line 84
    iget-object v1, p0, Lde/telekom/epub/business/executors/QueueExecutor$CommandCallable;->baseListener:Lde/telekom/epub/business/listener/BusinessBaseListener;

    invoke-interface {v1, v0}, Lde/telekom/epub/business/listener/BusinessBaseListener;->onCallFinished(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 86
    iget-object v1, p0, Lde/telekom/epub/business/executors/QueueExecutor$CommandCallable;->baseListener:Lde/telekom/epub/business/listener/BusinessBaseListener;

    invoke-interface {v1, v0}, Lde/telekom/epub/business/listener/BusinessBaseListener;->onCallFailed(Ljava/lang/Throwable;)V

    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method
