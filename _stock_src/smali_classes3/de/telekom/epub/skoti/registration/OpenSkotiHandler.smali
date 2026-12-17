.class public Lde/telekom/epub/skoti/registration/OpenSkotiHandler;
.super Ljava/lang/Object;
.source "OpenSkotiHandler.java"


# static fields
.field public static final EXTRA_SKOTI_BOOK_INFO:Ljava/lang/String; = "EXTRA_SKOTI_BOOK_INFO"

.field private static final REGISTER_CHECK_TIMEOUT_MILLIS:J = 0x1388L

.field public static SKOTI_STABLE_BOOK_ID_EXTRA:Ljava/lang/String; = "SKOTI_STABLE_BOOK_ID_EXTRA"

.field private static final VENDOR:Ljava/lang/String; = "tolino"

.field private static compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 298
    sget-object v0, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 299
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    sput-object v0, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 301
    :cond_1
    sget-object v0, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method private static closeOnError(Landroid/content/Context;)V
    .locals 3

    .line 212
    instance-of v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;

    if-nez v0, :cond_0

    instance-of v0, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;

    if-eqz v0, :cond_1

    :cond_0
    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    .line 213
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 214
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v1, v2

    const-string p0, "skoti -> Closing \'%s\' "

    invoke-static {p0, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 215
    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    :cond_1
    return-void
.end method

.method public static createErrorMsg(Landroid/content/Context;Ljava/lang/Throwable;)Landroid/app/Dialog;
    .locals 1

    .line 189
    sget-object v0, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$EVP6HmuQgpFCWeOUFik9_RnBmqY;->INSTANCE:Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$EVP6HmuQgpFCWeOUFik9_RnBmqY;

    invoke-static {p1, p0, v0}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p0

    return-object p0
.end method

.method private static createParallelReadingPreventionData(Ljava/lang/String;)Lde/telekom/epub/business/rxnet/skoti/models/UserNotificationData;
    .locals 4

    .line 160
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->getBookshelfId()Ljava/lang/String;

    move-result-object v0

    .line 161
    invoke-static {}, Lde/telekom/epub/application/Globals;->getUniqueDeviceId()Ljava/lang/String;

    move-result-object v1

    .line 163
    new-instance v2, Lde/telekom/epub/business/rxnet/skoti/models/UserNotificationData;

    const-string v3, "opening reader"

    invoke-direct {v2, v0, p0, v1, v3}, Lde/telekom/epub/business/rxnet/skoti/models/UserNotificationData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v2
.end method

.method private static createRegData()Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;
    .locals 8

    .line 132
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->getBookshelfId()Ljava/lang/String;

    move-result-object v2

    .line 133
    invoke-static {}, Lde/telekom/epub/application/Globals;->getUniqueDeviceId()Ljava/lang/String;

    move-result-object v3

    .line 134
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelName()Ljava/lang/String;

    move-result-object v6

    .line 135
    invoke-static {}, Lde/telekom/epub/application/Globals;->getOsVersion()Ljava/lang/String;

    move-result-object v5

    .line 136
    new-instance v0, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;

    const-string v4, "tolino"

    const-string v7, "AOSP"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static disposeAll()V
    .locals 1

    .line 305
    sget-object v0, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 306
    sget-object v0, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    :cond_0
    return-void
.end method

.method public static getDateFromStr(Ljava/lang/String;)Ljava/util/Date;
    .locals 3

    .line 247
    new-instance v0, Ljava/text/SimpleDateFormat;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    const-string v2, "yyyy-MM-dd"

    invoke-direct {v0, v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 250
    :try_start_0
    invoke-virtual {v0, p0}, Ljava/text/DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 252
    invoke-static {p0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static getDifferenceDays(Ljava/util/Date;Ljava/util/Date;)J
    .locals 2

    .line 258
    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide p0

    sub-long/2addr v0, p0

    .line 259
    sget-object p0, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, v0, v1, p1}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide p0

    return-wide p0
.end method

.method public static isRegistrationStillValid()Z
    .locals 8

    .line 233
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isSkotiRegistrationSkipped()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 235
    invoke-static {}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->storeRegistrationTime()Z

    return v1

    .line 238
    :cond_0
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isWifiEnabled()Z

    move-result v0

    .line 239
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isWifiConnected()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    .line 241
    :goto_1
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/business/TokenManager;->getSkotiRegisterTimestamp()J

    move-result-wide v4

    const-wide/16 v6, -0x1

    cmp-long v2, v4, v6

    if-eqz v2, :cond_3

    if-nez v0, :cond_4

    .line 243
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v4

    const-wide/16 v4, 0x1388

    cmp-long v0, v6, v4

    if-gez v0, :cond_3

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    :cond_4
    :goto_2
    return v1
.end method

.method static synthetic lambda$createErrorMsg$7(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 190
    invoke-interface {p0}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method static synthetic lambda$parallelReadingPrevention$4(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x1

    .line 144
    invoke-static {p0, p0}, Lde/telekom/epub/business/rxnet/RxManager;->invokeAuth(ZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$parallelReadingPrevention$5(Ljava/lang/String;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 145
    invoke-static {p0}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->createParallelReadingPreventionData(Ljava/lang/String;)Lde/telekom/epub/business/rxnet/skoti/models/UserNotificationData;

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/business/rxnet/ApiClient;->createSkotiNotifyUserClient(Lde/telekom/epub/business/rxnet/skoti/models/UserNotificationData;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$parallelReadingPrevention$6(Lretrofit2/Response;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 149
    invoke-virtual {p0}, Lretrofit2/Response;->code()I

    move-result p0

    sget-object v0, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->ACKNOWLEDGE:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    invoke-virtual {v0}, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->getValue()I

    move-result v0

    const/4 v1, 0x0

    if-ne p0, v0, :cond_0

    new-array p0, v1, [Ljava/lang/Object;

    const-string v0, "skoti -> parallel reading info sent successfuly"

    .line 150
    invoke-static {v0, p0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-array p0, v1, [Ljava/lang/Object;

    const-string v0, "skoti -> error while sending parallel reading info!"

    .line 153
    invoke-static {v0, p0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method static synthetic lambda$registerDevicePerformAction$0(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x1

    .line 120
    invoke-static {p0, p0}, Lde/telekom/epub/business/rxnet/RxManager;->invokeAuth(ZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$registerDevicePerformAction$1(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 121
    invoke-static {}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->createRegData()Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/business/rxnet/ApiClient;->createSkotiDeviceRegisterClient(Lde/telekom/epub/business/rxnet/skoti/models/DeviceRegistrationData;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$registerDevicePerformAction$2(Landroid/content/Context;ZLjava/lang/String;Lretrofit2/Response;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 125
    invoke-static {p0, p3, p1, p2}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->performRegisterAction(Landroid/content/Context;Lretrofit2/Response;ZLjava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$registerDevicePerformAction$3(Landroid/content/Context;Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 126
    invoke-static {p0, p1}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->showClosingErrorMsg(Landroid/content/Context;Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic lambda$showClosingErrorMsg$8(Landroid/content/Context;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 225
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 226
    invoke-static {p0}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->closeOnError(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$startSync$9(Lde/telekom/epub/business/listener/BusinessServiceListener;Ljava/lang/Boolean;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    if-nez p0, :cond_0

    .line 268
    new-instance p0, Lde/telekom/epub/skoti/registration/OpenSkotiHandler$1;

    invoke-direct {p0}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler$1;-><init>()V

    .line 284
    :cond_0
    invoke-static {p0}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->startInventorySync(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    return-void
.end method

.method public static openOnSuccess(Landroid/content/Context;ZLjava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 207
    invoke-static {p0, p2}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->startSkotiLibrary(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 208
    :cond_0
    invoke-static {p0}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->startSkotiWebShop(Landroid/content/Context;)V

    :goto_0
    return-void
.end method

.method public static parallelReadingPrevention(Ljava/lang/String;)V
    .locals 2

    .line 143
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionSilent()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$nwMyRsLqjNGvyj4bofxCL19L9sc;->INSTANCE:Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$nwMyRsLqjNGvyj4bofxCL19L9sc;

    .line 144
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$qjD9BVprqDjrz8p_oElx0TQPr_Q;

    invoke-direct {v1, p0}, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$qjD9BVprqDjrz8p_oElx0TQPr_Q;-><init>(Ljava/lang/String;)V

    .line 145
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    .line 146
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    .line 147
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    sget-object v0, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$_Wevk0F8wGKt8g34buW9abZRzX0;->INSTANCE:Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$_Wevk0F8wGKt8g34buW9abZRzX0;

    sget-object v1, Lde/telekom/epub/skoti/registration/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/skoti/registration/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 148
    invoke-virtual {p0, v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p0

    .line 156
    invoke-static {p0}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method private static performRegisterAction(Landroid/content/Context;Lretrofit2/Response;ZLjava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lretrofit2/Response<",
            "Lokhttp3/ResponseBody;",
            ">;Z",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 167
    invoke-virtual {p1}, Lretrofit2/Response;->code()I

    move-result v0

    .line 169
    sget-object v1, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->ACKNOWLEDGE:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    invoke-virtual {v1}, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->getValue()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_1

    .line 171
    invoke-static {}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->storeRegistrationTime()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 172
    invoke-static {p0, p2, p3}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->openOnSuccess(Landroid/content/Context;ZLjava/lang/String;)V

    :cond_0
    const-string p0, "Device registration Acknowledgement"

    goto :goto_0

    .line 175
    :cond_1
    sget-object p2, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->DEVICE_LIMIT_REACHED:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    invoke-virtual {p2}, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->getValue()I

    move-result p2

    if-ne v0, p2, :cond_2

    .line 177
    invoke-static {p0}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->closeOnError(Landroid/content/Context;)V

    .line 178
    invoke-static {p0}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->startSkotiDeviceManagementWebPage(Landroid/content/Context;)V

    const-string p0, "Device limit reached"

    goto :goto_0

    .line 181
    :cond_2
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p2

    const/4 p3, 0x2

    new-array p3, p3, [Ljava/lang/Object;

    invoke-virtual {p1}, Lretrofit2/Response;->code()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, p3, v3

    invoke-virtual {p1}, Lretrofit2/Response;->message()Ljava/lang/String;

    move-result-object v1

    aput-object v1, p3, v2

    const-string v1, "Generic httpError: code=\'%d\', msg=\'%s\'"

    invoke-static {p2, v1, p3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 182
    new-instance p3, Lde/telekom/epub/business/exceptions/BackendHttpException;

    invoke-virtual {p1}, Lretrofit2/Response;->message()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1, v0}, Lde/telekom/epub/business/exceptions/BackendHttpException;-><init>(Ljava/lang/String;I)V

    invoke-static {p0, p3}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->showClosingErrorMsg(Landroid/content/Context;Ljava/lang/Throwable;)V

    move-object p0, p2

    :goto_0
    new-array p1, v2, [Ljava/lang/Object;

    aput-object p0, p1, v3

    const-string p0, "skoti -> %s"

    .line 185
    invoke-static {p0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static registerDevicePerformAction(Landroid/content/Context;ZLjava/lang/String;)V
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 118
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "skoti -> Device Registration from \'%s\'"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 119
    move-object v1, p0

    check-cast v1, Landroid/app/Activity;

    invoke-static {v1, v0, v3, v0, v0}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionApi(Landroid/app/Activity;ZZZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$NfS2Zlxen0Yg0aWnW8kJD0bd0oI;->INSTANCE:Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$NfS2Zlxen0Yg0aWnW8kJD0bd0oI;

    .line 120
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$2_soDNE6fgSIbOPxN8L1sBs37Mk;->INSTANCE:Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$2_soDNE6fgSIbOPxN8L1sBs37Mk;

    .line 121
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 122
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 123
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$-cfZtbTlseepExaFwqL3KwxL58g;

    invoke-direct {v1, p0, p1, p2}, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$-cfZtbTlseepExaFwqL3KwxL58g;-><init>(Landroid/content/Context;ZLjava/lang/String;)V

    new-instance p1, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$EQW5cp1MdCzwASstsByfA9ObNaE;

    invoke-direct {p1, p0}, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$EQW5cp1MdCzwASstsByfA9ObNaE;-><init>(Landroid/content/Context;)V

    .line 124
    invoke-virtual {v0, v1, p1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p0

    .line 128
    invoke-static {p0}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method public static registerOpenSkotiLibrary(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 75
    invoke-static {}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->isRegistrationStillValid()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 76
    invoke-static {p0, p1}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->startSkotiLibrary(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 79
    invoke-static {p0, v0, p1}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->registerDevicePerformAction(Landroid/content/Context;ZLjava/lang/String;)V

    :goto_0
    return-void
.end method

.method public static registerOpenSkotiWebShop(Landroid/content/Context;)V
    .locals 2

    .line 60
    invoke-static {}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->isRegistrationStillValid()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 61
    invoke-static {p0}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->startSkotiWebShop(Landroid/content/Context;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 64
    invoke-static {p0, v0, v1}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->registerDevicePerformAction(Landroid/content/Context;ZLjava/lang/String;)V

    :goto_0
    return-void
.end method

.method public static showClosingErrorMsg(Landroid/content/Context;Ljava/lang/Throwable;)V
    .locals 3

    .line 220
    invoke-static {p1}, Ltimber/log/Timber;->d(Ljava/lang/Throwable;)V

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 221
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "skoti -> Showing error dialog \'%s\' "

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 222
    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 223
    new-instance v0, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$-IzBr5fcSgcHsmPsb_kHIywOgRA;

    invoke-direct {v0, p0}, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$-IzBr5fcSgcHsmPsb_kHIywOgRA;-><init>(Landroid/content/Context;)V

    invoke-static {p1, p0, v0}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p0

    .line 227
    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    :cond_0
    return-void
.end method

.method public static startInventoryFullSync(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;
    .locals 1

    const/4 v0, 0x0

    .line 294
    invoke-static {p0, v0}, Lde/telekom/epub/business/DataFacade;->synchronizeAllMetaData(Lde/telekom/epub/business/listener/BusinessServiceListener;Z)Lde/telekom/epub/business/BusinessCall;

    move-result-object p0

    return-object p0
.end method

.method public static startInventorySync(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;
    .locals 0

    .line 290
    invoke-static {p0}, Lde/telekom/epub/business/DataFacade;->synchronizeMetadataMinimal(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    move-result-object p0

    return-object p0
.end method

.method private static startSkotiDeviceManagementWebPage(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "skoti -> Start Device Management WebPage"

    .line 112
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 113
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 114
    check-cast p0, Landroid/app/Activity;

    const/16 v1, 0xe

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public static startSkotiLibrary(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 100
    instance-of v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "skoti -> Start Library"

    .line 101
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 102
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/skoti/SkotiLibraryActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 103
    sget-object v1, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->SKOTI_STABLE_BOOK_ID_EXTRA:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 104
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    :cond_0
    new-array p0, v1, [Ljava/lang/Object;

    const-string p1, "skoti -> Library already started!"

    .line 107
    invoke-static {p1, p0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public static startSkotiSection(Landroid/content/Context;)V
    .locals 2

    .line 84
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/skoti/SkotiListActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 85
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static startSkotiWebShop(Landroid/content/Context;)V
    .locals 2

    .line 89
    instance-of v0, p0, Lde/telekom/epub/skoti/SkotiWebViewActivity;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "skoti -> Start WebShop"

    .line 90
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 91
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/skoti/SkotiWebViewActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 92
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    :cond_0
    new-array p0, v1, [Ljava/lang/Object;

    const-string v0, "skoti -> WebShop already started!"

    .line 95
    invoke-static {v0, p0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public static startSync(Lde/telekom/epub/business/listener/BusinessServiceListener;)V
    .locals 2

    .line 263
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionSilent()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 264
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$LSwyPPUo7F0FjjE9JbS3kjQsUtM;

    invoke-direct {v1, p0}, Lde/telekom/epub/skoti/registration/-$$Lambda$OpenSkotiHandler$LSwyPPUo7F0FjjE9JbS3kjQsUtM;-><init>(Lde/telekom/epub/business/listener/BusinessServiceListener;)V

    sget-object p0, Lde/telekom/epub/skoti/registration/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/skoti/registration/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 265
    invoke-virtual {v0, v1, p0}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p0

    .line 286
    invoke-static {p0}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method public static storeRegistrationTime()Z
    .locals 3

    .line 196
    :try_start_0
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/business/TokenManager;->setSkotiRegisterTimestamp(J)V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 200
    invoke-static {v0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    :goto_0
    return v0
.end method
