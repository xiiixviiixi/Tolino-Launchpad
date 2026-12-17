.class public final Lde/telekom/epub/business/PostImportActionHandler;
.super Ljava/lang/Object;
.source "BookFileTracker.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0008\u0010\u0007\u001a\u00020\u0008H\u0002J\u0010\u0010\t\u001a\u00020\u00082\u0006\u0010\n\u001a\u00020\u000bH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000c"
    }
    d2 = {
        "Lde/telekom/epub/business/PostImportActionHandler;",
        "",
        "application",
        "Lde/telekom/epub/application/EPubApplication;",
        "(Lde/telekom/epub/application/EPubApplication;)V",
        "disposable",
        "Lio/reactivex/rxjava3/disposables/CompositeDisposable;",
        "broadcastLibraryChange",
        "",
        "showNotification",
        "text",
        "",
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
.field private final application:Lde/telekom/epub/application/EPubApplication;

.field private final disposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;


# direct methods
.method public constructor <init>(Lde/telekom/epub/application/EPubApplication;)V
    .locals 6

    const-string v0, "application"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/PostImportActionHandler;->application:Lde/telekom/epub/application/EPubApplication;

    .line 38
    new-instance p1, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/business/PostImportActionHandler;->disposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 41
    iget-object p1, p0, Lde/telekom/epub/business/PostImportActionHandler;->application:Lde/telekom/epub/application/EPubApplication;

    invoke-virtual {p1}, Lde/telekom/epub/application/EPubApplication;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 42
    iget-object v0, p0, Lde/telekom/epub/business/PostImportActionHandler;->application:Lde/telekom/epub/application/EPubApplication;

    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->bus()Lde/telekom/epub/utils/RxBus;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/RxBus;->toObservable()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 44
    iget-object v1, p0, Lde/telekom/epub/business/PostImportActionHandler;->disposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    sget-object v2, Lde/telekom/epub/business/-$$Lambda$PostImportActionHandler$6Ydpf3YHj2mzAQI7NiXzR3L6bm4;->INSTANCE:Lde/telekom/epub/business/-$$Lambda$PostImportActionHandler$6Ydpf3YHj2mzAQI7NiXzR3L6bm4;

    .line 45
    invoke-virtual {v0, v2}, Lio/reactivex/rxjava3/core/Observable;->filter(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v2

    .line 46
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v3

    invoke-virtual {v2, v3}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v2

    .line 47
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v3

    invoke-virtual {v2, v3}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v2

    .line 48
    new-instance v3, Lde/telekom/epub/business/-$$Lambda$PostImportActionHandler$eynR5vrsQVLdjyoHjqr4whwDeMg;

    invoke-direct {v3, p0, p1}, Lde/telekom/epub/business/-$$Lambda$PostImportActionHandler$eynR5vrsQVLdjyoHjqr4whwDeMg;-><init>(Lde/telekom/epub/business/PostImportActionHandler;Landroid/content/res/Resources;)V

    sget-object v4, Lde/telekom/epub/business/-$$Lambda$PostImportActionHandler$Vj4cLZVkbdtcefUEvmSJMCP80ac;->INSTANCE:Lde/telekom/epub/business/-$$Lambda$PostImportActionHandler$Vj4cLZVkbdtcefUEvmSJMCP80ac;

    invoke-virtual {v2, v3, v4}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v2

    .line 44
    invoke-virtual {v1, v2}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    .line 52
    iget-object v1, p0, Lde/telekom/epub/business/PostImportActionHandler;->disposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    sget-object v2, Lde/telekom/epub/business/-$$Lambda$PostImportActionHandler$o1UaK0cAk1EEB_K3juoQfC6DPlI;->INSTANCE:Lde/telekom/epub/business/-$$Lambda$PostImportActionHandler$o1UaK0cAk1EEB_K3juoQfC6DPlI;

    .line 53
    invoke-virtual {v0, v2}, Lio/reactivex/rxjava3/core/Observable;->filter(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v2

    .line 54
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x1

    invoke-virtual {v2, v4, v5, v3}, Lio/reactivex/rxjava3/core/Observable;->throttleLatest(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v2

    .line 55
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v3

    invoke-virtual {v2, v3}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v2

    .line 56
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v3

    invoke-virtual {v2, v3}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v2

    .line 57
    new-instance v3, Lde/telekom/epub/business/-$$Lambda$PostImportActionHandler$Aqr36aHSBzwE5EsRcfE20FaWr4I;

    invoke-direct {v3, p0, p1}, Lde/telekom/epub/business/-$$Lambda$PostImportActionHandler$Aqr36aHSBzwE5EsRcfE20FaWr4I;-><init>(Lde/telekom/epub/business/PostImportActionHandler;Landroid/content/res/Resources;)V

    sget-object p1, Lde/telekom/epub/business/-$$Lambda$PostImportActionHandler$cGNbF42oPz6phU57d1xbNTuLKic;->INSTANCE:Lde/telekom/epub/business/-$$Lambda$PostImportActionHandler$cGNbF42oPz6phU57d1xbNTuLKic;

    invoke-virtual {v2, v3, p1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 52
    invoke-virtual {v1, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    .line 68
    iget-object p1, p0, Lde/telekom/epub/business/PostImportActionHandler;->disposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    sget-object v1, Lde/telekom/epub/business/-$$Lambda$PostImportActionHandler$v1ci89R4i-9zcWvxs0nYjt1NdCQ;->INSTANCE:Lde/telekom/epub/business/-$$Lambda$PostImportActionHandler$v1ci89R4i-9zcWvxs0nYjt1NdCQ;

    .line 69
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->filter(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 70
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0xa

    invoke-virtual {v0, v2, v3, v1}, Lio/reactivex/rxjava3/core/Observable;->throttleLatest(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 71
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 72
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 73
    new-instance v1, Lde/telekom/epub/business/-$$Lambda$PostImportActionHandler$RBdk5zb-JwVIh1jLxX9Dnh8EggE;

    invoke-direct {v1, p0}, Lde/telekom/epub/business/-$$Lambda$PostImportActionHandler$RBdk5zb-JwVIh1jLxX9Dnh8EggE;-><init>(Lde/telekom/epub/business/PostImportActionHandler;)V

    sget-object v2, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-instance v3, Lde/telekom/epub/business/-$$Lambda$m2X1vyl4CqU37U8_DU_3lIVbTkU;

    invoke-direct {v3, v2}, Lde/telekom/epub/business/-$$Lambda$m2X1vyl4CqU37U8_DU_3lIVbTkU;-><init>(Ltimber/log/Timber$Forest;)V

    invoke-virtual {v0, v1, v3}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    .line 68
    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method private static final _init_$lambda-0(Ljava/lang/Object;)Z
    .locals 0

    .line 45
    instance-of p0, p0, Lde/telekom/epub/utils/RxBus$BookImportFinished;

    return p0
.end method

.method private static final _init_$lambda-1(Lde/telekom/epub/business/PostImportActionHandler;Landroid/content/res/Resources;Ljava/lang/Object;)V
    .locals 0

    const-string/jumbo p2, "this$0"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const p2, 0x7f0e03ac

    .line 49
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "resources.getString(R.string.mtp_processing_done)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lde/telekom/epub/business/PostImportActionHandler;->showNotification(Ljava/lang/String;)V

    return-void
.end method

.method private static final _init_$lambda-2(Ljava/lang/Throwable;)V
    .locals 1

    .line 50
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    invoke-virtual {v0, p0}, Ltimber/log/Timber$Forest;->e(Ljava/lang/Throwable;)V

    return-void
.end method

.method private static final _init_$lambda-3(Ljava/lang/Object;)Z
    .locals 0

    .line 53
    instance-of p0, p0, Lde/telekom/epub/utils/RxBus$BookImportProgressUpdate;

    return p0
.end method

.method private static final _init_$lambda-4(Lde/telekom/epub/business/PostImportActionHandler;Landroid/content/res/Resources;Ljava/lang/Object;)V
    .locals 2

    const-string/jumbo p2, "this$0"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    iget-object p2, p0, Lde/telekom/epub/business/PostImportActionHandler;->application:Lde/telekom/epub/application/EPubApplication;

    invoke-virtual {p2}, Lde/telekom/epub/application/EPubApplication;->getBookFileTracker()Lde/telekom/epub/business/BookFileTracker;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/business/BookFileTracker;->getQueueLen()I

    move-result p2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 62
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const p2, 0x7f0e03ad

    .line 60
    invoke-virtual {p1, p2, v0}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "resources.getString(\n   \u2026ing\n                    )"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    invoke-direct {p0, p1}, Lde/telekom/epub/business/PostImportActionHandler;->showNotification(Ljava/lang/String;)V

    return-void
.end method

.method private static final _init_$lambda-5(Ljava/lang/Throwable;)V
    .locals 1

    .line 65
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    invoke-virtual {v0, p0}, Ltimber/log/Timber$Forest;->e(Ljava/lang/Throwable;)V

    return-void
.end method

.method private static final _init_$lambda-6(Ljava/lang/Object;)Z
    .locals 0

    .line 69
    instance-of p0, p0, Lde/telekom/epub/utils/RxBus$BookImportProgressUpdate;

    return p0
.end method

.method private static final _init_$lambda-7(Lde/telekom/epub/business/PostImportActionHandler;Ljava/lang/Object;)V
    .locals 0

    const-string/jumbo p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 73
    invoke-direct {p0}, Lde/telekom/epub/business/PostImportActionHandler;->broadcastLibraryChange()V

    return-void
.end method

.method private final broadcastLibraryChange()V
    .locals 3

    .line 89
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "Broadcasting library change"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 90
    iget-object v0, p0, Lde/telekom/epub/business/PostImportActionHandler;->application:Lde/telekom/epub/application/EPubApplication;

    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->bus()Lde/telekom/epub/utils/RxBus;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/utils/RxBus$LibraryChanged;

    invoke-direct {v1}, Lde/telekom/epub/utils/RxBus$LibraryChanged;-><init>()V

    invoke-virtual {v0, v1}, Lde/telekom/epub/utils/RxBus;->send(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$6Ydpf3YHj2mzAQI7NiXzR3L6bm4(Ljava/lang/Object;)Z
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/PostImportActionHandler;->_init_$lambda-0(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$Aqr36aHSBzwE5EsRcfE20FaWr4I(Lde/telekom/epub/business/PostImportActionHandler;Landroid/content/res/Resources;Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lde/telekom/epub/business/PostImportActionHandler;->_init_$lambda-4(Lde/telekom/epub/business/PostImportActionHandler;Landroid/content/res/Resources;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$RBdk5zb-JwVIh1jLxX9Dnh8EggE(Lde/telekom/epub/business/PostImportActionHandler;Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/business/PostImportActionHandler;->_init_$lambda-7(Lde/telekom/epub/business/PostImportActionHandler;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$Vj4cLZVkbdtcefUEvmSJMCP80ac(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/PostImportActionHandler;->_init_$lambda-2(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$cGNbF42oPz6phU57d1xbNTuLKic(Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/PostImportActionHandler;->_init_$lambda-5(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic lambda$eynR5vrsQVLdjyoHjqr4whwDeMg(Lde/telekom/epub/business/PostImportActionHandler;Landroid/content/res/Resources;Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lde/telekom/epub/business/PostImportActionHandler;->_init_$lambda-1(Lde/telekom/epub/business/PostImportActionHandler;Landroid/content/res/Resources;Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic lambda$o1UaK0cAk1EEB_K3juoQfC6DPlI(Ljava/lang/Object;)Z
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/PostImportActionHandler;->_init_$lambda-3(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static synthetic lambda$v1ci89R4i-9zcWvxs0nYjt1NdCQ(Ljava/lang/Object;)Z
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/business/PostImportActionHandler;->_init_$lambda-6(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private final showNotification(Ljava/lang/String;)V
    .locals 7

    .line 82
    iget-object v0, p0, Lde/telekom/epub/business/PostImportActionHandler;->application:Lde/telekom/epub/application/EPubApplication;

    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->getCurrentActivity()Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/app/Activity;

    const v1, 0x7f0700fd

    const-string v3, ""

    const-string v4, ""

    const/4 v6, 0x1

    move-object v2, p1

    .line 78
    invoke-static/range {v1 .. v6}, Lde/telekom/epub/utils/StatusNotificationHelper;->statusNotify(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;I)Landroid/app/Notification;

    return-void
.end method
