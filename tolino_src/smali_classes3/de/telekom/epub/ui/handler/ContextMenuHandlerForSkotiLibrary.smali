.class public Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;
.super Ljava/lang/Object;
.source "ContextMenuHandlerForSkotiLibrary.java"

# interfaces
.implements Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary$ContextMenuButtonClickListener;
    }
.end annotation


# instance fields
.field private final activity:Landroid/app/Activity;

.field private bookDownload:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private bookInfo:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private bookReturn:Lde/telekom/epub/ui/views/MenuSliderButton;

.field private compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field private final contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

.field private deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field private progressDialog:Landroid/app/Dialog;

.field private skotiBookContainer:Lde/telekom/epub/skoti/library/SkotiBookContainer;

.field private skotiPresenter:Lde/telekom/epub/skoti/library/SkotiPresenter;

.field private updateLayout:Z


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lde/telekom/epub/ui/views/ContextMenu;)V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 46
    iput-boolean v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->updateLayout:Z

    .line 53
    iput-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->activity:Landroid/app/Activity;

    .line 54
    iput-object p2, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    .line 55
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->initContextMenuButtons()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->bookInfo:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;)Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 0

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->showProductDetail(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->bookDownload:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;)Landroid/app/Activity;
    .locals 0

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;)Lde/telekom/epub/ui/views/MenuSliderButton;
    .locals 0

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->bookReturn:Lde/telekom/epub/ui/views/MenuSliderButton;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;)Lde/telekom/epub/skoti/library/SkotiPresenter;
    .locals 0

    .line 38
    iget-object p0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->skotiPresenter:Lde/telekom/epub/skoti/library/SkotiPresenter;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->downloadProcess()V

    return-void
.end method

.method private addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 227
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 228
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 230
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method private dismissWaitingDialog()V
    .locals 1

    .line 220
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->progressDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 221
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 222
    iput-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->progressDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method private downloadProcess()V
    .locals 4

    .line 83
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->showWaitingDialog()V

    .line 84
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    iget-object v0, v0, Lde/telekom/epub/application/EPubApplication;->deliverableTransferManager:Lde/telekom/epub/business/DeliverableTransferManager;

    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v2, 0x1

    .line 85
    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/business/DeliverableTransferManager;->addDownload(Lde/telekom/epub/business/beans/BeanDeliverable;Z)Lde/telekom/epub/business/TransferHandle;

    move-result-object v0

    .line 86
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 87
    invoke-virtual {v0}, Lde/telekom/epub/business/TransferHandle;->getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v2

    .line 88
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v3

    invoke-virtual {v2, v3}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v2

    new-instance v3, Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$3k7b5K9GG70_7mIno-F_1csGwLU;

    invoke-direct {v3, p0, v1, v0}, Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$3k7b5K9GG70_7mIno-F_1csGwLU;-><init>(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;Ljava/util/concurrent/atomic/AtomicBoolean;Lde/telekom/epub/business/TransferHandle;)V

    .line 89
    invoke-virtual {v2, v3}, Lio/reactivex/rxjava3/core/Observable;->doOnNext(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v1

    .line 97
    sget-object v2, Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$1ejHCC3hScnHZAnVs2Z42f-MFS0;->INSTANCE:Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$1ejHCC3hScnHZAnVs2Z42f-MFS0;

    new-instance v3, Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$Wa9GeeLCHoyr8WoVZuMCF3yhf54;

    invoke-direct {v3, p0, v0}, Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$Wa9GeeLCHoyr8WoVZuMCF3yhf54;-><init>(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;Lde/telekom/epub/business/TransferHandle;)V

    new-instance v0, Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$dSS4s82x3-zxNpb_YwLqwFLh370;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/handler/-$$Lambda$ContextMenuHandlerForSkotiLibrary$dSS4s82x3-zxNpb_YwLqwFLh370;-><init>(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;)V

    invoke-virtual {v1, v2, v3, v0}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    .line 112
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method private initContextMenuButtons()V
    .locals 3

    .line 116
    new-instance v0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary$ContextMenuButtonClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary$ContextMenuButtonClickListener;-><init>(Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary$1;)V

    .line 118
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v2, 0x7f0801b8

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->bookInfo:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v1, :cond_0

    .line 120
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 122
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v2, 0x7f0801b7

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->bookDownload:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v1, :cond_1

    .line 124
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 126
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const v2, 0x7f0801b9

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/ContextMenu;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/MenuSliderButton;

    iput-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->bookReturn:Lde/telekom/epub/ui/views/MenuSliderButton;

    if-eqz v1, :cond_2

    .line 128
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_2
    return-void
.end method

.method static synthetic lambda$downloadProcess$1(Lde/telekom/epub/business/DeliverableTransferProgress;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    return-void
.end method

.method private showMenu(Lde/telekom/epub/ui/views/ContextMenu;II)V
    .locals 8

    .line 180
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->getContent()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 181
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->showContextMenuIndicator()V

    .line 182
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->getHandle()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 183
    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/ContextMenu;->setVisibility(I)V

    .line 184
    iget-boolean v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->updateLayout:Z

    if-eqz v0, :cond_0

    .line 185
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/ContextMenu;->updateMenuButtonLayout()Z

    .line 186
    iput-boolean v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->updateLayout:Z

    :cond_0
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p1

    move v3, p2

    move v4, p3

    .line 189
    invoke-virtual/range {v2 .. v7}, Lde/telekom/epub/ui/views/ContextMenu;->moveTo(IIILandroid/graphics/Rect;Z)Z

    return-void
.end method

.method private showProductDetail(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 5

    .line 133
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->activity:Landroid/app/Activity;

    const-class v2, Lde/telekom/epub/ui/activities/ProductDetailActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    if-eqz p1, :cond_0

    const-string v1, "EXTRA_SKOTI_BOOK_INFO"

    const/4 v2, 0x1

    .line 135
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 136
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v3

    const-string p1, "de.telekom.epub.intent.EXTRA_PRODUCT_DETAIL_START_DELIVERABLE_ID"

    invoke-virtual {v0, p1, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const-string p1, "de.telekom.epub.intent.EXTRA_PRODUCT_DETAIL_SHOW_FINISHED_READINGS"

    .line 137
    invoke-virtual {v0, p1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 139
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->activity:Landroid/app/Activity;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private showWaitingDialog()V
    .locals 2

    .line 213
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->progressDialog:Landroid/app/Dialog;

    if-nez v0, :cond_0

    .line 214
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->activity:Landroid/app/Activity;

    const/4 v1, 0x0

    invoke-static {v0, v1, v1}, Lde/telekom/epub/skoti/utils/SkotiUi;->createProgressDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnCancelListener;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->progressDialog:Landroid/app/Dialog;

    .line 216
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->progressDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method


# virtual methods
.method public disposeAll()V
    .locals 1

    .line 234
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 235
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    .line 237
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->dismissWaitingDialog()V

    return-void
.end method

.method public hideMenu()Z
    .locals 2

    .line 199
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ContextMenu;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 200
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/ContextMenu;->setVisibility(I)V

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isContextMenuShownAndNotHit(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 194
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/ContextMenu;->isContextMenuVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/ContextMenu;->hitTest(Landroid/view/MotionEvent;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public synthetic lambda$downloadProcess$0$ContextMenuHandlerForSkotiLibrary(Ljava/util/concurrent/atomic/AtomicBoolean;Lde/telekom/epub/business/TransferHandle;Lde/telekom/epub/business/DeliverableTransferProgress;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 90
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p3

    if-nez p3, :cond_0

    invoke-virtual {p2}, Lde/telekom/epub/business/TransferHandle;->isAborted()Z

    move-result p3

    if-nez p3, :cond_0

    .line 91
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->dismissWaitingDialog()V

    .line 92
    iget-object p3, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->activity:Landroid/app/Activity;

    invoke-static {p3, p2}, Lde/telekom/epub/ui/utils/TransferUI;->showDialog(Landroid/content/Context;Lde/telekom/epub/business/TransferHandle;)Lio/reactivex/rxjava3/disposables/Disposable;

    :cond_0
    const/4 p2, 0x1

    .line 94
    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public synthetic lambda$downloadProcess$2$ContextMenuHandlerForSkotiLibrary(Lde/telekom/epub/business/TransferHandle;Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 100
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->dismissWaitingDialog()V

    .line 101
    instance-of v0, p2, Lde/telekom/epub/business/TransferAborted;

    if-nez v0, :cond_1

    .line 102
    invoke-virtual {p1}, Lde/telekom/epub/business/TransferHandle;->isAborted()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lde/telekom/epub/business/TransferHandle;->abort()V

    .line 103
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->activity:Landroid/app/Activity;

    const/4 v0, 0x0

    invoke-static {p2, p1, v0}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :cond_1
    return-void
.end method

.method public synthetic lambda$downloadProcess$3$ContextMenuHandlerForSkotiLibrary()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 107
    invoke-direct {p0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->dismissWaitingDialog()V

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 108
    iget-object v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "Document type: %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 109
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->skotiBookContainer:Lde/telekom/epub/skoti/library/SkotiBookContainer;

    invoke-virtual {v0}, Lde/telekom/epub/skoti/library/SkotiBookContainer;->updateThreadAction()V

    return-void
.end method

.method public showContextMenu(Landroid/view/View;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/skoti/library/SkotiPresenter;Lde/telekom/epub/skoti/library/SkotiBookContainer;)V
    .locals 2

    .line 143
    iput-object p2, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 144
    iput-object p3, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->skotiPresenter:Lde/telekom/epub/skoti/library/SkotiPresenter;

    .line 145
    iput-object p4, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->skotiBookContainer:Lde/telekom/epub/skoti/library/SkotiBookContainer;

    const/4 p3, 0x2

    new-array p4, p3, [I

    .line 147
    invoke-virtual {p1, p4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 148
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    new-array p3, p3, [Ljava/lang/Object;

    const/4 v0, 0x0

    .line 149
    aget v1, p4, v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, p3, v0

    const/4 v0, 0x1

    aget p4, p4, v0

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    aput-object p4, p3, v0

    const-string p4, "skoti -> location[]={%d;%d}"

    invoke-static {p4, p3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 151
    :cond_0
    invoke-virtual {p0, p2, p1}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->showContextMenuForDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/View;)V

    return-void
.end method

.method public showContextMenuForDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/View;)V
    .locals 5

    .line 155
    invoke-static {p1}, Lde/telekom/epub/application/SDCardHelper;->getFileLocationIndicator(Lde/telekom/epub/business/beans/BeanDeliverable;)Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    move-result-object p1

    .line 156
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    new-array v0, v1, [Ljava/lang/Object;

    aput-object p1, v0, v2

    const-string v3, "fileLocationIndicator = %s"

    .line 157
    invoke-static {v3, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 160
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->bookDownload:Lde/telekom/epub/ui/views/MenuSliderButton;

    sget-object v3, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->INTERNAL_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-eq p1, v3, :cond_2

    sget-object v3, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->EXTERNAL_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-eq p1, v3, :cond_2

    sget-object v3, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->INTERNAL_CLOUD:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-eq p1, v3, :cond_2

    sget-object v3, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->EXTERNAL_CLOUD:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-ne p1, v3, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/16 p1, 0x8

    :goto_1
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setVisibility(I)V

    .line 167
    invoke-static {v2}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 168
    iput-boolean v1, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->updateLayout:Z

    :cond_3
    const/4 p1, 0x2

    new-array v0, p1, [I

    .line 172
    invoke-virtual {p2, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 173
    sget-boolean v3, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v3, :cond_4

    new-array v3, p1, [Ljava/lang/Object;

    .line 174
    aget v4, v0, v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v2

    aget v4, v0, v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v1

    const-string v4, "location[]={%d;%d}"

    invoke-static {v4, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 176
    :cond_4
    iget-object v3, p0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    aget v2, v0, v2

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v4

    div-int/2addr v4, p1

    add-int/2addr v2, v4

    aget v0, v0, v1

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p2

    div-int/2addr p2, p1

    add-int/2addr v0, p2

    invoke-direct {p0, v3, v2, v0}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->showMenu(Lde/telekom/epub/ui/views/ContextMenu;II)V

    return-void
.end method

.method public showMenu(II)V
    .locals 0

    return-void
.end method
