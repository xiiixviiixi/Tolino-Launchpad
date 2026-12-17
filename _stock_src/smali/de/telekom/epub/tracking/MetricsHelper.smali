.class public Lde/telekom/epub/tracking/MetricsHelper;
.super Ljava/lang/Object;
.source "MetricsHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/tracking/MetricsHelper$NetDbStatus;
    }
.end annotation


# static fields
.field private static final HTTP_SUCCESSFUL_RESP:I = 0xc8

.field private static final METRICS_BUFFER:I = 0x258

.field private static metricsDisp:Lio/reactivex/rxjava3/disposables/Disposable;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static dbOperationsFlow(Lde/telekom/epub/tracking/MetricsHelper$NetDbStatus;)Lio/reactivex/rxjava3/core/Observable;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/tracking/MetricsHelper$NetDbStatus;",
            ")",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 45
    iget v0, p0, Lde/telekom/epub/tracking/MetricsHelper$NetDbStatus;->httpCode:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0xc8

    if-ne v0, v3, :cond_0

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    .line 46
    iget v3, p0, Lde/telekom/epub/tracking/MetricsHelper$NetDbStatus;->httpCode:I

    .line 47
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v2

    iget-wide v2, p0, Lde/telekom/epub/tracking/MetricsHelper$NetDbStatus;->firstSentMetricId:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    iget-wide v2, p0, Lde/telekom/epub/tracking/MetricsHelper$NetDbStatus;->lastSentMetricId:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v0, v1

    const-string/jumbo v1, "track -> http-resp=%d, clearing local metrics range-id: from %d to %d"

    .line 46
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 48
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getMetricDataDao()Lde/telekom/epub/tracking/MetricDataDao;

    move-result-object v0

    iget-wide v1, p0, Lde/telekom/epub/tracking/MetricsHelper$NetDbStatus;->firstSentMetricId:J

    iget-wide v3, p0, Lde/telekom/epub/tracking/MetricsHelper$NetDbStatus;->lastSentMetricId:J

    .line 49
    invoke-interface {v0, v1, v2, v3, v4}, Lde/telekom/epub/tracking/MetricDataDao;->clearTableRange(JJ)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p0

    .line 50
    invoke-virtual {p0}, Lio/reactivex/rxjava3/core/Maybe;->toObservable()Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0

    :cond_0
    new-array v0, v1, [Ljava/lang/Object;

    .line 52
    iget p0, p0, Lde/telekom/epub/tracking/MetricsHelper$NetDbStatus;->httpCode:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v0, v2

    const-string/jumbo p0, "track -> http-error with status %d, send metrics on next sync"

    invoke-static {p0, v0}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 53
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Lio/reactivex/rxjava3/core/Observable;->just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method private static disposeMetricsFlow()V
    .locals 1

    .line 87
    sget-object v0, Lde/telekom/epub/tracking/MetricsHelper;->metricsDisp:Lio/reactivex/rxjava3/disposables/Disposable;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lio/reactivex/rxjava3/disposables/Disposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 88
    sget-object v0, Lde/telekom/epub/tracking/MetricsHelper;->metricsDisp:Lio/reactivex/rxjava3/disposables/Disposable;

    invoke-interface {v0}, Lio/reactivex/rxjava3/disposables/Disposable;->dispose()V

    const/4 v0, 0x0

    .line 89
    sput-object v0, Lde/telekom/epub/tracking/MetricsHelper;->metricsDisp:Lio/reactivex/rxjava3/disposables/Disposable;

    :cond_0
    return-void
.end method

.method public static synthetic lambda$1pO6e3nuYpIbHQ0NwiA3RqtIIvA(Ljava/util/List;)Lio/reactivex/rxjava3/core/Observable;
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/tracking/MetricsHelper;->networkCallFlow(Ljava/util/List;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic lambda$S6lT9jvFd_C2aH9mYP8SaS5tjqQ(Lde/telekom/epub/tracking/MetricsHelper$NetDbStatus;)Lio/reactivex/rxjava3/core/Observable;
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/tracking/MetricsHelper;->dbOperationsFlow(Lde/telekom/epub/tracking/MetricsHelper$NetDbStatus;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$networkCallFlow$3(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x1

    .line 69
    invoke-static {p0, p0}, Lde/telekom/epub/business/rxnet/RxManager;->invokeAuth(ZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$networkCallFlow$4(Ljava/util/List;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 70
    invoke-static {p0}, Lde/telekom/epub/business/rxnet/ApiClient;->createTrackingClient(Ljava/util/List;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$networkCallFlow$5(JJLretrofit2/Response;)Lde/telekom/epub/tracking/MetricsHelper$NetDbStatus;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 71
    new-instance v6, Lde/telekom/epub/tracking/MetricsHelper$NetDbStatus;

    invoke-virtual {p4}, Lretrofit2/Response;->code()I

    move-result v1

    move-object v0, v6

    move-wide v2, p0

    move-wide v4, p2

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/tracking/MetricsHelper$NetDbStatus;-><init>(IJJ)V

    return-object v6
.end method

.method static synthetic lambda$sendMetrics$0(Ljava/util/List;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 31
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string/jumbo v1, "track -> metrics data to be sent: %d items => %s"

    .line 30
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 32
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-lez p0, :cond_0

    const/4 v2, 0x1

    :cond_0
    return v2
.end method

.method static synthetic lambda$sendMetrics$1(Ljava/util/List;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 35
    invoke-static {p0}, Lio/reactivex/rxjava3/core/Observable;->fromIterable(Ljava/lang/Iterable;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    const/16 v0, 0x258

    invoke-virtual {p0, v0}, Lio/reactivex/rxjava3/core/Observable;->buffer(I)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$sendMetrics$2(Ljava/lang/Integer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-string/jumbo p0, "track -> num rows deleted from db = %d"

    .line 40
    invoke-static {p0, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private static networkCallFlow(Ljava/util/List;)Lio/reactivex/rxjava3/core/Observable;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/tracking/MetricData;",
            ">;)",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Lde/telekom/epub/tracking/MetricsHelper$NetDbStatus;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 59
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/tracking/MetricData;

    invoke-virtual {v0}, Lde/telekom/epub/tracking/MetricData;->getId()J

    move-result-wide v0

    .line 60
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/tracking/MetricData;

    invoke-virtual {v2}, Lde/telekom/epub/tracking/MetricData;->getId()J

    move-result-wide v2

    .line 61
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 63
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lde/telekom/epub/tracking/MetricData;

    .line 64
    new-instance v6, Lcom/google/gson/Gson;

    invoke-direct {v6}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v5}, Lde/telekom/epub/tracking/MetricData;->getMetrics()Ljava/lang/String;

    move-result-object v7

    const-class v8, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;

    invoke-virtual {v6, v7, v8}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6

    move-object v13, v6

    check-cast v13, Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;

    .line 65
    new-instance v6, Lde/telekom/epub/tracking/MetricDataExport;

    invoke-virtual {v5}, Lde/telekom/epub/tracking/MetricData;->getSoftwareVersion()Ljava/lang/String;

    move-result-object v8

    .line 66
    invoke-virtual {v5}, Lde/telekom/epub/tracking/MetricData;->getOsVersion()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5}, Lde/telekom/epub/tracking/MetricData;->getRecordedAt()J

    move-result-wide v10

    invoke-virtual {v5}, Lde/telekom/epub/tracking/MetricData;->getContentType()Ljava/lang/String;

    move-result-object v12

    move-object v7, v6

    invoke-direct/range {v7 .. v13}, Lde/telekom/epub/tracking/MetricDataExport;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Lde/telekom/epub/ui/activities/NpsScoreActivity$NpsScore;)V

    .line 65
    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 68
    :cond_0
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionSilent()Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    sget-object v5, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$27PhmtfJtmDrIZl8sSwadihfotQ;->INSTANCE:Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$27PhmtfJtmDrIZl8sSwadihfotQ;

    .line 69
    invoke-virtual {p0, v5}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    new-instance v5, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$0aMUzgmr-pYsxoj0VTLDKXes7cQ;

    invoke-direct {v5, v4}, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$0aMUzgmr-pYsxoj0VTLDKXes7cQ;-><init>(Ljava/util/List;)V

    .line 70
    invoke-virtual {p0, v5}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    new-instance v4, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$hfIlP7LuQJJFceMOMAu13avTut8;

    invoke-direct {v4, v0, v1, v2, v3}, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$hfIlP7LuQJJFceMOMAu13avTut8;-><init>(JJ)V

    .line 71
    invoke-virtual {p0, v4}, Lio/reactivex/rxjava3/core/Observable;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static sendMetrics()V
    .locals 3

    .line 25
    invoke-static {}, Lde/telekom/epub/tracking/MetricsHelper;->disposeMetricsFlow()V

    .line 27
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getMetricDataDao()Lde/telekom/epub/tracking/MetricDataDao;

    move-result-object v0

    .line 28
    invoke-interface {v0}, Lde/telekom/epub/tracking/MetricDataDao;->getAllMetrics()Lio/reactivex/rxjava3/core/Maybe;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$Zhc5tZVYWCEvp9Rce6JFNKRIUdI;->INSTANCE:Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$Zhc5tZVYWCEvp9Rce6JFNKRIUdI;

    .line 29
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Maybe;->filter(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object v0

    .line 34
    invoke-virtual {v0}, Lio/reactivex/rxjava3/core/Maybe;->toObservable()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$3J1agP5RHc6taMTKmNgATrA4QJU;->INSTANCE:Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$3J1agP5RHc6taMTKmNgATrA4QJU;

    .line 35
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$1pO6e3nuYpIbHQ0NwiA3RqtIIvA;->INSTANCE:Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$1pO6e3nuYpIbHQ0NwiA3RqtIIvA;

    .line 36
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$S6lT9jvFd_C2aH9mYP8SaS5tjqQ;->INSTANCE:Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$S6lT9jvFd_C2aH9mYP8SaS5tjqQ;

    .line 37
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 38
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$GnQyQQJo5FMzB-4wXbVILmxKSRk;->INSTANCE:Lde/telekom/epub/tracking/-$$Lambda$MetricsHelper$GnQyQQJo5FMzB-4wXbVILmxKSRk;

    sget-object v2, Lde/telekom/epub/tracking/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/tracking/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 39
    invoke-virtual {v0, v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/tracking/MetricsHelper;->metricsDisp:Lio/reactivex/rxjava3/disposables/Disposable;

    return-void
.end method
