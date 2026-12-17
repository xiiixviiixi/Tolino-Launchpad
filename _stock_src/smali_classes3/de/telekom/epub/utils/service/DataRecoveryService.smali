.class public Lde/telekom/epub/utils/service/DataRecoveryService;
.super Landroid/app/IntentService;
.source "DataRecoveryService.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "DataRecoveryService"

    .line 17
    invoke-direct {p0, v0}, Landroid/app/IntentService;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public checkDataRecovery()V
    .locals 3

    .line 42
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionSilent()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 43
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/utils/service/-$$Lambda$DataRecoveryService$FcxA-FyJ0XVos9JcgPyxmdqL2Wg;

    invoke-direct {v1, p0}, Lde/telekom/epub/utils/service/-$$Lambda$DataRecoveryService$FcxA-FyJ0XVos9JcgPyxmdqL2Wg;-><init>(Lde/telekom/epub/utils/service/DataRecoveryService;)V

    sget-object v2, Lde/telekom/epub/utils/service/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/utils/service/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 44
    invoke-virtual {v0, v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    return-void
.end method

.method public synthetic lambda$checkDataRecovery$0$DataRecoveryService(Ljava/lang/Boolean;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 45
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 46
    invoke-static {}, Lde/telekom/epub/business/service/ServiceHelper;->getInstance()Lde/telekom/epub/business/service/ServiceHelper;

    move-result-object p1

    .line 47
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;

    new-instance v1, Lde/telekom/epub/utils/service/DataRecoveryService$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/utils/service/DataRecoveryService$1;-><init>(Lde/telekom/epub/utils/service/DataRecoveryService;)V

    invoke-direct {v0, v1}, Lde/telekom/epub/business/commands/backend/CommandDataRecovery;-><init>(Lde/telekom/epub/business/commands/backend/CommandDataRecovery$BusinessServiceListenerProgress;)V

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 69
    invoke-virtual {p1, v0, v1, v2}, Lde/telekom/epub/business/service/ServiceHelper;->addRequest(Lde/telekom/epub/business/commands/ServiceCommand;Lde/telekom/epub/business/listener/BusinessServiceListener;Z)V

    .line 70
    invoke-virtual {p1}, Lde/telekom/epub/business/service/ServiceHelper;->execute()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "### Data recovery skipped, no internet connection!"

    .line 73
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 0

    .line 27
    invoke-super {p0}, Landroid/app/IntentService;->onCreate()V

    return-void
.end method

.method public onDestroy()V
    .locals 0

    .line 32
    invoke-super {p0}, Landroid/app/IntentService;->onDestroy()V

    return-void
.end method

.method protected onHandleIntent(Landroid/content/Intent;)V
    .locals 0

    .line 22
    invoke-virtual {p0}, Lde/telekom/epub/utils/service/DataRecoveryService;->checkDataRecovery()V

    return-void
.end method
