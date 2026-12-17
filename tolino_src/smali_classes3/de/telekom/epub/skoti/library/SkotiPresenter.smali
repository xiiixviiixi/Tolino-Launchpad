.class public Lde/telekom/epub/skoti/library/SkotiPresenter;
.super Ljava/lang/Object;
.source "SkotiPresenter.java"


# instance fields
.field private final OFFLINE_PERIOD_EXPIRED:Ljava/lang/String;

.field private compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field private final context:Landroid/content/Context;

.field private errDialog:Landroid/app/Dialog;

.field private offlineChecked:Z

.field private progressDialog:Landroid/app/Dialog;

.field private skotiBookContainer:Lde/telekom/epub/skoti/library/SkotiBookContainer;

.field private skotiLibraryActivity:Lde/telekom/epub/skoti/library/ISkotiActivity;


# direct methods
.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 2

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->skotiLibraryActivity:Lde/telekom/epub/skoti/library/ISkotiActivity;

    const/4 v1, 0x0

    .line 51
    iput-boolean v1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->offlineChecked:Z

    const-string v1, "offline.period.expired"

    .line 134
    iput-object v1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->OFFLINE_PERIOD_EXPIRED:Ljava/lang/String;

    .line 55
    iput-object p1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->context:Landroid/content/Context;

    if-eqz p2, :cond_0

    .line 57
    move-object p2, p1

    check-cast p2, Lde/telekom/epub/skoti/library/ISkotiActivity;

    iput-object p2, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->skotiLibraryActivity:Lde/telekom/epub/skoti/library/ISkotiActivity;

    .line 58
    invoke-interface {p2}, Lde/telekom/epub/skoti/library/ISkotiActivity;->initCommonViews()V

    .line 59
    iget-object p2, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->skotiLibraryActivity:Lde/telekom/epub/skoti/library/ISkotiActivity;

    invoke-interface {p2, p0}, Lde/telekom/epub/skoti/library/ISkotiActivity;->showContentSelectionGridView(Lde/telekom/epub/skoti/library/SkotiPresenter;)V

    .line 61
    :cond_0
    invoke-static {p1, v0, v0}, Lde/telekom/epub/skoti/utils/SkotiUi;->createProgressDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnCancelListener;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->progressDialog:Landroid/app/Dialog;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/skoti/library/SkotiPresenter;)Landroid/content/Context;
    .locals 0

    .line 45
    iget-object p0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/skoti/library/SkotiPresenter;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->dismissWaitingDialog()V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/skoti/library/SkotiPresenter;Ljava/lang/Throwable;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lde/telekom/epub/skoti/library/SkotiPresenter;->showErrorDialog(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/skoti/library/SkotiPresenter;)Lde/telekom/epub/skoti/library/SkotiBookContainer;
    .locals 0

    .line 45
    iget-object p0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->skotiBookContainer:Lde/telekom/epub/skoti/library/SkotiBookContainer;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/skoti/library/SkotiPresenter;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lde/telekom/epub/skoti/library/SkotiPresenter;->getOpenUntilReasonMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 346
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 347
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 349
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method private createReturnBookData(Ljava/lang/String;)Lde/telekom/epub/business/rxnet/skoti/models/ReturnBookData;
    .locals 2

    .line 129
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->getBookshelfId()Ljava/lang/String;

    move-result-object v0

    .line 130
    new-instance v1, Lde/telekom/epub/business/rxnet/skoti/models/ReturnBookData;

    invoke-direct {v1, v0, p1}, Lde/telekom/epub/business/rxnet/skoti/models/ReturnBookData;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method private dismissErrorDialog()V
    .locals 1

    .line 325
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->errDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 326
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 327
    iput-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->errDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method private dismissWaitingDialog()V
    .locals 1

    .line 339
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->progressDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 340
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 341
    iput-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->progressDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method private getOpenUntilReasonMsg(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 137
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "offline.period.expired"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_1
    const-string v0, "book.withdrawn.error"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_2
    const-string v0, "subscription.alert.payment.error"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_3
    const-string v0, "subscription.alert.paused"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_4
    const-string v0, "subscription.alert.end"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_5
    const-string v0, "parallel.reading.message.forced.stop"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto :goto_1

    :sswitch_6
    const-string v0, "opening.error.book.not.available.in.region"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_1

    :sswitch_7
    const-string v0, "opening.error.key.unknown"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v0, -0x1

    :goto_1
    const v3, 0x7f0e059b

    packed-switch v0, :pswitch_data_0

    new-array v0, v2, [Ljava/lang/Object;

    aput-object p1, v0, v1

    const-string p1, "skoti -> UNKNOWN OpenUntil reason: %s"

    .line 155
    invoke-static {p1, v0}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 157
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->context:Landroid/content/Context;

    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 153
    :pswitch_0
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->context:Landroid/content/Context;

    const v0, 0x7f0e059c

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 151
    :pswitch_1
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->context:Landroid/content/Context;

    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 149
    :pswitch_2
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->context:Landroid/content/Context;

    const v0, 0x7f0e059a

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 147
    :pswitch_3
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->context:Landroid/content/Context;

    const v0, 0x7f0e0594

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 145
    :pswitch_4
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->context:Landroid/content/Context;

    const v0, 0x7f0e0599

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 143
    :pswitch_5
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->context:Landroid/content/Context;

    const v0, 0x7f0e059f

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 141
    :pswitch_6
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->context:Landroid/content/Context;

    const v0, 0x7f0e05a1

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 139
    :pswitch_7
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->context:Landroid/content/Context;

    const v0, 0x7f0e05a0

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :sswitch_data_0
    .sparse-switch
        -0x7bcb6641 -> :sswitch_7
        -0x6103ee2c -> :sswitch_6
        -0x3d897739 -> :sswitch_5
        0xed999b8 -> :sswitch_4
        0x2e7eff31 -> :sswitch_3
        0x4aca34bd -> :sswitch_2
        0x68a0b139 -> :sswitch_1
        0x70ba0363 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private handleSuccessfulBookReturn()V
    .locals 1

    .line 99
    new-instance v0, Lde/telekom/epub/skoti/library/SkotiPresenter$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/skoti/library/SkotiPresenter$1;-><init>(Lde/telekom/epub/skoti/library/SkotiPresenter;)V

    invoke-static {v0}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->startSync(Lde/telekom/epub/business/listener/BusinessServiceListener;)V

    return-void
.end method

.method static synthetic lambda$null$9(Lde/telekom/epub/business/DeliverableTransferProgress;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    return-void
.end method

.method static synthetic lambda$returnBook$0(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x1

    .line 73
    invoke-static {p0, p0}, Lde/telekom/epub/business/rxnet/RxManager;->invokeAuth(ZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method private openBook(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 297
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "skoti -> Open book: %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 299
    :try_start_0
    new-instance v0, Lde/telekom/epub/skoti/library/SkotiPresenter$3;

    invoke-direct {v0, p0, p2, p1}, Lde/telekom/epub/skoti/library/SkotiPresenter$3;-><init>(Lde/telekom/epub/skoti/library/SkotiPresenter;Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/app/Activity;)V

    invoke-static {p1, p2, v0}, Lde/telekom/epub/reader/OpenReaderHandler;->getOpeningIntent(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 313
    :goto_0
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method

.method private showErrorDialog(Ljava/lang/Throwable;)V
    .locals 1

    .line 318
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->errDialog:Landroid/app/Dialog;

    if-nez v0, :cond_0

    .line 319
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->context:Landroid/content/Context;

    invoke-static {v0, p1}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->createErrorMsg(Landroid/content/Context;Ljava/lang/Throwable;)Landroid/app/Dialog;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->errDialog:Landroid/app/Dialog;

    .line 321
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->errDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private showWaitingDialog()V
    .locals 2

    .line 332
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->progressDialog:Landroid/app/Dialog;

    if-nez v0, :cond_0

    .line 333
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->context:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {v0, v1, v1}, Lde/telekom/epub/skoti/utils/SkotiUi;->createProgressDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnCancelListener;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->progressDialog:Landroid/app/Dialog;

    .line 335
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->progressDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method


# virtual methods
.method public checkValidityOpenBook(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 4

    .line 253
    invoke-virtual {p0, p1}, Lde/telekom/epub/skoti/library/SkotiPresenter;->isValidToOpen(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 254
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "skoti -> VALID, Open book: %s, title: %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 256
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->needsDownload()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 258
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0, v2}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnection(Landroid/app/Activity;Z)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$HGtPI7p_URzotd7xhMnHpmGVs6g;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$HGtPI7p_URzotd7xhMnHpmGVs6g;-><init>(Lde/telekom/epub/skoti/library/SkotiPresenter;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    sget-object p1, Lde/telekom/epub/skoti/library/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;->INSTANCE:Lde/telekom/epub/skoti/library/-$$Lambda$YT0WUw5LzDiPXIIJxB1EUukrMhs;

    .line 259
    invoke-virtual {v0, v1, p1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 287
    invoke-direct {p0, p1}, Lde/telekom/epub/skoti/library/SkotiPresenter;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    goto :goto_0

    .line 289
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/skoti/library/SkotiPresenter;->openBook(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    goto :goto_0

    :cond_1
    new-array p1, v1, [Ljava/lang/Object;

    const-string v0, "skoti -> Invalid to open book"

    .line 292
    invoke-static {v0, p1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public disposeAll()V
    .locals 1

    .line 353
    invoke-direct {p0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->dismissWaitingDialog()V

    .line 354
    invoke-direct {p0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->dismissErrorDialog()V

    .line 355
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 356
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    :cond_0
    return-void
.end method

.method public handleBackButtonPressed()V
    .locals 1

    .line 65
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->skotiLibraryActivity:Lde/telekom/epub/skoti/library/ISkotiActivity;

    if-eqz v0, :cond_0

    .line 66
    invoke-interface {v0}, Lde/telekom/epub/skoti/library/ISkotiActivity;->finish()V

    :cond_0
    return-void
.end method

.method public isValidToOpen(Lde/telekom/epub/business/beans/BeanDeliverable;)Z
    .locals 14

    .line 162
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getSkotiOpenUntilTime()Ljava/lang/String;

    move-result-object v0

    .line 163
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getSkotiReasonOpenUntilKey()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lde/telekom/epub/skoti/library/SkotiPresenter;->getOpenUntilReasonMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 164
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getSkotiOfflineDurationDays()J

    move-result-wide v2

    .line 166
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/business/TokenManager;->getSkotiRegisterTimestamp()J

    move-result-wide v4

    .line 167
    new-instance p1, Ljava/util/Date;

    invoke-direct {p1, v4, v5}, Ljava/util/Date;-><init>(J)V

    .line 168
    new-instance v6, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-direct {v6, v7, v8}, Ljava/util/Date;-><init>(J)V

    const-string v7, ""

    .line 169
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_0

    .line 170
    invoke-static {v0}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->getDateFromStr(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v8

    goto :goto_0

    :cond_0
    const/4 v8, 0x0

    .line 171
    :goto_0
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-nez v7, :cond_2

    if-eqz v8, :cond_1

    .line 172
    invoke-static {v6, v8}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->getDifferenceDays(Ljava/util/Date;Ljava/util/Date;)J

    move-result-wide v7

    const-wide/16 v11, 0x0

    cmp-long v13, v7, v11

    if-ltz v13, :cond_1

    goto :goto_1

    :cond_1
    const/4 v7, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v7, 0x1

    :goto_2
    const-wide/16 v11, -0x1

    cmp-long v8, v4, v11

    if-eqz v8, :cond_3

    .line 173
    invoke-static {p1, v6}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->getDifferenceDays(Ljava/util/Date;Ljava/util/Date;)J

    move-result-wide v4

    cmp-long v8, v4, v2

    if-gez v8, :cond_3

    const/4 v2, 0x1

    goto :goto_3

    :cond_3
    const/4 v2, 0x0

    :goto_3
    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v9

    aput-object v6, v3, v10

    const/4 p1, 0x2

    aput-object v0, v3, p1

    const-string p1, "skoti -> lastSyncDate=%s, currDate=%s, openUntilDate=%s"

    .line 175
    invoke-static {p1, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v7, :cond_5

    if-eqz v2, :cond_4

    new-array p1, v9, [Ljava/lang/Object;

    const-string v0, "skoti -> VALID, open Book"

    .line 179
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v9, 0x1

    goto :goto_4

    :cond_4
    new-array p1, v9, [Ljava/lang/Object;

    const-string v0, "skoti -> Offline for TOO Long, please SYNC"

    .line 184
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 185
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->context:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    iget-boolean v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->offlineChecked:Z

    xor-int/2addr v0, v10

    invoke-static {p1, v10, v0, v10}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnection(Landroid/app/Activity;ZZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$aQ1lTdenKL3FmgVarvtPxZrkSGw;

    invoke-direct {v0, p0}, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$aQ1lTdenKL3FmgVarvtPxZrkSGw;-><init>(Lde/telekom/epub/skoti/library/SkotiPresenter;)V

    new-instance v1, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$3njORYPQSC1Paf-PDh--vszWsyY;

    invoke-direct {v1, p0}, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$3njORYPQSC1Paf-PDh--vszWsyY;-><init>(Lde/telekom/epub/skoti/library/SkotiPresenter;)V

    .line 186
    invoke-virtual {p1, v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 199
    invoke-direct {p0, p1}, Lde/telekom/epub/skoti/library/SkotiPresenter;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    goto :goto_4

    :cond_5
    new-array p1, v10, [Ljava/lang/Object;

    aput-object v1, p1, v9

    const-string v0, "skoti -> Invalid openUntil time: %s!"

    .line 203
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 204
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1, v10}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setSkotiSyncPending(Z)V

    .line 205
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->context:Landroid/content/Context;

    invoke-static {p1, v1}, Lde/telekom/epub/skoti/utils/SkotiUi;->createInfoDialog(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :goto_4
    return v9
.end method

.method public synthetic lambda$checkValidityOpenBook$12$SkotiPresenter(Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/Boolean;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 260
    invoke-direct {p0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->showWaitingDialog()V

    .line 261
    new-instance p2, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {p2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 262
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    iget-object v0, v0, Lde/telekom/epub/application/EPubApplication;->deliverableTransferManager:Lde/telekom/epub/business/DeliverableTransferManager;

    const/4 v1, 0x1

    .line 263
    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/business/DeliverableTransferManager;->addDownload(Lde/telekom/epub/business/beans/BeanDeliverable;Z)Lde/telekom/epub/business/TransferHandle;

    move-result-object v0

    .line 264
    invoke-virtual {v0}, Lde/telekom/epub/business/TransferHandle;->getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v1

    .line 266
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$o1m5-jJXt-argrKvS2LwW3qypeI;

    invoke-direct {v2, p0, p2, v0}, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$o1m5-jJXt-argrKvS2LwW3qypeI;-><init>(Lde/telekom/epub/skoti/library/SkotiPresenter;Ljava/util/concurrent/atomic/AtomicBoolean;Lde/telekom/epub/business/TransferHandle;)V

    .line 267
    invoke-virtual {v1, v2}, Lio/reactivex/rxjava3/core/Observable;->doOnNext(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p2

    sget-object v1, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$EVQd0FvTOtKxk94nVwc8ZEEvqww;->INSTANCE:Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$EVQd0FvTOtKxk94nVwc8ZEEvqww;

    new-instance v2, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$l9-qcrh1Jz9mI_6Zc_t6d8Mpgi4;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$l9-qcrh1Jz9mI_6Zc_t6d8Mpgi4;-><init>(Lde/telekom/epub/skoti/library/SkotiPresenter;Lde/telekom/epub/business/TransferHandle;)V

    new-instance v0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$Ux460WCDoi_h7cuPSQOGnAwog1U;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$Ux460WCDoi_h7cuPSQOGnAwog1U;-><init>(Lde/telekom/epub/skoti/library/SkotiPresenter;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 274
    invoke-virtual {p2, v1, v2, v0}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 264
    invoke-direct {p0, p1}, Lde/telekom/epub/skoti/library/SkotiPresenter;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method public synthetic lambda$isValidToOpen$4$SkotiPresenter(Ljava/lang/Boolean;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p1, 0x0

    .line 187
    iput-boolean p1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->offlineChecked:Z

    return-void
.end method

.method public synthetic lambda$isValidToOpen$5$SkotiPresenter(Ljava/lang/Throwable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "skoti -> isConnected FALSE => !"

    .line 189
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 190
    invoke-static {p1}, Ltimber/log/Timber;->d(Ljava/lang/Throwable;)V

    .line 191
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setSkotiSyncPending(Z)V

    .line 192
    invoke-direct {p0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->dismissWaitingDialog()V

    .line 193
    iget-boolean p1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->offlineChecked:Z

    if-eqz p1, :cond_0

    const-string p1, "offline.period.expired"

    .line 194
    invoke-direct {p0, p1}, Lde/telekom/epub/skoti/library/SkotiPresenter;->getOpenUntilReasonMsg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 195
    iget-object v1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->context:Landroid/content/Context;

    invoke-static {v1, p1}, Lde/telekom/epub/skoti/utils/SkotiUi;->createInfoDialog(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 197
    :cond_0
    iput-boolean v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->offlineChecked:Z

    return-void
.end method

.method public synthetic lambda$null$10$SkotiPresenter(Lde/telekom/epub/business/TransferHandle;Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 275
    invoke-direct {p0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->dismissWaitingDialog()V

    .line 276
    instance-of v0, p2, Lde/telekom/epub/business/TransferAborted;

    if-nez v0, :cond_1

    .line 277
    invoke-virtual {p1}, Lde/telekom/epub/business/TransferHandle;->isAborted()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lde/telekom/epub/business/TransferHandle;->abort()V

    .line 278
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->context:Landroid/content/Context;

    const/4 v0, 0x0

    invoke-static {p2, p1, v0}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :cond_1
    return-void
.end method

.method public synthetic lambda$null$11$SkotiPresenter(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 281
    invoke-direct {p0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->dismissWaitingDialog()V

    .line 282
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->skotiBookContainer:Lde/telekom/epub/skoti/library/SkotiBookContainer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/skoti/library/SkotiBookContainer;->updateThreadAction()V

    .line 283
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/skoti/library/SkotiPresenter;->openBook(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method public synthetic lambda$null$8$SkotiPresenter(Ljava/util/concurrent/atomic/AtomicBoolean;Lde/telekom/epub/business/TransferHandle;Lde/telekom/epub/business/DeliverableTransferProgress;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 268
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p3

    if-nez p3, :cond_0

    invoke-virtual {p2}, Lde/telekom/epub/business/TransferHandle;->isAborted()Z

    move-result p3

    if-nez p3, :cond_0

    .line 269
    invoke-direct {p0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->dismissWaitingDialog()V

    .line 270
    iget-object p3, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->context:Landroid/content/Context;

    invoke-static {p3, p2}, Lde/telekom/epub/ui/utils/TransferUI;->showDialog(Landroid/content/Context;Lde/telekom/epub/business/TransferHandle;)Lio/reactivex/rxjava3/disposables/Disposable;

    :cond_0
    const/4 p2, 0x1

    .line 272
    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public synthetic lambda$returnBook$1$SkotiPresenter(Ljava/lang/String;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 74
    invoke-direct {p0, p1}, Lde/telekom/epub/skoti/library/SkotiPresenter;->createReturnBookData(Ljava/lang/String;)Lde/telekom/epub/business/rxnet/skoti/models/ReturnBookData;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/business/rxnet/ApiClient;->createSkotiReturnBookClient(Lde/telekom/epub/business/rxnet/skoti/models/ReturnBookData;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    return-object p1
.end method

.method public synthetic lambda$returnBook$2$SkotiPresenter(Lretrofit2/Response;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 80
    invoke-virtual {p1}, Lretrofit2/Response;->code()I

    move-result v0

    sget-object v1, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->ACKNOWLEDGE:Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;

    invoke-virtual {v1}, Lde/telekom/epub/business/rxnet/ErrCodes$SKOTI;->getValue()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    .line 82
    invoke-direct {p0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->handleSuccessfulBookReturn()V

    const-string p1, "Acknowledge for returnBook operation!"

    goto :goto_0

    .line 85
    :cond_0
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p1}, Lretrofit2/Response;->code()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v3

    invoke-virtual {p1}, Lretrofit2/Response;->message()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v2

    const-string v4, "Generic httpError: code=\'%d\', msg=\'%s\'"

    invoke-static {v0, v4, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 86
    invoke-direct {p0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->dismissWaitingDialog()V

    .line 87
    new-instance v1, Lde/telekom/epub/business/exceptions/BackendHttpException;

    invoke-virtual {p1}, Lretrofit2/Response;->message()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lretrofit2/Response;->code()I

    move-result p1

    invoke-direct {v1, v4, p1}, Lde/telekom/epub/business/exceptions/BackendHttpException;-><init>(Ljava/lang/String;I)V

    invoke-direct {p0, v1}, Lde/telekom/epub/skoti/library/SkotiPresenter;->showErrorDialog(Ljava/lang/Throwable;)V

    move-object p1, v0

    :goto_0
    new-array v0, v2, [Ljava/lang/Object;

    aput-object p1, v0, v3

    const-string p1, "skoti -> %s"

    .line 89
    invoke-static {p1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public synthetic lambda$returnBook$3$SkotiPresenter(Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 91
    invoke-static {p1}, Ltimber/log/Timber;->d(Ljava/lang/Throwable;)V

    .line 92
    invoke-direct {p0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->dismissWaitingDialog()V

    .line 93
    invoke-direct {p0, p1}, Lde/telekom/epub/skoti/library/SkotiPresenter;->showErrorDialog(Ljava/lang/Throwable;)V

    return-void
.end method

.method public synthetic lambda$runPendingSync$6$SkotiPresenter(Ljava/lang/Boolean;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 219
    new-instance p1, Lde/telekom/epub/skoti/library/SkotiPresenter$2;

    invoke-direct {p1, p0}, Lde/telekom/epub/skoti/library/SkotiPresenter$2;-><init>(Lde/telekom/epub/skoti/library/SkotiPresenter;)V

    .line 242
    invoke-static {p1}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->startSync(Lde/telekom/epub/business/listener/BusinessServiceListener;)V

    return-void
.end method

.method public synthetic lambda$runPendingSync$7$SkotiPresenter(Ljava/lang/Throwable;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "skoti -> not possible to sync books, no connection available!"

    .line 244
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 245
    invoke-static {p1}, Ltimber/log/Timber;->d(Ljava/lang/Throwable;)V

    .line 246
    invoke-direct {p0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->dismissWaitingDialog()V

    return-void
.end method

.method public refreshSkotiLibrary()V
    .locals 2

    .line 122
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->skotiLibraryActivity:Lde/telekom/epub/skoti/library/ISkotiActivity;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "skoti -> refreshing skoti library..."

    .line 123
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 124
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->skotiLibraryActivity:Lde/telekom/epub/skoti/library/ISkotiActivity;

    invoke-interface {v0}, Lde/telekom/epub/skoti/library/ISkotiActivity;->refreshLibrary()V

    :cond_0
    return-void
.end method

.method public returnBook(Ljava/lang/String;)V
    .locals 3

    .line 71
    invoke-direct {p0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->showWaitingDialog()V

    .line 72
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionSilent()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$VK01D-8GQIa-s-IbS7KfRjUu-0k;->INSTANCE:Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$VK01D-8GQIa-s-IbS7KfRjUu-0k;

    .line 73
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$psTtC-bi0tPok42yF9Zk0YNF6UU;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$psTtC-bi0tPok42yF9Zk0YNF6UU;-><init>(Lde/telekom/epub/skoti/library/SkotiPresenter;Ljava/lang/String;)V

    .line 74
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x4b0

    .line 75
    invoke-virtual {p1, v1, v2, v0}, Lio/reactivex/rxjava3/core/Observable;->delay(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 76
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 77
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$mzy5wxzq_ohEh2KNSym06ipTZyE;

    invoke-direct {v0, p0}, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$mzy5wxzq_ohEh2KNSym06ipTZyE;-><init>(Lde/telekom/epub/skoti/library/SkotiPresenter;)V

    new-instance v1, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$UaKQd_x-2iPSOaytNbhlPKV4OtQ;

    invoke-direct {v1, p0}, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$UaKQd_x-2iPSOaytNbhlPKV4OtQ;-><init>(Lde/telekom/epub/skoti/library/SkotiPresenter;)V

    .line 78
    invoke-virtual {p1, v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 95
    invoke-direct {p0, p1}, Lde/telekom/epub/skoti/library/SkotiPresenter;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method public runPendingSync()V
    .locals 3

    .line 213
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isSkotiSyncPending()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "skoti -> Found sync pending, syncing library..."

    .line 214
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 215
    invoke-direct {p0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->showWaitingDialog()V

    .line 217
    iget-object v1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->context:Landroid/content/Context;

    check-cast v1, Landroid/app/Activity;

    const/4 v2, 0x1

    invoke-static {v1, v2, v0, v2}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnection(Landroid/app/Activity;ZZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$FSdEtTsChJZl6ClSQ3E9IdrW_MY;

    invoke-direct {v1, p0}, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$FSdEtTsChJZl6ClSQ3E9IdrW_MY;-><init>(Lde/telekom/epub/skoti/library/SkotiPresenter;)V

    new-instance v2, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$N98IVQul8ybpGmhOl940pYROHVw;

    invoke-direct {v2, p0}, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiPresenter$N98IVQul8ybpGmhOl940pYROHVw;-><init>(Lde/telekom/epub/skoti/library/SkotiPresenter;)V

    .line 218
    invoke-virtual {v0, v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    .line 248
    invoke-direct {p0, v0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    :cond_0
    return-void
.end method

.method public setBookContainer(Lde/telekom/epub/skoti/library/SkotiBookContainer;)V
    .locals 0

    .line 361
    iput-object p1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter;->skotiBookContainer:Lde/telekom/epub/skoti/library/SkotiBookContainer;

    return-void
.end method
