.class public Lde/telekom/epub/ui/activities/OpenReaderActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "OpenReaderActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/OpenReaderActivity$OnCreateAction;,
        Lde/telekom/epub/ui/activities/OpenReaderActivity$DownloadDeliverableListener;,
        Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;
    }
.end annotation


# static fields
.field private static final LOGIN_REQUIRED_REQUEST_CODE:I = 0x2

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final RESUME_OPEN_ADOBE_PROTECTED_DOCUMENT_REQUEST_CODE:I = 0x3


# instance fields
.field private backgroundView:Landroid/widget/RelativeLayout;

.field private compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field private deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field private isLcpRenewRequest:Ljava/lang/Boolean;

.field private isLcpReturnRequest:Ljava/lang/Boolean;

.field private loadContentCallBean:Lde/telekom/epub/business/CommandCallBean;

.field private lowMem:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 275
    const-class v0, Lde/telekom/epub/ui/activities/OpenReaderActivity;

    .line 276
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 86
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 280
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 88
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->lowMem:Z

    .line 280
    iput-object v1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->isLcpRenewRequest:Ljava/lang/Boolean;

    .line 281
    iput-object v1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->isLcpReturnRequest:Ljava/lang/Boolean;

    return-void
.end method

.method static synthetic access$002(Lde/telekom/epub/ui/activities/OpenReaderActivity;Lde/telekom/epub/business/CommandCallBean;)Lde/telekom/epub/business/CommandCallBean;
    .locals 0

    .line 86
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->loadContentCallBean:Lde/telekom/epub/business/CommandCallBean;

    return-object p1
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/OpenReaderActivity;Lde/telekom/epub/business/beans/BeanDeliverable;ZZ)V
    .locals 0

    .line 86
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startReader(Lde/telekom/epub/business/beans/BeanDeliverable;ZZ)V

    return-void
.end method

.method static synthetic access$502(Lde/telekom/epub/ui/activities/OpenReaderActivity;Landroid/widget/RelativeLayout;)Landroid/widget/RelativeLayout;
    .locals 0

    .line 86
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->backgroundView:Landroid/widget/RelativeLayout;

    return-object p1
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/OpenReaderActivity;Landroid/content/Intent;)V
    .locals 0

    .line 86
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->handleIntent(Landroid/content/Intent;)V

    return-void
.end method

.method private addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 1129
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1130
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 1132
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method private createMissingAdobeIdErrorDialog()Landroid/app/Dialog;
    .locals 3

    .line 390
    new-instance v0, Lde/telekom/epub/ui/activities/OpenReaderActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$1;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;)V

    .line 399
    new-instance v1, Lde/telekom/epub/ui/activities/OpenReaderActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$2;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;)V

    const/4 v2, 0x0

    .line 409
    invoke-static {p0, v1, v0, v2}, Lde/telekom/epub/ui/dialog/DialogFactory;->createViewerAdobeErrorDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;)Landroid/app/Dialog;

    move-result-object v0

    return-object v0
.end method

.method private disposeAll()V
    .locals 1

    .line 1136
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1137
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    :cond_0
    return-void
.end method

.method private downloadProcess(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    .line 782
    new-instance v0, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$4JvWv2BUx33PXaesl01xO21M5sc;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$4JvWv2BUx33PXaesl01xO21M5sc;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private handleIntent(Landroid/content/Intent;)V
    .locals 11

    if-eqz p1, :cond_a

    .line 429
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "IsRenew"

    const/4 v2, 0x0

    .line 430
    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->isLcpRenewRequest:Ljava/lang/Boolean;

    const-string v1, "IsReturn"

    .line 431
    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->isLcpReturnRequest:Ljava/lang/Boolean;

    const-string v1, "com.telekom.epub.application.ACTION_START_READER_WITH_LAST_READ"

    .line 433
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x0

    const-string v4, "::handleIntent: deliverable was null"

    const/4 v5, 0x1

    if-eqz v1, :cond_1

    .line 434
    invoke-static {v5, v5}, Lde/telekom/epub/business/DataFacade;->getDeliverableOfLastReading(ZZ)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-nez v0, :cond_0

    .line 436
    sget-object p1, Lde/telekom/epub/ui/activities/OpenReaderActivity;->LOG_TAG:Ljava/lang/String;

    invoke-static {p1, v4}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    .line 438
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void

    .line 442
    :cond_0
    invoke-direct {p0, v0, v2}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->loadContentForDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;Z)V

    goto/16 :goto_1

    :cond_1
    const-string v1, "ACTION_START_READER_FROM_PATH"

    .line 445
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v0, "com.telekom.epub.application.EXTRA_FILE_PATH"

    .line 446
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 447
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startReaderForLocalFile(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    const-string v1, "ACTION_START_READER_FROM_DELIVERABLE"

    .line 450
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v6, "ACTION_START_READER_FROM_EXTERNAL_FILE"

    if-nez v1, :cond_4

    .line 451
    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_0

    .line 476
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "OpenReaderActivity was started with the wrong action."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    :goto_0
    const-string v1, "com.telekom.epub.application.EXTRA_PK_DELIVERABLE"

    const-wide/16 v7, -0x1

    .line 453
    invoke-virtual {p1, v1, v7, v8}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v9

    .line 454
    iput-object v3, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    cmp-long v1, v9, v7

    if-eqz v1, :cond_5

    .line 456
    invoke-static {v9, v10}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 458
    :cond_5
    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-nez v1, :cond_7

    .line 459
    sget-object p1, Lde/telekom/epub/ui/activities/OpenReaderActivity;->LOG_TAG:Ljava/lang/String;

    invoke-static {p1, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 460
    sget-object p1, Lde/telekom/epub/ui/activities/OpenReaderActivity;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Unable to open deliverable in reader: It doesn\'t exist in database"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 461
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_6

    .line 462
    invoke-static {p0}, Lde/telekom/epub/ui/dialog/DialogFactory;->createDeliverableNotAvailableErrorDialog(Landroid/app/Activity;)Landroid/app/Dialog;

    move-result-object p1

    .line 463
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :cond_6
    return-void

    .line 468
    :cond_7
    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 469
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0, v0, v5, v2}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startReader(Lde/telekom/epub/business/beans/BeanDeliverable;ZZ)V

    goto :goto_1

    .line 471
    :cond_8
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const-string v1, "de.telekom.epub.ui.activities.basicvieweractivity.shouldShowFontDialog"

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->loadContentForDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;Z)V

    :goto_1
    const-string v0, "de.telekom.epub.application.EXTRA_REDIRECTED_FROM_SEARCH"

    .line 478
    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 479
    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->backgroundView:Landroid/widget/RelativeLayout;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 480
    iget-object p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->backgroundView:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->invalidate()V

    :cond_9
    return-void

    .line 426
    :cond_a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Parameter intent is not allowed to be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private insertDeliverable(JLde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/persistence/db/DbHelper;)J
    .locals 0

    .line 486
    invoke-virtual {p3, p1, p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->setFKeyPublishing(J)V

    .line 487
    invoke-static {p3}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->contentValuesFor(Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/content/ContentValues;

    move-result-object p1

    .line 488
    invoke-virtual {p4, p1}, Lde/telekom/epub/persistence/db/DbHelper;->writeDeliverable(Landroid/content/ContentValues;)J

    move-result-wide p1

    return-wide p1
.end method

.method private insertPublishing(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/persistence/db/DbHelper;)J
    .locals 3

    .line 492
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 493
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v1

    const-string v2, "title"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 494
    sget-object v1, Lde/telekom/epub/business/types/PublishingType;->EDATA:Lde/telekom/epub/business/types/PublishingType;

    invoke-virtual {v1}, Lde/telekom/epub/business/types/PublishingType;->getIntValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "type"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 495
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object p1

    const-string v1, "publishingId"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "publishings"

    .line 496
    invoke-virtual {p2, p1, v0}, Lde/telekom/epub/persistence/db/DbHelper;->insert(Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p1

    return-wide p1
.end method

.method static synthetic lambda$null$2(Lde/telekom/epub/business/DeliverableTransferProgress;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    return-void
.end method

.method private loadContentForDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;Z)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    .line 515
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v0

    .line 516
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_2

    sget-object v1, Lde/telekom/epub/business/types/PublishingType;->EDATA:Lde/telekom/epub/business/types/PublishingType;

    if-ne v0, v1, :cond_2

    .line 517
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 518
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_1

    const p1, 0x2000001

    .line 519
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->showDialog(I)V

    :cond_1
    return-void

    .line 522
    :cond_2
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v1

    sget-object v3, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    if-ne v1, v3, :cond_3

    sget-object v1, Lde/telekom/epub/business/types/PublishingType;->EDATA:Lde/telekom/epub/business/types/PublishingType;

    if-ne v0, v1, :cond_3

    .line 523
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    .line 525
    :cond_3
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, 0x0

    .line 527
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentTolinoEncrypted()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 528
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 529
    invoke-static {p0, v2}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTelekomEncryptionDialog(Landroid/app/Activity;Z)Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    move-result-object p1

    .line 530
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void

    .line 533
    :cond_4
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getDownloadInfoDao()Lde/telekom/epub/persistence/db/DownloadInfoDao;

    move-result-object v1

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v3

    invoke-interface {v1, v3, v4}, Lde/telekom/epub/persistence/db/DownloadInfoDao;->getDownloadInfoForDeliverable(J)Lde/telekom/epub/persistence/db/DownloadInfo;

    move-result-object v1

    if-nez v1, :cond_6

    .line 535
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->deleteFile(Ljava/lang/String;)Z

    const/4 v0, 0x0

    .line 536
    invoke-virtual {p1, v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setContentPath(Ljava/lang/String;)V

    :cond_5
    :goto_0
    const/4 v0, 0x1

    :cond_6
    if-eqz v0, :cond_8

    .line 544
    iget-object p2, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->loadContentCallBean:Lde/telekom/epub/business/CommandCallBean;

    if-eqz p2, :cond_7

    return-void

    .line 547
    :cond_7
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startDownload(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    goto :goto_1

    .line 549
    :cond_8
    invoke-direct {p0, p1, v2, p2}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startReader(Lde/telekom/epub/business/beans/BeanDeliverable;ZZ)V

    :goto_1
    return-void
.end method

.method private queryOrCreateDeliverable(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;
    .locals 9

    .line 675
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v8

    const-string v0, "file:///"

    .line 676
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    .line 677
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_0
    const/4 v2, 0x0

    .line 679
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "contentPath=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v1, "deliverables"

    move-object v0, v8

    invoke-virtual/range {v0 .. v7}, Lde/telekom/epub/persistence/db/DbHelper;->select(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 682
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 683
    invoke-static {v0}, Lde/telekom/epub/business/service/HelperCursorToBean;->deliverableFrom(Landroid/database/Cursor;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v1

    .line 685
    :cond_1
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    :cond_2
    if-nez v1, :cond_3

    .line 689
    new-instance v1, Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;-><init>()V

    .line 690
    sget-char v0, Ljava/io/File;->separatorChar:C

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x4

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setTitle(Ljava/lang/String;)V

    .line 691
    sget-object v0, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    invoke-virtual {v0}, Lde/telekom/epub/business/types/DocumentType;->toInt()I

    move-result v0

    invoke-virtual {v1, v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setType(I)V

    .line 692
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "systemDoc_"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setDeliverableId(Ljava/lang/String;)V

    .line 693
    invoke-virtual {v1, p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setContentPath(Ljava/lang/String;)V

    .line 694
    invoke-direct {p0, v1, v8}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->insertPublishing(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/persistence/db/DbHelper;)J

    move-result-wide v2

    .line 695
    invoke-direct {p0, v2, v3, v1, v8}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->insertDeliverable(JLde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/persistence/db/DbHelper;)J

    move-result-wide v2

    .line 696
    invoke-virtual {v1, v2, v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPrimaryKey(J)V

    :cond_3
    return-object v1
.end method

.method private retryDownload()V
    .locals 2

    .line 703
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->backgroundView:Landroid/widget/RelativeLayout;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 704
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->backgroundView:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->invalidate()V

    .line 705
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startDownload(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method private static shouldOpenEpubWithReadium()Z
    .locals 3

    .line 1012
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefRenderingEngineSelection()I

    move-result v0

    .line 1013
    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->RMSDK:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v1, v1, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 1015
    :cond_0
    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v1, v1, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    if-ne v0, v1, :cond_1

    const/4 v2, 0x1

    :cond_1
    :goto_0
    return v2
.end method

.method private shouldOpenEpubWithReadium(Lde/telekom/epub/business/beans/BeanDeliverable;)Z
    .locals 4

    const/4 v0, 0x1

    .line 1030
    :try_start_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->isLcpContent(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    return v0

    :catch_0
    move-exception v1

    .line 1034
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 1037
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAdobeDrmStatus()I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1

    .line 1039
    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->addAdobeEncryptionInfo(Lde/telekom/epub/business/beans/BeanDeliverable;)I

    move-result v1

    :cond_1
    const/4 v2, 0x0

    if-ne v1, v0, :cond_3

    :cond_2
    :goto_0
    const/4 v0, 0x0

    goto :goto_1

    .line 1044
    :cond_3
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefRenderingEngineSelection()I

    move-result v1

    .line 1045
    sget-object v3, Lde/telekom/epub/application/Globals$ReaderEngines;->RMSDK:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v3, v3, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    if-ne v1, v3, :cond_4

    goto :goto_0

    .line 1047
    :cond_4
    sget-object v3, Lde/telekom/epub/application/Globals$ReaderEngines;->READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v3, v3, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    if-ne v1, v3, :cond_5

    goto :goto_1

    .line 1050
    :cond_5
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getConfigRenderingEngine()I

    move-result p1

    const/4 v1, 0x2

    if-ne p1, v1, :cond_2

    :goto_1
    return v0
.end method

.method private showEpub3WarningDialog(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 10

    .line 1064
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v2

    .line 1067
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->shouldOpenEpubWithReadium(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1068
    sget-object v0, Lde/telekom/epub/application/Globals$ReaderEngines;->READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

    .line 1069
    new-instance v1, Landroid/content/Intent;

    const-class v4, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {v1, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_0

    .line 1071
    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-class v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-direct {v1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1072
    sget-object v0, Lde/telekom/epub/application/Globals$ReaderEngines;->RMSDK:Lde/telekom/epub/application/Globals$ReaderEngines;

    :goto_0
    move-object v5, v0

    move-object v7, v1

    const-string v0, "ACTION_START_EPUB_VIEWER_FROM_DELIVERABLE"

    .line 1074
    invoke-virtual {v7, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "com.telekom.epub.application.EXTRA_PK_DELIVERABLE"

    .line 1075
    invoke-virtual {v7, v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 1077
    new-instance v8, Lde/telekom/epub/ui/activities/OpenReaderActivity$9;

    invoke-direct {v8, p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$9;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;)V

    .line 1086
    new-instance v9, Lde/telekom/epub/ui/activities/OpenReaderActivity$10;

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-object v6, v7

    invoke-direct/range {v0 .. v6}, Lde/telekom/epub/ui/activities/OpenReaderActivity$10;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;JLde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/application/Globals$ReaderEngines;Landroid/content/Intent;)V

    .line 1112
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/business/types/PublishingType;->EDATA:Lde/telekom/epub/business/types/PublishingType;

    if-ne p1, v0, :cond_1

    .line 1113
    invoke-static {p0, v8, v9}, Lde/telekom/epub/ui/dialog/DialogFactory;->createEpub3NotSupportedDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 1114
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    .line 1115
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    goto :goto_1

    .line 1118
    :cond_1
    invoke-virtual {p0, v7}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startActivity(Landroid/content/Intent;)V

    .line 1119
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->finish()V

    :cond_2
    :goto_1
    return-void
.end method

.method public static showNoLcpSupportedDialog(Landroid/app/Activity;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 11

    const v0, 0x7f0e01e3

    .line 993
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f0e034e

    .line 994
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v0, 0x7f0e01af

    .line 996
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v1, p0

    move-object v7, p1

    .line 995
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p0

    .line 997
    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private startDownload(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 775
    invoke-static {p0, v0, v0, v0, v1}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnectionState(Landroid/app/Activity;ZZZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$Gz5eatHRHg6Ca2RK7JfQnHWj5PY;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$Gz5eatHRHg6Ca2RK7JfQnHWj5PY;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    new-instance p1, Lde/telekom/epub/ui/activities/-$$Lambda$dgDpy11PtFuIFOhp7y_8PvOR_bc;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$dgDpy11PtFuIFOhp7y_8PvOR_bc;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;)V

    .line 776
    invoke-virtual {v0, v1, p1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 777
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    return-void
.end method

.method public static startOpenReaderActivity(JLandroid/content/Context;)V
    .locals 2

    .line 370
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-direct {v0, p2, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "ACTION_START_READER_FROM_DELIVERABLE"

    .line 371
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "com.telekom.epub.application.EXTRA_PK_DELIVERABLE"

    .line 372
    invoke-virtual {v0, v1, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 373
    invoke-virtual {p2, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static startOpenReaderActivity(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1

    const/4 v0, 0x0

    .line 292
    invoke-static {p0, p1, v0, v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startOpenReaderActivity(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;ZZ)V

    return-void
.end method

.method public static startOpenReaderActivity(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;ZZ)V
    .locals 3

    .line 307
    invoke-static {p1}, Lde/telekom/epub/utils/CrashLogging;->setLastOpenedBookInfo(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 309
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "ACTION_START_READER_FROM_DELIVERABLE"

    .line 310
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 311
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    const-string p1, "com.telekom.epub.application.EXTRA_PK_DELIVERABLE"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const-string p1, "de.telekom.epub.application.EXTRA_REDIRECTED_FROM_SEARCH"

    .line 312
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string p1, "de.telekom.epub.ui.activities.basicvieweractivity.shouldShowFontDialog"

    .line 313
    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 314
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static startOpenReaderActivity(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/business/types/DocumentType;Z)V
    .locals 3

    .line 328
    sget-object v0, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    if-eq p2, v0, :cond_3

    sget-object v0, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    if-ne p2, v0, :cond_0

    goto :goto_0

    .line 339
    :cond_0
    sget-object v0, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    if-ne p2, v0, :cond_1

    .line 340
    new-instance p2, Landroid/content/Intent;

    const-class v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-direct {p2, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_1

    .line 343
    :cond_1
    sget-object v0, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    if-ne p2, v0, :cond_2

    const/4 p3, 0x0

    .line 345
    new-instance p2, Landroid/content/Intent;

    const-class v0, Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-direct {p2, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    goto :goto_1

    .line 349
    :cond_2
    sget-object v0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unkown document type to open: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x0

    goto :goto_1

    .line 329
    :cond_3
    :goto_0
    invoke-static {}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->shouldOpenEpubWithReadium()Z

    move-result p2

    if-eqz p2, :cond_4

    .line 330
    new-instance p2, Landroid/content/Intent;

    const-class v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p2, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 331
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 332
    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    .line 333
    invoke-virtual {p2, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    goto :goto_1

    .line 335
    :cond_4
    new-instance p2, Landroid/content/Intent;

    const-class v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-direct {p2, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    :goto_1
    if-eqz p2, :cond_5

    const-string v0, "ACTION_START_READER_FROM_PATH"

    .line 354
    invoke-virtual {p2, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "com.telekom.epub.application.EXTRA_FILE_PATH"

    .line 355
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "de.telekom.epub.ui.activities.basicvieweractivity.allowToShowRecommendation"

    .line 356
    invoke-virtual {p2, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 357
    invoke-virtual {p0, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_5
    return-void
.end method

.method public static startOpenReaderActivityFromExternal(JLandroid/content/Context;)V
    .locals 2

    .line 378
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/OpenReaderActivity;

    invoke-direct {v0, p2, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "ACTION_START_READER_FROM_EXTERNAL_FILE"

    .line 379
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "com.telekom.epub.application.EXTRA_PK_DELIVERABLE"

    .line 380
    invoke-virtual {v0, v1, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 381
    invoke-virtual {p2, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private startReader(Lde/telekom/epub/business/beans/BeanDeliverable;ZZ)V
    .locals 12

    .line 855
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object p2

    .line 856
    sget-object v0, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;->EPUB_UNKNOWN:Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    .line 857
    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->NOT_DEFINDED:Lde/telekom/epub/application/Globals$ReaderEngines;

    .line 860
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->isLcplFile(Ljava/lang/String;)Z

    move-result v2

    .line 863
    sget-object v3, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    const/4 v4, 0x0

    const-string v5, "com.telekom.epub.application.EXTRA_PK_DELIVERABLE"

    const/high16 v6, 0x14000000

    if-eq p2, v3, :cond_3

    sget-object v3, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    if-ne p2, v3, :cond_0

    goto :goto_0

    .line 937
    :cond_0
    sget-object p3, Lde/telekom/epub/business/types/DocumentType;->pdf:Lde/telekom/epub/business/types/DocumentType;

    if-ne p2, p3, :cond_1

    .line 938
    sget-object p2, Lde/telekom/epub/ui/activities/OpenReaderActivity;->LOG_TAG:Ljava/lang/String;

    const-string p3, "Opening PDF Reader..."

    invoke-static {p2, p3}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 939
    new-instance p2, Landroid/content/Intent;

    const-class p3, Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-direct {p2, p0, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 940
    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->RMSDK:Lde/telekom/epub/application/Globals$ReaderEngines;

    const-string p3, "ACTION_START_PDF_VIEWER_FROM_DELIVERABLE"

    .line 941
    invoke-virtual {p2, p3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 942
    invoke-virtual {p2, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 943
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v6

    invoke-virtual {p2, v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    goto/16 :goto_5

    .line 946
    :cond_1
    sget-object p3, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    if-ne p2, p3, :cond_2

    .line 947
    sget-object p2, Lde/telekom/epub/ui/activities/OpenReaderActivity;->LOG_TAG:Ljava/lang/String;

    const-string p3, "opening TXT Reader..."

    invoke-static {p2, p3}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 948
    new-instance p2, Landroid/content/Intent;

    const-class p3, Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-direct {p2, p0, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 949
    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->RMSDK:Lde/telekom/epub/application/Globals$ReaderEngines;

    const-string p3, "de.telekom.epub.intent.ACTION_START_TXT_VIEWER"

    .line 950
    invoke-virtual {p2, p3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 951
    invoke-virtual {p2, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string p3, "de.telekom.epub.ui.activities.basicvieweractivity.allowToShowRecommendation"

    .line 952
    invoke-virtual {p2, p3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 953
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v6

    invoke-virtual {p2, v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    goto/16 :goto_5

    .line 957
    :cond_2
    sget-object p3, Lde/telekom/epub/ui/activities/OpenReaderActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "unkown document type to open: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p2}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x0

    goto/16 :goto_5

    .line 864
    :cond_3
    :goto_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getShowEpub3Warning()I

    move-result v1

    if-eqz v1, :cond_a

    .line 865
    sget-object v1, Lde/telekom/epub/ui/activities/OpenReaderActivity;->LOG_TAG:Ljava/lang/String;

    const-string v3, "DocumentType is epub, check if its epub3. "

    invoke-static {v1, v3}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 866
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_4

    .line 869
    sget-object p2, Lde/telekom/epub/ui/activities/OpenReaderActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "filePath of deliverable is null!"

    invoke-static {p2, v1}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_3

    .line 871
    :cond_4
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getShowEpub3Warning()I

    move-result v3

    const/4 v7, 0x1

    if-ne v3, v7, :cond_5

    .line 873
    sget-object v0, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;->EPUB_3:Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    goto :goto_2

    :cond_5
    const/4 v8, -0x1

    if-ne v3, v8, :cond_7

    .line 874
    sget-object v3, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    if-eq p2, v3, :cond_7

    .line 875
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lde/telekom/epub/ui/utils/EpubParser;->getEpubVersion(Ljava/io/File;)Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    move-result-object v0

    .line 876
    sget-object v1, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;->EPUB_CORRUPT:Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    if-eq v0, v1, :cond_7

    .line 878
    sget-object v1, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;->EPUB_3:Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    if-ne v0, v1, :cond_6

    goto :goto_1

    :cond_6
    const/4 v7, 0x0

    .line 883
    :goto_1
    invoke-virtual {p1, v7}, Lde/telekom/epub/business/beans/BeanDeliverable;->setShowEpub3Warning(I)V

    .line 884
    new-instance v1, Ljava/lang/Thread;

    new-instance v3, Lde/telekom/epub/ui/activities/OpenReaderActivity$6;

    invoke-direct {v3, p0, p1, v7}, Lde/telekom/epub/ui/activities/OpenReaderActivity$6;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;Lde/telekom/epub/business/beans/BeanDeliverable;I)V

    invoke-direct {v1, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 891
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 894
    :cond_7
    :goto_2
    sget-object v1, Lde/telekom/epub/ui/activities/OpenReaderActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "DocumentType is epub,  "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 895
    sget-object v1, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;->EPUB_3:Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    if-ne v0, v1, :cond_8

    if-nez v2, :cond_8

    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->isLcpReturnRequest:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_8

    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->isLcpRenewRequest:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_8

    .line 896
    sget-object p2, Lde/telekom/epub/ui/activities/OpenReaderActivity;->LOG_TAG:Ljava/lang/String;

    const-string p3, "Content is epub 3, it\'s not completely supported."

    invoke-static {p2, p3}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 897
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->showEpub3WarningDialog(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void

    .line 900
    :cond_8
    sget-object v1, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;->EPUB_CORRUPT:Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    if-ne v0, v1, :cond_9

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->lcpl:Lde/telekom/epub/business/types/DocumentType;

    if-eq p2, v1, :cond_9

    .line 901
    new-instance p1, Lde/telekom/epub/business/exceptions/EpubCorruptException;

    invoke-direct {p1}, Lde/telekom/epub/business/exceptions/EpubCorruptException;-><init>()V

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void

    .line 905
    :cond_9
    :try_start_0
    invoke-static {p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->verifyLcpIsNotSupported(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result p2

    if-eqz p2, :cond_a

    .line 906
    new-instance p2, Lde/telekom/epub/ui/activities/OpenReaderActivity$7;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$7;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;)V

    invoke-static {p0, p2}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->showNoLcpSupportedDialog(Landroid/app/Activity;Landroid/content/DialogInterface$OnClickListener;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p2

    .line 916
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    .line 920
    :cond_a
    :goto_3
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->shouldOpenEpubWithReadium(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result p2

    if-eqz p2, :cond_b

    .line 921
    new-instance p2, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p2, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 922
    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

    .line 923
    iget-object v3, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->isLcpRenewRequest:Ljava/lang/Boolean;

    const-string v6, "IsRenew"

    invoke-virtual {p2, v6, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 924
    iget-object v3, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->isLcpReturnRequest:Ljava/lang/Boolean;

    const-string v6, "IsReturn"

    invoke-virtual {p2, v6, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    goto :goto_4

    .line 927
    :cond_b
    new-instance p2, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-direct {p2, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 928
    sget-object v1, Lde/telekom/epub/application/Globals$ReaderEngines;->RMSDK:Lde/telekom/epub/application/Globals$ReaderEngines;

    .line 929
    invoke-virtual {p2, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 931
    :goto_4
    sget-object v3, Lde/telekom/epub/ui/activities/OpenReaderActivity;->LOG_TAG:Ljava/lang/String;

    const-string v6, "Opening EBUP Reader..."

    invoke-static {v3, v6}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "ACTION_START_EPUB_VIEWER_FROM_DELIVERABLE"

    .line 932
    invoke-virtual {p2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 933
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v6

    invoke-virtual {p2, v5, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const-string v3, "de.telekom.epub.ui.activities.basicvieweractivity.shouldShowFontDialog"

    .line 934
    invoke-virtual {p2, v3, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    :goto_5
    if-eqz v2, :cond_c

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 962
    new-instance v9, Lde/telekom/epub/ui/activities/OpenReaderActivity$8;

    invoke-direct {v9, p0, p2}, Lde/telekom/epub/ui/activities/OpenReaderActivity$8;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;Landroid/content/Intent;)V

    const/4 v10, 0x1

    const/4 v11, 0x1

    move-object v5, p0

    invoke-virtual/range {v5 .. v11}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    goto :goto_6

    .line 977
    :cond_c
    sget-object p3, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;->EPUB_2:Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    if-eq v0, p3, :cond_d

    sget-object p3, Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;->EPUB_UNKNOWN:Lde/telekom/epub/ui/utils/EpubParser$EpubVersion;

    if-eq v0, p3, :cond_d

    iget-object p3, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->isLcpRenewRequest:Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-nez p3, :cond_d

    iget-object p3, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->isLcpReturnRequest:Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-eqz p3, :cond_10

    :cond_d
    if-eqz p2, :cond_f

    .line 982
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAdobeDrmStatus()I

    move-result p3

    if-nez p3, :cond_e

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isLoanedDocument()Z

    move-result p3

    if-nez p3, :cond_e

    iget-boolean p3, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->lowMem:Z

    if-nez p3, :cond_e

    .line 983
    invoke-static {}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->getInstance()Lde/telekom/epub/utils/QuicklyOpenedBookFaker;

    move-result-object p3

    invoke-virtual {p3, p1, v1}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->activate(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/application/Globals$ReaderEngines;)V

    .line 985
    :cond_e
    iput-boolean v4, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->lowMem:Z

    .line 986
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startActivity(Landroid/content/Intent;)V

    .line 988
    :cond_f
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->finish()V

    :cond_10
    :goto_6
    return-void
.end method

.method private startReaderForLocalFile(Ljava/lang/String;)V
    .locals 2

    .line 1124
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->queryOrCreateDeliverable(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 1125
    invoke-direct {p0, p1, v0, v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startReader(Lde/telekom/epub/business/beans/BeanDeliverable;ZZ)V

    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f08046b

    return v0
.end method

.method public synthetic lambda$downloadProcess$5$OpenReaderActivity(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 10

    .line 784
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    if-ne v0, v1, :cond_1

    .line 786
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->isAdobeIdSet()Z

    move-result v0

    if-nez v0, :cond_1

    .line 787
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->createMissingAdobeIdErrorDialog()Landroid/app/Dialog;

    move-result-object p1

    .line 788
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 789
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :cond_0
    return-void

    .line 796
    :cond_1
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->acsm:Lde/telekom/epub/business/types/DocumentType;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_3

    .line 797
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 798
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/types/PublishingType;->EDATA:Lde/telekom/epub/business/types/PublishingType;

    if-ne v0, v1, :cond_3

    .line 799
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 801
    new-instance v8, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$sfZ6JNbhCup_7Ruotn3-VEDNmY8;

    invoke-direct {v8, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$sfZ6JNbhCup_7Ruotn3-VEDNmY8;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;)V

    const v0, 0x7f0e0363

    .line 806
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const v0, 0x7f0e0364

    .line 807
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v9, 0x0

    move-object v3, p0

    .line 809
    invoke-static/range {v3 .. v9}, Lde/telekom/epub/ui/dialog/DialogFactory;->createCustomProgressDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZLandroid/content/DialogInterface$OnCancelListener;Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/app/Dialog;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    .line 811
    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setMessageGravity(I)V

    .line 812
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_2

    .line 813
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->show()V

    .line 816
    :cond_2
    new-instance v1, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;

    invoke-direct {v1, p0, p1, v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$ACSMFulfillListener;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/dialog/TelekomProgressDialog;)V

    invoke-static {p1, v1}, Lde/telekom/epub/business/ContentFacade;->fullfillLocalACSM(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/listener/BusinessBaseProgressListener;)Lde/telekom/epub/business/CommandCallBean;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->loadContentCallBean:Lde/telekom/epub/business/CommandCallBean;

    goto :goto_0

    .line 819
    :cond_3
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    iget-object v0, v0, Lde/telekom/epub/application/EPubApplication;->deliverableTransferManager:Lde/telekom/epub/business/DeliverableTransferManager;

    .line 820
    invoke-virtual {v0, p1, v2}, Lde/telekom/epub/business/DeliverableTransferManager;->addDownload(Lde/telekom/epub/business/beans/BeanDeliverable;Z)Lde/telekom/epub/business/TransferHandle;

    move-result-object v0

    .line 821
    invoke-static {p0, v0}, Lde/telekom/epub/ui/utils/TransferUI;->showDialog(Landroid/content/Context;Lde/telekom/epub/business/TransferHandle;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v1

    .line 822
    invoke-virtual {v0}, Lde/telekom/epub/business/TransferHandle;->getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v2

    .line 823
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v3

    invoke-virtual {v2, v3}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v2

    sget-object v3, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$hjva8CzyAmaEeQga0L_Yx7b63Wg;->INSTANCE:Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$hjva8CzyAmaEeQga0L_Yx7b63Wg;

    new-instance v4, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$87L3KtThY9FxcokReKbrRZ88mpw;

    invoke-direct {v4, p0, v0, v1}, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$87L3KtThY9FxcokReKbrRZ88mpw;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;Lde/telekom/epub/business/TransferHandle;Lio/reactivex/rxjava3/disposables/Disposable;)V

    new-instance v0, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$g8MlhKU9eQAj7jxFHZ7IFwfFfB0;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/activities/-$$Lambda$OpenReaderActivity$g8MlhKU9eQAj7jxFHZ7IFwfFfB0;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 824
    invoke-virtual {v2, v3, v4, v0}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 822
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    .line 838
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    :goto_0
    return-void
.end method

.method public synthetic lambda$null$1$OpenReaderActivity(Landroid/content/DialogInterface;)V
    .locals 0

    .line 802
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 803
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->finish()V

    return-void
.end method

.method public synthetic lambda$null$3$OpenReaderActivity(Lde/telekom/epub/business/TransferHandle;Lio/reactivex/rxjava3/disposables/Disposable;Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 826
    invoke-static {p3}, Ltimber/log/Timber;->d(Ljava/lang/Throwable;)V

    .line 827
    instance-of v0, p3, Lde/telekom/epub/business/TransferAborted;

    if-nez v0, :cond_2

    .line 828
    invoke-virtual {p1}, Lde/telekom/epub/business/TransferHandle;->isAborted()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lde/telekom/epub/business/TransferHandle;->abort()V

    .line 829
    :cond_0
    invoke-interface {p2}, Lio/reactivex/rxjava3/disposables/Disposable;->isDisposed()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-interface {p2}, Lio/reactivex/rxjava3/disposables/Disposable;->dispose()V

    .line 830
    :cond_1
    invoke-virtual {p0, p3}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 832
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->finish()V

    :goto_0
    return-void
.end method

.method public synthetic lambda$null$4$OpenReaderActivity(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x0

    .line 835
    invoke-direct {p0, p1, v0, v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startReader(Lde/telekom/epub/business/beans/BeanDeliverable;ZZ)V

    return-void
.end method

.method public synthetic lambda$startDownload$0$OpenReaderActivity(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/utils/wifi/ConnectionCheck$ConnState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 776
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->downloadProcess(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    const/4 v0, 0x1

    if-eq p2, v0, :cond_1

    :cond_0
    const/4 v0, 0x3

    const/4 v1, -0x1

    if-ne p1, v0, :cond_2

    if-ne p2, v1, :cond_2

    .line 562
    :cond_1
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->retryDownload()V

    goto :goto_0

    :cond_2
    const/16 v0, 0xa

    if-ne p1, v0, :cond_3

    if-ne p2, v1, :cond_3

    goto :goto_0

    .line 569
    :cond_3
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->finish()V

    .line 571
    :goto_0
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/BaseActivity;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 580
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 581
    new-instance p1, Lde/telekom/epub/ui/activities/OpenReaderActivity$OnCreateAction;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$OnCreateAction;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;Lde/telekom/epub/ui/activities/OpenReaderActivity$1;)V

    const/4 v0, 0x1

    .line 582
    invoke-virtual {p0, v0, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->alertOptionalUpdateIfAvailable(ZLde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 583
    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity$OnCreateAction;->executeClickAction()V

    :cond_0
    return-void
.end method

.method protected onCreateDialog(I)Landroid/app/Dialog;
    .locals 10

    .line 595
    new-instance v9, Lde/telekom/epub/ui/activities/OpenReaderActivity$3;

    invoke-direct {v9, p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$3;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;)V

    const v0, 0x2000001

    if-ne p1, v0, :cond_0

    const p1, 0x7f0e019c

    .line 605
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const p1, 0x7f0e019b

    .line 606
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    move-object v0, p0

    move-object v6, v9

    .line 604
    invoke-static/range {v0 .. v9}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    return-object p1

    .line 609
    :cond_0
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreateDialog(I)Landroid/app/Dialog;

    move-result-object p1

    return-object p1
.end method

.method protected onDestroy()V
    .locals 0

    .line 628
    invoke-static {}, Lde/telekom/epub/ui/activities/BaseActivity;->resetOptionalUpdateListener()V

    .line 629
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->disposeAll()V

    .line 630
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onDestroy()V

    return-void
.end method

.method public onPause()V
    .locals 1

    .line 615
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->loadContentCallBean:Lde/telekom/epub/business/CommandCallBean;

    if-eqz v0, :cond_0

    .line 616
    invoke-static {v0}, Lde/telekom/epub/business/ContentFacade;->killCall(Lde/telekom/epub/business/CommandCallBean;)V

    const/4 v0, 0x0

    .line 617
    iput-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->loadContentCallBean:Lde/telekom/epub/business/CommandCallBean;

    .line 619
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->progressDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_1

    .line 620
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->hideProgressDialog()V

    .line 621
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->finish()V

    .line 623
    :cond_1
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 1

    .line 638
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->loadContentCallBean:Lde/telekom/epub/business/CommandCallBean;

    if-eqz v0, :cond_0

    .line 639
    invoke-static {v0}, Lde/telekom/epub/business/ContentFacade;->killCall(Lde/telekom/epub/business/CommandCallBean;)V

    const/4 v0, 0x0

    .line 640
    iput-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->loadContentCallBean:Lde/telekom/epub/business/CommandCallBean;

    .line 642
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->finish()V

    return-void
.end method

.method public onRetainNonConfigurationInstance()Ljava/lang/Object;
    .locals 1

    .line 651
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->loadContentCallBean:Lde/telekom/epub/business/CommandCallBean;

    return-object v0
.end method

.method public onTrimMemory(I)V
    .locals 1

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "Memory level critical: Not using QuicklyOpenedBookFaker for opening book"

    .line 1002
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p1, 0x1

    .line 1003
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->lowMem:Z

    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    .line 660
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->finish()V

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 0

    .line 669
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->retryDownload()V

    return-void
.end method

.method public showExceptionDialog(Ljava/lang/Throwable;)V
    .locals 4

    .line 714
    new-instance v0, Lde/telekom/epub/ui/activities/OpenReaderActivity$4;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity$4;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;)V

    .line 724
    instance-of v1, p1, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    .line 725
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "com.telekom.epub.application.EXTRA_START_HOME_ACTIVITY_AFTER_LOGIN"

    .line 726
    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const/4 v0, 0x2

    .line 727
    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_1

    .line 729
    :cond_0
    instance-of v1, p1, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;

    if-eqz v1, :cond_1

    .line 730
    invoke-static {p0, v0, v3, v2}, Lde/telekom/epub/ui/dialog/DialogFactory;->createNoSpaceOnSdCardWithDeleteOptionDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;Z)Landroid/app/Dialog;

    move-result-object v3

    goto :goto_1

    .line 731
    :cond_1
    instance-of v1, p1, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    if-eqz v1, :cond_2

    .line 733
    invoke-static {p1, p0, v3, v0}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionTwoButtonDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v3

    goto :goto_1

    .line 734
    :cond_2
    instance-of v1, p1, Lde/telekom/epub/business/exceptions/BackendFailedAcsmFullfillmentException;

    if-eqz v1, :cond_6

    .line 735
    check-cast p1, Lde/telekom/epub/business/exceptions/BackendFailedAcsmFullfillmentException;

    invoke-virtual {p1}, Lde/telekom/epub/business/exceptions/BackendFailedAcsmFullfillmentException;->getAcsmError()Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    move-result-object p1

    .line 737
    sget-object v1, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_ACCOUT_MISSING_ACTIVATION:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    if-ne p1, v1, :cond_3

    const-string v1, "de.telekom.epub.intent.ACTION_ADOBE_ID_ENTER"

    goto :goto_0

    .line 739
    :cond_3
    sget-object v1, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_CONTENT_ALREADY_ASSIGNED:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    if-ne p1, v1, :cond_4

    const-string v1, "de.telekom.epub.intent.ACTION_ADOBE_ID_CHANGE_ACCOUNT"

    goto :goto_0

    :cond_4
    move-object v1, v3

    :goto_0
    if-eqz v1, :cond_5

    .line 746
    new-instance v3, Lde/telekom/epub/ui/activities/OpenReaderActivity$5;

    invoke-direct {v3, p0, v1}, Lde/telekom/epub/ui/activities/OpenReaderActivity$5;-><init>(Lde/telekom/epub/ui/activities/OpenReaderActivity;Ljava/lang/String;)V

    .line 758
    :cond_5
    invoke-static {p0, p1, v0, v3}, Lde/telekom/epub/ui/dialog/DialogFactory;->createAcsmErrorDialog(Landroid/content/Context;Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v3

    goto :goto_1

    .line 759
    :cond_6
    instance-of v1, p1, Lde/telekom/epub/business/exceptions/EpubCorruptException;

    if-eqz v1, :cond_7

    .line 760
    invoke-static {p0, v0}, Lde/telekom/epub/ui/dialog/DialogFactory;->createViewerErrorDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v3

    goto :goto_1

    .line 761
    :cond_7
    instance-of v1, p1, Lde/telekom/epub/business/exceptions/BackendRefusedDeviceUserCombinationException;

    if-eqz v1, :cond_8

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsLoggedOutDevice()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 762
    sget-object v0, Lde/telekom/epub/ui/activities/OpenReaderActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "logged out device exception ->  forward to BaseActivity"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 763
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->showExceptionDialog(Ljava/lang/Throwable;)V

    return-void

    .line 766
    :cond_8
    invoke-static {p1, p0, v0}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v3

    :goto_1
    if-eqz v3, :cond_9

    .line 768
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/OpenReaderActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_9

    .line 769
    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    :cond_9
    return-void
.end method
