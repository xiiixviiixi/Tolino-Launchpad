.class public final Lde/telekom/epub/business/FontImporter;
.super Ljava/lang/Object;
.source "BookFileTracker.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0006\u0010\u0008\u001a\u00020\u0005R\u0014\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\t"
    }
    d2 = {
        "Lde/telekom/epub/business/FontImporter;",
        "",
        "()V",
        "events",
        "Ljava/util/concurrent/ArrayBlockingQueue;",
        "",
        "runner",
        "Ljava/lang/Thread;",
        "triggerImport",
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
.field private final events:Ljava/util/concurrent/ArrayBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ArrayBlockingQueue<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final runner:Ljava/lang/Thread;


# direct methods
.method public constructor <init>()V
    .locals 9

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lde/telekom/epub/business/FontImporter;->events:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 100
    new-instance v0, Lde/telekom/epub/business/FontImporter$runner$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/FontImporter$runner$1;-><init>(Lde/telekom/epub/business/FontImporter;)V

    move-object v6, v0

    check-cast v6, Lkotlin/jvm/functions/Function0;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v7, 0x1f

    const/4 v8, 0x0

    invoke-static/range {v1 .. v8}, Lkotlin/concurrent/ThreadsKt;->thread$default(ZZLjava/lang/ClassLoader;Ljava/lang/String;ILkotlin/jvm/functions/Function0;ILjava/lang/Object;)Ljava/lang/Thread;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/FontImporter;->runner:Ljava/lang/Thread;

    return-void
.end method

.method public static final synthetic access$getEvents$p(Lde/telekom/epub/business/FontImporter;)Ljava/util/concurrent/ArrayBlockingQueue;
    .locals 0

    .line 98
    iget-object p0, p0, Lde/telekom/epub/business/FontImporter;->events:Ljava/util/concurrent/ArrayBlockingQueue;

    return-object p0
.end method


# virtual methods
.method public final triggerImport()V
    .locals 2

    .line 111
    iget-object v0, p0, Lde/telekom/epub/business/FontImporter;->events:Ljava/util/concurrent/ArrayBlockingQueue;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;->put(Ljava/lang/Object;)V

    return-void
.end method
