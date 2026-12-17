.class public Lde/telekom/epub/business/service/BackendService;
.super Landroid/app/Service;
.source "BackendService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/service/BackendService$CompletionListener;
    }
.end annotation


# static fields
.field private static final EXECUTOR:Lde/telekom/epub/business/executors/ServiceQueueExecutor;

.field private static final TAG:Ljava/lang/String;


# instance fields
.field serviceHelper:Lde/telekom/epub/business/service/ServiceHelper;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 57
    const-class v0, Lde/telekom/epub/business/service/BackendService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/service/BackendService;->TAG:Ljava/lang/String;

    .line 58
    new-instance v0, Lde/telekom/epub/business/executors/ServiceQueueExecutor;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lde/telekom/epub/business/executors/ServiceQueueExecutor;-><init>(I)V

    sput-object v0, Lde/telekom/epub/business/service/BackendService;->EXECUTOR:Lde/telekom/epub/business/executors/ServiceQueueExecutor;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 56
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/service/BackendService;->serviceHelper:Lde/telekom/epub/business/service/ServiceHelper;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/business/service/BackendService;)Lde/telekom/epub/business/commands/ServiceCommand;
    .locals 0

    .line 23
    invoke-direct {p0}, Lde/telekom/epub/business/service/BackendService;->getNextCommand()Lde/telekom/epub/business/commands/ServiceCommand;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100()Lde/telekom/epub/business/executors/ServiceQueueExecutor;
    .locals 1

    .line 23
    sget-object v0, Lde/telekom/epub/business/service/BackendService;->EXECUTOR:Lde/telekom/epub/business/executors/ServiceQueueExecutor;

    return-object v0
.end method

.method private getNextCommand()Lde/telekom/epub/business/commands/ServiceCommand;
    .locals 1

    .line 62
    iget-object v0, p0, Lde/telekom/epub/business/service/BackendService;->serviceHelper:Lde/telekom/epub/business/service/ServiceHelper;

    invoke-virtual {v0}, Lde/telekom/epub/business/service/ServiceHelper;->pollCommand()Lde/telekom/epub/business/commands/ServiceCommand;

    move-result-object v0

    return-object v0
.end method

.method private shutdownService()V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "shutdown service"

    .line 111
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private startService()V
    .locals 2

    .line 117
    new-instance v0, Lde/telekom/epub/business/service/BackendService$1;

    const-string v1, "BackendService Thread"

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/business/service/BackendService$1;-><init>(Lde/telekom/epub/business/service/BackendService;Ljava/lang/String;)V

    .line 138
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 2

    .line 85
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 86
    invoke-direct {p0}, Lde/telekom/epub/business/service/BackendService;->startService()V

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "onCreate Service"

    .line 87
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 97
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 98
    invoke-direct {p0}, Lde/telekom/epub/business/service/BackendService;->shutdownService()V

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "onDestroy Service"

    .line 99
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 0

    const/4 p1, 0x3

    return p1
.end method
