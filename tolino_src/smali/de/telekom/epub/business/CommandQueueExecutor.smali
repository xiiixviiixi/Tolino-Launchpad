.class public final Lde/telekom/epub/business/CommandQueueExecutor;
.super Ljava/lang/Object;
.source "CommandQueueExecutor.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/CommandQueueExecutor$Task;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001:\u0001\u0013B\u0019\u0012\u0012\u0010\u0002\u001a\u000e\u0012\u0004\u0012\u00020\u0000\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0002\u0010\u0005J(\u0010\u000b\u001a\u00020\u00042\u000c\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00020\u00010\r2\u0012\u0010\u000e\u001a\u000e\u0012\u0004\u0012\u00020\u0001\u0012\u0004\u0012\u00020\u00040\u0003J\u0006\u0010\u000f\u001a\u00020\u0010J\u0006\u0010\u0011\u001a\u00020\u0012R\u0014\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0002\u001a\u000e\u0012\u0004\u0012\u00020\u0000\u0012\u0004\u0012\u00020\u00040\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Lde/telekom/epub/business/CommandQueueExecutor;",
        "",
        "doneCallback",
        "Lkotlin/Function1;",
        "",
        "(Lkotlin/jvm/functions/Function1;)V",
        "channel",
        "Ljava/util/concurrent/BlockingQueue;",
        "Lde/telekom/epub/business/CommandQueueExecutor$Task;",
        "executorThread",
        "Ljava/lang/Thread;",
        "addCommand",
        "command",
        "Lkotlin/Function0;",
        "callback",
        "empty",
        "",
        "getQueueLen",
        "",
        "Task",
        "ePub_V200_eInk_api19Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field private channel:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Lde/telekom/epub/business/CommandQueueExecutor$Task;",
            ">;"
        }
    .end annotation
.end field

.field private final doneCallback:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lde/telekom/epub/business/CommandQueueExecutor;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private executorThread:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lde/telekom/epub/business/CommandQueueExecutor;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "doneCallback"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/CommandQueueExecutor;->doneCallback:Lkotlin/jvm/functions/Function1;

    .line 23
    new-instance p1, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {p1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    check-cast p1, Ljava/util/concurrent/BlockingQueue;

    iput-object p1, p0, Lde/telekom/epub/business/CommandQueueExecutor;->channel:Ljava/util/concurrent/BlockingQueue;

    .line 24
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lde/telekom/epub/business/-$$Lambda$CommandQueueExecutor$vnXTgQvvORJ43oLoTVWHYIyv4C8;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/-$$Lambda$CommandQueueExecutor$vnXTgQvvORJ43oLoTVWHYIyv4C8;-><init>(Lde/telekom/epub/business/CommandQueueExecutor;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lde/telekom/epub/business/CommandQueueExecutor;->executorThread:Ljava/lang/Thread;

    .line 40
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static final executorThread$lambda-0(Lde/telekom/epub/business/CommandQueueExecutor;)V
    .locals 4

    const-string/jumbo v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/business/CommandQueueExecutor;->channel:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/CommandQueueExecutor$Task;

    invoke-virtual {v0}, Lde/telekom/epub/business/CommandQueueExecutor$Task;->component1()Lkotlin/jvm/functions/Function0;

    move-result-object v1

    invoke-virtual {v0}, Lde/telekom/epub/business/CommandQueueExecutor$Task;->component2()Lkotlin/jvm/functions/Function1;

    move-result-object v0

    .line 28
    :try_start_0
    invoke-interface {v1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 30
    sget-object v2, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    move-object v3, v1

    check-cast v3, Ljava/lang/Throwable;

    invoke-virtual {v2, v3}, Ltimber/log/Timber$Forest;->e(Ljava/lang/Throwable;)V

    .line 34
    :goto_1
    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    iget-object v0, p0, Lde/telekom/epub/business/CommandQueueExecutor;->doneCallback:Lkotlin/jvm/functions/Function1;

    invoke-interface {v0, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method public static synthetic lambda$vnXTgQvvORJ43oLoTVWHYIyv4C8(Lde/telekom/epub/business/CommandQueueExecutor;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/CommandQueueExecutor;->executorThread$lambda-0(Lde/telekom/epub/business/CommandQueueExecutor;)V

    return-void
.end method


# virtual methods
.method public final addCommand(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "+",
            "Ljava/lang/Object;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Object;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "command"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "callback"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    new-instance v0, Lde/telekom/epub/business/CommandQueueExecutor$Task;

    invoke-direct {v0, p1, p2}, Lde/telekom/epub/business/CommandQueueExecutor$Task;-><init>(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V

    .line 54
    iget-object p1, p0, Lde/telekom/epub/business/CommandQueueExecutor;->channel:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {p1, v0}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V

    return-void
.end method

.method public final empty()Z
    .locals 1

    .line 58
    iget-object v0, p0, Lde/telekom/epub/business/CommandQueueExecutor;->channel:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public final getQueueLen()I
    .locals 1

    .line 62
    iget-object v0, p0, Lde/telekom/epub/business/CommandQueueExecutor;->channel:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->size()I

    move-result v0

    return v0
.end method
