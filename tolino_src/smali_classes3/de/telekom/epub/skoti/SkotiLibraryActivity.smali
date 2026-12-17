.class public Lde/telekom/epub/skoti/SkotiLibraryActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "SkotiLibraryActivity.java"

# interfaces
.implements Lde/telekom/epub/skoti/library/ISkotiActivity;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/skoti/SkotiLibraryActivity$SynchronizeServiceListener;
    }
.end annotation


# instance fields
.field private compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field private contentView:Landroid/widget/LinearLayout;

.field protected contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

.field private errDialog:Landroid/app/Dialog;

.field private progressDialog:Landroid/app/Dialog;

.field private skotiBookContainer:Lde/telekom/epub/skoti/library/SkotiBookContainer;

.field private skotiPresenter:Lde/telekom/epub/skoti/library/SkotiPresenter;

.field private syncInventoryCall:Lde/telekom/epub/business/BusinessCall;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/skoti/SkotiLibraryActivity;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->dismissWaitingDialog()V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/skoti/SkotiLibraryActivity;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->refreshBookContainer()V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/skoti/SkotiLibraryActivity;Ljava/lang/Throwable;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->showErrorDialog(Ljava/lang/Throwable;)V

    return-void
.end method

.method private cancelInventorySync()V
    .locals 1

    .line 266
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->syncInventoryCall:Lde/telekom/epub/business/BusinessCall;

    if-eqz v0, :cond_0

    .line 267
    invoke-static {v0}, Lde/telekom/epub/business/ContentFacade;->servicekillCall(Lde/telekom/epub/business/BusinessCall;)V

    const/4 v0, 0x0

    .line 268
    iput-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->syncInventoryCall:Lde/telekom/epub/business/BusinessCall;

    :cond_0
    return-void
.end method

.method private dismissErrorDialog()V
    .locals 1

    .line 259
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->errDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 260
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 261
    iput-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->errDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method private dismissWaitingDialog()V
    .locals 1

    .line 245
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->progressDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 246
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 247
    iput-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->progressDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method private fixScreenOrientation()V
    .locals 1

    .line 209
    invoke-virtual {p0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    if-nez v0, :cond_0

    const/16 v0, 0xc

    goto :goto_0

    .line 212
    :cond_0
    invoke-static {p0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getLastUsedSystemScreenOrientation()I

    move-result v0

    .line 210
    :goto_0
    invoke-virtual {p0, v0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->setRequestedOrientation(I)V

    return-void
.end method

.method private getPagerSelectionView()Landroid/view/View;
    .locals 3

    .line 124
    invoke-virtual {p0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b0132

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method private initContextMenu()V
    .locals 2

    const v0, 0x7f08061a

    .line 114
    invoke-virtual {p0, v0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/ContextMenu;

    .line 115
    new-instance v1, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;-><init>(Landroid/app/Activity;Lde/telekom/epub/ui/views/ContextMenu;)V

    iput-object v1, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    return-void
.end method

.method private openStableBookId(Landroid/content/Intent;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 192
    sget-object v0, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->SKOTI_STABLE_BOOK_ID_EXTRA:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 193
    sget-object v0, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->SKOTI_STABLE_BOOK_ID_EXTRA:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 194
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 195
    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->getDeliverableBySkotiStableBookId(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    new-array p1, v1, [Ljava/lang/Object;

    const-string v1, "skoti -> Book is already available, try to open it directly!"

    .line 197
    invoke-static {v1, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 198
    iget-object p1, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->skotiPresenter:Lde/telekom/epub/skoti/library/SkotiPresenter;

    invoke-virtual {p1, v0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->checkValidityOpenBook(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    goto :goto_0

    :cond_0
    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "skoti -> Wait for the sync to finish then open book!"

    .line 201
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 202
    invoke-direct {p0, p1}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->waitSyncOpenBook(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private refreshBookContainer()V
    .locals 1

    .line 186
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->skotiBookContainer:Lde/telekom/epub/skoti/library/SkotiBookContainer;

    if-eqz v0, :cond_0

    .line 187
    invoke-virtual {v0}, Lde/telekom/epub/skoti/library/SkotiBookContainer;->updateThreadAction()V

    :cond_0
    return-void
.end method

.method private showErrorDialog(Ljava/lang/Throwable;)V
    .locals 1

    .line 252
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->errDialog:Landroid/app/Dialog;

    if-nez v0, :cond_0

    .line 253
    invoke-static {p0, p1}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->createErrorMsg(Landroid/content/Context;Ljava/lang/Throwable;)Landroid/app/Dialog;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->errDialog:Landroid/app/Dialog;

    .line 255
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->errDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private showWaitingDialog(Ljava/lang/String;)V
    .locals 1

    .line 237
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->progressDialog:Landroid/app/Dialog;

    if-nez v0, :cond_0

    .line 238
    new-instance v0, Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$3CgEB5eZDYuQtl1R3bMAYo6mPdw;

    invoke-direct {v0, p0}, Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$3CgEB5eZDYuQtl1R3bMAYo6mPdw;-><init>(Lde/telekom/epub/skoti/SkotiLibraryActivity;)V

    invoke-static {p0, v0, p1}, Lde/telekom/epub/skoti/utils/SkotiUi;->createProgressDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnCancelListener;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->progressDialog:Landroid/app/Dialog;

    .line 241
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->progressDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private syncInventory()V
    .locals 3

    const v0, 0x7f0e0141

    .line 76
    invoke-virtual {p0, v0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 77
    invoke-direct {p0, v0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->showWaitingDialog(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 78
    invoke-static {p0, v0}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnection(Landroid/app/Activity;Z)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$y9BbuZMsmtEQ5Rl6AMe7C7j2NHg;

    invoke-direct {v1, p0}, Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$y9BbuZMsmtEQ5Rl6AMe7C7j2NHg;-><init>(Lde/telekom/epub/skoti/SkotiLibraryActivity;)V

    new-instance v2, Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$wmrgAdQ2STUnG93HVfIejq4015s;

    invoke-direct {v2, p0}, Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$wmrgAdQ2STUnG93HVfIejq4015s;-><init>(Lde/telekom/epub/skoti/SkotiLibraryActivity;)V

    .line 79
    invoke-virtual {v0, v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    .line 85
    invoke-virtual {p0, v0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method private waitSyncOpenBook(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    .line 216
    invoke-direct {p0, v0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->showWaitingDialog(Ljava/lang/String;)V

    .line 217
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    .line 218
    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->bus()Lde/telekom/epub/utils/RxBus;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/RxBus;->toObservable()Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 219
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 220
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$nqXaFVUfp1sGPFHwR-23ftX5-Uk;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$nqXaFVUfp1sGPFHwR-23ftX5-Uk;-><init>(Lde/telekom/epub/skoti/SkotiLibraryActivity;Ljava/lang/String;)V

    new-instance p1, Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$0qpxHS07zu8-2Sj72Iv-8QKVP9U;

    invoke-direct {p1, p0}, Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$0qpxHS07zu8-2Sj72Iv-8QKVP9U;-><init>(Lde/telekom/epub/skoti/SkotiLibraryActivity;)V

    .line 221
    invoke-virtual {v0, v1, p1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 233
    invoke-virtual {p0, p1}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method


# virtual methods
.method addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 273
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 274
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 276
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    .line 298
    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->detectLightGesture(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 299
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->startActivity(Landroid/content/Intent;)V

    const/4 p1, 0x1

    return p1

    .line 302
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 132
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    .line 133
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;->isContextMenuShownAndNotHit(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 134
    iget-object p1, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    invoke-interface {p1}, Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;->hideMenu()Z

    const/4 p1, 0x1

    return p1

    .line 138
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method disposeAll()V
    .locals 1

    .line 280
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->skotiBookContainer:Lde/telekom/epub/skoti/library/SkotiBookContainer;

    if-eqz v0, :cond_0

    .line 281
    invoke-virtual {v0}, Lde/telekom/epub/skoti/library/SkotiBookContainer;->clean()V

    const/4 v0, 0x0

    .line 282
    iput-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->skotiBookContainer:Lde/telekom/epub/skoti/library/SkotiBookContainer;

    .line 284
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->skotiPresenter:Lde/telekom/epub/skoti/library/SkotiPresenter;

    invoke-virtual {v0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->disposeAll()V

    .line 285
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->cancelInventorySync()V

    .line 286
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->dismissWaitingDialog()V

    .line 287
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->dismissErrorDialog()V

    .line 288
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_1

    .line 289
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    .line 291
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    if-eqz v0, :cond_2

    .line 292
    check-cast v0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;

    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->disposeAll()V

    :cond_2
    return-void
.end method

.method public finishScreen()V
    .locals 1

    .line 119
    invoke-virtual {p0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->finish()V

    const/4 v0, 0x1

    .line 120
    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->fullRefresh(Z)V

    return-void
.end method

.method public initCommonViews()V
    .locals 2

    const v0, 0x7f0800ba

    .line 143
    invoke-virtual {p0, v0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 144
    new-instance v1, Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$s8KPkd-CjU5v9Pb_fDTL3Z8RMo0;

    invoke-direct {v1, p0}, Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$s8KPkd-CjU5v9Pb_fDTL3Z8RMo0;-><init>(Lde/telekom/epub/skoti/SkotiLibraryActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080619

    .line 145
    invoke-virtual {p0, v0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->contentView:Landroid/widget/LinearLayout;

    return-void
.end method

.method public initContentTitle()V
    .locals 2

    const v0, 0x7f0800b9

    .line 65
    invoke-virtual {p0, v0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0e0592

    .line 66
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    const v0, 0x7f0800ba

    .line 67
    invoke-virtual {p0, v0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f060108

    .line 68
    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 69
    new-instance v1, Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$iwWzMIzcdN0sD0A-5_1egizczvY;

    invoke-direct {v1, p0}, Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$iwWzMIzcdN0sD0A-5_1egizczvY;-><init>(Lde/telekom/epub/skoti/SkotiLibraryActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080639

    .line 70
    invoke-virtual {p0, v0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    .line 71
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 72
    new-instance v1, Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$MozNsbWyWnQo9d438_Dv1NBA1Dg;

    invoke-direct {v1, p0}, Lde/telekom/epub/skoti/-$$Lambda$SkotiLibraryActivity$MozNsbWyWnQo9d438_Dv1NBA1Dg;-><init>(Lde/telekom/epub/skoti/SkotiLibraryActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public synthetic lambda$initCommonViews$4$SkotiLibraryActivity(Landroid/view/View;)V
    .locals 0

    .line 144
    iget-object p1, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->skotiPresenter:Lde/telekom/epub/skoti/library/SkotiPresenter;

    invoke-virtual {p1}, Lde/telekom/epub/skoti/library/SkotiPresenter;->handleBackButtonPressed()V

    return-void
.end method

.method public synthetic lambda$initContentTitle$0$SkotiLibraryActivity(Landroid/view/View;)V
    .locals 0

    .line 69
    invoke-virtual {p0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->finishScreen()V

    return-void
.end method

.method public synthetic lambda$initContentTitle$1$SkotiLibraryActivity(Landroid/view/View;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->syncInventory()V

    return-void
.end method

.method public synthetic lambda$showWaitingDialog$7$SkotiLibraryActivity(Landroid/content/DialogInterface;)V
    .locals 0

    .line 239
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->cancelInventorySync()V

    return-void
.end method

.method public synthetic lambda$syncInventory$2$SkotiLibraryActivity(Ljava/lang/Boolean;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 80
    new-instance p1, Lde/telekom/epub/skoti/SkotiLibraryActivity$SynchronizeServiceListener;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lde/telekom/epub/skoti/SkotiLibraryActivity$SynchronizeServiceListener;-><init>(Lde/telekom/epub/skoti/SkotiLibraryActivity;Lde/telekom/epub/skoti/SkotiLibraryActivity$1;)V

    invoke-static {p1}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->startInventoryFullSync(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->syncInventoryCall:Lde/telekom/epub/business/BusinessCall;

    return-void
.end method

.method public synthetic lambda$syncInventory$3$SkotiLibraryActivity(Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 82
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->dismissWaitingDialog()V

    .line 83
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    return-void
.end method

.method public synthetic lambda$waitSyncOpenBook$5$SkotiLibraryActivity(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 222
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->dismissWaitingDialog()V

    .line 223
    instance-of p2, p2, Lde/telekom/epub/utils/RxBus$EventSyncSkoti;

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Object;

    const-string v0, "skoti -> eventbus received event \'sync finished\'!"

    .line 224
    invoke-static {v0, p2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 225
    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->getDeliverableBySkotiStableBookId(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p1

    .line 226
    iget-object p2, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->skotiPresenter:Lde/telekom/epub/skoti/library/SkotiPresenter;

    invoke-virtual {p2}, Lde/telekom/epub/skoti/library/SkotiPresenter;->refreshSkotiLibrary()V

    .line 227
    iget-object p2, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->skotiPresenter:Lde/telekom/epub/skoti/library/SkotiPresenter;

    invoke-virtual {p2, p1}, Lde/telekom/epub/skoti/library/SkotiPresenter;->checkValidityOpenBook(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    :cond_0
    return-void
.end method

.method public synthetic lambda$waitSyncOpenBook$6$SkotiLibraryActivity(Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 230
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->dismissWaitingDialog()V

    .line 231
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 56
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0133

    .line 57
    invoke-virtual {p0, p1}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->setContentView(I)V

    .line 58
    invoke-virtual {p0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->initContentTitle()V

    .line 59
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->initContextMenu()V

    .line 60
    new-instance p1, Lde/telekom/epub/skoti/library/SkotiPresenter;

    const/4 v0, 0x1

    invoke-direct {p1, p0, v0}, Lde/telekom/epub/skoti/library/SkotiPresenter;-><init>(Landroid/content/Context;Z)V

    iput-object p1, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->skotiPresenter:Lde/telekom/epub/skoti/library/SkotiPresenter;

    .line 61
    invoke-virtual {p0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->openStableBookId(Landroid/content/Intent;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 181
    invoke-virtual {p0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->disposeAll()V

    .line 182
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 166
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 167
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->fixScreenOrientation()V

    .line 168
    invoke-static {}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->isRegistrationStillValid()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "skoti -> onResumeLibrary, invalid registration!"

    .line 169
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 170
    invoke-static {p0, v0, v1}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->registerDevicePerformAction(Landroid/content/Context;ZLjava/lang/String;)V

    .line 172
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->skotiPresenter:Lde/telekom/epub/skoti/library/SkotiPresenter;

    if-eqz v0, :cond_1

    .line 173
    invoke-virtual {v0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->runPendingSync()V

    .line 175
    :cond_1
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->refreshBookContainer()V

    .line 176
    invoke-static {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->portraitRotationListener(Landroid/app/Activity;)V

    return-void
.end method

.method public refreshLibrary()V
    .locals 0

    .line 161
    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->refreshBookContainer()V

    return-void
.end method

.method public showContentSelectionGridView(Lde/telekom/epub/skoti/library/SkotiPresenter;)V
    .locals 2

    .line 150
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->contentView:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 151
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->contentView:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lde/telekom/epub/skoti/SkotiLibraryActivity;->getPagerSelectionView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 152
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->skotiBookContainer:Lde/telekom/epub/skoti/library/SkotiBookContainer;

    if-nez v0, :cond_0

    .line 153
    new-instance v0, Lde/telekom/epub/skoti/library/SkotiBookContainer;

    iget-object v1, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    invoke-direct {v0, p0, p1, v1}, Lde/telekom/epub/skoti/library/SkotiBookContainer;-><init>(Landroid/app/Activity;Lde/telekom/epub/skoti/library/SkotiPresenter;Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;)V

    iput-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->skotiBookContainer:Lde/telekom/epub/skoti/library/SkotiBookContainer;

    .line 155
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->skotiBookContainer:Lde/telekom/epub/skoti/library/SkotiBookContainer;

    iget-object v1, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->contentView:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Lde/telekom/epub/skoti/library/SkotiBookContainer;->initPagingView(Landroid/widget/LinearLayout;)V

    .line 156
    iget-object v0, p0, Lde/telekom/epub/skoti/SkotiLibraryActivity;->skotiBookContainer:Lde/telekom/epub/skoti/library/SkotiBookContainer;

    invoke-virtual {p1, v0}, Lde/telekom/epub/skoti/library/SkotiPresenter;->setBookContainer(Lde/telekom/epub/skoti/library/SkotiBookContainer;)V

    return-void
.end method
