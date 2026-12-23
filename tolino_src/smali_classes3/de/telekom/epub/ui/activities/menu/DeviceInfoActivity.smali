.class public Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "DeviceInfoActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;,
        Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$ConnectWifiAndStartUpdate;
    }
.end annotation


# static fields
.field protected static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private aboutButton:Landroid/widget/LinearLayout;


.field private batteryLevelReceiver:Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;

.field private compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

.field private contactInfoButton:Landroid/widget/LinearLayout;

.field private guidedTourButton:Landroid/widget/LinearLayout;

.field private hasExternalSdcardSlot:Z

.field private isExternalSdcardUnmountExecuted:Z

.field private mBatteryImageView:Landroid/widget/ImageView;

.field private mBatteryProgressText:Landroid/widget/TextView;

.field private mCountClickOnBattery:I

.field private mCountClickOnHardwareModel:I

.field private mCountClickOnSoftwareVersion:I

.field private mExternalSdcardButton:Landroid/widget/Button;

.field private mExternalSdcardInfoArea:Landroid/widget/LinearLayout;

.field private mExternalSdcardSpaceFree:Landroid/widget/TextView;

.field private mExternalSdcardSpaceSum:Landroid/widget/TextView;

.field private mExternalSdcardSpaceUsed:Landroid/widget/TextView;

.field private mExternalSdcardStatus:Landroid/widget/TextView;

.field private mIsBatteryViewInitialized:Z

.field private mIsUpdateCheckStarted:Z

.field private manualButton:Landroid/widget/LinearLayout;

.field private proxyIMountService:Lde/telekom/epub/utils/reflection/ProxyIMountService;

.field private proxyStorageManager:Lde/telekom/epub/utils/reflection/ProxyStorageManager;

.field private settingsMenuCloseButton:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 185
    const-class v0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 192
    iput v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mCountClickOnHardwareModel:I

    .line 193
    iput v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mCountClickOnSoftwareVersion:I

    .line 194
    iput v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mCountClickOnBattery:I

    .line 195
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mIsUpdateCheckStarted:Z

    .line 196
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mIsBatteryViewInitialized:Z

    .line 199
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->hasExternalSdcardSlot:Z

    .line 214
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->isExternalSdcardUnmountExecuted:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V
    .locals 0

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->executeUpdateCheck()V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)Landroid/view/View;
    .locals 0

    .line 81
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->settingsMenuCloseButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1002(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;I)I
    .locals 0

    .line 81
    iput p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mCountClickOnHardwareModel:I

    return p1
.end method

.method static synthetic access$1008(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)I
    .locals 2

    .line 81
    iget v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mCountClickOnHardwareModel:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mCountClickOnHardwareModel:I

    return v0
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .locals 0

    .line 81
    invoke-virtual {p0, p1, p2, p3, p4}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->showErrorDialog(Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-void
.end method

.method static synthetic access$1202(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;I)I
    .locals 0

    .line 81
    iput p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mCountClickOnSoftwareVersion:I

    return p1
.end method

.method static synthetic access$1208(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)I
    .locals 2

    .line 81
    iget v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mCountClickOnSoftwareVersion:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mCountClickOnSoftwareVersion:I

    return v0
.end method

.method static synthetic access$1302(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;Z)Z
    .locals 0

    .line 81
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mIsUpdateCheckStarted:Z

    return p1
.end method

.method static synthetic access$1508(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)I
    .locals 2

    .line 81
    iget v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mCountClickOnBattery:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mCountClickOnBattery:I

    return v0
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V
    .locals 0

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->updateBattery()V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 81
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->guidedTourButton:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 81
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->manualButton:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 81
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->contactInfoButton:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 81
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->aboutButton:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V
    .locals 0

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->unmountExternalSD()V

    return-void
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V
    .locals 0

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mountExternalSD()V

    return-void
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V
    .locals 0

    .line 81
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->updateExternalStorageArea()V

    return-void
.end method

.method private alignTitle(Landroid/widget/TextView;Z)V
    .locals 0

    if-eqz p2, :cond_0

    const/16 p2, 0x11

    .line 321
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    goto :goto_0

    :cond_0
    const/16 p2, 0x13

    .line 323
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    :goto_0
    return-void
.end method

.method private executeUpdateCheck()V
    .locals 6

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "executeUpdateCheck()"

    .line 688
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 689
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getOtaGroup()Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    move-result-object v1

    .line 690
    sget-object v2, Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;->NONE:Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    .line 691
    invoke-static {p0, v0, v1, v1}, Lde/telekom/epub/ui/utils/UpdateUtils;->checkForUpdate(Lde/telekom/epub/ui/activities/BaseActivity;ZZZ)V

    goto/16 :goto_1

    .line 693
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v2

    invoke-virtual {v2, v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getOtaUrl(Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 694
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    .line 697
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Downloading "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lde/telekom/epub/ui/dialog/TelekomToast;->showToast(Landroid/content/Context;Ljava/lang/String;)Lde/telekom/epub/ui/dialog/TelekomToast;

    .line 698
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v3

    iget-object v3, v3, Lde/telekom/epub/application/EPubApplication;->transferManager:Lde/telekom/epub/business/HttpTransferManager;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "update_api_"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ".zip"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/io/File;

    const-string v5, "/cache/update.zip"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v5, Lokhttp3/Headers$Builder;

    invoke-direct {v5}, Lokhttp3/Headers$Builder;-><init>()V

    .line 701
    invoke-virtual {v5}, Lokhttp3/Headers$Builder;->build()Lokhttp3/Headers;

    move-result-object v5

    .line 698
    invoke-virtual {v3, v2, v4, v5, v0}, Lde/telekom/epub/business/HttpTransferManager;->addDownload(Ljava/lang/String;Ljava/io/File;Lokhttp3/Headers;Z)Lde/telekom/epub/business/HttpTransferHandle;

    move-result-object v0

    .line 704
    invoke-virtual {v0}, Lde/telekom/epub/business/HttpTransferHandle;->getProgress()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object v0

    .line 705
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v2

    invoke-virtual {v0, v2}, Lio/reactivex/rxjava3/subjects/ReplaySubject;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v2, Lde/telekom/epub/ui/activities/menu/-$$Lambda$DeviceInfoActivity$G_SwFZeQKg9SMhnhuXK7_QCIymk;->INSTANCE:Lde/telekom/epub/ui/activities/menu/-$$Lambda$DeviceInfoActivity$G_SwFZeQKg9SMhnhuXK7_QCIymk;

    new-instance v3, Lde/telekom/epub/ui/activities/menu/-$$Lambda$DeviceInfoActivity$x145HYhXNlP7s_CHYROofkCSVUs;

    invoke-direct {v3, p0, v1}, Lde/telekom/epub/ui/activities/menu/-$$Lambda$DeviceInfoActivity$x145HYhXNlP7s_CHYROofkCSVUs;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;)V

    new-instance v1, Lde/telekom/epub/ui/activities/menu/-$$Lambda$DeviceInfoActivity$Otqec0fdfZl_vy0vRh_7yccDAwk;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/-$$Lambda$DeviceInfoActivity$Otqec0fdfZl_vy0vRh_7yccDAwk;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V

    invoke-virtual {v0, v2, v3, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V

    goto :goto_1

    .line 695
    :cond_2
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No update configured in RC for "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lde/telekom/epub/ui/dialog/TelekomToast;->showToast(Landroid/content/Context;Ljava/lang/String;)Lde/telekom/epub/ui/dialog/TelekomToast;

    :goto_1
    return-void
.end method

.method private getBatteryIconFontCharacterResource(I)I
    .locals 1

    .line 630
    div-int/lit8 p1, p1, 0xa

    const v0, 0x7f0e02e8

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const v0, 0x7f0e02e6

    goto :goto_0

    :pswitch_1
    const v0, 0x7f0e02ee

    goto :goto_0

    :pswitch_2
    const v0, 0x7f0e02ed

    goto :goto_0

    :pswitch_3
    const v0, 0x7f0e02ec

    goto :goto_0

    :pswitch_4
    const v0, 0x7f0e02eb

    goto :goto_0

    :pswitch_5
    const v0, 0x7f0e02ea

    goto :goto_0

    :pswitch_6
    const v0, 0x7f0e02e9

    goto :goto_0

    :pswitch_7
    const v0, 0x7f0e02e7

    goto :goto_0

    :pswitch_8
    const v0, 0x7f0e02e5

    goto :goto_0

    :pswitch_9
    const v0, 0x7f0e02e4

    :goto_0
    :pswitch_a
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_a
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private declared-synchronized getMountService()Lde/telekom/epub/utils/reflection/ProxyIMountService;
    .locals 1

    monitor-enter p0

    .line 370
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->proxyIMountService:Lde/telekom/epub/utils/reflection/ProxyIMountService;

    if-nez v0, :cond_0

    .line 371
    new-instance v0, Lde/telekom/epub/utils/reflection/ProxyIMountService;

    invoke-direct {v0}, Lde/telekom/epub/utils/reflection/ProxyIMountService;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->proxyIMountService:Lde/telekom/epub/utils/reflection/ProxyIMountService;

    .line 373
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->proxyIMountService:Lde/telekom/epub/utils/reflection/ProxyIMountService;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private initBatterySection()V
    .locals 4

    const v0, 0x7f080225

    .line 592
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mBatteryProgressText:Landroid/widget/TextView;

    .line 593
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->hasExternalSdcardSlot:Z

    if-eqz v0, :cond_0

    const v0, 0x7f080226

    .line 594
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 595
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0602d9

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 596
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mBatteryProgressText:Landroid/widget/TextView;

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f0602dd

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_0
    const v0, 0x7f080224

    .line 598
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mBatteryImageView:Landroid/widget/ImageView;

    .line 599
    new-instance v1, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$7;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$7;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 607
    invoke-static {p0}, Lde/telekom/epub/ui/utils/UsbUtils;->getBatteryFillPercentage(Landroid/app/Activity;)I

    move-result v0

    .line 608
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mBatteryProgressText:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " %"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 609
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->updateBatterieIcon(I)V

    const/4 v0, 0x1

    .line 610
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mIsBatteryViewInitialized:Z

    return-void
.end method

.method private initCommonViews()V
    .locals 5

    const v0, 0x7f0800b9

    .line 278
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0e0394

    .line 279
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 280
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 283
    new-instance v0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$SettingsButtonOnClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$1;)V

    const v1, 0x7f0800ba

    .line 284
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->settingsMenuCloseButton:Landroid/view/View;

    .line 285
    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 286
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->settingsMenuCloseButton:Landroid/view/View;

    const v2, 0x7f060108

    invoke-static {p0, v1, v2}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    const v1, 0x7f08022b

    .line 288
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->guidedTourButton:Landroid/widget/LinearLayout;

    .line 289
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f080234

    .line 291
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->manualButton:Landroid/widget/LinearLayout;

    .line 292
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f080228

    .line 294
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->contactInfoButton:Landroid/widget/LinearLayout;

    .line 295
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 296
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->contactInfoButton:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 297
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->contactInfoButton:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 299
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->contactInfoButton:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_0
    const v1, 0x7f080222

    .line 302
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->aboutButton:Landroid/widget/LinearLayout;

    .line 303
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080223

    .line 304
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 305
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v1

    .line 306
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0e050b

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "${PRODUCT_NAME}"

    .line 307
    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 306
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 310
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->initHardwareSoftwareSection()V

    .line 311
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->initBatterySection()V

    .line 312
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->initInternalStorageSection()V

    .line 313
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->hasExternalSdcardSlot:Z

    if-eqz v0, :cond_1

    .line 314
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->initExternalStorageSection()V

    .line 315
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->updateSpacesForSdcardDevice()V

    :cond_1
    return-void
.end method

.method private initExternalStorageSection()V
    .locals 4

    const v0, 0x7f08023d

    .line 328
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f08023c

    .line 329
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const v2, 0x7f080238

    .line 330
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    iput-object v3, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardInfoArea:Landroid/widget/LinearLayout;

    const v3, 0x7f080239

    .line 331
    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardStatus:Landroid/widget/TextView;

    .line 332
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    iput-object v2, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardInfoArea:Landroid/widget/LinearLayout;

    const v2, 0x7f08023b

    .line 334
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardSpaceUsed:Landroid/widget/TextView;

    const v2, 0x7f080237

    .line 335
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardSpaceFree:Landroid/widget/TextView;

    const v2, 0x7f08023a

    .line 336
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardSpaceSum:Landroid/widget/TextView;

    const v2, 0x7f08022d

    .line 338
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    iput-object v2, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardButton:Landroid/widget/Button;

    .line 339
    new-instance v3, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$1;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 352
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    return-void
.end method

.method private initHardwareSoftwareSection()V
    .locals 4

    const v0, 0x7f080230

    .line 427
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 428
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 429
    new-instance v1, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$2;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080231

    .line 449
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 450
    invoke-static {}, Lde/telekom/epub/application/Globals;->getSerialNumber()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f08022e

    .line 452
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 454
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "wifi"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    .line 459
    :try_start_0
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getMacAddress()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 461
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_0

    .line 463
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    const-string v3, "02:00:00:00:00:00"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    :cond_0
    const v2, 0x7f0e0487

    .line 464
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 466
    :cond_1
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f080242

    .line 473
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 474
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationVersionName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v2, 0x7f080243

    .line 475
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 476
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getDisplayedVersionDetails()Ljava/lang/String;

    move-result-object v3

    .line 477
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 478
    new-instance v2, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$3;

    invoke-direct {v2, p0, v1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$3;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;Landroid/net/wifi/WifiInfo;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 508
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->initUpdateButton()V

    return-void
.end method

.method private initInternalStorageSection()V
    .locals 11

    .line 395
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->hasExternalSdcardSlot:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const v0, 0x7f08023e

    .line 396
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 397
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f060152

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    .line 398
    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v4

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v5

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/view/View;->setPadding(IIII)V

    const v0, 0x7f080232

    .line 400
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f080233

    .line 402
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 403
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0602d9

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_0
    const v0, 0x7f080245

    .line 405
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v2, 0x7f080246

    .line 406
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const v3, 0x7f080244

    .line 407
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    const/4 v4, 0x1

    .line 409
    invoke-static {v4}, Lde/telekom/epub/utils/SDCardChecker;->getSDCardTotalSpace(Z)J

    move-result-wide v5

    .line 410
    invoke-static {v4}, Lde/telekom/epub/utils/SDCardChecker;->getSDCardUsedSpace(Z)J

    move-result-wide v7

    const v9, 0x7f0e017a

    new-array v10, v4, [Ljava/lang/Object;

    .line 413
    invoke-static {v5, v6}, Lde/telekom/epub/utils/Utils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v10, v1

    .line 412
    invoke-virtual {p0, v9, v10}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0e04ce

    new-array v5, v4, [Ljava/lang/Object;

    .line 415
    invoke-static {v7, v8}, Lde/telekom/epub/utils/Utils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v1

    .line 414
    invoke-virtual {p0, v0, v5}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0e04cd

    new-array v2, v4, [Ljava/lang/Object;

    .line 417
    invoke-static {v4}, Lde/telekom/epub/utils/SDCardChecker;->getSDCardAvailableSpace(Z)J

    move-result-wide v4

    invoke-static {v4, v5}, Lde/telekom/epub/utils/Utils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v1

    .line 416
    invoke-virtual {p0, v0, v2}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private initUpdateButton()V
    .locals 5

    const v0, 0x7f080247

    .line 563
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 564
    new-instance v1, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$6;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$6;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 575
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    .line 576
    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefUpdateType()I

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    const v2, 0x7f0e0494

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    .line 579
    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefUpdateVersionName()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v4, v3

    .line 577
    invoke-virtual {p0, v2, v4}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    const v1, 0x7f0e0493

    .line 581
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 583
    :goto_0
    invoke-static {v3}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 584
    invoke-virtual {v0, v3}, Landroid/widget/Button;->setEnabled(Z)V

    :cond_1
    invoke-static {p0}, Lde/telekom/epub/ui/activities/LauncherUpdater;->installInfoButton(Landroid/app/Activity;)V
    return-void
.end method

.method static synthetic lambda$executeUpdateCheck$0(Lde/telekom/epub/business/TransferProgress;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    return-void
.end method

.method private mountExternalSD()V
    .locals 2

    .line 364
    invoke-static {}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->environment_getExternalExtSDStorageState()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mounted"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 365
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getMountService()Lde/telekom/epub/utils/reflection/ProxyIMountService;

    move-result-object v0

    invoke-static {}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->environment_getExternalExtSDStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/utils/reflection/ProxyIMountService;->mountVolume(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private registerExternalStorageListener()V
    .locals 3

    .line 781
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->proxyStorageManager:Lde/telekom/epub/utils/reflection/ProxyStorageManager;

    if-nez v0, :cond_0

    const-string v0, "storage"

    .line 782
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/storage/StorageManager;

    .line 783
    new-instance v1, Lde/telekom/epub/utils/reflection/ProxyStorageManager;

    new-instance v2, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$9;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$9;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V

    invoke-direct {v1, v0, v2}, Lde/telekom/epub/utils/reflection/ProxyStorageManager;-><init>(Landroid/os/storage/StorageManager;Lde/telekom/epub/utils/reflection/ProxyStorageEventListener;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->proxyStorageManager:Lde/telekom/epub/utils/reflection/ProxyStorageManager;

    .line 789
    invoke-virtual {v1}, Lde/telekom/epub/utils/reflection/ProxyStorageManager;->registerListener()V

    :cond_0
    return-void
.end method

.method private unmountExternalSD()V
    .locals 3

    .line 356
    invoke-static {}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->environment_getExternalExtSDStorageState()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mounted"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 357
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getMountService()Lde/telekom/epub/utils/reflection/ProxyIMountService;

    move-result-object v0

    invoke-static {}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->environment_getExternalExtSDStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Lde/telekom/epub/utils/reflection/ProxyIMountService;->unmountVolume(Ljava/lang/String;Z)V

    .line 360
    :cond_0
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->isExternalSdcardUnmountExecuted:Z

    return-void
.end method

.method private updateBatterieIcon(I)V
    .locals 5

    .line 614
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getBatteryIconFontCharacterResource(I)I

    move-result p1

    .line 615
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f09001b

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 616
    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/utils/IconFontUtils;->createFontIconDrawable(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 617
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f06014d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 618
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v0, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 619
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v2, -0x1

    .line 620
    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 621
    invoke-virtual {v1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p1, v4, v4, v2, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 622
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    const/high16 v4, 0x42b40000    # 90.0f

    invoke-virtual {v1, v4, v2, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 623
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 624
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mBatteryImageView:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method private updateBattery()V
    .locals 4

    .line 672
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mIsBatteryViewInitialized:Z

    if-eqz v0, :cond_0

    .line 673
    sget-object v0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "update battery"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 674
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mBatteryProgressText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mBatteryImageView:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 675
    invoke-static {p0}, Lde/telekom/epub/ui/utils/UsbUtils;->getBatteryFillPercentage(Landroid/app/Activity;)I

    move-result v0

    .line 676
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mBatteryProgressText:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " %"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 677
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->updateBatterieIcon(I)V

    .line 678
    iget v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mCountClickOnBattery:I

    const/4 v1, 0x7

    if-lt v0, v1, :cond_0

    const v0, 0x7f080227

    .line 679
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 680
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/Globals;->getBatteryVoltage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u00b5V"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x0

    .line 681
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private updateExternalStorageArea()V
    .locals 7

    .line 217
    invoke-static {}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->environment_getExternalExtSDStorageState()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mounted"

    .line 218
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    .line 219
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardButton:Landroid/widget/Button;

    const v1, 0x7f0e0176

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    .line 220
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardButton:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 221
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardButton:Landroid/widget/Button;

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setVisibility(I)V

    .line 222
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->updateSdcardInformationArea()V

    .line 223
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardInfoArea:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto/16 :goto_1

    :cond_0
    const-string v1, "checking"

    .line 224
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const v4, 0x7f0e0491

    const/16 v5, 0x8

    if-eqz v1, :cond_1

    .line 225
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardButton:Landroid/widget/Button;

    invoke-virtual {v0, v4}, Landroid/widget/Button;->setText(I)V

    .line 226
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardButton:Landroid/widget/Button;

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 227
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardButton:Landroid/widget/Button;

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setVisibility(I)V

    .line 229
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardStatus:Landroid/widget/TextView;

    const v1, 0x7f0e0490

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 230
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardStatus:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 231
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardInfoArea:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_1

    :cond_1
    const-string v1, "unmounted"

    .line 232
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const v6, 0x7f0e0175

    if-nez v1, :cond_3

    const-string v1, "nofs"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "unmountable"

    .line 233
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 246
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardButton:Landroid/widget/Button;

    invoke-virtual {v0, v6}, Landroid/widget/Button;->setText(I)V

    .line 247
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardButton:Landroid/widget/Button;

    invoke-virtual {v0, v5}, Landroid/widget/Button;->setVisibility(I)V

    .line 248
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardButton:Landroid/widget/Button;

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 249
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardStatus:Landroid/widget/TextView;

    const v1, 0x7f0e0174

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 250
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardStatus:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 251
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardInfoArea:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_1

    .line 234
    :cond_3
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardButton:Landroid/widget/Button;

    invoke-virtual {v0, v6}, Landroid/widget/Button;->setText(I)V

    .line 235
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardButton:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 236
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardButton:Landroid/widget/Button;

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setVisibility(I)V

    .line 237
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardStatus:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(I)V

    .line 238
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardStatus:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 239
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardInfoArea:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 240
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->isExternalSdcardUnmountExecuted:Z

    if-eqz v0, :cond_4

    .line 241
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->isExternalSdcardUnmountExecuted:Z

    .line 242
    new-instance v0, Lde/telekom/epub/ui/utils/UsbUtils$HiddenLocalDeliverablesWithRemovedContentListener;

    invoke-direct {v0}, Lde/telekom/epub/ui/utils/UsbUtils$HiddenLocalDeliverablesWithRemovedContentListener;-><init>()V

    .line 243
    invoke-static {v0}, Lde/telekom/epub/business/ContentFacade;->handleDeliverablesWithRemovedContent(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    :cond_4
    :goto_1
    return-void
.end method

.method private updateSdcardInformationArea()V
    .locals 8

    const/4 v0, 0x0

    .line 256
    invoke-static {v0}, Lde/telekom/epub/utils/SDCardChecker;->getSDCardTotalSpace(Z)J

    move-result-wide v1

    .line 257
    invoke-static {v0}, Lde/telekom/epub/utils/SDCardChecker;->getSDCardUsedSpace(Z)J

    move-result-wide v3

    .line 258
    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardStatus:Landroid/widget/TextView;

    const/16 v6, 0x8

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 259
    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardSpaceSum:Landroid/widget/TextView;

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Object;

    .line 260
    invoke-static {v1, v2}, Lde/telekom/epub/utils/Utils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v7, v0

    const v1, 0x7f0e017a

    .line 259
    invoke-virtual {p0, v1, v7}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 261
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardSpaceUsed:Landroid/widget/TextView;

    new-array v2, v6, [Ljava/lang/Object;

    .line 262
    invoke-static {v3, v4}, Lde/telekom/epub/utils/Utils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v0

    const v3, 0x7f0e0492

    .line 261
    invoke-virtual {p0, v3, v2}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 263
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardSpaceFree:Landroid/widget/TextView;

    new-array v2, v6, [Ljava/lang/Object;

    .line 264
    invoke-static {v0}, Lde/telekom/epub/utils/SDCardChecker;->getSDCardAvailableSpace(Z)J

    move-result-wide v3

    invoke-static {v3, v4}, Lde/telekom/epub/utils/Utils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v0

    const v3, 0x7f0e048f

    .line 263
    invoke-virtual {p0, v3, v2}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 265
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mExternalSdcardInfoArea:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method private updateSpacesForSdcardDevice()V
    .locals 6

    .line 380
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f06014f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 381
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060158

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    const v2, 0x7f080247

    .line 382
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 383
    invoke-virtual {v2}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 384
    iget v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iget v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iget v5, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v2, v3, v4, v5, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    const v0, 0x7f08023f

    .line 386
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 387
    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/view/View;->setPadding(IIII)V

    const v0, 0x7f080240

    .line 388
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 389
    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/view/View;->setPadding(IIII)V

    const v0, 0x7f080241

    .line 390
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 391
    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method


# virtual methods
.method addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 753
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 754
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 756
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p1}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method disposeAll()V
    .locals 1

    .line 760
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 761
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    :cond_0
    return-void
.end method

.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f080221

    return v0
.end method

.method public synthetic lambda$executeUpdateCheck$1$DeviceInfoActivity(Lde/telekom/epub/application/ApplicationPreferencesManager$OtaGroup;Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 707
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " error!"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lde/telekom/epub/ui/dialog/TelekomToast;->showToast(Landroid/content/Context;Ljava/lang/String;)Lde/telekom/epub/ui/dialog/TelekomToast;

    return-void
.end method

.method public synthetic lambda$executeUpdateCheck$2$DeviceInfoActivity()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "completed"

    .line 709
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 710
    invoke-static {}, Lde/telekom/epub/business/commands/backend/CommandDownloadSystemUpdate;->setRecovery()V

    .line 711
    invoke-static {p0}, Lde/telekom/epub/ui/utils/UpdateUtils;->reboot(Landroid/app/Activity;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 722
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 723
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_SD_CARD_SLOT_DEVICE()Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->hasExternalSdcardSlot:Z

    if-eqz p1, :cond_0

    .line 725
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->registerExternalStorageListener()V

    :cond_0
    const p1, 0x7f0b005d

    .line 727
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->setContentView(I)V

    .line 728
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->initCommonViews()V

    .line 730
    new-instance p1, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$8;

    invoke-direct {p1, p0, p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$8;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;Lde/telekom/epub/ui/activities/BaseActivity;)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->batteryLevelReceiver:Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;

    .line 737
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 770
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->proxyStorageManager:Lde/telekom/epub/utils/reflection/ProxyStorageManager;

    if-eqz v0, :cond_0

    .line 771
    invoke-virtual {v0}, Lde/telekom/epub/utils/reflection/ProxyStorageManager;->unregisterListener()V

    .line 773
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->batteryLevelReceiver:Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;

    if-eqz v0, :cond_1

    .line 774
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 776
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->disposeAll()V

    .line 777
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onDestroy()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 745
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 746
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->hasExternalSdcardSlot:Z

    if-eqz v0, :cond_0

    .line 747
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->updateExternalStorageArea()V

    :cond_0
    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 1

    const/4 v0, 0x0

    .line 806
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mIsUpdateCheckStarted:Z

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 1

    .line 815
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mIsUpdateCheckStarted:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 816
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->mIsUpdateCheckStarted:Z

    .line 817
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->executeUpdateCheck()V

    :cond_0
    return-void
.end method

.method protected showInfoDialog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 515
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 517
    new-instance v0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;-><init>(Landroid/content/Context;ZI)V

    .line 518
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 519
    invoke-virtual {v0, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setMessage(Ljava/lang/String;)V

    const/high16 p1, 0x41800000    # 16.0f

    .line 520
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setMessageFontSize(F)V

    const/16 p1, 0x11

    .line 521
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setMessageGravity(I)V

    .line 522
    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->showCornerCloseButton(Z)V

    const/4 p1, -0x1

    const p2, 0x7f0e01af

    .line 523
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    new-instance v1, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$4;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V

    invoke-virtual {v0, p1, p2, v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    const/4 p1, -0x3

    .line 529
    new-instance p2, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$5;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$5;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V

    const-string v1, "Supported cyphers"

    invoke-virtual {v0, p1, v1, p2}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 555
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->show()V

    :cond_0
    return-void
.end method
