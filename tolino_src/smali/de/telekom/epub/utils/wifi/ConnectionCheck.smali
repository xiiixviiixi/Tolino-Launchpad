.class public Lde/telekom/epub/utils/wifi/ConnectionCheck;
.super Ljava/lang/Object;
.source "ConnectionCheck.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;,
        Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;
    }
.end annotation


# static fields
.field public static final CONN_CHECK_TIMEOUT_MILLIS:J = 0x3a98L


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/ref/WeakReference;Landroid/content/DialogInterface$OnCancelListener;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 29
    invoke-static {p0, p1}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->createProgressDialog(Ljava/lang/ref/WeakReference;Landroid/content/DialogInterface$OnCancelListener;)Ljava/lang/ref/WeakReference;

    move-result-object p0

    return-object p0
.end method

.method private static connectLastValidNetwork(Ljava/lang/ref/WeakReference;Z)Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;Z)",
            "Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;"
        }
    .end annotation

    .line 217
    new-instance v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;

    invoke-direct {v0, p0}, Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;-><init>(Ljava/lang/ref/WeakReference;)V

    .line 224
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    .line 225
    invoke-virtual {v1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string/jumbo v2, "wifi"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    .line 226
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsWifiActive()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v1, :cond_5

    if-eqz v2, :cond_5

    const/4 v2, 0x1

    .line 229
    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    .line 230
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->reconnect()Z

    if-eqz p1, :cond_0

    .line 231
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->isFinishing()Z

    move-result v4

    if-nez v4, :cond_0

    .line 232
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/Activity;

    new-instance v5, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$pyssVdVMJTrEoU4xq6mBeSSNSto;

    invoke-direct {v5, v0}, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$pyssVdVMJTrEoU4xq6mBeSSNSto;-><init>(Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;)V

    invoke-virtual {v4, v5}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    const/4 v4, 0x0

    .line 235
    :cond_1
    :goto_0
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isWifiConnected()Z

    move-result v5

    if-nez v5, :cond_3

    :cond_2
    if-nez v3, :cond_3

    .line 236
    invoke-virtual {v0}, Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;->isDialogCanceled()Z

    move-result v5

    if-nez v5, :cond_3

    const-wide/16 v5, 0x64

    .line 238
    :try_start_0
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v5

    .line 240
    invoke-virtual {v5}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_1
    add-int/lit8 v4, v4, 0x64

    const/16 v5, 0x2ee0

    if-lt v4, v5, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_3
    if-eqz p1, :cond_4

    .line 250
    invoke-virtual {v0}, Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;->isDialogCanceled()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 251
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Progress Dialog, canceled after "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " ms!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->printLog(Ljava/lang/String;)V

    :cond_4
    if-eqz p1, :cond_5

    .line 253
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_5

    .line 254
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/Activity;

    new-instance p1, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$vPbeddpzY3AbcEKo_gzG62bA4YU;

    invoke-direct {p1, v0}, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$vPbeddpzY3AbcEKo_gzG62bA4YU;-><init>(Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;)V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_5
    if-eqz v3, :cond_6

    .line 259
    sget-object p0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->WIFI_RETRY_FAILED:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    goto :goto_2

    .line 262
    :cond_6
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->resetCheckTimeout()V

    .line 263
    invoke-virtual {v0}, Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;->isDialogCanceled()Z

    move-result p0

    if-eqz p0, :cond_7

    sget-object p0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->CANCELED:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    goto :goto_2

    :cond_7
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->testHasInternet()Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    move-result-object p0

    :goto_2
    return-object p0
.end method

.method private static createProgressDialog(Ljava/lang/ref/WeakReference;Landroid/content/DialogInterface$OnCancelListener;)Ljava/lang/ref/WeakReference;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;",
            "Landroid/content/DialogInterface$OnCancelListener;",
            ")",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Dialog;",
            ">;"
        }
    .end annotation

    .line 295
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Landroid/content/Context;

    .line 296
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v1, 0x7f0e0400

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v8, 0x0

    const/16 v9, 0x32

    move-object v7, p1

    .line 295
    invoke-static/range {v2 .. v9}, Lde/telekom/epub/ui/dialog/DialogFactory;->createDefaultProgressDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZLandroid/content/DialogInterface$OnCancelListener;Lde/telekom/epub/business/beans/BeanDeliverable;I)Landroid/app/Dialog;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static hasConnection(Landroid/app/Activity;Z)Lio/reactivex/rxjava3/core/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Z)",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 48
    invoke-static {p0, p1, v0, v0}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnection(Landroid/app/Activity;ZZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static hasConnection(Landroid/app/Activity;ZZZ)Lio/reactivex/rxjava3/core/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "ZZZ)",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 52
    invoke-static {p0, p1, p2, p3, v0}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionApi(Landroid/app/Activity;ZZZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    sget-object p1, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$Wb7CZ4mkPpquRhiqWa317bEqSCk;->INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$Wb7CZ4mkPpquRhiqWa317bEqSCk;

    .line 53
    invoke-virtual {p0, p1}, Lio/reactivex/rxjava3/core/Observable;->filter(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    .line 54
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    .line 55
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static hasConnectionApi(Landroid/app/Activity;ZZZZ)Lio/reactivex/rxjava3/core/Observable;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "ZZZZ)",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 34
    invoke-static {p0, p1, p2, p3, p4}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionState(Landroid/app/Activity;ZZZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    sget-object p1, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$2ZpY7VH1heA6mlrfVnHFE8lMjB8;->INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$2ZpY7VH1heA6mlrfVnHFE8lMjB8;

    .line 35
    invoke-virtual {p0, p1}, Lio/reactivex/rxjava3/core/Observable;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static hasConnectionSilent()Lio/reactivex/rxjava3/core/Observable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 66
    sget-object v0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$SCJ3_zsQiYw9xYZkaF8kNflkrnk;->INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$SCJ3_zsQiYw9xYZkaF8kNflkrnk;

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ACih0_iAPhilJW5Iq1EF59YFZgs;->INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ACih0_iAPhilJW5Iq1EF59YFZgs;

    .line 67
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$c4VEM2tP5Ng50ikPBEqx6Kuk12E;->INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$c4VEM2tP5Ng50ikPBEqx6Kuk12E;

    .line 68
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->doOnNext(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$YzTz11Lmkw-18p0WeTI3CIc19ac;->INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$YzTz11Lmkw-18p0WeTI3CIc19ac;

    .line 73
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->filter(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    return-object v0
.end method

.method public static hasConnectionState(Landroid/app/Activity;ZZZZ)Lio/reactivex/rxjava3/core/Observable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "ZZZZ)",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;",
            ">;"
        }
    .end annotation

    .line 39
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->resetCheckTimeout()V

    .line 40
    sget-object v0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$SCJ3_zsQiYw9xYZkaF8kNflkrnk;->INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$SCJ3_zsQiYw9xYZkaF8kNflkrnk;

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$hfHDucrka6xf8lU6hQ0fyEkQ9DI;

    invoke-direct {v1, p1, p0, p3}, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$hfHDucrka6xf8lU6hQ0fyEkQ9DI;-><init>(ZLandroid/app/Activity;Z)V

    .line 41
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    new-instance p3, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$pxmcTTmF01l2ZjhoMrduMbs8bwQ;

    invoke-direct {p3, p0, p2, p4}, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$pxmcTTmF01l2ZjhoMrduMbs8bwQ;-><init>(Landroid/app/Activity;ZZ)V

    .line 44
    invoke-virtual {p1, p3}, Lio/reactivex/rxjava3/core/Observable;->doOnNext(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method public static hasConnectionStealth(Landroid/app/Activity;Z)Lio/reactivex/rxjava3/core/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Z)",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 59
    invoke-static {p0, p1, v0, v0, v0}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionApi(Landroid/app/Activity;ZZZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    sget-object p1, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$rORwQl053D636sFtEd5dtDOrwCs;->INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$rORwQl053D636sFtEd5dtDOrwCs;

    .line 60
    invoke-virtual {p0, p1}, Lio/reactivex/rxjava3/core/Observable;->filter(Lio/reactivex/rxjava3/functions/Predicate;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    .line 61
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    .line 62
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method private static isOnline(Z)Z
    .locals 7

    const-string v0, ":: isOnline ==> Started ::"

    .line 148
    invoke-static {v0}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->printLog(Ljava/lang/String;)V

    .line 150
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getLastConnCheckMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3a98

    const/4 v4, 0x1

    const/4 v5, 0x0

    cmp-long v6, v0, v2

    if-lez v6, :cond_0

    const/4 v6, 0x1

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    :goto_0
    if-eqz v6, :cond_3

    .line 157
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getBoshPingURL()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz p0, :cond_1

    .line 159
    invoke-static {v0, v1}, Lde/telekom/epub/business/rxnet/ApiClient;->createGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/ApiInterface;

    move-result-object p0

    .line 160
    invoke-interface {p0, v0}, Lde/telekom/epub/business/rxnet/ApiInterface;->get(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    sget-object v0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$2BP0Yr9vr24HQ0v-LHtqlUqfhIM;->INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$2BP0Yr9vr24HQ0v-LHtqlUqfhIM;

    .line 161
    invoke-virtual {p0, v0}, Lio/reactivex/rxjava3/core/Observable;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    sget-object v0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$LogQ3xB0YuSNhS9Ixl33SXnqY-g;->INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$LogQ3xB0YuSNhS9Ixl33SXnqY-g;

    .line 162
    invoke-virtual {p0, v0}, Lio/reactivex/rxjava3/core/Observable;->onErrorReturn(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    .line 163
    invoke-virtual {p0}, Lio/reactivex/rxjava3/core/Observable;->blockingSingle()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    const-string p0, "http://clients3.google.com/generate_204"

    .line 168
    invoke-static {p0, v1}, Lde/telekom/epub/business/rxnet/ApiClient;->createGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/ApiInterface;

    move-result-object v2

    .line 169
    invoke-interface {v2, p0}, Lde/telekom/epub/business/rxnet/ApiInterface;->get(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    sget-object v2, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$18Ov553JUScHr5Hgj5yyMISvMmY;->INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$18Ov553JUScHr5Hgj5yyMISvMmY;

    .line 170
    invoke-virtual {p0, v2}, Lio/reactivex/rxjava3/core/Observable;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    sget-object v2, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$WBTJiBBvj5BtsfkP4h_eGGE6LJM;->INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$WBTJiBBvj5BtsfkP4h_eGGE6LJM;

    .line 171
    invoke-virtual {p0, v2}, Lio/reactivex/rxjava3/core/Observable;->onErrorReturn(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    .line 173
    invoke-static {v0, v1}, Lde/telekom/epub/business/rxnet/ApiClient;->createGenericClient(Ljava/lang/String;Ljava/util/HashMap;)Lde/telekom/epub/business/rxnet/ApiInterface;

    move-result-object v1

    .line 174
    invoke-interface {v1, v0}, Lde/telekom/epub/business/rxnet/ApiInterface;->get(Ljava/lang/String;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$KkvUR_Kptn_vnzfgL0_jTq3pRLE;->INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$KkvUR_Kptn_vnzfgL0_jTq3pRLE;

    .line 175
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ySkOiSxIUaEPQjp5OSjd8y7Sv2c;->INSTANCE:Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ySkOiSxIUaEPQjp5OSjd8y7Sv2c;

    .line 176
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->onErrorReturn(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 178
    invoke-virtual {v0, p0}, Lio/reactivex/rxjava3/core/Observable;->ambWith(Lio/reactivex/rxjava3/core/ObservableSource;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    .line 179
    invoke-virtual {p0}, Lio/reactivex/rxjava3/core/Observable;->blockingSingle()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    move v0, p0

    const/4 p0, 0x0

    :goto_1
    if-nez p0, :cond_2

    if-eqz v0, :cond_4

    .line 182
    :cond_2
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->refreshLastConnCheckMillis()V

    goto :goto_2

    :cond_3
    const/4 p0, 0x2

    new-array p0, p0, [Ljava/lang/Object;

    .line 185
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, p0, v5

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, p0, v4

    const-string v0, ":: isOnline ==> Cached connection check, elapsed time: %d / %d ms ::"

    invoke-static {v0, p0}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x1

    const/4 v0, 0x1

    :cond_4
    :goto_2
    const-string v1, ":: isOnline ==> Finished ::"

    .line 190
    invoke-static {v1}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->printLog(Ljava/lang/String;)V

    if-nez p0, :cond_6

    if-eqz v0, :cond_5

    goto :goto_3

    :cond_5
    const/4 v4, 0x0

    :cond_6
    :goto_3
    return v4
.end method

.method public static synthetic lambda$SCJ3_zsQiYw9xYZkaF8kNflkrnk()Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;
    .locals 1

    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->testHasInternet()Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$connectLastValidNetwork$16(Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;)V
    .locals 0

    .line 232
    invoke-virtual {p0}, Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;->getDialog()Landroid/app/Dialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method static synthetic lambda$connectLastValidNetwork$17(Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;)V
    .locals 0

    .line 254
    invoke-virtual {p0}, Lde/telekom/epub/utils/wifi/ConnectionCheck$ProgressDialogHandler;->getDialog()Landroid/app/Dialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$hasConnection$4(Ljava/lang/Boolean;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 53
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$hasConnectionApi$0(Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;)Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 35
    sget-object v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->HAS_INTERNET:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    invoke-virtual {p0, v0}, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->equals(Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$hasConnectionSilent$6(Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;)Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 67
    sget-object v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->HAS_INTERNET:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    invoke-virtual {p0, v0}, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->equals(Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$hasConnectionSilent$7(Ljava/lang/Boolean;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 69
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Object;

    const-string v0, "=== Err: No internet connection! ==="

    .line 70
    invoke-static {v0, p0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$hasConnectionSilent$8(Ljava/lang/Boolean;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 73
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$hasConnectionState$2(ZLandroid/app/Activity;ZLde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 41
    new-instance v0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ma7EAu-cmdsUxNW8TUtFIHvgp00;

    invoke-direct {v0, p0, p3, p1, p2}, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$ma7EAu-cmdsUxNW8TUtFIHvgp00;-><init>(ZLde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;Landroid/app/Activity;Z)V

    invoke-static {v0}, Lio/reactivex/rxjava3/core/Observable;->fromCallable(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$hasConnectionState$3(Landroid/app/Activity;ZZLde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 44
    invoke-static {p0, p3, p1, p2}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->showNoConnectionDialogThrow(Landroid/app/Activity;Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;ZZ)V

    return-void
.end method

.method static synthetic lambda$hasConnectionStealth$5(Ljava/lang/Boolean;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 60
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$isOnline$10(Lretrofit2/Response;)Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 161
    invoke-virtual {p0}, Lretrofit2/Response;->code()I

    move-result p0

    const/16 v0, 0xcc

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$isOnline$11(Ljava/lang/Throwable;)Ljava/lang/Boolean;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x0

    .line 162
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$isOnline$12(Lretrofit2/Response;)Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 170
    invoke-virtual {p0}, Lretrofit2/Response;->code()I

    move-result p0

    const/16 v0, 0xcc

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$isOnline$13(Ljava/lang/Throwable;)Ljava/lang/Boolean;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x0

    .line 171
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$isOnline$14(Lretrofit2/Response;)Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 175
    invoke-virtual {p0}, Lretrofit2/Response;->code()I

    move-result p0

    const/16 v0, 0xcc

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$isOnline$15(Ljava/lang/Throwable;)Ljava/lang/Boolean;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x0

    .line 176
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$null$1(ZLde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;Landroid/app/Activity;Z)Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 41
    sget-object p0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->HAS_INTERNET:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    if-eq p1, p0, :cond_0

    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 42
    invoke-static {p0, p3}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->connectLastValidNetwork(Ljava/lang/ref/WeakReference;Z)Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method static synthetic lambda$showNoConnectionDialogThrow$9(Landroid/app/Activity;Ljava/lang/Throwable;)V
    .locals 1

    .line 98
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "power"

    .line 99
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    if-eqz v0, :cond_0

    .line 100
    invoke-virtual {v0}, Landroid/os/PowerManager;->isScreenOn()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 101
    invoke-static {p1, p0, v0}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    :cond_0
    return-void
.end method

.method private static printLog(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    .line 301
    invoke-static {p0, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static resetCheckTimeout()V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Resetting connection-check timeout.."

    .line 134
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 135
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->resetLastConnCheckTimeout()V

    return-void
.end method

.method private static showNoConnectionDialogThrow(Landroid/app/Activity;Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;ZZ)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/network/NoInternetConnectionException;,
            Lde/telekom/epub/business/exceptions/network/WifiIsOffException;,
            Lde/telekom/epub/business/exceptions/network/NoWifiConnectionEstablishedException;
        }
    .end annotation

    .line 80
    sget-object v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$1;->$SwitchMap$de$telekom$epub$utils$wifi$ConnectionCheck$ConnState:[I

    invoke-virtual {p1}, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_1

    const/4 v3, 0x2

    if-eq v0, v3, :cond_0

    const/4 v3, 0x3

    if-eq v0, v3, :cond_0

    .line 90
    new-instance v0, Lde/telekom/epub/business/exceptions/network/WifiIsOffException;

    invoke-direct {v0}, Lde/telekom/epub/business/exceptions/network/WifiIsOffException;-><init>()V

    goto :goto_0

    .line 86
    :cond_0
    new-instance v0, Lde/telekom/epub/business/exceptions/network/NoWifiConnectionEstablishedException;

    invoke-direct {v0}, Lde/telekom/epub/business/exceptions/network/NoWifiConnectionEstablishedException;-><init>()V

    goto :goto_0

    .line 82
    :cond_1
    new-instance v0, Lde/telekom/epub/business/exceptions/network/NoInternetConnectionException;

    invoke-direct {v0, v2}, Lde/telekom/epub/business/exceptions/network/NoInternetConnectionException;-><init>(Z)V

    .line 93
    :goto_0
    sget-object v3, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->CANCELED:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    if-eq p1, v3, :cond_2

    sget-object v3, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->IDLE:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    if-eq p1, v3, :cond_2

    sget-object v3, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->HAS_INTERNET:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    if-eq p1, v3, :cond_2

    const/4 p1, 0x1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    if-eqz p1, :cond_3

    if-eqz p2, :cond_3

    .line 97
    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {p2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v3, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$KusEQ-ZSFZrYVC6gCRu33ffRdJs;

    invoke-direct {v3, p0, v0}, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$KusEQ-ZSFZrYVC6gCRu33ffRdJs;-><init>(Landroid/app/Activity;Ljava/lang/Throwable;)V

    invoke-virtual {p2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_3
    if-eqz p1, :cond_b

    .line 108
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    .line 109
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class p2, Lde/telekom/epub/business/exceptions/network/NoInternetConnectionException;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    if-nez p3, :cond_4

    new-array p1, v1, [Ljava/lang/Object;

    aput-object p0, p1, v2

    const-string p0, "%s => NoInternetConnectionException"

    .line 111
    invoke-static {p0, p1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2

    .line 110
    :cond_4
    new-instance p0, Lde/telekom/epub/business/exceptions/network/NoInternetConnectionException;

    invoke-direct {p0, v2}, Lde/telekom/epub/business/exceptions/network/NoInternetConnectionException;-><init>(Z)V

    throw p0

    .line 113
    :cond_5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class p2, Lde/telekom/epub/business/exceptions/network/WifiIsOffException;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string p2, "%s => WifiIsOffException"

    if-eqz p1, :cond_7

    if-nez p3, :cond_6

    new-array p1, v1, [Ljava/lang/Object;

    aput-object p0, p1, v2

    .line 115
    invoke-static {p2, p1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2

    .line 114
    :cond_6
    new-instance p0, Lde/telekom/epub/business/exceptions/network/WifiIsOffException;

    invoke-direct {p0}, Lde/telekom/epub/business/exceptions/network/WifiIsOffException;-><init>()V

    throw p0

    .line 117
    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Lde/telekom/epub/business/exceptions/network/NoWifiConnectionEstablishedException;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    if-nez p3, :cond_8

    new-array p1, v1, [Ljava/lang/Object;

    aput-object p0, p1, v2

    const-string p0, "%s => NoWifiConnectionEstablishedException"

    .line 119
    invoke-static {p0, p1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2

    .line 118
    :cond_8
    new-instance p0, Lde/telekom/epub/business/exceptions/network/NoWifiConnectionEstablishedException;

    invoke-direct {p0}, Lde/telekom/epub/business/exceptions/network/NoWifiConnectionEstablishedException;-><init>()V

    throw p0

    :cond_9
    if-nez p3, :cond_a

    new-array p1, v1, [Ljava/lang/Object;

    aput-object p0, p1, v2

    .line 123
    invoke-static {p2, p1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2

    .line 122
    :cond_a
    new-instance p0, Lde/telekom/epub/business/exceptions/network/WifiIsOffException;

    invoke-direct {p0}, Lde/telekom/epub/business/exceptions/network/WifiIsOffException;-><init>()V

    throw p0

    :cond_b
    :goto_2
    return-void
.end method

.method private static testHasInternet()Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;
    .locals 5

    .line 270
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isWifiEnabled()Z

    move-result v0

    .line 271
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isWifiConnected()Z

    move-result v1

    .line 276
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[connection check] "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_0

    const-string v3, ":YES_WIFI:"

    goto :goto_0

    :cond_0
    const-string v3, ":NO_WIFI:"

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 277
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_1

    const-string v2, ":YES_CONN:"

    goto :goto_1

    :cond_1
    const-string v2, ":NO_CONN:"

    :goto_1
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    if-eqz v1, :cond_2

    .line 279
    invoke-static {v3}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->isOnline(Z)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    .line 281
    :goto_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v3, :cond_3

    const-string v2, ":YES_NET:"

    goto :goto_3

    :cond_3
    const-string v2, ":NO_NET:"

    :goto_3
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 282
    invoke-static {v2}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->printLog(Ljava/lang/String;)V

    if-eqz v3, :cond_4

    .line 284
    sget-object v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->HAS_INTERNET:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    goto :goto_4

    :cond_4
    if-nez v0, :cond_5

    .line 285
    sget-object v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->WIFI_NOT_ENABLED:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    goto :goto_4

    :cond_5
    if-nez v1, :cond_6

    .line 286
    sget-object v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->WIFI_NOT_CONNECTED:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    goto :goto_4

    .line 288
    :cond_6
    sget-object v0, Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;->WIFI_NO_INTERNET:Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;

    :goto_4
    return-object v0
.end method
