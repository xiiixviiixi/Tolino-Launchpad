.class public Lde/telekom/epub/ui/activities/UsbStorageActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "UsbStorageActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;,
        Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;
    }
.end annotation


# static fields
.field public static IS_SHOWING:Z = false

.field private static final LOG_TAG:Ljava/lang/String; = "UsbStorageActivity"

.field private static final WAIT_TIMEOUT_SHORT:I = 0x3e8

.field public static firstCreate:Z = false


# instance fields
.field private asyncStorageHandler:Landroid/os/Handler;

.field private mountDelay:I

.field private proxyStorageManager:Lde/telekom/epub/utils/reflection/ProxyStorageManager;

.field private final usbConnectionWatchdog:Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;

.field private final usbStateReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 63
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    .line 235
    new-instance v0, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/UsbStorageActivity$NewUsbStateBroadcastReceiver;-><init>(Lde/telekom/epub/ui/activities/UsbStorageActivity;Lde/telekom/epub/ui/activities/UsbStorageActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity;->usbStateReceiver:Landroid/content/BroadcastReceiver;

    .line 243
    new-instance v0, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;-><init>(Lde/telekom/epub/ui/activities/UsbStorageActivity;Lde/telekom/epub/ui/activities/UsbStorageActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity;->usbConnectionWatchdog:Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/UsbStorageActivity;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->showHint()V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/UsbStorageActivity;ZI)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->doMount(ZI)V

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/UsbStorageActivity;)Landroid/os/Handler;
    .locals 0

    .line 63
    iget-object p0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity;->asyncStorageHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/UsbStorageActivity;)Lde/telekom/epub/utils/reflection/ProxyStorageManager;
    .locals 0

    .line 63
    iget-object p0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity;->proxyStorageManager:Lde/telekom/epub/utils/reflection/ProxyStorageManager;

    return-object p0
.end method

.method private doMount(ZI)V
    .locals 2

    .line 247
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 248
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "doMount: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " delay: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UsbStorageActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    :cond_0
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->switchUsbMassStorage(ZI)V

    return-void
.end method

.method private initViews()V
    .locals 5

    const v0, 0x7f08068d

    .line 311
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 312
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v1

    const/16 v2, 0x8

    if-ne v1, v2, :cond_0

    const v1, 0x7f0701b5

    .line 314
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 315
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v1

    const/16 v2, 0x11

    if-ne v1, v2, :cond_1

    const v1, 0x7f0701b3

    .line 317
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 318
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v1

    const/16 v2, 0x14

    if-ne v1, v2, :cond_2

    const v1, 0x7f0701b4

    .line 320
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 321
    :cond_2
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v1

    const/16 v2, 0x13

    if-ne v1, v2, :cond_3

    const v1, 0x7f0701b6

    .line 323
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 324
    :cond_3
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v1

    const/16 v2, 0x12

    if-ne v1, v2, :cond_4

    const v1, 0x7f0701b2

    .line 326
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    :cond_4
    const v1, 0x7f0701b1

    .line 328
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 330
    :goto_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f080690

    .line 331
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/TelekomTextView;

    const v3, 0x7f0e05df

    .line 332
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "${PRODUCT_NAME}"

    invoke-virtual {v3, v4, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 334
    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    const v2, 0x7f080691

    .line 336
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/TelekomTextView;

    const v3, 0x7f0e05e0

    .line 337
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v4, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 339
    invoke-virtual {v2, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 342
    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasAutoRotate()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-static {p0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/rotation/SensorOrientationManager;->getLastUsedOrientation()I

    move-result v1

    const/16 v2, 0x9

    if-ne v1, v2, :cond_5

    const/high16 v1, 0x43340000    # 180.0f

    .line 343
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setRotation(F)V

    const v0, 0x7f08068e

    .line 344
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 345
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/16 v1, 0xc

    .line 346
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    :cond_5
    return-void
.end method

.method private registerReceiver()V
    .locals 3

    .line 351
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.UMS_DISCONNECTED"

    .line 352
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.epub_keyguard_unlock"

    .line 353
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "de.telekom.epub.action.STORAGE_CHANGE_EXTERN"

    .line 354
    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "de.telekom.epub.action.STORAGE_CHANGE_INTERN"

    .line 355
    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 356
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 357
    iget-object v1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity;->usbStateReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private setupWindow()V
    .locals 3

    .line 296
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    const/4 v0, 0x1

    .line 298
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->requestWindowFeature(I)Z

    .line 299
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x400

    invoke-virtual {v1, v2, v2}, Landroid/view/Window;->setFlags(II)V

    .line 302
    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasAutoRotate()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 303
    invoke-static {p0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getLastUsedSystemScreenOrientation()I

    move-result v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->setRequestedOrientation(I)V

    goto :goto_0

    .line 305
    :cond_0
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->setRequestedOrientation(I)V

    :goto_0
    return-void
.end method

.method private showHint()V
    .locals 2

    const v0, 0x7f08068e

    .line 475
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    .line 476
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const v0, 0x7f08068f

    .line 477
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    .line 478
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private switchUsbMassStorage(ZI)V
    .locals 3

    .line 483
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "switchUsbMassStorage: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 486
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity;->asyncStorageHandler:Landroid/os/Handler;

    if-nez v0, :cond_0

    .line 487
    new-instance v0, Landroid/os/HandlerThread;

    const-string v2, "SystemUI UsbStorageActivity"

    invoke-direct {v0, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 488
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 489
    new-instance v2, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity;->asyncStorageHandler:Landroid/os/Handler;

    .line 492
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity;->asyncStorageHandler:Landroid/os/Handler;

    new-instance v2, Lde/telekom/epub/ui/activities/UsbStorageActivity$1;

    invoke-direct {v2, p0, p1}, Lde/telekom/epub/ui/activities/UsbStorageActivity$1;-><init>(Lde/telekom/epub/ui/activities/UsbStorageActivity;Z)V

    int-to-long p1, p2

    invoke-virtual {v0, v2, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 536
    iput v1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity;->mountDelay:I

    return-void
.end method


# virtual methods
.method public finish()V
    .locals 0

    .line 260
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->enableHomeButton()V

    .line 261
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->finish()V

    return-void
.end method

.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f08068c

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 279
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 281
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->setupWindow()V

    const p1, 0x7f0b0144

    .line 282
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->setContentView(I)V

    .line 284
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 285
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "mountDelay"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity;->mountDelay:I

    .line 287
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->initViews()V

    const/4 p1, 0x1

    .line 289
    sput-boolean p1, Lde/telekom/epub/ui/activities/UsbStorageActivity;->firstCreate:Z

    .line 290
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "onCreate finished"

    .line 291
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method protected onDestroy()V
    .locals 3

    .line 366
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    new-array v0, v1, [Ljava/lang/Object;

    const-string v2, "onDestroy"

    .line 367
    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 370
    :cond_0
    sput-boolean v1, Lde/telekom/epub/ui/activities/UsbStorageActivity;->IS_SHOWING:Z

    .line 371
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSleepScreenSetting()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 372
    invoke-static {p0}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->onSleepScreenChanged(Landroid/content/Context;)V

    .line 374
    :cond_1
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 3

    .line 383
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity;->usbConnectionWatchdog:Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;->stop()V

    .line 386
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity;->proxyStorageManager:Lde/telekom/epub/utils/reflection/ProxyStorageManager;

    if-eqz v0, :cond_0

    .line 387
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity;->proxyStorageManager:Lde/telekom/epub/utils/reflection/ProxyStorageManager;

    invoke-virtual {v0}, Lde/telekom/epub/utils/reflection/ProxyStorageManager;->unregisterListener()V

    .line 389
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity;->usbStateReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_1

    .line 390
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity;->usbStateReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "Error while trying to unregister a not registered listener."

    .line 393
    invoke-static {v0, v2, v1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 396
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->enableHomeButton()V

    .line 397
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 4

    .line 415
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 416
    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasAutoRotate()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 417
    invoke-static {p0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->pauseSensorManager()V

    .line 420
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->disableHomeButton()V

    .line 421
    invoke-static {}, Lde/telekom/epub/application/Globals;->noHomeButtonDevice()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 422
    invoke-static {v1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setHomeGestureState(I)V

    :cond_1
    const-string v0, "storage"

    .line 425
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/storage/StorageManager;

    if-nez v0, :cond_2

    new-array v0, v1, [Ljava/lang/Object;

    const-string v2, "Failed to get StorageManager"

    .line 427
    invoke-static {v2, v0}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 429
    :cond_2
    new-instance v2, Lde/telekom/epub/utils/reflection/ProxyStorageManager;

    invoke-direct {v2, v0}, Lde/telekom/epub/utils/reflection/ProxyStorageManager;-><init>(Landroid/os/storage/StorageManager;)V

    iput-object v2, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity;->proxyStorageManager:Lde/telekom/epub/utils/reflection/ProxyStorageManager;

    .line 433
    :goto_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->registerReceiver()V

    .line 435
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 436
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onResume firstcreate:  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v2, Lde/telekom/epub/ui/activities/UsbStorageActivity;->firstCreate:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3
    const-string v0, "keyguard"

    .line 439
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/KeyguardManager;

    .line 440
    invoke-virtual {v0}, Landroid/app/KeyguardManager;->inKeyguardRestrictedInputMode()Z

    move-result v0

    .line 441
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "inKeyguardRestrictedInputMode "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " ################"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {v2, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    .line 443
    sput-boolean v2, Lde/telekom/epub/ui/activities/UsbStorageActivity;->IS_SHOWING:Z

    return-void

    .line 447
    :cond_4
    sget-boolean v0, Lde/telekom/epub/ui/activities/UsbStorageActivity;->firstCreate:Z

    if-eqz v0, :cond_5

    .line 448
    sput-boolean v1, Lde/telekom/epub/ui/activities/UsbStorageActivity;->firstCreate:Z

    .line 449
    iget v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity;->mountDelay:I

    invoke-direct {p0, v2, v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->doMount(ZI)V

    .line 451
    :cond_5
    sput-boolean v2, Lde/telekom/epub/ui/activities/UsbStorageActivity;->IS_SHOWING:Z

    .line 452
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity;->usbConnectionWatchdog:Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity$UsbConnectionWatchdog;->start()V

    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 0

    return-void
.end method
