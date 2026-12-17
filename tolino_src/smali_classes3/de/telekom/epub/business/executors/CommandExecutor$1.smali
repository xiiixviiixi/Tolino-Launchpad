.class Lde/telekom/epub/business/executors/CommandExecutor$1;
.super Ljava/lang/Object;
.source "CommandExecutor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/business/executors/CommandExecutor;->startAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/business/executors/CommandExecutor;

.field final synthetic val$businessBaseListener:Lde/telekom/epub/business/listener/BusinessBaseListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/business/executors/CommandExecutor;Lde/telekom/epub/business/listener/BusinessBaseListener;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lde/telekom/epub/business/executors/CommandExecutor$1;->this$0:Lde/telekom/epub/business/executors/CommandExecutor;

    iput-object p2, p0, Lde/telekom/epub/business/executors/CommandExecutor$1;->val$businessBaseListener:Lde/telekom/epub/business/listener/BusinessBaseListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 96
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/business/executors/CommandExecutor$1;->this$0:Lde/telekom/epub/business/executors/CommandExecutor;

    invoke-static {v0}, Lde/telekom/epub/business/executors/CommandExecutor;->access$000(Lde/telekom/epub/business/executors/CommandExecutor;)Lde/telekom/epub/business/commands/Command;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/business/commands/Command;->executeCommand()Ljava/lang/Object;

    move-result-object v0

    .line 97
    iget-object v1, p0, Lde/telekom/epub/business/executors/CommandExecutor$1;->val$businessBaseListener:Lde/telekom/epub/business/listener/BusinessBaseListener;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lde/telekom/epub/business/executors/CommandExecutor$1;->this$0:Lde/telekom/epub/business/executors/CommandExecutor;

    invoke-static {v1}, Lde/telekom/epub/business/executors/CommandExecutor;->access$100(Lde/telekom/epub/business/executors/CommandExecutor;)Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v1

    if-nez v1, :cond_0

    .line 98
    iget-object v1, p0, Lde/telekom/epub/business/executors/CommandExecutor$1;->val$businessBaseListener:Lde/telekom/epub/business/listener/BusinessBaseListener;

    invoke-interface {v1, v0}, Lde/telekom/epub/business/listener/BusinessBaseListener;->onCallFinished(Ljava/lang/Object;)V

    .line 101
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/executors/CommandExecutor$1;->val$businessBaseListener:Lde/telekom/epub/business/listener/BusinessBaseListener;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/business/executors/CommandExecutor$1;->this$0:Lde/telekom/epub/business/executors/CommandExecutor;

    invoke-static {v0}, Lde/telekom/epub/business/executors/CommandExecutor;->access$100(Lde/telekom/epub/business/executors/CommandExecutor;)Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 102
    iget-object v0, p0, Lde/telekom/epub/business/executors/CommandExecutor$1;->val$businessBaseListener:Lde/telekom/epub/business/listener/BusinessBaseListener;

    invoke-interface {v0}, Lde/telekom/epub/business/listener/BusinessBaseListener;->onCallCanceled()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 105
    iget-object v1, p0, Lde/telekom/epub/business/executors/CommandExecutor$1;->val$businessBaseListener:Lde/telekom/epub/business/listener/BusinessBaseListener;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lde/telekom/epub/business/executors/CommandExecutor$1;->this$0:Lde/telekom/epub/business/executors/CommandExecutor;

    invoke-static {v1}, Lde/telekom/epub/business/executors/CommandExecutor;->access$100(Lde/telekom/epub/business/executors/CommandExecutor;)Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v1

    if-nez v1, :cond_1

    .line 106
    iget-object v1, p0, Lde/telekom/epub/business/executors/CommandExecutor$1;->val$businessBaseListener:Lde/telekom/epub/business/listener/BusinessBaseListener;

    invoke-interface {v1, v0}, Lde/telekom/epub/business/listener/BusinessBaseListener;->onCallFailed(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 108
    :cond_1
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    return-void
.end method
