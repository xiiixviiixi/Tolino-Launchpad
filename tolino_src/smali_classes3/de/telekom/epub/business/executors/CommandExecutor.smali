.class public Lde/telekom/epub/business/executors/CommandExecutor;
.super Ljava/lang/Object;
.source "CommandExecutor.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<ResultType:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final cleanAndCloseMonitor:Ljava/lang/Object;

.field private command:Lde/telekom/epub/business/commands/Command;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lde/telekom/epub/business/commands/Command<",
            "TResultType;>;"
        }
    .end annotation
.end field

.field private final executionMonitor:Ljava/lang/Object;

.field private thread:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Lde/telekom/epub/business/commands/Command;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/commands/Command<",
            "TResultType;>;)V"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput-object v0, p0, Lde/telekom/epub/business/executors/CommandExecutor;->command:Lde/telekom/epub/business/commands/Command;

    .line 22
    iput-object v0, p0, Lde/telekom/epub/business/executors/CommandExecutor;->thread:Ljava/lang/Thread;

    .line 23
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/executors/CommandExecutor;->executionMonitor:Ljava/lang/Object;

    .line 25
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/executors/CommandExecutor;->cleanAndCloseMonitor:Ljava/lang/Object;

    if-eqz p1, :cond_0

    .line 40
    iput-object p1, p0, Lde/telekom/epub/business/executors/CommandExecutor;->command:Lde/telekom/epub/business/commands/Command;

    return-void

    .line 38
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter command has to be non null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lde/telekom/epub/business/executors/CommandExecutor;)Lde/telekom/epub/business/commands/Command;
    .locals 0

    .line 18
    iget-object p0, p0, Lde/telekom/epub/business/executors/CommandExecutor;->command:Lde/telekom/epub/business/commands/Command;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/business/executors/CommandExecutor;)Ljava/lang/Thread;
    .locals 0

    .line 18
    iget-object p0, p0, Lde/telekom/epub/business/executors/CommandExecutor;->thread:Ljava/lang/Thread;

    return-object p0
.end method


# virtual methods
.method public cleanAndClose()V
    .locals 2

    .line 52
    iget-object v0, p0, Lde/telekom/epub/business/executors/CommandExecutor;->cleanAndCloseMonitor:Ljava/lang/Object;

    monitor-enter v0

    .line 53
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/business/executors/CommandExecutor;->thread:Ljava/lang/Thread;

    if-eqz v1, :cond_0

    .line 54
    iget-object v1, p0, Lde/telekom/epub/business/executors/CommandExecutor;->thread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 56
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/business/executors/CommandExecutor;->command:Lde/telekom/epub/business/commands/Command;

    if-eqz v1, :cond_1

    .line 57
    iget-object v1, p0, Lde/telekom/epub/business/executors/CommandExecutor;->command:Lde/telekom/epub/business/commands/Command;

    invoke-interface {v1}, Lde/telekom/epub/business/commands/Command;->cleanupAndClose()V

    .line 59
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public hashCode()I
    .locals 3

    .line 67
    iget-object v0, p0, Lde/telekom/epub/business/executors/CommandExecutor;->command:Lde/telekom/epub/business/commands/Command;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_0
    const/16 v2, 0x1f

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 68
    iget-object v2, p0, Lde/telekom/epub/business/executors/CommandExecutor;->thread:Ljava/lang/Thread;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_1
    add-int/2addr v0, v1

    return v0
.end method

.method public startAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/listener/BusinessBaseListener<",
            "TResultType;>;)V"
        }
    .end annotation

    .line 91
    new-instance v0, Lde/telekom/epub/business/executors/CommandExecutor$1;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/business/executors/CommandExecutor$1;-><init>(Lde/telekom/epub/business/executors/CommandExecutor;Lde/telekom/epub/business/listener/BusinessBaseListener;)V

    .line 114
    iget-object p1, p0, Lde/telekom/epub/business/executors/CommandExecutor;->executionMonitor:Ljava/lang/Object;

    monitor-enter p1

    .line 115
    :try_start_0
    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v1, p0, Lde/telekom/epub/business/executors/CommandExecutor;->thread:Ljava/lang/Thread;

    const/4 v0, 0x1

    .line 116
    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setPriority(I)V

    .line 117
    iget-object v0, p0, Lde/telekom/epub/business/executors/CommandExecutor;->thread:Ljava/lang/Thread;

    iget-object v1, p0, Lde/telekom/epub/business/executors/CommandExecutor;->command:Lde/telekom/epub/business/commands/Command;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 118
    iget-object v0, p0, Lde/telekom/epub/business/executors/CommandExecutor;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 119
    monitor-exit p1

    return-void

    :catchall_0
    move-exception v0

    .line 120
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public startSync()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TResultType;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendException;
        }
    .end annotation

    .line 133
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/business/executors/CommandExecutor;->command:Lde/telekom/epub/business/commands/Command;

    invoke-interface {v0}, Lde/telekom/epub/business/commands/Command;->executeCommand()Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 135
    instance-of v1, v0, Lde/telekom/epub/business/exceptions/BackendException;

    if-eqz v1, :cond_0

    .line 136
    check-cast v0, Lde/telekom/epub/business/exceptions/BackendException;

    throw v0

    .line 138
    :cond_0
    new-instance v1, Lde/telekom/epub/business/exceptions/BackendException;

    invoke-direct {v1, v0}, Lde/telekom/epub/business/exceptions/BackendException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method
