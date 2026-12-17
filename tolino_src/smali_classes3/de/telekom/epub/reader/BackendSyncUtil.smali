.class public Lde/telekom/epub/reader/BackendSyncUtil;
.super Ljava/lang/Object;
.source "BackendSyncUtil.java"


# static fields
.field private static instance:Lde/telekom/epub/reader/BackendSyncUtil;


# instance fields
.field private compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 45
    iget-object v0, p0, Lde/telekom/epub/reader/BackendSyncUtil;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 46
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/reader/BackendSyncUtil;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 48
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/reader/BackendSyncUtil;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method public static getInstance()Lde/telekom/epub/reader/BackendSyncUtil;
    .locals 1

    .line 20
    sget-object v0, Lde/telekom/epub/reader/BackendSyncUtil;->instance:Lde/telekom/epub/reader/BackendSyncUtil;

    if-nez v0, :cond_0

    .line 21
    new-instance v0, Lde/telekom/epub/reader/BackendSyncUtil;

    invoke-direct {v0}, Lde/telekom/epub/reader/BackendSyncUtil;-><init>()V

    sput-object v0, Lde/telekom/epub/reader/BackendSyncUtil;->instance:Lde/telekom/epub/reader/BackendSyncUtil;

    .line 23
    :cond_0
    sget-object v0, Lde/telekom/epub/reader/BackendSyncUtil;->instance:Lde/telekom/epub/reader/BackendSyncUtil;

    return-object v0
.end method

.method private handleSync()V
    .locals 4

    .line 38
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object v0

    .line 39
    new-instance v1, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lde/telekom/epub/business/commands/backend/CommandSyncMetadataMinimal;-><init>(Z)V

    const/4 v3, 0x0

    .line 40
    invoke-virtual {v0, v1, v3, v2}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 41
    invoke-virtual {v0}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    return-void
.end method


# virtual methods
.method public disposeAll()V
    .locals 1

    .line 52
    iget-object v0, p0, Lde/telekom/epub/reader/BackendSyncUtil;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 53
    iget-object v0, p0, Lde/telekom/epub/reader/BackendSyncUtil;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    :cond_0
    return-void
.end method

.method public fireSyncToThatBackend(Landroid/content/Context;)V
    .locals 2

    .line 31
    check-cast p1, Landroid/app/Activity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionStealth(Landroid/app/Activity;Z)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/reader/-$$Lambda$BackendSyncUtil$IwRZQ7tdO40fdf8YECPazFOoq7E;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/-$$Lambda$BackendSyncUtil$IwRZQ7tdO40fdf8YECPazFOoq7E;-><init>(Lde/telekom/epub/reader/BackendSyncUtil;)V

    sget-object v1, Lde/telekom/epub/reader/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/reader/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 32
    invoke-virtual {p1, v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 33
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/BackendSyncUtil;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method public synthetic lambda$fireSyncToThatBackend$0$BackendSyncUtil(Ljava/lang/Boolean;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 32
    invoke-direct {p0}, Lde/telekom/epub/reader/BackendSyncUtil;->handleSync()V

    return-void
.end method
