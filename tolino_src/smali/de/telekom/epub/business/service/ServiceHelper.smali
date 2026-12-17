.class public final Lde/telekom/epub/business/service/ServiceHelper;
.super Ljava/lang/Object;
.source "ServiceHelper.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MSG_EXPIRE_CODE:I = 0x1

.field private static instance:Lde/telekom/epub/business/service/ServiceHelper;


# instance fields
.field private final futures:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lde/telekom/epub/business/commands/ServiceCommand;",
            "Ljava/util/concurrent/Future<",
            "Ljava/lang/Void;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mExpireHandler:Landroid/os/Handler;

.field private final queue:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Lde/telekom/epub/business/commands/ServiceCommand;",
            ">;"
        }
    .end annotation
.end field

.field private final requests:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lde/telekom/epub/business/service/Request;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    const-class v0, Lde/telekom/epub/business/service/ServiceHelper;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/service/ServiceHelper;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Landroid/os/Handler;

    new-instance v1, Lde/telekom/epub/business/service/ServiceHelper$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/business/service/ServiceHelper$1;-><init>(Lde/telekom/epub/business/service/ServiceHelper;)V

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lde/telekom/epub/business/service/ServiceHelper;->mExpireHandler:Landroid/os/Handler;

    .line 61
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/service/ServiceHelper;->queue:Ljava/util/concurrent/BlockingQueue;

    .line 62
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/service/ServiceHelper;->requests:Ljava/util/Map;

    .line 63
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/service/ServiceHelper;->futures:Ljava/util/Map;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/business/service/ServiceHelper;Lde/telekom/epub/business/service/Request;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lde/telekom/epub/business/service/ServiceHelper;->deleteRequest(Lde/telekom/epub/business/service/Request;)V

    return-void
.end method

.method private addCall(Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessServiceListener;)V
    .locals 3

    .line 102
    new-instance v0, Lde/telekom/epub/business/service/Request;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, p1, v1, v2, p2}, Lde/telekom/epub/business/service/Request;-><init>(Ljava/lang/String;JLde/telekom/epub/business/listener/BusinessServiceListener;)V

    .line 103
    iget-object p2, p0, Lde/telekom/epub/business/service/ServiceHelper;->requests:Ljava/util/Map;

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private deleteRequest(Lde/telekom/epub/business/service/Request;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 144
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/service/ServiceHelper;->requests:Ljava/util/Map;

    invoke-virtual {p1}, Lde/telekom/epub/business/service/Request;->getRequestId()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private expireRequest(Lde/telekom/epub/business/service/Request;)V
    .locals 2

    .line 159
    iget-object v0, p0, Lde/telekom/epub/business/service/ServiceHelper;->mExpireHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 160
    iget-object v0, p0, Lde/telekom/epub/business/service/ServiceHelper;->mExpireHandler:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public static declared-synchronized getInstance()Lde/telekom/epub/business/service/ServiceHelper;
    .locals 2

    const-class v0, Lde/telekom/epub/business/service/ServiceHelper;

    monitor-enter v0

    .line 42
    :try_start_0
    sget-object v1, Lde/telekom/epub/business/service/ServiceHelper;->instance:Lde/telekom/epub/business/service/ServiceHelper;

    if-nez v1, :cond_0

    .line 43
    new-instance v1, Lde/telekom/epub/business/service/ServiceHelper;

    invoke-direct {v1}, Lde/telekom/epub/business/service/ServiceHelper;-><init>()V

    sput-object v1, Lde/telekom/epub/business/service/ServiceHelper;->instance:Lde/telekom/epub/business/service/ServiceHelper;

    .line 45
    :cond_0
    sget-object v1, Lde/telekom/epub/business/service/ServiceHelper;->instance:Lde/telekom/epub/business/service/ServiceHelper;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private hasSucceeded(Lde/telekom/epub/business/commands/ServiceCommand;)Z
    .locals 1

    .line 169
    iget-object v0, p0, Lde/telekom/epub/business/service/ServiceHelper;->requests:Ljava/util/Map;

    invoke-interface {p1}, Lde/telekom/epub/business/commands/ServiceCommand;->getUniqueIdentifier()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/service/Request;

    if-eqz p1, :cond_0

    .line 172
    invoke-virtual {p1}, Lde/telekom/epub/business/service/Request;->hasSucceeded()Z

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private registerServiceListener(Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessServiceListener;)V
    .locals 1

    .line 228
    iget-object v0, p0, Lde/telekom/epub/business/service/ServiceHelper;->requests:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 229
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/business/service/ServiceHelper;->setListenerToCall(Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessServiceListener;)V

    goto :goto_0

    .line 231
    :cond_0
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/business/service/ServiceHelper;->addCall(Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessServiceListener;)V

    :goto_0
    return-void
.end method

.method private setListenerToCall(Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessServiceListener;)V
    .locals 1

    .line 241
    iget-object v0, p0, Lde/telekom/epub/business/service/ServiceHelper;->requests:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/service/Request;

    .line 242
    iput-object p2, p1, Lde/telekom/epub/business/service/Request;->listener:Lde/telekom/epub/business/listener/BusinessServiceListener;

    return-void
.end method

.method private triggerListener(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;)V
    .locals 2

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 264
    iget-object v0, p0, Lde/telekom/epub/business/service/ServiceHelper;->requests:Ljava/util/Map;

    invoke-interface {p1}, Lde/telekom/epub/business/commands/ServiceCommand;->getUniqueIdentifier()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/service/Request;

    .line 266
    invoke-virtual {p1}, Lde/telekom/epub/business/service/Request;->getState()Lde/telekom/epub/business/service/Request$RequestState;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/service/Request$RequestState;->STATE_SUCCEDED:Lde/telekom/epub/business/service/Request$RequestState;

    if-ne v0, v1, :cond_0

    .line 267
    invoke-interface {p2}, Lde/telekom/epub/business/listener/BusinessServiceListener;->onCallFinished()V

    goto :goto_0

    .line 268
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/business/service/Request;->getState()Lde/telekom/epub/business/service/Request$RequestState;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/service/Request$RequestState;->STATE_FAILED:Lde/telekom/epub/business/service/Request$RequestState;

    if-ne v0, v1, :cond_1

    .line 269
    iget-object p1, p1, Lde/telekom/epub/business/service/Request;->fail:Ljava/lang/Throwable;

    invoke-interface {p2, p1}, Lde/telekom/epub/business/listener/BusinessServiceListener;->onCallFailed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public abort(Lde/telekom/epub/business/commands/ServiceCommand;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 79
    invoke-interface {p1}, Lde/telekom/epub/business/commands/ServiceCommand;->getUniqueIdentifier()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "command aborted, command id: %s (%s)"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 80
    iget-object v0, p0, Lde/telekom/epub/business/service/ServiceHelper;->queue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0, p1}, Ljava/util/concurrent/BlockingQueue;->remove(Ljava/lang/Object;)Z

    .line 81
    iget-object v0, p0, Lde/telekom/epub/business/service/ServiceHelper;->requests:Ljava/util/Map;

    invoke-interface {p1}, Lde/telekom/epub/business/commands/ServiceCommand;->getUniqueIdentifier()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/service/Request;

    .line 82
    invoke-direct {p0, v0}, Lde/telekom/epub/business/service/ServiceHelper;->deleteRequest(Lde/telekom/epub/business/service/Request;)V

    .line 85
    iget-object v0, p0, Lde/telekom/epub/business/service/ServiceHelper;->futures:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 86
    iget-object v0, p0, Lde/telekom/epub/business/service/ServiceHelper;->futures:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Future;

    if-eqz v0, :cond_1

    .line 90
    invoke-interface {v0, v2}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 91
    iget-object v0, p0, Lde/telekom/epub/business/service/ServiceHelper;->futures:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method public addFuture(Lde/telekom/epub/business/commands/ServiceCommand;Ljava/util/concurrent/Future;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/commands/ServiceCommand;",
            "Ljava/util/concurrent/Future<",
            "Ljava/lang/Void;",
            ">;)V"
        }
    .end annotation

    .line 114
    iget-object v0, p0, Lde/telekom/epub/business/service/ServiceHelper;->futures:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V
    .locals 1

    .line 130
    invoke-direct {p0, p1}, Lde/telekom/epub/business/service/ServiceHelper;->hasSucceeded(Lde/telekom/epub/business/commands/ServiceCommand;)Z

    move-result v0

    if-eqz v0, :cond_0

    if-nez p3, :cond_0

    .line 131
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/business/service/ServiceHelper;->triggerListener(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;)V

    goto :goto_0

    .line 133
    :cond_0
    invoke-interface {p1}, Lde/telekom/epub/business/commands/ServiceCommand;->getUniqueIdentifier()Ljava/lang/String;

    move-result-object p3

    .line 134
    invoke-direct {p0, p3, p2}, Lde/telekom/epub/business/service/ServiceHelper;->registerServiceListener(Ljava/lang/String;Lde/telekom/epub/business/listener/BusinessServiceListener;)V

    .line 135
    iget-object p2, p0, Lde/telekom/epub/business/service/ServiceHelper;->queue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {p2, p1}, Ljava/util/concurrent/BlockingQueue;->add(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method

.method public execute()V
    .locals 3

    .line 152
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 153
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lde/telekom/epub/business/service/BackendService;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 154
    invoke-virtual {v0, v1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method declared-synchronized onCommandFailed(Lde/telekom/epub/business/commands/ServiceCommand;Ljava/lang/Throwable;)V
    .locals 2

    monitor-enter p0

    .line 186
    :try_start_0
    invoke-interface {p1}, Lde/telekom/epub/business/commands/ServiceCommand;->getUniqueIdentifier()Ljava/lang/String;

    move-result-object v0

    .line 187
    iget-object v1, p0, Lde/telekom/epub/business/service/ServiceHelper;->requests:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/service/Request;

    if-eqz v0, :cond_0

    .line 189
    invoke-virtual {v0, p2}, Lde/telekom/epub/business/service/Request;->onFailed(Ljava/lang/Throwable;)V

    .line 190
    invoke-direct {p0, v0}, Lde/telekom/epub/business/service/ServiceHelper;->expireRequest(Lde/telekom/epub/business/service/Request;)V

    .line 191
    iget-object p2, p0, Lde/telekom/epub/business/service/ServiceHelper;->futures:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 193
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method declared-synchronized onCommandFinished(Lde/telekom/epub/business/commands/ServiceCommand;)V
    .locals 2

    monitor-enter p0

    .line 203
    :try_start_0
    invoke-interface {p1}, Lde/telekom/epub/business/commands/ServiceCommand;->getUniqueIdentifier()Ljava/lang/String;

    move-result-object v0

    .line 204
    iget-object v1, p0, Lde/telekom/epub/business/service/ServiceHelper;->requests:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/service/Request;

    if-eqz v0, :cond_0

    .line 206
    invoke-virtual {v0}, Lde/telekom/epub/business/service/Request;->onSucceed()V

    .line 207
    invoke-direct {p0, v0}, Lde/telekom/epub/business/service/ServiceHelper;->expireRequest(Lde/telekom/epub/business/service/Request;)V

    .line 208
    iget-object v0, p0, Lde/telekom/epub/business/service/ServiceHelper;->futures:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 210
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public pollCommand()Lde/telekom/epub/business/commands/ServiceCommand;
    .locals 1

    .line 219
    iget-object v0, p0, Lde/telekom/epub/business/service/ServiceHelper;->queue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/commands/ServiceCommand;

    return-object v0
.end method

.method public takeCommand()Lde/telekom/epub/business/commands/ServiceCommand;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 254
    iget-object v0, p0, Lde/telekom/epub/business/service/ServiceHelper;->queue:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/commands/ServiceCommand;

    return-object v0
.end method
