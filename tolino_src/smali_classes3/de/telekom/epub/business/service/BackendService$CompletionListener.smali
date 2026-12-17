.class Lde/telekom/epub/business/service/BackendService$CompletionListener;
.super Ljava/lang/Object;
.source "BackendService.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/service/BackendService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CompletionListener"
.end annotation


# instance fields
.field private command:Lde/telekom/epub/business/commands/ServiceCommand;

.field final synthetic this$0:Lde/telekom/epub/business/service/BackendService;


# direct methods
.method public constructor <init>(Lde/telekom/epub/business/service/BackendService;Lde/telekom/epub/business/commands/ServiceCommand;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lde/telekom/epub/business/service/BackendService$CompletionListener;->this$0:Lde/telekom/epub/business/service/BackendService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p2, p0, Lde/telekom/epub/business/service/BackendService$CompletionListener;->command:Lde/telekom/epub/business/commands/ServiceCommand;

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 40
    iget-object v1, p0, Lde/telekom/epub/business/service/BackendService$CompletionListener;->command:Lde/telekom/epub/business/commands/ServiceCommand;

    invoke-interface {v1}, Lde/telekom/epub/business/commands/ServiceCommand;->getUniqueIdentifier()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "onCallFailed() for command %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 41
    iget-object v0, p0, Lde/telekom/epub/business/service/BackendService$CompletionListener;->this$0:Lde/telekom/epub/business/service/BackendService;

    iget-object v0, v0, Lde/telekom/epub/business/service/BackendService;->serviceHelper:Lde/telekom/epub/business/service/ServiceHelper;

    iget-object v1, p0, Lde/telekom/epub/business/service/BackendService$CompletionListener;->command:Lde/telekom/epub/business/commands/ServiceCommand;

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/business/service/ServiceHelper;->onCommandFailed(Lde/telekom/epub/business/commands/ServiceCommand;Ljava/lang/Throwable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 50
    iget-object v1, p0, Lde/telekom/epub/business/service/BackendService$CompletionListener;->command:Lde/telekom/epub/business/commands/ServiceCommand;

    invoke-interface {v1}, Lde/telekom/epub/business/commands/ServiceCommand;->getUniqueIdentifier()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "onCallFinished() for command %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 51
    iget-object v0, p0, Lde/telekom/epub/business/service/BackendService$CompletionListener;->this$0:Lde/telekom/epub/business/service/BackendService;

    iget-object v0, v0, Lde/telekom/epub/business/service/BackendService;->serviceHelper:Lde/telekom/epub/business/service/ServiceHelper;

    iget-object v1, p0, Lde/telekom/epub/business/service/BackendService$CompletionListener;->command:Lde/telekom/epub/business/commands/ServiceCommand;

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/service/ServiceHelper;->onCommandFinished(Lde/telekom/epub/business/commands/ServiceCommand;)V

    return-void
.end method
