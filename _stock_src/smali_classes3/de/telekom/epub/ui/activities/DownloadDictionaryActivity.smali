.class public Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "DownloadDictionaryActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;,
        Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DownloadDictionaryListener;,
        Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$DictionaryDecompressionChangedListener;,
        Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$CompleteDownloadedDictionaryAsyncTask;
    }
.end annotation


# static fields
.field private static final DIALOG_DICTIONARY_DOWNLOAD_FAILED_DUE_TO_NO_NETWORK:I = 0x6f


# instance fields
.field private dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

.field private downloadCallBean:Lde/telekom/epub/business/CommandCallBean;

.field private tryingToEstablishConnectivity:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 475
    iput-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    return-void
.end method

.method static synthetic access$402(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;Lde/telekom/epub/business/CommandCallBean;)Lde/telekom/epub/business/CommandCallBean;
    .locals 0

    .line 37
    iput-object p1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->downloadCallBean:Lde/telekom/epub/business/CommandCallBean;

    return-object p1
.end method

.method static synthetic access$502(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;Z)Z
    .locals 0

    .line 37
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->tryingToEstablishConnectivity:Z

    return p1
.end method

.method private handleIntent(Landroid/content/Intent;)V
    .locals 1

    const-string v0, "de.telekom.epub.intent.EXTRA_DICTIONARY_THAT_SHOULD_BE_DOWNLOADED"

    .line 493
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 495
    instance-of v0, p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    if-eqz v0, :cond_0

    .line 496
    check-cast p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    iput-object p1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    :cond_0
    return-void
.end method

.method private startDownload()V
    .locals 7

    .line 590
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getDownloadFileSizeUpdate()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 592
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getDownloadFileSize()J

    move-result-wide v0

    :cond_0
    long-to-double v0, v0

    const-wide/high16 v2, 0x400c000000000000L    # 3.5

    .line 595
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    const/4 v6, 0x1

    invoke-static {v6}, Lde/telekom/epub/utils/SDCardChecker;->getSDCardAvailableSpace(Z)J

    move-result-wide v2

    long-to-double v2, v2

    cmpl-double v4, v0, v2

    if-lez v4, :cond_1

    .line 596
    new-instance v0, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;

    invoke-direct {v0, v6}, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;-><init>(Z)V

    new-instance v1, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$2;-><init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;)V

    invoke-static {v0, p0, v1}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 605
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void

    .line 609
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isLocal()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isUpdateAvailable()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    .line 613
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e04f8

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 614
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0e04f7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 616
    :cond_3
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e04f2

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 617
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0e04f1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    :goto_1
    move-object v4, v0

    move-object v5, v1

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    move-object v0, p0

    .line 619
    invoke-virtual/range {v0 .. v5}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->showProgressDialog(ZZLde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Ljava/lang/String;)V

    .line 620
    iput-boolean v6, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->tryingToEstablishConnectivity:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 621
    new-instance v4, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-direct {v4, p0, v0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$WiFiConnectionListener;-><init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;Lde/telekom/epub/business/beans/BeanDictionaryInfo;)V

    const/4 v5, 0x0

    const/4 v6, 0x1

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 504
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 505
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->handleIntent(Landroid/content/Intent;)V

    const/4 p1, -0x1

    .line 506
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->setResult(I)V

    .line 507
    iget-object p1, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    if-nez p1, :cond_0

    .line 508
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->finish()V

    goto :goto_0

    .line 510
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->startDownload()V

    :goto_0
    return-void
.end method

.method protected onCreateDialog(I)Landroid/app/Dialog;
    .locals 12

    const/16 v0, 0x6f

    if-ne p1, v0, :cond_0

    .line 518
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object p1

    .line 519
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e04ef

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 520
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e04ee

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "${PRODUCT_NAME}"

    .line 521
    invoke-virtual {v0, v1, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    .line 523
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0e0182

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 525
    new-instance v8, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$1;

    invoke-direct {v8, p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity$1;-><init>(Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;)V

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v2, p0

    invoke-static/range {v2 .. v11}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    return-object p1

    .line 537
    :cond_0
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreateDialog(I)Landroid/app/Dialog;

    move-result-object p1

    return-object p1
.end method

.method protected onPause()V
    .locals 1

    .line 543
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->downloadCallBean:Lde/telekom/epub/business/CommandCallBean;

    if-eqz v0, :cond_0

    .line 544
    invoke-static {v0}, Lde/telekom/epub/business/ContentFacade;->killCall(Lde/telekom/epub/business/CommandCallBean;)V

    const/4 v0, 0x0

    .line 545
    iput-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->downloadCallBean:Lde/telekom/epub/business/CommandCallBean;

    .line 547
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->progressDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->tryingToEstablishConnectivity:Z

    if-nez v0, :cond_1

    .line 548
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->hideProgressDialog()V

    .line 550
    :cond_1
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 1

    .line 556
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->downloadCallBean:Lde/telekom/epub/business/CommandCallBean;

    if-eqz v0, :cond_0

    .line 557
    invoke-static {v0}, Lde/telekom/epub/business/ContentFacade;->killCall(Lde/telekom/epub/business/CommandCallBean;)V

    const/4 v0, 0x0

    .line 558
    iput-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->downloadCallBean:Lde/telekom/epub/business/CommandCallBean;

    .line 560
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->finish()V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 567
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 568
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->getLastNonConfigurationInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/CommandCallBean;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->downloadCallBean:Lde/telekom/epub/business/CommandCallBean;

    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    .line 574
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->finish()V

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 1

    .line 580
    iget-object v0, p0, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    if-eqz v0, :cond_0

    .line 581
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->startDownload()V

    goto :goto_0

    .line 583
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;->finish()V

    :goto_0
    return-void
.end method
