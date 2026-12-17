.class public final Lde/telekom/epub/business/AutoSyncManager;
.super Ljava/lang/Object;
.source "AutoSyncManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/AutoSyncManager$Events;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAutoSyncManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AutoSyncManager.kt\nde/telekom/epub/business/AutoSyncManager\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,341:1\n1000#2,2:342\n*S KotlinDebug\n*F\n+ 1 AutoSyncManager.kt\nde/telekom/epub/business/AutoSyncManager\n*L\n157#1:342,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0018\u0000 \u001a2\u00020\u0001:\u0001\u001aB\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0010\u0010\u000e\u001a\u00020\u000b2\u0006\u0010\u000f\u001a\u00020\u0010H\u0002J\u0018\u0010\u0011\u001a\u0012\u0012\u0004\u0012\u00020\u00130\u0012j\u0008\u0012\u0004\u0012\u00020\u0013`\u0014H\u0002J\u0018\u0010\u0015\u001a\u0012\u0012\u0004\u0012\u00020\u00130\u0012j\u0008\u0012\u0004\u0012\u00020\u0013`\u0014H\u0002J\u0008\u0010\u0016\u001a\u00020\u000bH\u0002J\u0008\u0010\u0017\u001a\u00020\u000bH\u0002J\u0008\u0010\u0018\u001a\u00020\u000bH\u0002J\u0008\u0010\u0019\u001a\u00020\u000bH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R<\u0010\t\u001a0\u0012\u000c\u0012\n \u000c*\u0004\u0018\u00010\u000b0\u000b \u000c*\u0017\u0012\u000c\u0012\n \u000c*\u0004\u0018\u00010\u000b0\u000b\u0018\u00010\n\u00a2\u0006\u0002\u0008\r0\n\u00a2\u0006\u0002\u0008\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001b"
    }
    d2 = {
        "Lde/telekom/epub/business/AutoSyncManager;",
        "",
        "application",
        "Lde/telekom/epub/application/EPubApplication;",
        "(Lde/telekom/epub/application/EPubApplication;)V",
        "disposable",
        "Lio/reactivex/rxjava3/disposables/CompositeDisposable;",
        "lastSync",
        "Ljava/util/concurrent/atomic/AtomicLong;",
        "localBus",
        "Lio/reactivex/rxjava3/subjects/PublishSubject;",
        "",
        "kotlin.jvm.PlatformType",
        "Lio/reactivex/rxjava3/annotations/NonNull;",
        "awaitTransfers",
        "handle",
        "Lde/telekom/epub/business/MultiTransferHandle;",
        "compileDownloadList",
        "Ljava/util/ArrayList;",
        "Lde/telekom/epub/business/beans/BeanDeliverable;",
        "Lkotlin/collections/ArrayList;",
        "compileUploadList",
        "performDownloads",
        "performSync",
        "performUploads",
        "startSync",
        "Events",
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


# static fields
.field public static final Events:Lde/telekom/epub/business/AutoSyncManager$Events;


# instance fields
.field private final application:Lde/telekom/epub/application/EPubApplication;

.field private final disposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field private final lastSync:Ljava/util/concurrent/atomic/AtomicLong;

.field private final localBus:Lio/reactivex/rxjava3/subjects/PublishSubject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/rxjava3/subjects/PublishSubject<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lde/telekom/epub/business/AutoSyncManager$Events;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lde/telekom/epub/business/AutoSyncManager$Events;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lde/telekom/epub/business/AutoSyncManager;->Events:Lde/telekom/epub/business/AutoSyncManager$Events;

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/application/EPubApplication;)V
    .locals 4

    const-string v0, "application"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/AutoSyncManager;->application:Lde/telekom/epub/application/EPubApplication;

    .line 125
    new-instance p1, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/AutoSyncManager;->disposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 126
    new-instance p1, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v0, 0x0

    invoke-direct {p1, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object p1, p0, Lde/telekom/epub/business/AutoSyncManager;->lastSync:Ljava/util/concurrent/atomic/AtomicLong;

    .line 128
    invoke-static {}, Lio/reactivex/rxjava3/subjects/PublishSubject;->create()Lio/reactivex/rxjava3/subjects/PublishSubject;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/business/AutoSyncManager;->localBus:Lio/reactivex/rxjava3/subjects/PublishSubject;

    .line 131
    iget-object v0, p0, Lde/telekom/epub/business/AutoSyncManager;->disposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 133
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x5

    invoke-virtual {p1, v2, v3, v1}, Lio/reactivex/rxjava3/subjects/PublishSubject;->throttleLatest(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 134
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->single()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {p1, v1}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 135
    new-instance v1, Lde/telekom/epub/business/-$$Lambda$AutoSyncManager$VMC9K_zhx6v6wFXdmeEaynSIwL0;

    invoke-direct {v1, p0}, Lde/telekom/epub/business/-$$Lambda$AutoSyncManager$VMC9K_zhx6v6wFXdmeEaynSIwL0;-><init>(Lde/telekom/epub/business/AutoSyncManager;)V

    sget-object v2, Lde/telekom/epub/business/-$$Lambda$AutoSyncManager$4LH0xPJNcBVMv_FO5mec2RZHRC4;->INSTANCE:Lde/telekom/epub/business/-$$Lambda$AutoSyncManager$4LH0xPJNcBVMv_FO5mec2RZHRC4;

    invoke-virtual {p1, v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 131
    invoke-virtual {v0, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method private static final _init_$lambda-0(Lde/telekom/epub/business/AutoSyncManager;Lkotlin/Unit;)V
    .locals 0

    const-string/jumbo p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 136
    invoke-direct {p0}, Lde/telekom/epub/business/AutoSyncManager;->startSync()V

    return-void
.end method

.method private static final _init_$lambda-1(Ljava/lang/Throwable;)V
    .locals 3

    .line 138
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "Auto-sync failed"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Forest;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 139
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public static final abortAutoSync()V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lde/telekom/epub/business/AutoSyncManager;->Events:Lde/telekom/epub/business/AutoSyncManager$Events;

    invoke-virtual {v0}, Lde/telekom/epub/business/AutoSyncManager$Events;->abortAutoSync()V

    return-void
.end method

.method public static final synthetic access$getLastSync$p(Lde/telekom/epub/business/AutoSyncManager;)Ljava/util/concurrent/atomic/AtomicLong;
    .locals 0

    .line 102
    iget-object p0, p0, Lde/telekom/epub/business/AutoSyncManager;->lastSync:Ljava/util/concurrent/atomic/AtomicLong;

    return-object p0
.end method

.method public static final synthetic access$getLocalBus$p(Lde/telekom/epub/business/AutoSyncManager;)Lio/reactivex/rxjava3/subjects/PublishSubject;
    .locals 0

    .line 102
    iget-object p0, p0, Lde/telekom/epub/business/AutoSyncManager;->localBus:Lio/reactivex/rxjava3/subjects/PublishSubject;

    return-object p0
.end method

.method private final awaitTransfers(Lde/telekom/epub/business/MultiTransferHandle;)V
    .locals 5

    .line 268
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    .line 271
    invoke-virtual {p1}, Lde/telekom/epub/business/MultiTransferHandle;->getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/business/-$$Lambda$AutoSyncManager$gk_vpc2MKG47KXensMSn9lTq3p8;->INSTANCE:Lde/telekom/epub/business/-$$Lambda$AutoSyncManager$gk_vpc2MKG47KXensMSn9lTq3p8;

    .line 272
    invoke-virtual {v1, v2}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->filter(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    .line 273
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0xa

    invoke-virtual {v1, v3, v4, v2}, Lio/reactivex/rxjava3/core/Observable;->throttleLatest(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    .line 274
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    .line 275
    new-instance v2, Lde/telekom/epub/business/-$$Lambda$AutoSyncManager$_3W2h_SexbvEiZBIHtff0vi-Y5Q;

    invoke-direct {v2, p0}, Lde/telekom/epub/business/-$$Lambda$AutoSyncManager$_3W2h_SexbvEiZBIHtff0vi-Y5Q;-><init>(Lde/telekom/epub/business/AutoSyncManager;)V

    sget-object v3, Lde/telekom/epub/business/-$$Lambda$AutoSyncManager$tpBsqyXZvxXE5sD9jswyGttGCOU;->INSTANCE:Lde/telekom/epub/business/-$$Lambda$AutoSyncManager$tpBsqyXZvxXE5sD9jswyGttGCOU;

    invoke-virtual {v1, v2, v3}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v1

    .line 271
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    .line 283
    invoke-virtual {p1}, Lde/telekom/epub/business/MultiTransferHandle;->getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/business/-$$Lambda$AutoSyncManager$qZclk74PLgMw_hNIA1M9j4zZjbI;->INSTANCE:Lde/telekom/epub/business/-$$Lambda$AutoSyncManager$qZclk74PLgMw_hNIA1M9j4zZjbI;

    .line 284
    invoke-virtual {v1, v2}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->filter(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    .line 285
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/business/-$$Lambda$AutoSyncManager$6soI1_IinUyHYn5DOrW0_-VLnHQ;->INSTANCE:Lde/telekom/epub/business/-$$Lambda$AutoSyncManager$6soI1_IinUyHYn5DOrW0_-VLnHQ;

    sget-object v3, Lde/telekom/epub/business/-$$Lambda$AutoSyncManager$vx_WyCdjy0la1lLsnfy-bvJqTt0;->INSTANCE:Lde/telekom/epub/business/-$$Lambda$AutoSyncManager$vx_WyCdjy0la1lLsnfy-bvJqTt0;

    .line 286
    invoke-virtual {v1, v2, v3}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v1

    .line 283
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    .line 293
    invoke-virtual {p1}, Lde/telekom/epub/business/MultiTransferHandle;->getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->ignoreElements()Lio/reactivex/rxjava3/core/Completable;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/rxjava3/core/Completable;->blockingAwait()V

    .line 294
    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    return-void
.end method

.method private static final awaitTransfers$lambda-3(Ljava/lang/Object;)Z
    .locals 0

    .line 272
    instance-of p0, p0, Lde/telekom/epub/business/TransferProgressDeliverableFinished;

    return p0
.end method

.method private static final awaitTransfers$lambda-4(Lde/telekom/epub/business/AutoSyncManager;Ljava/lang/Object;)V
    .locals 2

    const-string/jumbo v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 276
    check-cast p1, Lde/telekom/epub/business/TransferProgressDeliverableFinished;

    invoke-virtual {p1}, Lde/telekom/epub/business/TransferProgressDeliverableFinished;->getDeliverable()Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p1

    .line 277
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const-string v1, "Successfully transferred "

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p1, v1}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 278
    iget-object p0, p0, Lde/telekom/epub/business/AutoSyncManager;->application:Lde/telekom/epub/application/EPubApplication;

    invoke-virtual {p0}, Lde/telekom/epub/application/EPubApplication;->bus()Lde/telekom/epub/utils/RxBus;

    move-result-object p0

    new-instance p1, Lde/telekom/epub/utils/RxBus$LibraryChanged;

    invoke-direct {p1}, Lde/telekom/epub/utils/RxBus$LibraryChanged;-><init>()V

    invoke-virtual {p0, p1}, Lde/telekom/epub/utils/RxBus;->send(Ljava/lang/Object;)V

    return-void

    .line 276
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "null cannot be cast to non-null type de.telekom.epub.business.TransferProgressDeliverableFinished"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static final awaitTransfers$lambda-5(Ljava/lang/Throwable;)V
    .locals 1

    .line 279
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    invoke-virtual {v0, p0}, Ltimber/log/Timber$Forest;->e(Ljava/lang/Throwable;)V

    return-void
.end method

.method private static final awaitTransfers$lambda-6(Ljava/lang/Object;)Z
    .locals 0

    .line 284
    instance-of p0, p0, Lde/telekom/epub/business/TransferProgressNextDeliverable;

    return p0
.end method

.method private static final awaitTransfers$lambda-7(Ljava/lang/Object;)V
    .locals 2

    if-eqz p0, :cond_0

    .line 287
    check-cast p0, Lde/telekom/epub/business/TransferProgressNextDeliverable;

    invoke-virtual {p0}, Lde/telekom/epub/business/TransferProgressNextDeliverable;->getHandle()Lde/telekom/epub/business/TransferHandle;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/business/TransferHandle;->getDeliverable()Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p0

    .line 288
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const-string v1, "Transferring "

    invoke-static {v1, p0}, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 287
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string v0, "null cannot be cast to non-null type de.telekom.epub.business.TransferProgressNextDeliverable"

    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static final awaitTransfers$lambda-8(Ljava/lang/Throwable;)V
    .locals 1

    .line 289
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    invoke-virtual {v0, p0}, Ltimber/log/Timber$Forest;->e(Ljava/lang/Throwable;)V

    return-void
.end method

.method private final compileDownloadList()Ljava/util/ArrayList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 146
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 148
    sget-object v1, Lde/telekom/epub/utils/OrderBy;->RECENT:Lde/telekom/epub/utils/OrderBy;

    const/4 v2, -0x1

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v4}, Lde/telekom/epub/business/DataFacade;->getDeliverablesBy(Lde/telekom/epub/utils/OrderBy;IZZ)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 149
    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isInCloud()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 150
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->isCloudSyncNewBooksOnlyEnabled()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isNew()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 151
    :cond_1
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 157
    :cond_2
    move-object v1, v0

    check-cast v1, Ljava/util/List;

    .line 342
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, v3, :cond_3

    new-instance v2, Lde/telekom/epub/business/AutoSyncManager$compileDownloadList$$inlined$sortBy$1;

    invoke-direct {v2}, Lde/telekom/epub/business/AutoSyncManager$compileDownloadList$$inlined$sortBy$1;-><init>()V

    check-cast v2, Ljava/util/Comparator;

    invoke-static {v1, v2}, Lkotlin/collections/CollectionsKt;->sortWith(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_3
    return-object v0
.end method

.method private final compileUploadList()Ljava/util/ArrayList;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 163
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x2

    new-array v1, v1, [Lde/telekom/epub/business/types/DocumentType;

    .line 164
    sget-object v2, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 166
    sget-object v2, Lde/telekom/epub/utils/OrderBy;->RECENT:Lde/telekom/epub/utils/OrderBy;

    const/4 v5, -0x1

    invoke-static {v2, v5, v4, v3}, Lde/telekom/epub/business/DataFacade;->getDeliverablesBy(Lde/telekom/epub/utils/OrderBy;IZZ)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 167
    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    .line 171
    :cond_1
    new-instance v4, Ljava/io/File;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_2

    const-string v5, ""

    :cond_2
    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 177
    sget-object v5, Lde/telekom/epub/application/SDCardHelper;->FILE_USER_CONTENT_BOOKS_PREINSTALLED:Ljava/io/File;

    const-string v6, "FILE_USER_CONTENT_BOOKS_PREINSTALLED"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4, v5}, Lkotlin/io/FilesKt;->startsWith(Ljava/io/File;Ljava/io/File;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 178
    sget-object v5, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    const-string v6, "FILE_APPDIR"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4, v5}, Lkotlin/io/FilesKt;->startsWith(Ljava/io/File;Ljava/io/File;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 179
    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v5

    const-string v6, "getPathSdcardRoot()"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4, v5}, Lkotlin/io/FilesKt;->startsWith(Ljava/io/File;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_0

    .line 184
    :cond_3
    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->isInCloud()Z

    move-result v4

    if-nez v4, :cond_0

    .line 185
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->isCloudSyncAllEnabled()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 186
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    return-object v0
.end method

.method public static synthetic lambda$4LH0xPJNcBVMv_FO5mec2RZHRC4(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/AutoSyncManager;->_init_$lambda-1(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$6soI1_IinUyHYn5DOrW0_-VLnHQ(Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/AutoSyncManager;->awaitTransfers$lambda-7(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$VMC9K_zhx6v6wFXdmeEaynSIwL0(Lde/telekom/epub/business/AutoSyncManager;Lkotlin/Unit;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/business/AutoSyncManager;->_init_$lambda-0(Lde/telekom/epub/business/AutoSyncManager;Lkotlin/Unit;)V

    return-void
.end method

.method public static synthetic lambda$_3W2h_SexbvEiZBIHtff0vi-Y5Q(Lde/telekom/epub/business/AutoSyncManager;Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/business/AutoSyncManager;->awaitTransfers$lambda-4(Lde/telekom/epub/business/AutoSyncManager;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$gk_vpc2MKG47KXensMSn9lTq3p8(Ljava/lang/Object;)Z
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/AutoSyncManager;->awaitTransfers$lambda-3(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$qZclk74PLgMw_hNIA1M9j4zZjbI(Ljava/lang/Object;)Z
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/AutoSyncManager;->awaitTransfers$lambda-6(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$tpBsqyXZvxXE5sD9jswyGttGCOU(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/AutoSyncManager;->awaitTransfers$lambda-5(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$vx_WyCdjy0la1lLsnfy-bvJqTt0(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/AutoSyncManager;->awaitTransfers$lambda-8(Ljava/lang/Throwable;)V

    return-void
.end method

.method private final performDownloads()V
    .locals 7

    .line 298
    invoke-direct {p0}, Lde/telekom/epub/business/AutoSyncManager;->compileDownloadList()Ljava/util/ArrayList;

    move-result-object v0

    .line 300
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 301
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-array v1, v2, [Ljava/lang/Object;

    const-string v2, "Download list is empty, nothing to do"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 305
    :cond_0
    sget-object v1, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Adding "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " downloads to queue"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v5, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v3, v5}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 306
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v1

    iget-object v1, v1, Lde/telekom/epub/application/EPubApplication;->deliverableTransferManager:Lde/telekom/epub/business/DeliverableTransferManager;

    .line 307
    move-object v3, v0

    check-cast v3, Ljava/util/List;

    invoke-virtual {v1, v3, v2}, Lde/telekom/epub/business/DeliverableTransferManager;->addDownloads(Ljava/util/List;Z)Lde/telekom/epub/business/MultiTransferHandle;

    move-result-object v1

    .line 308
    sget-object v3, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Added "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v3, v0, v2}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 310
    invoke-direct {p0, v1}, Lde/telekom/epub/business/AutoSyncManager;->awaitTransfers(Lde/telekom/epub/business/MultiTransferHandle;)V

    return-void
.end method

.method private final performSync()V
    .locals 4

    .line 331
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "Starting sync on thread %s"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 332
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;

    invoke-direct {v0, v3}, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;-><init>(Z)V

    .line 333
    invoke-virtual {v0}, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;->execute()V

    .line 335
    invoke-direct {p0}, Lde/telekom/epub/business/AutoSyncManager;->performDownloads()V

    .line 337
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->isCloudSyncAllEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 338
    invoke-direct {p0}, Lde/telekom/epub/business/AutoSyncManager;->performUploads()V

    :cond_0
    return-void
.end method

.method private final performUploads()V
    .locals 7

    .line 314
    invoke-direct {p0}, Lde/telekom/epub/business/AutoSyncManager;->compileUploadList()Ljava/util/ArrayList;

    move-result-object v0

    .line 316
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 317
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-array v1, v2, [Ljava/lang/Object;

    const-string v2, "Upload list empty, nothing to do"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 321
    :cond_0
    sget-object v1, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Adding "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " uploads to queue"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-array v5, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v3, v5}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 322
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v1

    iget-object v1, v1, Lde/telekom/epub/application/EPubApplication;->deliverableTransferManager:Lde/telekom/epub/business/DeliverableTransferManager;

    .line 323
    move-object v3, v0

    check-cast v3, Ljava/util/List;

    invoke-virtual {v1, v3, v2}, Lde/telekom/epub/business/DeliverableTransferManager;->addUploads(Ljava/util/List;Z)Lde/telekom/epub/business/MultiTransferHandle;

    move-result-object v1

    .line 324
    sget-object v3, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Added "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v3, v0, v2}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 326
    invoke-direct {p0, v1}, Lde/telekom/epub/business/AutoSyncManager;->awaitTransfers(Lde/telekom/epub/business/MultiTransferHandle;)V

    return-void
.end method

.method private final startSync()V
    .locals 10

    .line 195
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isAutoSyncDisabled()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 200
    :cond_0
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    .line 201
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;->isCloudSyncOff()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_6

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->isAuthenticated()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_0

    .line 206
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 207
    iget-object v3, p0, Lde/telekom/epub/business/AutoSyncManager;->lastSync:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    sub-long v5, v0, v3

    const-wide/32 v7, 0x927c0

    cmp-long v9, v5, v7

    if-gez v9, :cond_2

    .line 211
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-array v1, v2, [Ljava/lang/Object;

    const-string v2, "Not syncing, last sync was recently done"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 215
    :cond_2
    iget-object v5, p0, Lde/telekom/epub/business/AutoSyncManager;->lastSync:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5, v3, v4, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    move-result v0

    if-nez v0, :cond_3

    .line 217
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-array v1, v2, [Ljava/lang/Object;

    const-string v2, "Congrats :) you hit a race condition and should probably try lottery"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 222
    :cond_3
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionSilent()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/core/Observable;->singleElement()Lio/reactivex/rxjava3/core/Maybe;

    move-result-object v0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/core/Maybe;->blockingGet()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_4

    .line 223
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-array v1, v2, [Ljava/lang/Object;

    const-string v2, "No internet connection, aborting autosync attempt"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 227
    :cond_4
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->bus()Lde/telekom/epub/utils/RxBus;

    move-result-object v0

    .line 228
    sget-object v1, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-array v3, v2, [Ljava/lang/Object;

    const-string v4, "Starting auto-sync"

    invoke-virtual {v1, v4, v3}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 229
    new-instance v1, Lde/telekom/epub/business/AutoSyncManager$Events$AutoSyncStarted;

    invoke-direct {v1}, Lde/telekom/epub/business/AutoSyncManager$Events$AutoSyncStarted;-><init>()V

    invoke-virtual {v0, v1}, Lde/telekom/epub/utils/RxBus;->send(Ljava/lang/Object;)V

    .line 232
    :try_start_0
    invoke-direct {p0}, Lde/telekom/epub/business/AutoSyncManager;->performSync()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 249
    sget-object v1, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "Auto-sync finished"

    invoke-virtual {v1, v3, v2}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 251
    new-instance v1, Lde/telekom/epub/business/AutoSyncManager$Events$AutoSyncFinished;

    invoke-direct {v1}, Lde/telekom/epub/business/AutoSyncManager$Events$AutoSyncFinished;-><init>()V

    invoke-virtual {v0, v1}, Lde/telekom/epub/utils/RxBus;->send(Ljava/lang/Object;)V

    return-void

    :catchall_0
    move-exception v1

    .line 234
    sget-object v3, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const-string v4, "Error during auto-sync: "

    invoke-static {v4, v1}, Lkotlin/jvm/internal/Intrinsics;->stringPlus(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v3, v4, v2}, Ltimber/log/Timber$Forest;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 235
    sget-object v2, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    invoke-virtual {v2, v1}, Ltimber/log/Timber$Forest;->e(Ljava/lang/Throwable;)V

    .line 236
    new-instance v2, Lde/telekom/epub/business/AutoSyncManager$Events$AutoSyncFailed;

    invoke-direct {v2, v1}, Lde/telekom/epub/business/AutoSyncManager$Events$AutoSyncFailed;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {v0, v2}, Lde/telekom/epub/utils/RxBus;->send(Ljava/lang/Object;)V

    .line 238
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 239
    iget-object v2, p0, Lde/telekom/epub/business/AutoSyncManager;->lastSync:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    const v4, 0x83d60

    sub-long v5, v0, v2

    int-to-long v7, v4

    cmp-long v4, v5, v7

    if-gez v4, :cond_5

    .line 243
    iget-object v4, p0, Lde/telekom/epub/business/AutoSyncManager;->lastSync:Ljava/util/concurrent/atomic/AtomicLong;

    sub-long/2addr v0, v7

    invoke-virtual {v4, v2, v3, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    :cond_5
    return-void

    .line 202
    :cond_6
    :goto_0
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-array v1, v2, [Ljava/lang/Object;

    const-string v2, "Not logged in or sync turned off"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static final triggerAutoSync(Z)V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lde/telekom/epub/business/AutoSyncManager;->Events:Lde/telekom/epub/business/AutoSyncManager$Events;

    invoke-virtual {v0, p0}, Lde/telekom/epub/business/AutoSyncManager$Events;->triggerAutoSync(Z)V

    return-void
.end method
