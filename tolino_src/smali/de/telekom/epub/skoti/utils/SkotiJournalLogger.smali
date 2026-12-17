.class public Lde/telekom/epub/skoti/utils/SkotiJournalLogger;
.super Ljava/lang/Object;
.source "SkotiJournalLogger.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/skoti/utils/SkotiJournalLogger$DelayedReadingTimeRunnable;
    }
.end annotation


# static fields
.field private static instance:Lde/telekom/epub/skoti/utils/SkotiJournalLogger;


# instance fields
.field private compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field private pages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/skoti/utils/SkotiJournalLogger;Ljava/lang/String;Lde/telekom/epub/reader/model/Pagination;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->logReadingJournal(Ljava/lang/String;Lde/telekom/epub/reader/model/Pagination;)V

    return-void
.end method

.method private addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 157
    iget-object v0, p0, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 158
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 160
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method private backendReadingTimeFlow(Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;)Lio/reactivex/rxjava3/core/Observable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;",
            ")",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Lretrofit2/Response<",
            "Lokhttp3/ResponseBody;",
            ">;>;"
        }
    .end annotation

    .line 127
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionSilent()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$NeaBYp7VDGGEJ1Dv1hnDLxu4Qfs;->INSTANCE:Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$NeaBYp7VDGGEJ1Dv1hnDLxu4Qfs;

    .line 128
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$yxBrUTmoo2PlfdtN03gtcNb5SCY;

    invoke-direct {v1, p1}, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$yxBrUTmoo2PlfdtN03gtcNb5SCY;-><init>(Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;)V

    .line 129
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    return-object p1
.end method

.method private clearReadingTimeOnSuccessFlow()Lio/reactivex/rxjava3/core/Maybe;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/rxjava3/core/Maybe<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 99
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getReadingTimeDao()Lde/telekom/epub/skoti/persistence/ReadingTimeDao;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao;->clearTable()Lio/reactivex/rxjava3/core/Maybe;

    move-result-object v0

    return-object v0
.end method

.method private fixJournalIds(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 92
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 93
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;

    invoke-virtual {v1, v0}, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;->setJournalId(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static getInstance()Lde/telekom/epub/skoti/utils/SkotiJournalLogger;
    .locals 1

    .line 32
    sget-object v0, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->instance:Lde/telekom/epub/skoti/utils/SkotiJournalLogger;

    if-nez v0, :cond_0

    .line 33
    new-instance v0, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;

    invoke-direct {v0}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;-><init>()V

    sput-object v0, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->instance:Lde/telekom/epub/skoti/utils/SkotiJournalLogger;

    .line 35
    :cond_0
    sget-object v0, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->instance:Lde/telekom/epub/skoti/utils/SkotiJournalLogger;

    return-object v0
.end method

.method private handleSyncFailed(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "handleSyncFailed() -> reason: %s"

    .line 103
    invoke-static {p1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$backendReadingTimeFlow$6(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x1

    .line 128
    invoke-static {p0, p0}, Lde/telekom/epub/business/rxnet/RxManager;->invokeAuth(ZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$backendReadingTimeFlow$7(Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 129
    invoke-static {p0}, Lde/telekom/epub/business/rxnet/ApiClient;->createSkotiReadingTimeClient(Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$syncJournalData$0(Ljava/util/List;)Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 63
    new-instance v0, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;

    invoke-direct {v0}, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;-><init>()V

    .line 64
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;

    .line 65
    invoke-virtual {v0, v1}, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;->addJournal(Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;)V

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method static synthetic lambda$syncJournalData$1(Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 69
    invoke-virtual {p0}, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;->getItems()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$syncJournalData$4(Ljava/lang/Integer;)V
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

    const-string p0, "room -> journalData synced successfully, %d readingTime items removed!"

    .line 86
    invoke-static {p0, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private logReadingJournal(Ljava/lang/String;Lde/telekom/epub/reader/model/Pagination;)V
    .locals 12

    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/Object;

    .line 42
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getProgress()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/4 v4, 0x2

    aput-object v1, v0, v4

    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getCfi()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x3

    aput-object v1, v0, v4

    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getWordCountStart()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v4, 0x4

    aput-object v1, v0, v4

    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getWordCountEnd()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v4, 0x5

    aput-object v1, v0, v4

    const-string v1, "new readingLog entry: page: %s _ %s  progress: %f cfi: %s wordcountStart: %s wordcountEnd %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 43
    iget-object v0, p0, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->pages:Ljava/util/List;

    if-nez v0, :cond_0

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->pages:Ljava/util/List;

    .line 46
    :cond_0
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->getBookshelfId()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_4

    if-eqz p1, :cond_4

    if-nez p2, :cond_1

    goto :goto_1

    .line 52
    :cond_1
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getWordCountStart()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_3

    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getWordCountEnd()I

    move-result v0

    if-ne v0, v1, :cond_2

    goto :goto_0

    .line 57
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->pages:Ljava/util/List;

    new-instance v1, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;

    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getWordCountStart()I

    move-result v7

    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getWordCountEnd()I

    move-result v8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->getProgress()F

    move-result v11

    move-object v4, v1

    move-object v6, p1

    invoke-direct/range {v4 .. v11}, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTime;-><init>(Ljava/lang/String;Ljava/lang/String;IIJF)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :cond_3
    :goto_0
    new-array p1, v3, [Ljava/lang/Object;

    .line 53
    invoke-virtual {p2}, Lde/telekom/epub/reader/model/Pagination;->toString()Ljava/lang/String;

    move-result-object p2

    aput-object p2, p1, v2

    const-string/jumbo p2, "skipped adding entry with invalid start/end word: %s"

    invoke-static {p2, p1}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_4
    :goto_1
    new-array p1, v2, [Ljava/lang/Object;

    const-string/jumbo p2, "skipped adding entry since some required data was null"

    .line 48
    invoke-static {p2, p1}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public disposeAll()V
    .locals 1

    .line 165
    iget-object v0, p0, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 166
    iget-object v0, p0, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    :cond_0
    return-void
.end method

.method public getDelayedReadingTimeRunnable(Ljava/lang/String;Lde/telekom/epub/reader/model/Pagination;)Lde/telekom/epub/skoti/utils/SkotiJournalLogger$DelayedReadingTimeRunnable;
    .locals 1

    .line 123
    new-instance v0, Lde/telekom/epub/skoti/utils/SkotiJournalLogger$DelayedReadingTimeRunnable;

    invoke-direct {v0, p0, p1, p2}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger$DelayedReadingTimeRunnable;-><init>(Lde/telekom/epub/skoti/utils/SkotiJournalLogger;Ljava/lang/String;Lde/telekom/epub/reader/model/Pagination;)V

    return-object v0
.end method

.method public getWaitTimeForCount(I)I
    .locals 1

    const/16 v0, 0x64

    if-ge p1, v0, :cond_0

    const/16 p1, 0x7d0

    return p1

    .line 136
    :cond_0
    div-int/2addr p1, v0

    mul-int/lit8 p1, p1, 0x7

    mul-int/lit16 p1, p1, 0x3e8

    return p1
.end method

.method public synthetic lambda$storeNewJournalData$5$SkotiJournalLogger(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 115
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "room -> Inserted %d values"

    invoke-static {p1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 117
    iget-object p1, p0, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->pages:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    return-void
.end method

.method public synthetic lambda$syncJournalData$2$SkotiJournalLogger(Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 72
    invoke-virtual {p1}, Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;->getItems()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->fixJournalIds(Ljava/util/List;)V

    .line 73
    invoke-direct {p0, p1}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->backendReadingTimeFlow(Lde/telekom/epub/business/rxnet/skoti/models/ReadingTimeData;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$syncJournalData$3$SkotiJournalLogger(Lretrofit2/Response;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 76
    invoke-virtual {p1}, Lretrofit2/Response;->code()I

    move-result v0

    sget-object v1, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->ACKNOWLEDGE:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    invoke-virtual {v1}, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->getValue()I

    move-result v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 77
    invoke-virtual {p1}, Lretrofit2/Response;->code()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v2

    const-string p1, "Response form server: %d"

    invoke-static {p1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 78
    invoke-direct {p0}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->clearReadingTimeOnSuccessFlow()Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/rxjava3/core/Maybe;->toObservable()Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    return-object p1

    .line 80
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "skoti backend responded with error code: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lretrofit2/Response;->code()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->handleSyncFailed(Ljava/lang/String;)V

    .line 81
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lio/reactivex/rxjava3/core/Maybe;->just(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/rxjava3/core/Maybe;->toObservable()Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    return-object p1
.end method

.method public storeNewJournalData()V
    .locals 3

    .line 107
    iget-object v0, p0, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->pages:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 111
    :cond_0
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getReadingTimeDao()Lde/telekom/epub/skoti/persistence/ReadingTimeDao;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->pages:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 112
    invoke-interface {v0, v1}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao;->insertList(Ljava/util/List;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object v0

    .line 113
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Maybe;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$3uQPdnd_ekWBLOMalGfwrp6yE1Y;

    invoke-direct {v1, p0}, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$3uQPdnd_ekWBLOMalGfwrp6yE1Y;-><init>(Lde/telekom/epub/skoti/utils/SkotiJournalLogger;)V

    sget-object v2, Lde/telekom/epub/skoti/utils/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;->INSTANCE:Lde/telekom/epub/skoti/utils/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;

    .line 114
    invoke-virtual {v0, v1, v2}, Lio/reactivex/rxjava3/core/Maybe;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    .line 119
    invoke-direct {p0, v0}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public syncJournalData()V
    .locals 3

    .line 61
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getReadingTimeDao()Lde/telekom/epub/skoti/persistence/ReadingTimeDao;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/skoti/persistence/ReadingTimeDao;->getAll()Lio/reactivex/rxjava3/core/Maybe;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$rF5tmkNwGZL7NwLoNvc3j5yhURg;->INSTANCE:Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$rF5tmkNwGZL7NwLoNvc3j5yhURg;

    .line 62
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Maybe;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$OsNHItU72-QyxfYEG6CCzGmLPG0;->INSTANCE:Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$OsNHItU72-QyxfYEG6CCzGmLPG0;

    .line 69
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Maybe;->filter(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Maybe;

    move-result-object v0

    .line 70
    invoke-virtual {v0}, Lio/reactivex/rxjava3/core/Maybe;->toObservable()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$LJXptLFpmmIfu8pXru69bz6TGRI;

    invoke-direct {v1, p0}, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$LJXptLFpmmIfu8pXru69bz6TGRI;-><init>(Lde/telekom/epub/skoti/utils/SkotiJournalLogger;)V

    .line 71
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$SAyA9OpQFxOvaRklvribSEm-1wE;

    invoke-direct {v1, p0}, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$SAyA9OpQFxOvaRklvribSEm-1wE;-><init>(Lde/telekom/epub/skoti/utils/SkotiJournalLogger;)V

    .line 75
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 84
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$rVAxtiXNtakxgnhxHvCl_112XVA;->INSTANCE:Lde/telekom/epub/skoti/utils/-$$Lambda$SkotiJournalLogger$rVAxtiXNtakxgnhxHvCl_112XVA;

    sget-object v2, Lde/telekom/epub/skoti/utils/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;->INSTANCE:Lde/telekom/epub/skoti/utils/-$$Lambda$xIWV00YX07qv_mpj_CNcBBzzwFs;

    .line 85
    invoke-virtual {v0, v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    .line 88
    invoke-direct {p0, v0}, Lde/telekom/epub/skoti/utils/SkotiJournalLogger;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method
