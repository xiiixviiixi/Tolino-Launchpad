.class public abstract Lde/telekom/epub/ui/activities/BaseActivity;
.super Landroid/app/Activity;
.source "BaseActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/BaseActivity$USBNewReceiver;,
        Lde/telekom/epub/ui/activities/BaseActivity$SynchronizeServiceListener;,
        Lde/telekom/epub/ui/activities/BaseActivity$SuspendReceiver;,
        Lde/telekom/epub/ui/activities/BaseActivity$POSDemoReceiver;,
        Lde/telekom/epub/ui/activities/BaseActivity$ProgressDialogReceiver;,
        Lde/telekom/epub/ui/activities/BaseActivity$ProgressCancelListener;,
        Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;,
        Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;,
        Lde/telekom/epub/ui/activities/BaseActivity$NetworkConnectionCheckTask;,
        Lde/telekom/epub/ui/activities/BaseActivity$FrontLightReceiver;,
        Lde/telekom/epub/ui/activities/BaseActivity$PowerkeyLongpressReceiver;,
        Lde/telekom/epub/ui/activities/BaseActivity$ActivityBroadcastReceiver;,
        Lde/telekom/epub/ui/activities/BaseActivity$StartShopAction;,
        Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final INTERVAL_TO_TRY_WIFI_CONNECT:J = 0x7530L

.field private static final INTERVAL_UPDATE_TIMESTAMP_ALERT_AVAILABLE_MANDATORY:J = 0x927c0L

.field private static final INTERVAL_UPDATE_TIMESTAMP_CHECK:J = 0x36ee80L

.field private static final LOG_TAG_PARENT:Ljava/lang/String;

.field private static mOptionalUpdateListener:Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private activityBroadcastReceiver:Lde/telekom/epub/ui/activities/BaseActivity$ActivityBroadcastReceiver;

.field protected batteryLevelReceiver:Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;

.field private deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

.field private ePubApplication:Lde/telekom/epub/application/EPubApplication;

.field private finishOnCancelProgress:Z

.field private frontlightReceiver:Lde/telekom/epub/ui/activities/BaseActivity$FrontLightReceiver;

.field private isActivityBroadcastReceiverRegistered:Z

.field private isBatteryLevelReceiverRegistered:Z

.field private isFrontlightReceiverRegistered:Z

.field private isHomeButtonDisable:Z

.field private isPOSDemoReceiverRegistered:Z

.field private isPowerkeyLongpressReceiverRegistered:Z

.field private isProgressDialogReceiverRegistered:Z

.field private isProgressDialogShowing:Z

.field private isScreenRefreshReceiverRegistered:Z

.field private isSuspendReceiverRegistered:Z

.field protected isTap2FlipEnabled:Z

.field private isUsbReceiverRegistered:Z

.field private lastTapTimestamp:J

.field private mExceptionDialogButtonListener:Landroid/content/DialogInterface$OnClickListener;

.field private mExceptionExistsButNotShowingYet:Z

.field private mExceptionThatIsNotShow:Ljava/lang/Throwable;

.field private final makeScreenShotOnHome:Z

.field private message:Ljava/lang/String;

.field private posDemoReceiver:Lde/telekom/epub/ui/activities/BaseActivity$POSDemoReceiver;

.field private powerkeyLongpressReceiver:Lde/telekom/epub/ui/activities/BaseActivity$PowerkeyLongpressReceiver;

.field private progressConfig:I

.field public progressDialog:Landroid/app/Dialog;

.field private progressDialogReceiver:Lde/telekom/epub/ui/activities/BaseActivity$ProgressDialogReceiver;

.field protected rootView:Landroid/view/View;

.field private screenRefreshReceiver:Landroid/content/BroadcastReceiver;

.field private showMandataryUpdateDisabeld:Z

.field public showProgressDialogDelay:I

.field private showProgressText:Z

.field private stopWalledGardenCheck:Z

.field private suspendReceiver:Lde/telekom/epub/ui/activities/BaseActivity$SuspendReceiver;

.field private titleView:Ljava/lang/String;

.field private toggleLightToast:Lde/telekom/epub/ui/lightSettings/ToggleLightToast;

.field private usbReceiver:Lde/telekom/epub/ui/activities/BaseActivity$USBNewReceiver;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 451
    const-class v0, Lde/telekom/epub/ui/activities/BaseActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG_PARENT:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 111
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 454
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isBatteryLevelReceiverRegistered:Z

    .line 456
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isActivityBroadcastReceiverRegistered:Z

    .line 458
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isProgressDialogReceiverRegistered:Z

    .line 460
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isFrontlightReceiverRegistered:Z

    .line 462
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isPowerkeyLongpressReceiverRegistered:Z

    .line 464
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isPOSDemoReceiverRegistered:Z

    .line 466
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isSuspendReceiverRegistered:Z

    .line 468
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isUsbReceiverRegistered:Z

    .line 470
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isScreenRefreshReceiverRegistered:Z

    const/4 v1, 0x0

    .line 471
    iput-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 472
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isHomeButtonDisable:Z

    const/4 v2, -0x1

    .line 473
    iput v2, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressConfig:I

    .line 474
    iput-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressDialog:Landroid/app/Dialog;

    .line 475
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->finishOnCancelProgress:Z

    const/16 v2, 0x3e8

    .line 478
    iput v2, p0, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressDialogDelay:I

    .line 479
    iput-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->rootView:Landroid/view/View;

    .line 481
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->showMandataryUpdateDisabeld:Z

    .line 482
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->makeScreenShotOnHome:Z

    .line 483
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->mExceptionExistsButNotShowingYet:Z

    .line 484
    iput-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->mExceptionThatIsNotShow:Ljava/lang/Throwable;

    .line 485
    iput-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->mExceptionDialogButtonListener:Landroid/content/DialogInterface$OnClickListener;

    .line 486
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isProgressDialogShowing:Z

    .line 487
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isTap2FlipEnabled:Z

    .line 490
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/BaseActivity;)Ljava/lang/String;
    .locals 0

    .line 111
    iget-object p0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/BaseActivity;)Z
    .locals 0

    .line 111
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->finishOnCancelProgress:Z

    return p0
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/activities/BaseActivity;)Z
    .locals 0

    .line 111
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->stopWalledGardenCheck:Z

    return p0
.end method

.method static synthetic access$1302(Lde/telekom/epub/ui/activities/BaseActivity;Z)Z
    .locals 0

    .line 111
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->stopWalledGardenCheck:Z

    return p1
.end method

.method private deregisterBroadcastReceiver()V
    .locals 2

    .line 942
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isActivityBroadcastReceiverRegistered:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 943
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isActivityBroadcastReceiverRegistered:Z

    .line 944
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->activityBroadcastReceiver:Lde/telekom/epub/ui/activities/BaseActivity$ActivityBroadcastReceiver;

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 946
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isScreenRefreshReceiverRegistered:Z

    if-eqz v0, :cond_1

    .line 947
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isScreenRefreshReceiverRegistered:Z

    .line 948
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->screenRefreshReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 950
    :cond_1
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isProgressDialogReceiverRegistered:Z

    if-eqz v0, :cond_2

    .line 951
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isProgressDialogReceiverRegistered:Z

    .line 952
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressDialogReceiver:Lde/telekom/epub/ui/activities/BaseActivity$ProgressDialogReceiver;

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 954
    :cond_2
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isFrontlightReceiverRegistered:Z

    if-eqz v0, :cond_3

    .line 955
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isFrontlightReceiverRegistered:Z

    .line 956
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->frontlightReceiver:Lde/telekom/epub/ui/activities/BaseActivity$FrontLightReceiver;

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 958
    :cond_3
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isPowerkeyLongpressReceiverRegistered:Z

    if-eqz v0, :cond_4

    .line 959
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isPowerkeyLongpressReceiverRegistered:Z

    .line 960
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->powerkeyLongpressReceiver:Lde/telekom/epub/ui/activities/BaseActivity$PowerkeyLongpressReceiver;

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 962
    :cond_4
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isPOSDemoReceiverRegistered:Z

    if-eqz v0, :cond_5

    .line 963
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isPOSDemoReceiverRegistered:Z

    .line 964
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->posDemoReceiver:Lde/telekom/epub/ui/activities/BaseActivity$POSDemoReceiver;

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 966
    :cond_5
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isUsbReceiverRegistered:Z

    if-eqz v0, :cond_6

    .line 967
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isUsbReceiverRegistered:Z

    .line 968
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->usbReceiver:Lde/telekom/epub/ui/activities/BaseActivity$USBNewReceiver;

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 970
    :cond_6
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isSuspendReceiverRegistered:Z

    if-eqz v0, :cond_7

    .line 971
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isSuspendReceiverRegistered:Z

    .line 972
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->suspendReceiver:Lde/telekom/epub/ui/activities/BaseActivity$SuspendReceiver;

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 974
    :cond_7
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isBatteryLevelReceiverRegistered:Z

    if-eqz v0, :cond_8

    .line 975
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isBatteryLevelReceiverRegistered:Z

    .line 976
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->batteryLevelReceiver:Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_8
    return-void
.end method

.method private finishScreen()V
    .locals 1

    .line 701
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isProgressDialogShowing:Z

    if-eqz v0, :cond_0

    .line 702
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->hideProgressDialog()V

    :cond_0
    return-void
.end method

.method protected static getOptionalUpdateListener()Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;
    .locals 1

    .line 439
    sget-object v0, Lde/telekom/epub/ui/activities/BaseActivity;->mOptionalUpdateListener:Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;

    return-object v0
.end method

.method private isProgressDialogId(I)Z
    .locals 1

    const/high16 v0, 0x10000

    if-eq p1, v0, :cond_0

    const/high16 v0, 0x20000

    if-eq p1, v0, :cond_0

    const/high16 v0, 0x30000

    if-eq p1, v0, :cond_0

    const/high16 v0, 0x40000

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    :goto_0
    return p1
.end method

.method public static isSampleUploadable(Lde/telekom/epub/business/beans/BeanDeliverable;)Z
    .locals 2

    if-eqz p0, :cond_1

    .line 1901
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentPreview()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    if-ne v0, v1, :cond_1

    .line 1902
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isInCloud()Z

    move-result p0

    if-nez p0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$showUiErrorDialog$0(Ljava/lang/Throwable;Landroid/app/Activity;)V
    .locals 1

    const/4 v0, 0x0

    .line 1907
    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method static synthetic lambda$showUiTooBigForUploadInformation$4(Landroid/app/Activity;)V
    .locals 11

    const v0, 0x7f0e01b6

    .line 1926
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f0e0472

    .line 1927
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v1, p0

    .line 1926
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p0

    .line 1928
    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method static synthetic lambda$startBaseUpload$5(Landroid/app/Activity;Lde/telekom/epub/business/TransferHandle;)V
    .locals 0

    .line 1943
    invoke-static {p0, p1}, Lde/telekom/epub/ui/utils/TransferUI;->showDialog(Landroid/content/Context;Lde/telekom/epub/business/TransferHandle;)Lio/reactivex/rxjava3/disposables/Disposable;

    return-void
.end method

.method static synthetic lambda$startDeliverableUpload$1(Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p0, 0x1

    .line 1912
    invoke-static {p0, p0}, Lde/telekom/epub/business/rxnet/RxManager;->invokeAuth(ZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$startDeliverableUpload$2(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/Boolean;)Lio/reactivex/rxjava3/core/ObservableSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1913
    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->startBaseUpload(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$startDeliverableUpload$3(Landroid/app/Activity;Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1915
    invoke-static {p1}, Ltimber/log/Timber;->d(Ljava/lang/Throwable;)V

    .line 1916
    instance-of v0, p1, Lde/telekom/epub/business/TransferAborted;

    if-nez v0, :cond_0

    .line 1917
    invoke-static {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->showUiErrorDialog(Landroid/app/Activity;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public static portraitRotationListener(Landroid/app/Activity;)V
    .locals 4

    .line 1082
    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasAutoRotate()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1083
    invoke-static {p0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/BaseActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/BaseActivity$2;-><init>(Landroid/app/Activity;)V

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lde/telekom/epub/rotation/SensorOrientationManager;->startSensorManager(Lde/telekom/epub/rotation/SensorOrientationManager$SensorOrientationChanged;ZZ)V

    .line 1123
    invoke-static {p0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getLastUsedSystemScreenOrientation()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setRequestedOrientation(I)V

    :cond_0
    return-void
.end method

.method private registerActivityBroadcastReceiver()V
    .locals 2

    .line 1199
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->activityBroadcastReceiver:Lde/telekom/epub/ui/activities/BaseActivity$ActivityBroadcastReceiver;

    if-nez v0, :cond_0

    .line 1200
    new-instance v0, Lde/telekom/epub/ui/activities/BaseActivity$ActivityBroadcastReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/BaseActivity$ActivityBroadcastReceiver;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/activities/BaseActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->activityBroadcastReceiver:Lde/telekom/epub/ui/activities/BaseActivity$ActivityBroadcastReceiver;

    .line 1202
    :cond_0
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "de.telekom.epub.intent.BROADCAST_ACTION_DATA_CHANGE"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 1203
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->activityBroadcastReceiver:Lde/telekom/epub/ui/activities/BaseActivity$ActivityBroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const/4 v0, 0x1

    .line 1204
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isActivityBroadcastReceiverRegistered:Z

    return-void
.end method

.method private registerBatteryLevelReceiver()V
    .locals 2

    .line 1184
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->batteryLevelReceiver:Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;

    if-nez v0, :cond_0

    .line 1185
    new-instance v0, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->batteryLevelReceiver:Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;

    .line 1187
    :cond_0
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    .line 1188
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.epub_usb_device_connection"

    .line 1189
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.epub_usb_device_disconnection"

    .line 1190
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.epub_begin_send_object"

    .line 1191
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.epub_end_send_object"

    .line 1192
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1193
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->batteryLevelReceiver:Lde/telekom/epub/ui/utils/UsbUtils$UsbReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const/4 v0, 0x1

    .line 1194
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isBatteryLevelReceiverRegistered:Z

    return-void
.end method

.method private registerFrontlightReceiver()V
    .locals 2

    .line 1219
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_FRONTLIGHT_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1220
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->frontlightReceiver:Lde/telekom/epub/ui/activities/BaseActivity$FrontLightReceiver;

    if-nez v0, :cond_0

    .line 1221
    new-instance v0, Lde/telekom/epub/ui/activities/BaseActivity$FrontLightReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/BaseActivity$FrontLightReceiver;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/activities/BaseActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->frontlightReceiver:Lde/telekom/epub/ui/activities/BaseActivity$FrontLightReceiver;

    .line 1223
    :cond_0
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.FL_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 1224
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->frontlightReceiver:Lde/telekom/epub/ui/activities/BaseActivity$FrontLightReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const/4 v0, 0x1

    .line 1225
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isFrontlightReceiverRegistered:Z

    :cond_1
    return-void
.end method

.method private registerPosDemoReceiver()V
    .locals 2

    .line 1241
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->posDemoReceiver:Lde/telekom/epub/ui/activities/BaseActivity$POSDemoReceiver;

    if-nez v0, :cond_0

    .line 1242
    new-instance v0, Lde/telekom/epub/ui/activities/BaseActivity$POSDemoReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/BaseActivity$POSDemoReceiver;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/activities/BaseActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->posDemoReceiver:Lde/telekom/epub/ui/activities/BaseActivity$POSDemoReceiver;

    .line 1244
    :cond_0
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.epub_posdemo_after_useractivity"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 1245
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->posDemoReceiver:Lde/telekom/epub/ui/activities/BaseActivity$POSDemoReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const/4 v0, 0x1

    .line 1246
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isPOSDemoReceiverRegistered:Z

    return-void
.end method

.method private registerPowerkeyLongpressReceiver()V
    .locals 2

    .line 1231
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->powerkeyLongpressReceiver:Lde/telekom/epub/ui/activities/BaseActivity$PowerkeyLongpressReceiver;

    if-nez v0, :cond_0

    .line 1232
    new-instance v0, Lde/telekom/epub/ui/activities/BaseActivity$PowerkeyLongpressReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/BaseActivity$PowerkeyLongpressReceiver;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/activities/BaseActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->powerkeyLongpressReceiver:Lde/telekom/epub/ui/activities/BaseActivity$PowerkeyLongpressReceiver;

    .line 1234
    :cond_0
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.POWERKEY_LONGPRESS"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 1235
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->powerkeyLongpressReceiver:Lde/telekom/epub/ui/activities/BaseActivity$PowerkeyLongpressReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const/4 v0, 0x1

    .line 1236
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isPowerkeyLongpressReceiverRegistered:Z

    return-void
.end method

.method private registerProgressDialogReceiver()V
    .locals 2

    .line 1209
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressDialogReceiver:Lde/telekom/epub/ui/activities/BaseActivity$ProgressDialogReceiver;

    if-nez v0, :cond_0

    .line 1210
    new-instance v0, Lde/telekom/epub/ui/activities/BaseActivity$ProgressDialogReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/BaseActivity$ProgressDialogReceiver;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/activities/BaseActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressDialogReceiver:Lde/telekom/epub/ui/activities/BaseActivity$ProgressDialogReceiver;

    .line 1212
    :cond_0
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "de.telekom.epub.intent.BROADCAST_ACTION_PROGRESS_DIALOG"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 1213
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressDialogReceiver:Lde/telekom/epub/ui/activities/BaseActivity$ProgressDialogReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const/4 v0, 0x1

    .line 1214
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isProgressDialogReceiverRegistered:Z

    return-void
.end method

.method private registerScreenRefreshReceiver()V
    .locals 2

    .line 1167
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->screenRefreshReceiver:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_0

    .line 1168
    invoke-static {p0}, Lde/telekom/epub/utils/ScreenHelper;->getScreenRefreshReceiver(Landroid/app/Activity;)Landroid/content/BroadcastReceiver;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->screenRefreshReceiver:Landroid/content/BroadcastReceiver;

    .line 1172
    :cond_0
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.SCREEN_OFF"

    .line 1173
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.EINK_REFRESH"

    .line 1174
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "de.telekom.epub.action.OVERLAY_ATTACHED"

    .line 1175
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "de.telekom.epub.action.OVERLAY_DETACHED"

    .line 1176
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.epub_refresh_after_useractivity"

    .line 1177
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1178
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->screenRefreshReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const/4 v0, 0x1

    .line 1179
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isScreenRefreshReceiverRegistered:Z

    return-void
.end method

.method private registerSuspendReceiver()V
    .locals 2

    .line 1263
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1264
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->suspendReceiver:Lde/telekom/epub/ui/activities/BaseActivity$SuspendReceiver;

    if-nez v0, :cond_0

    .line 1265
    new-instance v0, Lde/telekom/epub/ui/activities/BaseActivity$SuspendReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/BaseActivity$SuspendReceiver;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/activities/BaseActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->suspendReceiver:Lde/telekom/epub/ui/activities/BaseActivity$SuspendReceiver;

    .line 1267
    :cond_0
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "epub.2stepssuspend.enable"

    .line 1268
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "epub.2stepssuspend.disable"

    .line 1269
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "epub.2stepssuspend.wakelock.acquire"

    .line 1270
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "epub.2stepssuspend.wakelock.release"

    .line 1271
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1272
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->suspendReceiver:Lde/telekom/epub/ui/activities/BaseActivity$SuspendReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const/4 v0, 0x1

    .line 1273
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isSuspendReceiverRegistered:Z

    :cond_1
    return-void
.end method

.method private registerUsbReceiver()V
    .locals 2

    .line 1251
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->usbReceiver:Lde/telekom/epub/ui/activities/BaseActivity$USBNewReceiver;

    if-nez v0, :cond_0

    .line 1252
    new-instance v0, Lde/telekom/epub/ui/activities/BaseActivity$USBNewReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/BaseActivity$USBNewReceiver;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/activities/BaseActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->usbReceiver:Lde/telekom/epub/ui/activities/BaseActivity$USBNewReceiver;

    .line 1254
    :cond_0
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.hardware.usb.action.USB_DEVICE_DETACHED"

    .line 1255
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.hardware.usb.action.USB_DEVICE_ATTACHED"

    .line 1256
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1257
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->usbReceiver:Lde/telekom/epub/ui/activities/BaseActivity$USBNewReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const/4 v0, 0x1

    .line 1258
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isUsbReceiverRegistered:Z

    return-void
.end method

.method protected static resetOptionalUpdateListener()V
    .locals 1

    const/4 v0, 0x0

    .line 444
    sput-object v0, Lde/telekom/epub/ui/activities/BaseActivity;->mOptionalUpdateListener:Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;

    return-void
.end method

.method public static showUiErrorDialog(Landroid/app/Activity;Ljava/lang/Throwable;)V
    .locals 1

    .line 1906
    new-instance v0, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$T2eIT65T9XdI4sWJnSPKZXlCnvM;

    invoke-direct {v0, p1, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$T2eIT65T9XdI4sWJnSPKZXlCnvM;-><init>(Ljava/lang/Throwable;Landroid/app/Activity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static showUiTooBigForUploadInformation(Landroid/app/Activity;)V
    .locals 1

    .line 1925
    new-instance v0, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$LTNVHGAP0Fy1ZIB9R65qMca3dnM;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$LTNVHGAP0Fy1ZIB9R65qMca3dnM;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private showUpdateScreenIfMandatory()Z
    .locals 2

    .line 1604
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    .line 1605
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefUpdateType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->showMandataryUpdateDisabeld:Z

    if-nez v0, :cond_0

    .line 1607
    invoke-static {p0}, Lde/telekom/epub/ui/utils/UpdateUtils;->showUpadteScreen(Landroid/app/Activity;)Z

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private static startBaseUpload(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)Lio/reactivex/rxjava3/core/Observable;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ")",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Lde/telekom/epub/business/DeliverableTransferProgress;",
            ">;"
        }
    .end annotation

    .line 1933
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1934
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x1f400000

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    .line 1936
    invoke-static {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->showUiTooBigForUploadInformation(Landroid/app/Activity;)V

    .line 1937
    invoke-static {}, Lio/reactivex/rxjava3/core/Observable;->empty()Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0

    .line 1939
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    iget-object v0, v0, Lde/telekom/epub/application/EPubApplication;->deliverableTransferManager:Lde/telekom/epub/business/DeliverableTransferManager;

    const/4 v1, 0x1

    .line 1940
    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/business/DeliverableTransferManager;->addUpload(Lde/telekom/epub/business/beans/BeanDeliverable;Z)Lde/telekom/epub/business/TransferHandle;

    move-result-object p1

    .line 1942
    new-instance v0, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$GW3M4Msou5vXPs7_wJnjUIPpl4U;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$GW3M4Msou5vXPs7_wJnjUIPpl4U;-><init>(Landroid/app/Activity;Lde/telekom/epub/business/TransferHandle;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1945
    invoke-virtual {p1}, Lde/telekom/epub/business/TransferHandle;->getSubject()Lio/reactivex/rxjava3/subjects/ReplaySubject;

    move-result-object p0

    return-object p0
.end method

.method public static startDeliverableUpload(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)Lio/reactivex/rxjava3/core/Observable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ")",
            "Lio/reactivex/rxjava3/core/Observable<",
            "Lde/telekom/epub/business/DeliverableTransferProgress;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 1911
    invoke-static {p0, v0, v1, v0}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->hasConnection(Landroid/app/Activity;ZZZ)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$VUlW_f2k-onmkGfBI_U3n5jBspc;->INSTANCE:Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$VUlW_f2k-onmkGfBI_U3n5jBspc;

    .line 1912
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->concatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$G_OOm3PfcL5Df-xptTRCZADzpwU;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$G_OOm3PfcL5Df-xptTRCZADzpwU;-><init>(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 1913
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->flatMap(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$quy0wLeZjvL__zBzI3hVQE5gyxc;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$BaseActivity$quy0wLeZjvL__zBzI3hVQE5gyxc;-><init>(Landroid/app/Activity;)V

    .line 1914
    invoke-virtual {p1, v0}, Lio/reactivex/rxjava3/core/Observable;->doOnError(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    .line 1920
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    .line 1921
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected alertOptionalUpdateIfAvailable(Z)Z
    .locals 1

    const/4 v0, 0x0

    .line 502
    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->alertOptionalUpdateIfAvailable(ZLde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)Z

    move-result p1

    return p1
.end method

.method protected alertOptionalUpdateIfAvailable(ZLde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)Z
    .locals 2

    .line 514
    sput-object p2, Lde/telekom/epub/ui/activities/BaseActivity;->mOptionalUpdateListener:Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;

    .line 515
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p2

    .line 516
    invoke-virtual {p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefUpdateType()I

    move-result p2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p2, v1, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    if-eqz p2, :cond_2

    .line 519
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->updateTimestampCheck(Z)Z

    move-result p2

    if-nez p2, :cond_1

    if-nez p1, :cond_2

    .line 520
    :cond_1
    invoke-static {p0}, Lde/telekom/epub/ui/utils/UpdateUtils;->showUpadteScreen(Landroid/app/Activity;)Z

    move-result p1

    return p1

    :cond_2
    return v0
.end method

.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    .line 783
    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method protected checkDictionaryUpdate(ZZ)V
    .locals 1

    .line 528
    new-instance v0, Lde/telekom/epub/ui/activities/BaseActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/BaseActivity$1;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;)V

    invoke-static {v0, p1, p2}, Lde/telekom/epub/business/DataFacade;->updateDictionariesCheck(Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck$DictionaryUpdateCheckListener;ZZ)V

    return-void
.end method

.method protected checkNetworkConnectionAsync(ZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;Z)V
    .locals 1

    .line 567
    new-instance v0, Lde/telekom/epub/ui/activities/BaseActivity$NetworkConnectionCheckTask;

    invoke-direct {v0, p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/BaseActivity$NetworkConnectionCheckTask;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;ZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;Z)V

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Void;

    const/4 p2, 0x0

    .line 569
    check-cast p2, Ljava/lang/Void;

    const/4 p3, 0x0

    aput-object p2, p1, p3

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/BaseActivity$NetworkConnectionCheckTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public connectToWifiIfUserHasNotDisableWifi(ZZZLde/telekom/epub/business/listener/BusinessServiceListener;)V
    .locals 3

    .line 575
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 576
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "connectToWifiIfUserHasNotDisabledWifi("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 579
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsWifiActive()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 580
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isWifiConnected()Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x1

    if-eqz p3, :cond_1

    .line 582
    iget-object p3, p0, Lde/telekom/epub/ui/activities/BaseActivity;->ePubApplication:Lde/telekom/epub/application/EPubApplication;

    invoke-static {p3, v0, p1, p2}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->getInstance(Lde/telekom/epub/application/EPubApplication;ZZZ)Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 584
    invoke-virtual {p1, p4}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->addListener(Lde/telekom/epub/business/listener/BusinessServiceListener;)V

    goto :goto_0

    .line 587
    :cond_1
    invoke-static {p0, v0, p1, p2}, Lde/telekom/epub/utils/wifi/WifiReceiver;->getInstance(Lde/telekom/epub/ui/activities/BaseActivity;ZZZ)Lde/telekom/epub/utils/wifi/WifiReceiver;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 589
    invoke-virtual {p1, p4}, Lde/telekom/epub/utils/wifi/WifiReceiver;->addListener(Lde/telekom/epub/business/listener/BusinessServiceListener;)V

    goto :goto_0

    :cond_2
    const/4 p3, 0x0

    .line 594
    invoke-static {}, Lde/telekom/epub/business/hotspot/HotSpot;->getInstance()Lde/telekom/epub/business/hotspot/HotSpot;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/hotspot/HotSpot;->isJoinedNetworkAHotspot()Z

    move-result v0

    if-eqz v0, :cond_4

    if-nez p1, :cond_3

    .line 596
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->leaveNetwork()V

    .line 597
    new-instance p3, Lde/telekom/epub/business/exceptions/network/HotSpotNotAllowedException;

    invoke-direct {p3}, Lde/telekom/epub/business/exceptions/network/HotSpotNotAllowedException;-><init>()V

    :cond_3
    if-eqz p2, :cond_4

    .line 600
    invoke-static {}, Lde/telekom/epub/business/hotspot/HotSpot;->getInstance()Lde/telekom/epub/business/hotspot/HotSpot;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/business/hotspot/HotSpot;->login()Z

    move-result p1

    if-nez p1, :cond_4

    .line 601
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->leaveNetwork()V

    .line 602
    new-instance p3, Lde/telekom/epub/business/exceptions/network/HotSpotLoginNotSuccessfulException;

    invoke-direct {p3}, Lde/telekom/epub/business/exceptions/network/HotSpotLoginNotSuccessfulException;-><init>()V

    :cond_4
    if-nez p3, :cond_5

    .line 607
    invoke-interface {p4}, Lde/telekom/epub/business/listener/BusinessServiceListener;->onCallFinished()V

    goto :goto_0

    .line 609
    :cond_5
    invoke-interface {p4, p3}, Lde/telekom/epub/business/listener/BusinessServiceListener;->onCallFailed(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 613
    :cond_6
    new-instance p1, Lde/telekom/epub/business/exceptions/network/WifiIsOffException;

    invoke-direct {p1}, Lde/telekom/epub/business/exceptions/network/WifiIsOffException;-><init>()V

    invoke-interface {p4, p1}, Lde/telekom/epub/business/listener/BusinessServiceListener;->onCallFailed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_0
    return-void
.end method

.method public disableHomeButton()V
    .locals 1

    const/4 v0, 0x1

    .line 619
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isHomeButtonDisable:Z

    const/4 v0, 0x0

    .line 620
    invoke-static {p0, v0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setHomeKeyState(Landroid/content/Context;I)V

    return-void
.end method

.method protected disableShowMandataryUpdate()V
    .locals 1

    const/4 v0, 0x1

    .line 625
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->showMandataryUpdateDisabeld:Z

    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 7

    .line 639
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    # Let the custom Notes page consume Back before the stock home action.
    # Reflection avoids a new method reference in the full classes.dex.
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I
    move-result v2
    const/4 v3, 0x1
    if-ne v2, v3, :notes_back_skip
    :try_start_notes
    const-string v2, "de.telekom.epub.ui.activities.NotesPage"
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v2
    const-string v3, "handleBack"
    const/4 v5, 0x0
    new-array v4, v5, [Ljava/lang/Class;
    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
    const/4 v3, 0x0
    new-array v4, v3, [Ljava/lang/Object;
    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Boolean;
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v2
    if-eqz v2, :notes_back_skip
    const/4 v0, 0x1
    return v0
    :try_end_notes
    .catch Ljava/lang/Throwable; {:try_start_notes .. :try_end_notes} :notes_back_skip

    :notes_back_skip
    .line 640
    sget-boolean v1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v1, :cond_0

    .line 641
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dispatchKeyEvent  event = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 643
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasPagingHardwareButtons()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 644
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v1

    invoke-virtual {v1, p1, p0}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->onKeyEvent(Landroid/view/KeyEvent;Landroid/app/Activity;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v2

    :cond_1
    const/4 v1, 0x3

    if-ne v0, v1, :cond_4

    .line 649
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_2

    .line 650
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[test] catch  event!! return true! mHomeButtonDisabled = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->isHomeButtonDisabled()Z

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " action "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 651
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 650
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 653
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->isHomeButtonDisabled()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v2, :cond_3

    .line 654
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->startHomeScreen()V

    :cond_3
    return v2

    .line 659
    :cond_4
    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isTap2FlipEnabled:Z

    if-eqz v1, :cond_7

    const/4 v1, 0x0

    const/16 v3, 0xc3

    if-ne v0, v3, :cond_5

    .line 662
    new-instance v1, Landroid/content/Intent;

    const-string v0, "de.telekom.epub.action.PAGETURN_FORWARD"

    invoke-direct {v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    const/16 v3, 0xc4

    if-ne v0, v3, :cond_6

    .line 664
    new-instance v1, Landroid/content/Intent;

    const-string v0, "de.telekom.epub.action.PAGETURN_BACKWARD"

    invoke-direct {v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 666
    :cond_6
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    if-eqz v1, :cond_7

    .line 667
    iget-wide v5, p0, Lde/telekom/epub/ui/activities/BaseActivity;->lastTapTimestamp:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x44c

    cmp-long v0, v3, v5

    if-lez v0, :cond_7

    .line 668
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->sendBroadcast(Landroid/content/Intent;)V

    .line 669
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->lastTapTimestamp:J

    return v2

    .line 673
    :cond_7
    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->detectLightGesture(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 674
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isClickBotDialogEnabled()Z

    move-result p1

    if-eqz p1, :cond_8

    .line 675
    new-instance p1, Lde/telekom/epub/debug/ClickBotDialog;

    invoke-direct {p1, p0}, Lde/telekom/epub/debug/ClickBotDialog;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Lde/telekom/epub/debug/ClickBotDialog;->show()V

    goto :goto_1

    .line 677
    :cond_8
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lde/telekom/epub/ui/lightSettings/LightSettingsMenuActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->startActivity(Landroid/content/Intent;)V

    :goto_1
    return v2

    .line 681
    :cond_9
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected enableHomeButton()V
    .locals 2

    const/4 v0, 0x0

    .line 685
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isHomeButtonDisable:Z

    .line 686
    invoke-static {}, Lde/telekom/epub/application/Globals;->noHomeButtonDevice()Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    .line 687
    invoke-static {v1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setHomeGestureState(I)V

    goto :goto_0

    .line 689
    :cond_0
    invoke-static {p0, v1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setHomeKeyState(Landroid/content/Context;I)V

    :goto_0
    return-void
.end method

.method protected forceCtmReInitialization()V
    .locals 2

    .line 1985
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_CTM_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsAutoColor()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1986
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefCTMDay(I)V

    :cond_0
    return-void
.end method

.method protected abstract getRootViewId()I
.end method

.method public hideProgressDialog()V
    .locals 3

    .line 715
    :try_start_0
    iget v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressConfig:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->removeDialog(I)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 717
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result v1

    if-ltz v1, :cond_0

    .line 718
    sget-object v1, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG_PARENT:Ljava/lang/String;

    const-string v2, "Error dissmisisng Dialog: now show ?\n"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 720
    :cond_0
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 722
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressDialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 723
    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 724
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 726
    :cond_1
    iput-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressDialog:Landroid/app/Dialog;

    :cond_2
    const/4 v0, -0x1

    .line 728
    iput v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressConfig:I

    .line 729
    iput-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 730
    iput-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->titleView:Ljava/lang/String;

    .line 731
    iput-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->message:Ljava/lang/String;

    const/16 v0, 0x3e8

    .line 732
    iput v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressDialogDelay:I

    return-void
.end method

.method protected isHomeButtonDisabled()Z
    .locals 1

    .line 736
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isHomeButtonDisable:Z

    if-nez v0, :cond_0

    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0
.end method

.method protected isLandscapeMode()Z
    .locals 2

    .line 496
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 759
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 760
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 761
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onActivityResult("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v0, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/16 p3, 0xa

    if-ne p1, p3, :cond_4

    const/4 p1, -0x1

    if-ne p2, p1, :cond_2

    .line 765
    sget-boolean p1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p1, :cond_1

    .line 766
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG:Ljava/lang/String;

    const-string p2, "onActivityResult for INTERNET_CONNECTION_REQUIERED_REQUEST_CODE with RESULT_OK"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 768
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onWifiRequestSuccessful()V

    goto :goto_0

    :cond_2
    if-nez p2, :cond_4

    .line 770
    sget-boolean p1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p1, :cond_3

    .line 771
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG:Ljava/lang/String;

    const-string p2, "onActivityResult for INTERNET_CONNECTION_REQUIERED_REQUEST_CODE with RESULT_CANCELED"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 774
    :cond_3
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onWifiRequestCanceled()V

    :cond_4
    :goto_0
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    .line 695
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 696
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onConfigurationChanged("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    # Legacy fullscreen: FLAG_FULLSCREEN before super
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    const/16 v1, 0x400
    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    # Keep the launcher header and bottom nav on the menu sub pages
    # (settings / my account / information). No-op for every other activity.
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ChromePage;->attachDeferred(Landroid/app/Activity;)V

    .line 803
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 804
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->getApplication()Landroid/app/Application;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/application/EPubApplication;

    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->ePubApplication:Lde/telekom/epub/application/EPubApplication;

    .line 805
    sget-boolean p1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    new-array p1, v1, [Ljava/lang/Object;

    .line 806
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG:Ljava/lang/String;

    aput-object v2, p1, v0

    const-string v2, "onCreate from Activity: %s"

    invoke-static {v2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array p1, v1, [Ljava/lang/Object;

    .line 817
    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    aput-object v2, p1, v0

    const-string v2, "Build.MODEL=%s"

    invoke-static {v2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 819
    sget-boolean p1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->enableViewServer:Z

    if-eqz p1, :cond_0

    .line 820
    invoke-static {p0}, Lcom/android/debug/hv/ViewServer;->get(Landroid/content/Context;)Lcom/android/debug/hv/ViewServer;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/debug/hv/ViewServer;->addWindow(Landroid/app/Activity;)V

    .line 823
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_GSENSOR_DEVICE()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsTap2FlipEnabled()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    :cond_1
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isTap2FlipEnabled:Z

    return-void
.end method

.method protected onCreateDialog(ILandroid/os/Bundle;)Landroid/app/Dialog;
    .locals 12

    const/high16 v0, 0x10000

    const/4 v1, 0x0

    if-eq p1, v0, :cond_6

    const/high16 v0, 0x20000

    if-eq p1, v0, :cond_5

    const/high16 v0, 0x30000

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq p1, v0, :cond_3

    const/high16 v0, 0x40000

    if-eq p1, v0, :cond_1

    const/high16 v0, 0x50000

    if-eq p1, v0, :cond_0

    .line 865
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onCreateDialog(ILandroid/os/Bundle;)Landroid/app/Dialog;

    move-result-object p1

    return-object p1

    .line 858
    :cond_0
    iget-object v5, p0, Lde/telekom/epub/ui/activities/BaseActivity;->titleView:Ljava/lang/String;

    iget-object v6, p0, Lde/telekom/epub/ui/activities/BaseActivity;->message:Ljava/lang/String;

    const/4 v7, 0x1

    const/4 v8, 0x0

    new-instance v9, Lde/telekom/epub/ui/activities/BaseActivity$ProgressCancelListener;

    invoke-direct {v9, p0, v1}, Lde/telekom/epub/ui/activities/BaseActivity$ProgressCancelListener;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/activities/BaseActivity$1;)V

    iget-object v10, p0, Lde/telekom/epub/ui/activities/BaseActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget v11, p0, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressDialogDelay:I

    move-object v4, p0

    invoke-static/range {v4 .. v11}, Lde/telekom/epub/ui/dialog/DialogFactory;->createDefaultProgressDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZLandroid/content/DialogInterface$OnCancelListener;Lde/telekom/epub/business/beans/BeanDeliverable;I)Landroid/app/Dialog;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressDialog:Landroid/app/Dialog;

    .line 860
    check-cast p1, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    invoke-virtual {p1, v3}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setLock(Z)V

    .line 861
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressDialog:Landroid/app/Dialog;

    return-object p1

    .line 850
    :cond_1
    iget-object v5, p0, Lde/telekom/epub/ui/activities/BaseActivity;->titleView:Ljava/lang/String;

    iget-object v6, p0, Lde/telekom/epub/ui/activities/BaseActivity;->message:Ljava/lang/String;

    const/4 v7, 0x0

    const/4 v8, 0x0

    new-instance v9, Lde/telekom/epub/ui/activities/BaseActivity$ProgressCancelListener;

    invoke-direct {v9, p0, v1}, Lde/telekom/epub/ui/activities/BaseActivity$ProgressCancelListener;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/activities/BaseActivity$1;)V

    iget-object v10, p0, Lde/telekom/epub/ui/activities/BaseActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget v11, p0, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressDialogDelay:I

    move-object v4, p0

    invoke-static/range {v4 .. v11}, Lde/telekom/epub/ui/dialog/DialogFactory;->createDefaultProgressDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZLandroid/content/DialogInterface$OnCancelListener;Lde/telekom/epub/business/beans/BeanDeliverable;I)Landroid/app/Dialog;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressDialog:Landroid/app/Dialog;

    .line 852
    iget-boolean p2, p0, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressText:Z

    if-eqz p2, :cond_2

    .line 853
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressText:Z

    .line 854
    check-cast p1, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    invoke-virtual {p1, v2}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->showProgressText(Z)V

    .line 856
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressDialog:Landroid/app/Dialog;

    return-object p1

    .line 842
    :cond_3
    iget-object v5, p0, Lde/telekom/epub/ui/activities/BaseActivity;->titleView:Ljava/lang/String;

    iget-object v6, p0, Lde/telekom/epub/ui/activities/BaseActivity;->message:Ljava/lang/String;

    const/4 v7, 0x0

    const/4 v8, 0x1

    new-instance v9, Lde/telekom/epub/ui/activities/BaseActivity$ProgressCancelListener;

    invoke-direct {v9, p0, v1}, Lde/telekom/epub/ui/activities/BaseActivity$ProgressCancelListener;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/activities/BaseActivity$1;)V

    iget-object v10, p0, Lde/telekom/epub/ui/activities/BaseActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget v11, p0, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressDialogDelay:I

    move-object v4, p0

    invoke-static/range {v4 .. v11}, Lde/telekom/epub/ui/dialog/DialogFactory;->createDefaultProgressDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZLandroid/content/DialogInterface$OnCancelListener;Lde/telekom/epub/business/beans/BeanDeliverable;I)Landroid/app/Dialog;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressDialog:Landroid/app/Dialog;

    .line 844
    iget-boolean p2, p0, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressText:Z

    if-eqz p2, :cond_4

    .line 845
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressText:Z

    .line 846
    check-cast p1, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    invoke-virtual {p1, v2}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->showProgressText(Z)V

    .line 848
    :cond_4
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressDialog:Landroid/app/Dialog;

    return-object p1

    .line 838
    :cond_5
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->titleView:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/BaseActivity;->message:Ljava/lang/String;

    const/4 v3, 0x1

    const/4 v4, 0x0

    new-instance v5, Lde/telekom/epub/ui/activities/BaseActivity$ProgressCancelListener;

    invoke-direct {v5, p0, v1}, Lde/telekom/epub/ui/activities/BaseActivity$ProgressCancelListener;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/activities/BaseActivity$1;)V

    iget-object v6, p0, Lde/telekom/epub/ui/activities/BaseActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget v7, p0, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressDialogDelay:I

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v7}, Lde/telekom/epub/ui/dialog/DialogFactory;->createDefaultProgressDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZLandroid/content/DialogInterface$OnCancelListener;Lde/telekom/epub/business/beans/BeanDeliverable;I)Landroid/app/Dialog;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressDialog:Landroid/app/Dialog;

    return-object p1

    .line 834
    :cond_6
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->titleView:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/BaseActivity;->message:Ljava/lang/String;

    const/4 v3, 0x1

    const/4 v4, 0x1

    new-instance v5, Lde/telekom/epub/ui/activities/BaseActivity$ProgressCancelListener;

    invoke-direct {v5, p0, v1}, Lde/telekom/epub/ui/activities/BaseActivity$ProgressCancelListener;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/activities/BaseActivity$1;)V

    iget-object v6, p0, Lde/telekom/epub/ui/activities/BaseActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget v7, p0, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressDialogDelay:I

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v7}, Lde/telekom/epub/ui/dialog/DialogFactory;->createDefaultProgressDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZLandroid/content/DialogInterface$OnCancelListener;Lde/telekom/epub/business/beans/BeanDeliverable;I)Landroid/app/Dialog;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressDialog:Landroid/app/Dialog;

    return-object p1
.end method

.method protected onDataChanged()V
    .locals 0

    return-void
.end method

.method protected onDestroy()V
    .locals 3

    .line 882
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 883
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDestroy from Activity: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 885
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 886
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->enableViewServer:Z

    if-eqz v0, :cond_1

    .line 887
    invoke-static {p0}, Lcom/android/debug/hv/ViewServer;->get(Landroid/content/Context;)Lcom/android/debug/hv/ViewServer;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/debug/hv/ViewServer;->removeWindow(Landroid/app/Activity;)V

    .line 889
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->toggleLightToast:Lde/telekom/epub/ui/lightSettings/ToggleLightToast;

    if-eqz v0, :cond_2

    .line 890
    invoke-virtual {v0}, Lde/telekom/epub/ui/lightSettings/ToggleLightToast;->cancel()V

    const/4 v0, 0x0

    .line 891
    iput-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->toggleLightToast:Lde/telekom/epub/ui/lightSettings/ToggleLightToast;

    :cond_2
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public onKeyLongPress(ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public onKeyMultiple(IILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p2, 0x4

    if-ne p1, p2, :cond_1

    .line 928
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->disableMandatoryMode()V

    .line 929
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->isHomeButtonDisabled()Z

    move-result p1

    if-nez p1, :cond_1

    .line 930
    sget-boolean p1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p1, :cond_0

    .line 931
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo p2, "start Home from Backbutton"

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 933
    :cond_0
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->disableMandatoryMode()V

    .line 934
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->startHomeScreen()V

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method protected onPause()V
    .locals 3

    .line 986
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 987
    sget-object v0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG_PARENT:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPause from Activity: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 989
    :cond_0
    invoke-static {p0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->pauseSensorManager()V

    .line 990
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->finishScreen()V

    .line 991
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "pre deregisterBroadcastReceiver()"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 992
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->deregisterBroadcastReceiver()V

    .line 993
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "post deregisterBroadcastReceiver()"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 996
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->disableMandatoryMode()V

    .line 997
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onPrepareDialog(ILandroid/app/Dialog;)V
    .locals 1

    .line 1006
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->isProgressDialogId(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1007
    iput-object p2, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressDialog:Landroid/app/Dialog;

    .line 1009
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onPrepareDialog(ILandroid/app/Dialog;)V

    return-void
.end method

.method protected abstract onProgressDialogCancel()V
.end method

.method protected onRestart()V
    .locals 2

    .line 1992
    invoke-super {p0}, Landroid/app/Activity;->onRestart()V

    .line 1993
    sget-boolean v0, Lde/telekom/epub/utils/CTMUtil;->fromUsbScreen:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1994
    sget-boolean v0, Lde/telekom/epub/application/EPubApplication;->isGoingToSleep:Z

    if-eqz v0, :cond_1

    .line 1995
    sput-boolean v1, Lde/telekom/epub/application/EPubApplication;->isGoingToSleep:Z

    .line 1996
    invoke-static {p0}, Lde/telekom/epub/utils/CTMUtil;->enableCTM(Landroid/content/Context;)V

    goto :goto_0

    .line 1999
    :cond_0
    sput-boolean v1, Lde/telekom/epub/utils/CTMUtil;->fromUsbScreen:Z

    :cond_1
    :goto_0
    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Bundle;)V
    .locals 5

    const-string v0, "com.telekom.epub.application.SAVE_INSTANCE_KEY_PROGRESS_CONFIC"

    const/4 v1, -0x1

    .line 1024
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-eq v0, v1, :cond_0

    .line 1026
    iput v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressConfig:I

    :cond_0
    const-string v0, "com.telekom.epub.application.SAVE_INSTANCE_KEY_PROGRESS_PK_DELIVERABLE"

    .line 1028
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    .line 1030
    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 1032
    iput-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    :goto_0
    const-string v0, "com.telekom.epub.application.SAVE_INSTANCE_KEY_PROGRESS_TITLE"

    .line 1034
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1036
    iput-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->titleView:Ljava/lang/String;

    :cond_2
    const-string v0, "com.telekom.epub.application.SAVE_INSTANCE_KEY_PROGRESS_MESSAGE"

    .line 1038
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1040
    iput-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->message:Ljava/lang/String;

    .line 1042
    :cond_3
    invoke-super {p0, p1}, Landroid/app/Activity;->onRestoreInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onResume()V
    .locals 7

    .line 1051
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    # Keep legacy fullscreen after returning from other apps
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    const/16 v1, 0x400
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 1052
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 1053
    sget-object v0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG_PARENT:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onResume from Activity: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "activity"

    .line 1054
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 1055
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 1056
    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 1057
    sget-object v0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG_PARENT:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "memoryInfo.availMem: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, v1, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    const-wide/16 v5, 0x400

    div-long/2addr v3, v5

    div-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " MiB"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1059
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->ePubApplication:Lde/telekom/epub/application/EPubApplication;

    invoke-virtual {v0, p0}, Lde/telekom/epub/application/EPubApplication;->setCurrentActivity(Lde/telekom/epub/ui/activities/BaseActivity;)V

    .line 1060
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->getRootViewId()I

    move-result v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->rootView:Landroid/view/View;

    .line 1062
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "pre registerBroadcastReceiver()"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1063
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->registerBroadcastReceiver()V

    .line 1064
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "post registerBroadcastReceiver()"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1065
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->mExceptionExistsButNotShowingYet:Z

    if-eqz v0, :cond_1

    .line 1066
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->mExceptionThatIsNotShow:Ljava/lang/Throwable;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->mExceptionDialogButtonListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->showExceptionDialog(Ljava/lang/Throwable;Landroid/content/DialogInterface$OnClickListener;)V

    .line 1068
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsLoggedOutDevice()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1069
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->startCleanupProcessForLoggedOutDevice()V

    .line 1071
    :cond_2
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->showUpdateScreenIfMandatory()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1072
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->finish()V

    .line 1074
    :cond_3
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_4

    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->enableViewServer:Z

    if-eqz v0, :cond_4

    .line 1075
    invoke-static {p0}, Lcom/android/debug/hv/ViewServer;->get(Landroid/content/Context;)Lcom/android/debug/hv/ViewServer;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/debug/hv/ViewServer;->setFocusedWindow(Landroid/app/Activity;)V

    :cond_4
    const/4 v0, 0x1

    .line 1077
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->stopWalledGardenCheck:Z

    .line 1078
    invoke-static {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->portraitRotationListener(Landroid/app/Activity;)V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 3

    .line 1133
    iget v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressConfig:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const-string v1, "com.telekom.epub.application.SAVE_INSTANCE_KEY_PROGRESS_CONFIC"

    .line 1134
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1136
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_1

    .line 1137
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v0

    const-string v2, "com.telekom.epub.application.SAVE_INSTANCE_KEY_PROGRESS_PK_DELIVERABLE"

    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 1139
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->titleView:Ljava/lang/String;

    if-eqz v0, :cond_2

    const-string v1, "com.telekom.epub.application.SAVE_INSTANCE_KEY_PROGRESS_TITLE"

    .line 1140
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1142
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->message:Ljava/lang/String;

    if-eqz v0, :cond_3

    const-string v1, "com.telekom.epub.application.SAVE_INSTANCE_KEY_PROGRESS_MESSAGE"

    .line 1143
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1145
    :cond_3
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method protected abstract onWifiRequestCanceled()V
.end method

.method protected abstract onWifiRequestSuccessful()V
.end method

.method protected registerBroadcastReceiver()V
    .locals 1

    .line 1282
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->registerScreenRefreshReceiver()V

    .line 1283
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->registerProgressDialogReceiver()V

    .line 1284
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->registerBatteryLevelReceiver()V

    .line 1285
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->registerActivityBroadcastReceiver()V

    .line 1286
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->registerFrontlightReceiver()V

    .line 1287
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->registerPowerkeyLongpressReceiver()V

    .line 1288
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->registerUsbReceiver()V

    .line 1289
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->registerSuspendReceiver()V

    .line 1290
    instance-of v0, p0, Lde/telekom/epub/ui/activities/SlideshowActivity;

    if-nez v0, :cond_0

    .line 1291
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->registerPosDemoReceiver()V

    :cond_0
    return-void
.end method

.method protected showErrorDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .locals 11

    move-object v10, p0

    .line 1327
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    if-eqz p5, :cond_0

    .line 1330
    new-instance v0, Lde/telekom/epub/ui/activities/BaseActivity$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/BaseActivity$3;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;)V

    :cond_0
    move-object v6, v0

    const v0, 0x7f0e01af

    .line 1347
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    .line 1346
    invoke-static/range {v0 .. v9}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    move/from16 v1, p6

    .line 1348
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 1349
    new-instance v1, Lde/telekom/epub/ui/activities/BaseActivity$4;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity$4;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Landroid/app/Dialog;)V

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method

.method protected showErrorDialog(Ljava/lang/String;Ljava/lang/String;ZZ)V
    .locals 7

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v5, p3

    move v6, p4

    .line 1307
    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/ui/activities/BaseActivity;->showErrorDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-void
.end method

.method public showExceptionDialog(Ljava/lang/Throwable;)V
    .locals 1

    const/4 v0, 0x0

    .line 1367
    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->showExceptionDialog(Ljava/lang/Throwable;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method public showExceptionDialog(Ljava/lang/Throwable;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 2

    .line 1438
    instance-of v0, p1, Lde/telekom/epub/business/exceptions/BackendUnauthorizedException;

    if-nez v0, :cond_0

    .line 1439
    instance-of v1, p1, Lde/telekom/epub/business/exceptions/BackendRefusedDeviceUserCombinationException;

    if-eqz v1, :cond_1

    .line 1440
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsLoggedOutDevice()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1441
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->startCleanupProcessForLoggedOutDevice()V

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 1443
    new-instance p1, Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;

    invoke-direct {p1, p0, v1}, Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Z)V

    .line 1444
    invoke-virtual {p0, v1, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->alertOptionalUpdateIfAvailable(ZLde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)Z

    move-result p2

    if-nez p2, :cond_3

    .line 1445
    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;->executeClickAction()V

    goto :goto_0

    .line 1448
    :cond_2
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->mExceptionThatIsNotShow:Ljava/lang/Throwable;

    .line 1449
    iput-object p2, p0, Lde/telekom/epub/ui/activities/BaseActivity;->mExceptionDialogButtonListener:Landroid/content/DialogInterface$OnClickListener;

    const/4 v0, 0x1

    .line 1450
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->mExceptionExistsButNotShowingYet:Z

    .line 1451
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "power"

    .line 1452
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 1453
    invoke-virtual {v0}, Landroid/os/PowerManager;->isScreenOn()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1454
    invoke-static {p1, p0, p2}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    .line 1456
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 1457
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->mExceptionExistsButNotShowingYet:Z

    const/4 p1, 0x0

    .line 1458
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->mExceptionDialogButtonListener:Landroid/content/DialogInterface$OnClickListener;

    .line 1459
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->mExceptionThatIsNotShow:Ljava/lang/Throwable;

    :cond_3
    :goto_0
    return-void
.end method

.method public showLightToggleDialog(Landroid/content/Context;Z)V
    .locals 1

    .line 203
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->toggleLightToast:Lde/telekom/epub/ui/lightSettings/ToggleLightToast;

    if-nez v0, :cond_0

    .line 204
    new-instance v0, Lde/telekom/epub/ui/lightSettings/ToggleLightToast;

    invoke-direct {v0, p1}, Lde/telekom/epub/ui/lightSettings/ToggleLightToast;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->toggleLightToast:Lde/telekom/epub/ui/lightSettings/ToggleLightToast;

    .line 206
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->toggleLightToast:Lde/telekom/epub/ui/lightSettings/ToggleLightToast;

    invoke-virtual {p1}, Lde/telekom/epub/ui/lightSettings/ToggleLightToast;->isShown()Z

    move-result p1

    if-nez p1, :cond_1

    .line 207
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->toggleLightToast:Lde/telekom/epub/ui/lightSettings/ToggleLightToast;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/lightSettings/ToggleLightToast;->show(Z)V

    :cond_1
    return-void
.end method

.method protected showNoResellerConfigurationLoadedDialog(Landroid/content/DialogInterface$OnClickListener;)V
    .locals 14

    const v0, 0x7f0e01b6

    .line 1466
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f0e01ae

    .line 1467
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v0, 0x7f0e02d2

    .line 1468
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 1469
    new-instance v13, Lde/telekom/epub/ui/activities/BaseActivity$6;

    invoke-direct {v13, p0}, Lde/telekom/epub/ui/activities/BaseActivity$6;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x1

    const/4 v12, 0x1

    move-object v1, p0

    move-object v8, p1

    move-object v9, v13

    .line 1478
    invoke-static/range {v1 .. v13}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    .line 1480
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1481
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :cond_0
    return-void
.end method

.method public showProgressDialog(Z)V
    .locals 0

    const/4 p1, 0x0

    .line 1493
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->finishOnCancelProgress:Z

    const/high16 p1, 0x50000

    .line 1494
    iput p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressConfig:I

    .line 1495
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_0

    .line 1496
    iget p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressConfig:I

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->showDialog(I)V

    :cond_0
    const/4 p1, 0x1

    .line 1498
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->isProgressDialogShowing:Z

    return-void
.end method

.method public showProgressDialog(ZZ)V
    .locals 7

    const/4 v0, 0x0

    .line 1513
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->finishOnCancelProgress:Z

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move v2, p1

    move v3, p2

    .line 1514
    invoke-virtual/range {v1 .. v6}, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressDialog(ZZLde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public showProgressDialog(ZZI)V
    .locals 8

    const/4 v0, 0x0

    .line 1585
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->finishOnCancelProgress:Z

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v7, p3

    .line 1586
    invoke-virtual/range {v1 .. v7}, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressDialog(ZZLde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public showProgressDialog(ZZLde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    const/16 v6, 0x3e8

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 1563
    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressDialog(ZZLde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public showProgressDialog(ZZLde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 1536
    iput-object p3, p0, Lde/telekom/epub/ui/activities/BaseActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 1537
    iput-object p4, p0, Lde/telekom/epub/ui/activities/BaseActivity;->titleView:Ljava/lang/String;

    .line 1538
    iput-object p5, p0, Lde/telekom/epub/ui/activities/BaseActivity;->message:Ljava/lang/String;

    .line 1539
    iput p6, p0, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressDialogDelay:I

    if-nez p1, :cond_0

    if-nez p3, :cond_0

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    .line 1540
    :goto_0
    iput-boolean p3, p0, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressText:Z

    .line 1541
    iget-object p3, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressDialog:Landroid/app/Dialog;

    if-nez p3, :cond_4

    if-eqz p1, :cond_2

    if-eqz p2, :cond_1

    const/high16 p1, 0x10000

    .line 1544
    iput p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressConfig:I

    goto :goto_1

    :cond_1
    const/high16 p1, 0x20000

    .line 1546
    iput p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressConfig:I

    goto :goto_1

    :cond_2
    if-eqz p2, :cond_3

    const/high16 p1, 0x30000

    .line 1550
    iput p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressConfig:I

    goto :goto_1

    :cond_3
    const/high16 p1, 0x40000

    .line 1552
    iput p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressConfig:I

    .line 1555
    :goto_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_4

    .line 1556
    iget p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressConfig:I

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->showDialog(I)V

    :cond_4
    return-void
.end method

.method public showProgressDialog(ZZZ)V
    .locals 6

    .line 1580
    iput-boolean p3, p0, Lde/telekom/epub/ui/activities/BaseActivity;->finishOnCancelProgress:Z

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    .line 1581
    invoke-virtual/range {v0 .. v5}, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressDialog(ZZLde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected showStatusBarNonFullscreen()V
    .locals 2

    .line 1597
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 1598
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x200

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 1599
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x100

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    return-void
.end method

.method public startCleanupProcessForLoggedOutDevice()V
    .locals 2

    .line 1374
    new-instance v0, Lde/telekom/epub/ui/activities/BaseActivity$5;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/BaseActivity$5;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    .line 1433
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity$5;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method protected startHomeScreen()V
    .locals 2

    .line 1618
    instance-of v0, p0, Lde/telekom/epub/ui/activities/BasicContentActivity;

    if-eqz v0, :cond_1

    .line 1619
    move-object v0, p0

    check-cast v0, Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->hideContextMenu()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1620
    instance-of v0, p0, Lde/telekom/epub/ui/activities/HomeActivity;

    if-eqz v0, :cond_1

    :cond_0
    return-void

    .line 1624
    :cond_1
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1625
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->startActivity(Landroid/content/Intent;)V

    .line 1626
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    .line 1627
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->finish()V

    :cond_2
    return-void
.end method

.method public sync(ZLjava/lang/Runnable;)V
    .locals 7

    .line 1638
    new-instance v4, Lde/telekom/epub/ui/activities/BaseActivity$7;

    invoke-direct {v4, p0, p1, p2}, Lde/telekom/epub/ui/activities/BaseActivity$7;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;ZLjava/lang/Runnable;)V

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/ui/activities/BaseActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    return-void
.end method

.method protected tryConnectWifi(ZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1674
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsWifiActive()Z

    move-result v0

    if-nez v0, :cond_0

    if-eqz p3, :cond_1

    .line 1676
    new-instance p1, Lde/telekom/epub/business/exceptions/network/WifiIsOffException;

    invoke-direct {p1}, Lde/telekom/epub/business/exceptions/network/WifiIsOffException;-><init>()V

    invoke-interface {p3, p1}, Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;->onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V

    goto :goto_0

    :cond_0
    const-string v0, "power"

    .line 1679
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 1680
    invoke-virtual {v0}, Landroid/os/PowerManager;->isScreenOn()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1681
    new-instance v0, Lde/telekom/epub/ui/activities/BaseActivity$8;

    invoke-direct {v0, p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/BaseActivity$8;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;ZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;)V

    .line 1751
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity$8;->start()V

    :cond_1
    :goto_0
    return-void
.end method

.method public tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V
    .locals 9
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1777
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 1778
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "tryConnectWifiAndCheckNetworkConnectionAsync("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1782
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLastFailedWifiConnection()J

    move-result-wide v0

    .line 1783
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsWifiActive()Z

    move-result v2

    if-nez v2, :cond_1

    if-eqz p4, :cond_5

    .line 1785
    new-instance p1, Lde/telekom/epub/business/exceptions/network/WifiIsOffException;

    invoke-direct {p1}, Lde/telekom/epub/business/exceptions/network/WifiIsOffException;-><init>()V

    invoke-interface {p4, p1}, Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;->onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V

    goto :goto_0

    .line 1787
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsWifiConnected()Z

    move-result v2

    if-nez v2, :cond_2

    const-wide/16 v2, 0x7530

    add-long/2addr v0, v2

    .line 1788
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-lez v4, :cond_2

    if-eqz p4, :cond_5

    .line 1790
    new-instance p1, Lde/telekom/epub/business/exceptions/network/NoNewWifiCheckBecauseLastIsToShortAgo;

    invoke-direct {p1}, Lde/telekom/epub/business/exceptions/network/NoNewWifiCheckBecauseLastIsToShortAgo;-><init>()V

    invoke-interface {p4, p1}, Lde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;->onConnectionError(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V

    goto :goto_0

    .line 1793
    :cond_2
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1794
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start of tryConnectWifiAndCheckNetworkConnectionAsync"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    const-string v0, "power"

    .line 1796
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 1797
    invoke-virtual {v0}, Landroid/os/PowerManager;->isScreenOn()Z

    move-result v0

    if-eqz v0, :cond_5

    if-eqz p5, :cond_4

    const/4 v0, 0x1

    .line 1799
    invoke-virtual {p0, v0, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->showProgressDialog(ZZ)V

    .line 1801
    :cond_4
    new-instance v0, Lde/telekom/epub/ui/activities/BaseActivity$9;

    move-object v1, v0

    move-object v2, p0

    move v3, p6

    move v4, p5

    move v5, p1

    move v6, p2

    move v7, p3

    move-object v8, p4

    invoke-direct/range {v1 .. v8}, Lde/telekom/epub/ui/activities/BaseActivity$9;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;ZZZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;)V

    .line 1868
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BaseActivity$9;->start()V

    :cond_5
    :goto_0
    return-void
.end method

.method public updateProgressDialog(JJ)V
    .locals 4

    .line 1883
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_2

    instance-of v1, v0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    if-eqz v1, :cond_2

    .line 1884
    monitor-enter v0

    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-lez v3, :cond_1

    cmp-long v3, p3, v1

    if-lez v3, :cond_1

    cmp-long v1, p1, p3

    if-ltz v1, :cond_1

    const-wide/32 v1, 0x7fffffff

    cmp-long v3, p1, v1

    if-lez v3, :cond_0

    const-wide/16 v1, 0x400

    .line 1888
    :try_start_0
    div-long/2addr p1, v1

    div-long/2addr p1, v1

    .line 1889
    div-long/2addr p3, v1

    div-long/2addr p3, v1

    .line 1891
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressDialog:Landroid/app/Dialog;

    check-cast v1, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    long-to-int p2, p1

    invoke-virtual {v1, p2}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setMax(I)V

    .line 1892
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressDialog:Landroid/app/Dialog;

    check-cast p1, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    long-to-int p2, p3

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setProgress(I)V

    .line 1894
    :cond_1
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_2
    :goto_0
    return-void
.end method

.method public updateProgressDialogMessage(Ljava/lang/String;)V
    .locals 1

    .line 1952
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_1

    .line 1953
    check-cast v0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->isIndeterminate()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1955
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressDialog:Landroid/app/Dialog;

    check-cast v0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setIndeterminateMessage(Ljava/lang/String;)V

    goto :goto_0

    .line 1957
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity;->progressDialog:Landroid/app/Dialog;

    check-cast v0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->setDeterminateMessage(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected updateTimestampCheck(Z)Z
    .locals 8

    if-eqz p1, :cond_0

    const-wide/32 v0, 0x927c0

    .line 1968
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefUpadetReminderTimestamp()J

    move-result-wide v2

    goto :goto_0

    :cond_0
    const-wide/32 v0, 0x36ee80

    .line 1971
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefHomescreenUpdateCheckTimestamp()J

    move-result-wide v2

    .line 1974
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long p1, v2, v6

    if-eqz p1, :cond_2

    add-long/2addr v2, v0

    cmp-long p1, v2, v4

    if-gez p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    return p1

    :cond_2
    :goto_1
    const/4 p1, 0x1

    return p1
.end method
