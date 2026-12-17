.class Lde/telekom/epub/business/service/BackendService$1;
.super Ljava/lang/Thread;
.source "BackendService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/business/service/BackendService;->startService()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/business/service/BackendService;


# direct methods
.method constructor <init>(Lde/telekom/epub/business/service/BackendService;Ljava/lang/String;)V
    .locals 0

    .line 117
    iput-object p1, p0, Lde/telekom/epub/business/service/BackendService$1;->this$0:Lde/telekom/epub/business/service/BackendService;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "start service"

    .line 121
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 124
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/business/service/BackendService$1;->this$0:Lde/telekom/epub/business/service/BackendService;

    invoke-static {v1}, Lde/telekom/epub/business/service/BackendService;->access$000(Lde/telekom/epub/business/service/BackendService;)Lde/telekom/epub/business/commands/ServiceCommand;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 126
    new-instance v2, Lde/telekom/epub/business/service/BackendService$CompletionListener;

    iget-object v3, p0, Lde/telekom/epub/business/service/BackendService$1;->this$0:Lde/telekom/epub/business/service/BackendService;

    invoke-direct {v2, v3, v1}, Lde/telekom/epub/business/service/BackendService$CompletionListener;-><init>(Lde/telekom/epub/business/service/BackendService;Lde/telekom/epub/business/commands/ServiceCommand;)V

    .line 127
    invoke-static {}, Lde/telekom/epub/business/service/BackendService;->access$100()Lde/telekom/epub/business/executors/ServiceQueueExecutor;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Lde/telekom/epub/business/executors/ServiceQueueExecutor;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;)Ljava/util/concurrent/Future;

    move-result-object v2

    .line 128
    iget-object v3, p0, Lde/telekom/epub/business/service/BackendService$1;->this$0:Lde/telekom/epub/business/service/BackendService;

    iget-object v3, v3, Lde/telekom/epub/business/service/BackendService;->serviceHelper:Lde/telekom/epub/business/service/ServiceHelper;

    invoke-virtual {v3, v1, v2}, Lde/telekom/epub/business/service/ServiceHelper;->addFuture(Lde/telekom/epub/business/commands/ServiceCommand;Ljava/util/concurrent/Future;)V

    goto :goto_0

    :cond_0
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "stop service"

    .line 133
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 134
    iget-object v0, p0, Lde/telekom/epub/business/service/BackendService$1;->this$0:Lde/telekom/epub/business/service/BackendService;

    invoke-virtual {v0}, Lde/telekom/epub/business/service/BackendService;->stopSelf()V

    return-void
.end method
