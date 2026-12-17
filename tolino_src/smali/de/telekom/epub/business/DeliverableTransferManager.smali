.class public final Lde/telekom/epub/business/DeliverableTransferManager;
.super Ljava/lang/Object;
.source "DeliverableTransferManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/DeliverableTransferManager$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDeliverableTransferManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DeliverableTransferManager.kt\nde/telekom/epub/business/DeliverableTransferManager\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,934:1\n334#2,8:935\n1849#2,2:943\n1#3:945\n*S KotlinDebug\n*F\n+ 1 DeliverableTransferManager.kt\nde/telekom/epub/business/DeliverableTransferManager\n*L\n690#1:935,8\n721#1:943,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000Z\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0006\u0010\u000c\u001a\u00020\rJ\u0018\u0010\u000e\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012J\u001c\u0010\u0013\u001a\u00020\u00142\u000c\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u00162\u0006\u0010\u0011\u001a\u00020\u0012J:\u0010\u0017\u001a\u00020\u00142\u000c\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u00162\u0006\u0010\u0011\u001a\u00020\u00122\u001a\u0010\u0018\u001a\u0016\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u0012\u0012\u0006\u0012\u0004\u0018\u00010\u00070\u0019H\u0002J\u0018\u0010\u001a\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012J\u001c\u0010\u001b\u001a\u00020\u00142\u000c\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u00162\u0006\u0010\u0011\u001a\u00020\u0012J\"\u0010\u001c\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u001d\u001a\u00020\u001eH\u0002J\u0010\u0010\u001f\u001a\u00020\r2\u0006\u0010 \u001a\u00020\u0007H\u0002R\u0016\u0010\u0005\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00070\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\u00070\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006!"
    }
    d2 = {
        "Lde/telekom/epub/business/DeliverableTransferManager;",
        "",
        "httpTransferManager",
        "Lde/telekom/epub/business/HttpTransferManager;",
        "(Lde/telekom/epub/business/HttpTransferManager;)V",
        "currentDownloadHandle",
        "Ljava/util/concurrent/atomic/AtomicReference;",
        "Lde/telekom/epub/business/TransferHandle;",
        "queue",
        "Ljava/util/concurrent/ArrayBlockingQueue;",
        "thread",
        "Ljava/lang/Thread;",
        "abortNonPriorityTasks",
        "",
        "addDownload",
        "deliverable",
        "Lde/telekom/epub/business/beans/BeanDeliverable;",
        "priority",
        "",
        "addDownloads",
        "Lde/telekom/epub/business/MultiTransferHandle;",
        "deliverables",
        "",
        "addMulti",
        "addOp",
        "Lkotlin/Function2;",
        "addUpload",
        "addUploads",
        "checkIfPresentInQueue",
        "transferType",
        "Lde/telekom/epub/business/TransferType;",
        "startTransfer",
        "task",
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
.field private final currentDownloadHandle:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lde/telekom/epub/business/TransferHandle;",
            ">;"
        }
    .end annotation
.end field

.field private final httpTransferManager:Lde/telekom/epub/business/HttpTransferManager;

.field private final queue:Ljava/util/concurrent/ArrayBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ArrayBlockingQueue<",
            "Lde/telekom/epub/business/TransferHandle;",
            ">;"
        }
    .end annotation
.end field

.field private final thread:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Lde/telekom/epub/business/HttpTransferManager;)V
    .locals 2

    const-string v0, "httpTransferManager"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 610
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/DeliverableTransferManager;->httpTransferManager:Lde/telekom/epub/business/HttpTransferManager;

    .line 611
    new-instance p1, Ljava/util/concurrent/ArrayBlockingQueue;

    const/16 v0, 0x400

    invoke-direct {p1, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object p1, p0, Lde/telekom/epub/business/DeliverableTransferManager;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 612
    new-instance p1, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/DeliverableTransferManager;->currentDownloadHandle:Ljava/util/concurrent/atomic/AtomicReference;

    .line 614
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$dKKvgZME0TafIBxQcDbRK7mgPJ0;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$dKKvgZME0TafIBxQcDbRK7mgPJ0;-><init>(Lde/telekom/epub/business/DeliverableTransferManager;)V

    .line 639
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v1

    invoke-interface {v1}, Lkotlin/reflect/KClass;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 614
    invoke-direct {p1, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object p1, p0, Lde/telekom/epub/business/DeliverableTransferManager;->thread:Ljava/lang/Thread;

    .line 642
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private final addMulti(Ljava/util/List;ZLkotlin/jvm/functions/Function2;)Lde/telekom/epub/business/MultiTransferHandle;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;Z",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            "-",
            "Ljava/lang/Boolean;",
            "Lde/telekom/epub/business/TransferHandle;",
            ">;)",
            "Lde/telekom/epub/business/MultiTransferHandle;"
        }
    .end annotation

    .line 798
    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_2

    .line 800
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 801
    invoke-static {}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->create()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v1

    .line 802
    new-instance v2, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v2}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    .line 804
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/List;

    .line 806
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 807
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-interface {p3, v4, v5}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lde/telekom/epub/business/TransferHandle;

    if-nez v5, :cond_0

    goto :goto_0

    .line 808
    :cond_0
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 812
    invoke-virtual {v5}, Lde/telekom/epub/business/TransferHandle;->getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v6

    .line 813
    invoke-virtual {v6}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->onErrorComplete()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v6

    .line 814
    invoke-virtual {v6}, Lio/reactivex/rxjava3/core/Observable;->firstElement()Lio/reactivex/rxjava3/core/Maybe;

    move-result-object v6

    .line 815
    new-instance v7, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$40EODZt0JpiQt-QuqRjyNcQBigQ;

    invoke-direct {v7, v1, v5}, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$40EODZt0JpiQt-QuqRjyNcQBigQ;-><init>(Lio/reactivex/rxjava3/subjects/ReplaySubject;Lde/telekom/epub/business/TransferHandle;)V

    sget-object v8, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$nZ9RevxySSfXh8VTi8btRWGH4uM;->INSTANCE:Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$nZ9RevxySSfXh8VTi8btRWGH4uM;

    invoke-virtual {v6, v7, v8}, Lio/reactivex/rxjava3/core/Maybe;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v6

    .line 812
    invoke-virtual {v2, v6}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    .line 819
    invoke-virtual {v5}, Lde/telekom/epub/business/TransferHandle;->getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v6

    sget-object v7, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$MQgDj_ZrfVQkLV35LqUSVHND4bw;->INSTANCE:Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$MQgDj_ZrfVQkLV35LqUSVHND4bw;

    .line 820
    new-instance v8, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$1zfcllZNJolC97JOSLjWQ8zRV_0;

    invoke-direct {v8, v1, v4}, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$1zfcllZNJolC97JOSLjWQ8zRV_0;-><init>(Lio/reactivex/rxjava3/subjects/ReplaySubject;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    new-instance v9, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$xeFw6DKqu4embKJhmPeDpWv7dJM;

    invoke-direct {v9, v1, v4}, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$xeFw6DKqu4embKJhmPeDpWv7dJM;-><init>(Lio/reactivex/rxjava3/subjects/ReplaySubject;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-virtual {v6, v7, v8, v9}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v4

    .line 819
    invoke-virtual {v2, v4}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    .line 826
    invoke-virtual {v5}, Lde/telekom/epub/business/TransferHandle;->getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v4

    invoke-virtual {v4}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->onErrorComplete()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v4

    invoke-virtual {v4}, Lio/reactivex/rxjava3/core/Observable;->ignoreElements()Lio/reactivex/rxjava3/core/Completable;

    move-result-object v4

    const-string v5, "handle.subject.onErrorComplete().ignoreElements()"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 830
    :cond_1
    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3}, Lio/reactivex/rxjava3/core/Completable;->merge(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Completable;

    move-result-object p1

    .line 832
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/reactivex/rxjava3/core/Completable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Completable;

    move-result-object p1

    .line 833
    new-instance p2, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$sSsNacE8y_aUWp-JjE0wSOvK1so;

    invoke-direct {p2, v1}, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$sSsNacE8y_aUWp-JjE0wSOvK1so;-><init>(Lio/reactivex/rxjava3/subjects/ReplaySubject;)V

    sget-object p3, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$y-9LMndmnXCHO_oGvtK8N-9lb3o;->INSTANCE:Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$y-9LMndmnXCHO_oGvtK8N-9lb3o;

    invoke-virtual {p1, p2, p3}, Lio/reactivex/rxjava3/core/Completable;->subscribe(Lio/reactivex/rxjava3/functions/Action;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 831
    invoke-virtual {v2, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    .line 837
    new-instance p1, Lde/telekom/epub/business/MultiTransferHandle;

    check-cast v0, Ljava/util/List;

    const-string p2, "channel"

    invoke-static {v1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p1, v0, v1, v2}, Lde/telekom/epub/business/MultiTransferHandle;-><init>(Ljava/util/List;Lio/reactivex/rxjava3/subjects/ReplaySubject;Lio/reactivex/rxjava3/disposables/CompositeDisposable;)V

    return-object p1

    .line 798
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "list must not be empty"

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Throwable;

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method private static final addMulti$lambda-13(Lio/reactivex/rxjava3/subjects/ReplaySubject;Lde/telekom/epub/business/TransferHandle;Lde/telekom/epub/business/DeliverableTransferProgress;)V
    .locals 0

    const-string p2, "$handle"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 816
    new-instance p2, Lde/telekom/epub/business/TransferProgressNextDeliverable;

    invoke-direct {p2, p1}, Lde/telekom/epub/business/TransferProgressNextDeliverable;-><init>(Lde/telekom/epub/business/TransferHandle;)V

    invoke-virtual {p0, p2}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->onNext(Ljava/lang/Object;)V

    return-void
.end method

.method private static final addMulti$lambda-14(Ljava/lang/Throwable;)V
    .locals 1

    .line 817
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    invoke-virtual {v0, p0}, Ltimber/log/Timber$Forest;->e(Ljava/lang/Throwable;)V

    return-void
.end method

.method private static final addMulti$lambda-15(Lde/telekom/epub/business/DeliverableTransferProgress;)V
    .locals 0

    return-void
.end method

.method private static final addMulti$lambda-16(Lio/reactivex/rxjava3/subjects/ReplaySubject;Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/Throwable;)V
    .locals 2

    const-string v0, "$deliverable"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 822
    new-instance v0, Lde/telekom/epub/business/TransferProgressDeliverableError;

    const-string v1, "it"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, p1, p2}, Lde/telekom/epub/business/TransferProgressDeliverableError;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v0}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->onNext(Ljava/lang/Object;)V

    return-void
.end method

.method private static final addMulti$lambda-17(Lio/reactivex/rxjava3/subjects/ReplaySubject;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    const-string v0, "$deliverable"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 823
    new-instance v0, Lde/telekom/epub/business/TransferProgressDeliverableFinished;

    invoke-direct {v0, p1}, Lde/telekom/epub/business/TransferProgressDeliverableFinished;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-virtual {p0, v0}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->onNext(Ljava/lang/Object;)V

    return-void
.end method

.method private static final addMulti$lambda-18(Lio/reactivex/rxjava3/subjects/ReplaySubject;)V
    .locals 0

    .line 834
    invoke-virtual {p0}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->onComplete()V

    return-void
.end method

.method private static final addMulti$lambda-19(Ljava/lang/Throwable;)V
    .locals 1

    .line 835
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    invoke-virtual {v0, p0}, Ltimber/log/Timber$Forest;->e(Ljava/lang/Throwable;)V

    return-void
.end method

.method private final checkIfPresentInQueue(Lde/telekom/epub/business/beans/BeanDeliverable;ZLde/telekom/epub/business/TransferType;)Lde/telekom/epub/business/TransferHandle;
    .locals 5

    .line 689
    iget-object v0, p0, Lde/telekom/epub/business/DeliverableTransferManager;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    monitor-enter v0

    .line 690
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/business/DeliverableTransferManager;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    check-cast v1, Ljava/lang/Iterable;

    const/4 v2, 0x0

    .line 936
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, -0x1

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    if-gez v2, :cond_0

    .line 937
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    .line 938
    :cond_0
    check-cast v3, Lde/telekom/epub/business/TransferHandle;

    .line 690
    invoke-virtual {v3}, Lde/telekom/epub/business/TransferHandle;->getDeliverable()Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v3

    invoke-static {v3, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, -0x1

    :goto_1
    const/4 v1, 0x0

    if-eq v2, v4, :cond_4

    .line 693
    iget-object p1, p0, Lde/telekom/epub/business/DeliverableTransferManager;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1, v2}, Lkotlin/collections/CollectionsKt;->elementAt(Ljava/lang/Iterable;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/TransferHandle;

    .line 694
    invoke-virtual {p1}, Lde/telekom/epub/business/TransferHandle;->getType()Lde/telekom/epub/business/TransferType;

    move-result-object v2

    if-ne v2, p3, :cond_7

    if-eqz p2, :cond_3

    invoke-virtual {p1}, Lde/telekom/epub/business/TransferHandle;->getPriority()Z

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p2, :cond_7

    .line 698
    :cond_3
    monitor-exit v0

    return-object p1

    .line 703
    :cond_4
    :try_start_1
    iget-object v2, p0, Lde/telekom/epub/business/DeliverableTransferManager;->currentDownloadHandle:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/TransferHandle;

    if-nez v2, :cond_5

    move-object v3, v1

    goto :goto_2

    .line 704
    :cond_5
    invoke-virtual {v2}, Lde/telekom/epub/business/TransferHandle;->getDeliverable()Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v3

    :goto_2
    invoke-static {v3, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-virtual {v2}, Lde/telekom/epub/business/TransferHandle;->getType()Lde/telekom/epub/business/TransferType;

    move-result-object p1

    if-ne p1, p3, :cond_7

    if-eqz p2, :cond_6

    const/4 p1, 0x1

    .line 707
    invoke-virtual {v2, p1}, Lde/telekom/epub/business/TransferHandle;->setPriority(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 710
    :cond_6
    monitor-exit v0

    return-object v2

    .line 714
    :cond_7
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p1

    monitor-exit v0

    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method

.method public static synthetic lambda$1zfcllZNJolC97JOSLjWQ8zRV_0(Lio/reactivex/rxjava3/subjects/ReplaySubject;Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lde/telekom/epub/business/DeliverableTransferManager;->addMulti$lambda-16(Lio/reactivex/rxjava3/subjects/ReplaySubject;Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$40EODZt0JpiQt-QuqRjyNcQBigQ(Lio/reactivex/rxjava3/subjects/ReplaySubject;Lde/telekom/epub/business/TransferHandle;Lde/telekom/epub/business/DeliverableTransferProgress;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lde/telekom/epub/business/DeliverableTransferManager;->addMulti$lambda-13(Lio/reactivex/rxjava3/subjects/ReplaySubject;Lde/telekom/epub/business/TransferHandle;Lde/telekom/epub/business/DeliverableTransferProgress;)V

    return-void
.end method

.method public static synthetic lambda$5guyDeR7wwS5snYc3bbQGC5huGY(Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/concurrent/CountDownLatch;Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lde/telekom/epub/business/DeliverableTransferManager;->startTransfer$lambda-2(Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/concurrent/CountDownLatch;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$MQgDj_ZrfVQkLV35LqUSVHND4bw(Lde/telekom/epub/business/DeliverableTransferProgress;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/DeliverableTransferManager;->addMulti$lambda-15(Lde/telekom/epub/business/DeliverableTransferProgress;)V

    return-void
.end method

.method public static synthetic lambda$dKKvgZME0TafIBxQcDbRK7mgPJ0(Lde/telekom/epub/business/DeliverableTransferManager;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/DeliverableTransferManager;->thread$lambda-0(Lde/telekom/epub/business/DeliverableTransferManager;)V

    return-void
.end method

.method public static synthetic lambda$nZ9RevxySSfXh8VTi8btRWGH4uM(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/DeliverableTransferManager;->addMulti$lambda-14(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$sSsNacE8y_aUWp-JjE0wSOvK1so(Lio/reactivex/rxjava3/subjects/ReplaySubject;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/DeliverableTransferManager;->addMulti$lambda-18(Lio/reactivex/rxjava3/subjects/ReplaySubject;)V

    return-void
.end method

.method public static synthetic lambda$xeFw6DKqu4embKJhmPeDpWv7dJM(Lio/reactivex/rxjava3/subjects/ReplaySubject;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/business/DeliverableTransferManager;->addMulti$lambda-17(Lio/reactivex/rxjava3/subjects/ReplaySubject;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method public static synthetic lambda$xu-jsJlbKX0wniwBcHIn-FoAUMg(Ljava/util/concurrent/CountDownLatch;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/DeliverableTransferManager;->startTransfer$lambda-1(Ljava/util/concurrent/CountDownLatch;)V

    return-void
.end method

.method public static synthetic lambda$y-9LMndmnXCHO_oGvtK8N-9lb3o(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/DeliverableTransferManager;->addMulti$lambda-19(Ljava/lang/Throwable;)V

    return-void
.end method

.method private final startTransfer(Lde/telekom/epub/business/TransferHandle;)V
    .locals 5

    .line 647
    invoke-virtual {p1}, Lde/telekom/epub/business/TransferHandle;->isAborted()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 648
    sget-object p1, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Task was aborted before starting, exiting early"

    invoke-virtual {p1, v1, v0}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 653
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/business/TransferHandle;->getDeliverable()Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    const/4 v2, 0x1

    if-eq v0, v1, :cond_1

    .line 654
    invoke-static {}, Lde/telekom/epub/business/rxnet/RxManager;->invokeConnAuth()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    goto :goto_0

    .line 657
    :cond_1
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Observable;->just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 660
    :goto_0
    invoke-virtual {p1}, Lde/telekom/epub/business/TransferHandle;->getType()Lde/telekom/epub/business/TransferType;

    move-result-object v1

    sget-object v3, Lde/telekom/epub/business/DeliverableTransferManager$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v1}, Lde/telekom/epub/business/TransferType;->ordinal()I

    move-result v1

    aget v1, v3, v1

    const-string v3, "auth"

    if-eq v1, v2, :cond_3

    const/4 v4, 0x2

    if-ne v1, v4, :cond_2

    .line 662
    sget-object v1, Lde/telekom/epub/business/Upload;->INSTANCE:Lde/telekom/epub/business/Upload;

    iget-object v4, p0, Lde/telekom/epub/business/DeliverableTransferManager;->httpTransferManager:Lde/telekom/epub/business/HttpTransferManager;

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v4, p1, v0}, Lde/telekom/epub/business/Upload;->start(Lde/telekom/epub/business/HttpTransferManager;Lde/telekom/epub/business/TransferHandle;Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Completable;

    move-result-object v0

    goto :goto_1

    :cond_2
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    .line 661
    :cond_3
    sget-object v1, Lde/telekom/epub/business/Download;->INSTANCE:Lde/telekom/epub/business/Download;

    iget-object v4, p0, Lde/telekom/epub/business/DeliverableTransferManager;->httpTransferManager:Lde/telekom/epub/business/HttpTransferManager;

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v4, p1, v0}, Lde/telekom/epub/business/Download;->start(Lde/telekom/epub/business/HttpTransferManager;Lde/telekom/epub/business/TransferHandle;Lio/reactivex/rxjava3/core/Observable;)Lio/reactivex/rxjava3/core/Completable;

    move-result-object v0

    .line 665
    :goto_1
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 666
    invoke-virtual {p1, v1}, Lde/telekom/epub/business/TransferHandle;->setLatch(Ljava/util/concurrent/CountDownLatch;)V

    .line 667
    new-instance v2, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v2}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    .line 668
    new-instance v3, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$xu-jsJlbKX0wniwBcHIn-FoAUMg;

    invoke-direct {v3, v1}, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$xu-jsJlbKX0wniwBcHIn-FoAUMg;-><init>(Ljava/util/concurrent/CountDownLatch;)V

    new-instance v4, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$5guyDeR7wwS5snYc3bbQGC5huGY;

    invoke-direct {v4, v2, v1}, Lde/telekom/epub/business/-$$Lambda$DeliverableTransferManager$5guyDeR7wwS5snYc3bbQGC5huGY;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v0, v3, v4}, Lio/reactivex/rxjava3/core/Completable;->subscribe(Lio/reactivex/rxjava3/functions/Action;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    .line 673
    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->await()V

    .line 674
    invoke-interface {v0}, Lio/reactivex/rxjava3/disposables/Disposable;->dispose()V

    const/4 v0, 0x0

    .line 675
    invoke-virtual {p1, v0}, Lde/telekom/epub/business/TransferHandle;->setLatch(Ljava/util/concurrent/CountDownLatch;)V

    .line 677
    iget-object p1, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Throwable;

    if-nez p1, :cond_4

    return-void

    .line 679
    :cond_4
    throw p1
.end method

.method private static final startTransfer$lambda-1(Ljava/util/concurrent/CountDownLatch;)V
    .locals 1

    const-string v0, "$latch"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 668
    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method private static final startTransfer$lambda-2(Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/concurrent/CountDownLatch;Ljava/lang/Throwable;)V
    .locals 1

    const-string v0, "$error"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$latch"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 669
    iput-object p2, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 670
    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method private static final thread$lambda-0(Lde/telekom/epub/business/DeliverableTransferManager;)V
    .locals 3

    const-string/jumbo v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 618
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/business/DeliverableTransferManager;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/TransferHandle;

    .line 619
    iget-object v1, p0, Lde/telekom/epub/business/DeliverableTransferManager;->currentDownloadHandle:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    const/4 v1, 0x0

    .line 623
    :try_start_0
    invoke-virtual {v0}, Lde/telekom/epub/business/TransferHandle;->needsTransfer()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string/jumbo v2, "task"

    .line 624
    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lde/telekom/epub/business/DeliverableTransferManager;->startTransfer(Lde/telekom/epub/business/TransferHandle;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 630
    :cond_0
    iget-object v2, p0, Lde/telekom/epub/business/DeliverableTransferManager;->currentDownloadHandle:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 633
    invoke-virtual {v0}, Lde/telekom/epub/business/TransferHandle;->isAborted()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 634
    invoke-virtual {v0}, Lde/telekom/epub/business/TransferHandle;->getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/business/TransferAborted;

    invoke-direct {v1}, Lde/telekom/epub/business/TransferAborted;-><init>()V

    check-cast v1, Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->onError(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 636
    :cond_1
    invoke-virtual {v0}, Lde/telekom/epub/business/TransferHandle;->getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->onComplete()V

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 627
    :try_start_1
    invoke-virtual {v0}, Lde/telekom/epub/business/TransferHandle;->getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v0

    invoke-virtual {v0, v2}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->onError(Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 630
    iget-object v0, p0, Lde/telekom/epub/business/DeliverableTransferManager;->currentDownloadHandle:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    goto :goto_0

    :catchall_1
    move-exception v0

    iget-object p0, p0, Lde/telekom/epub/business/DeliverableTransferManager;->currentDownloadHandle:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {p0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method


# virtual methods
.method public final abortNonPriorityTasks()V
    .locals 7

    .line 719
    iget-object v0, p0, Lde/telekom/epub/business/DeliverableTransferManager;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    monitor-enter v0

    .line 721
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/business/DeliverableTransferManager;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    check-cast v1, Ljava/lang/Iterable;

    .line 943
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/business/TransferHandle;

    .line 722
    invoke-virtual {v4}, Lde/telekom/epub/business/TransferHandle;->getPriority()Z

    move-result v6

    if-nez v6, :cond_0

    .line 724
    invoke-virtual {v4}, Lde/telekom/epub/business/TransferHandle;->abort()V

    const/4 v3, 0x0

    goto :goto_0

    :cond_1
    if-nez v3, :cond_5

    .line 727
    iget-object v1, p0, Lde/telekom/epub/business/DeliverableTransferManager;->currentDownloadHandle:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/TransferHandle;

    if-nez v1, :cond_3

    :cond_2
    const/4 v2, 0x0

    goto :goto_1

    :cond_3
    invoke-virtual {v1}, Lde/telekom/epub/business/TransferHandle;->getPriority()Z

    move-result v1

    if-nez v1, :cond_2

    :goto_1
    if-eqz v2, :cond_5

    .line 728
    iget-object v1, p0, Lde/telekom/epub/business/DeliverableTransferManager;->currentDownloadHandle:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/TransferHandle;

    if-nez v1, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v1}, Lde/telekom/epub/business/TransferHandle;->abort()V

    .line 730
    :cond_5
    :goto_2
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 719
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    goto :goto_4

    :goto_3
    throw v1

    :goto_4
    goto :goto_3
.end method

.method public final addDownload(Lde/telekom/epub/business/beans/BeanDeliverable;Z)Lde/telekom/epub/business/TransferHandle;
    .locals 4

    const-string v0, "deliverable"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 742
    iget-object v0, p0, Lde/telekom/epub/business/DeliverableTransferManager;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    monitor-enter v0

    .line 743
    :try_start_0
    sget-object v1, Lde/telekom/epub/business/TransferType;->Download:Lde/telekom/epub/business/TransferType;

    invoke-direct {p0, p1, p2, v1}, Lde/telekom/epub/business/DeliverableTransferManager;->checkIfPresentInQueue(Lde/telekom/epub/business/beans/BeanDeliverable;ZLde/telekom/epub/business/TransferType;)Lde/telekom/epub/business/TransferHandle;

    move-result-object v1

    if-nez v1, :cond_1

    if-eqz p2, :cond_0

    .line 748
    invoke-virtual {p0}, Lde/telekom/epub/business/DeliverableTransferManager;->abortNonPriorityTasks()V

    .line 751
    :cond_0
    invoke-static {}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->create()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v1

    const-string v2, "create()"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 752
    new-instance v2, Lde/telekom/epub/business/TransferHandle;

    sget-object v3, Lde/telekom/epub/business/TransferType;->Download:Lde/telekom/epub/business/TransferType;

    invoke-direct {v2, p1, v1, p2, v3}, Lde/telekom/epub/business/TransferHandle;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;Lio/reactivex/rxjava3/subjects/ReplaySubject;ZLde/telekom/epub/business/TransferType;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 754
    :try_start_1
    iget-object p1, p0, Lde/telekom/epub/business/DeliverableTransferManager;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {p1, v2}, Ljava/util/concurrent/ArrayBlockingQueue;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 757
    :try_start_2
    move-object v2, p1

    check-cast v2, Lde/telekom/epub/business/TransferHandle;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 753
    :goto_0
    monitor-exit v0

    return-object v2

    .line 743
    :cond_1
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p1

    .line 753
    monitor-exit v0

    throw p1
.end method

.method public final addDownloads(Ljava/util/List;Z)Lde/telekom/epub/business/MultiTransferHandle;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;Z)",
            "Lde/telekom/epub/business/MultiTransferHandle;"
        }
    .end annotation

    const-string v0, "deliverables"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 850
    new-instance v0, Lde/telekom/epub/business/DeliverableTransferManager$addDownloads$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/DeliverableTransferManager$addDownloads$1;-><init>(Ljava/lang/Object;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-direct {p0, p1, p2, v0}, Lde/telekom/epub/business/DeliverableTransferManager;->addMulti(Ljava/util/List;ZLkotlin/jvm/functions/Function2;)Lde/telekom/epub/business/MultiTransferHandle;

    move-result-object p1

    return-object p1
.end method

.method public final addUpload(Lde/telekom/epub/business/beans/BeanDeliverable;Z)Lde/telekom/epub/business/TransferHandle;
    .locals 4

    const-string v0, "deliverable"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x2

    new-array v0, v0, [Lde/telekom/epub/business/types/DocumentType;

    .line 765
    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 766
    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 764
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 767
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 770
    iget-object v0, p0, Lde/telekom/epub/business/DeliverableTransferManager;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    monitor-enter v0

    .line 771
    :try_start_0
    sget-object v1, Lde/telekom/epub/business/TransferType;->Upload:Lde/telekom/epub/business/TransferType;

    invoke-direct {p0, p1, p2, v1}, Lde/telekom/epub/business/DeliverableTransferManager;->checkIfPresentInQueue(Lde/telekom/epub/business/beans/BeanDeliverable;ZLde/telekom/epub/business/TransferType;)Lde/telekom/epub/business/TransferHandle;

    move-result-object v1

    if-nez v1, :cond_1

    if-eqz p2, :cond_0

    .line 774
    invoke-virtual {p0}, Lde/telekom/epub/business/DeliverableTransferManager;->abortNonPriorityTasks()V

    .line 777
    :cond_0
    invoke-static {}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->create()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v1

    const-string v2, "create()"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 778
    new-instance v2, Lde/telekom/epub/business/TransferHandle;

    sget-object v3, Lde/telekom/epub/business/TransferType;->Upload:Lde/telekom/epub/business/TransferType;

    invoke-direct {v2, p1, v1, p2, v3}, Lde/telekom/epub/business/TransferHandle;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;Lio/reactivex/rxjava3/subjects/ReplaySubject;ZLde/telekom/epub/business/TransferType;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 781
    :try_start_1
    iget-object p1, p0, Lde/telekom/epub/business/DeliverableTransferManager;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {p1, v2}, Ljava/util/concurrent/ArrayBlockingQueue;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 784
    :try_start_2
    move-object v2, p1

    check-cast v2, Lde/telekom/epub/business/TransferHandle;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 780
    :goto_0
    monitor-exit v0

    return-object v2

    .line 771
    :cond_1
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p1

    .line 780
    monitor-exit v0

    throw p1

    :cond_2
    const-string p1, "Invalid deliverable type"

    .line 763
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    check-cast p2, Ljava/lang/Throwable;

    throw p2
.end method

.method public final addUploads(Ljava/util/List;Z)Lde/telekom/epub/business/MultiTransferHandle;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;Z)",
            "Lde/telekom/epub/business/MultiTransferHandle;"
        }
    .end annotation

    const-string v0, "deliverables"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 862
    new-instance v0, Lde/telekom/epub/business/DeliverableTransferManager$addUploads$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/business/DeliverableTransferManager$addUploads$1;-><init>(Ljava/lang/Object;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-direct {p0, p1, p2, v0}, Lde/telekom/epub/business/DeliverableTransferManager;->addMulti(Ljava/util/List;ZLkotlin/jvm/functions/Function2;)Lde/telekom/epub/business/MultiTransferHandle;

    move-result-object p1

    return-object p1
.end method
