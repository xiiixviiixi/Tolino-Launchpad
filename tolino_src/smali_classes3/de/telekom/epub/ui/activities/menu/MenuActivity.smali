.class public Lde/telekom/epub/ui/activities/menu/MenuActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "MenuActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/menu/MenuActivity$WifiReceiver;,
        Lde/telekom/epub/ui/activities/menu/MenuActivity$StartSkotiAction;,
        Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;,
        Lde/telekom/epub/ui/activities/menu/MenuActivity$EnableWifiAsyncTask;,
        Lde/telekom/epub/ui/activities/menu/MenuActivity$WlanFlightModeSwitchStateChangeListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private accountButton:Landroid/widget/LinearLayout;

.field private browserButton:Landroid/widget/LinearLayout;

.field private closeButton:Landroid/view/View;

.field private controllerAppSetup:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

.field private infoButton:Landroid/widget/LinearLayout;

.field private isDebugMode:Z

.field private isSetupProcessStarted:Z

.field private loggedInAtBooksellerTextView:Lde/telekom/epub/ui/views/TelekomTextView;

.field private loginAndSetupButton:Lde/telekom/epub/ui/views/TelekomButton;

.field private mIsConnectedToNetwork:Z

.field private mReceiver:Lde/telekom/epub/ui/activities/menu/MenuActivity$WifiReceiver;

.field private mReceiverIntentFilter:Landroid/content/IntentFilter;

.field private mWifiManager:Landroid/net/wifi/WifiManager;

.field private mWlanConnectionStateText:Landroid/widget/TextView;

.field private settingsButton:Landroid/widget/LinearLayout;

.field private shopButton:Landroid/widget/LinearLayout;

.field private skotiButton:Landroid/widget/LinearLayout;

.field private wlanFlightModeSwitch:Landroid/widget/CheckBox;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 204
    const-class v0, Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 52
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    .line 205
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->isDebugMode:Z

    const/4 v0, 0x0

    .line 212
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mIsConnectedToNetwork:Z

    const/4 v1, 0x0

    .line 217
    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->controllerAppSetup:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    .line 218
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->isSetupProcessStarted:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/TextView;
    .locals 0

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mWlanConnectionStateText:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/net/wifi/WifiManager;
    .locals 0

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    return-object p0
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->infoButton:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->settingsButton:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->browserButton:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->shopButton:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Lde/telekom/epub/ui/views/TelekomButton;
    .locals 0

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->loginAndSetupButton:Lde/telekom/epub/ui/views/TelekomButton;

    return-object p0
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Lde/telekom/epub/ui/controller/ControllerApplicationSetup;
    .locals 0

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->controllerAppSetup:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    return-object p0
.end method

.method static synthetic access$1602(Lde/telekom/epub/ui/activities/menu/MenuActivity;Lde/telekom/epub/ui/controller/ControllerApplicationSetup;)Lde/telekom/epub/ui/controller/ControllerApplicationSetup;
    .locals 0

    .line 52
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->controllerAppSetup:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    return-object p1
.end method

.method static synthetic access$1702(Lde/telekom/epub/ui/activities/menu/MenuActivity;Z)Z
    .locals 0

    .line 52
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->isSetupProcessStarted:Z

    return p1
.end method

.method static synthetic access$1800(Lde/telekom/epub/ui/activities/menu/MenuActivity;ZLde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)Z
    .locals 0

    .line 52
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->alertOptionalUpdateIfAvailable(ZLde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1900(Lde/telekom/epub/ui/activities/menu/MenuActivity;Landroid/net/NetworkInfo$DetailedState;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->updateConnectionState(Landroid/net/NetworkInfo$DetailedState;)V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/CheckBox;
    .locals 0

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->wlanFlightModeSwitch:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Z
    .locals 0

    .line 52
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->isDebugMode:Z

    return p0
.end method

.method static synthetic access$400()Ljava/lang/String;
    .locals 1

    .line 52
    sget-object v0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/view/View;
    .locals 0

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->closeButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->skotiButton:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/menu/MenuActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->accountButton:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method private fixOrientation()V
    .locals 2

    .line 477
    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasAutoRotate()Z

    move-result v0

    if-nez v0, :cond_0

    .line 478
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 480
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->setRequestedOrientation(I)V

    :cond_0
    return-void
.end method

.method private initCommonViews()V
    .locals 4

    .line 370
    new-instance v0, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/menu/MenuActivity$MenuButtonOnClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/MenuActivity;Lde/telekom/epub/ui/activities/menu/MenuActivity$1;)V

    const v2, 0x7f0800ba

    .line 372
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->closeButton:Landroid/view/View;

    .line 373
    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 374
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->closeButton:Landroid/view/View;

    const v3, 0x7f060108

    invoke-static {p0, v2, v3}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    const v2, 0x7f080432

    .line 376
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/TelekomButton;

    iput-object v2, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->loginAndSetupButton:Lde/telekom/epub/ui/views/TelekomButton;

    .line 377
    invoke-virtual {v2, v0}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, 0x7f080431

    .line 378
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v2, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->loggedInAtBooksellerTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    const v2, 0x7f080603

    .line 380
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    iput-object v2, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->wlanFlightModeSwitch:Landroid/widget/CheckBox;

    .line 381
    new-instance v3, Lde/telekom/epub/ui/activities/menu/MenuActivity$WlanFlightModeSwitchStateChangeListener;

    invoke-direct {v3, p0, v1}, Lde/telekom/epub/ui/activities/menu/MenuActivity$WlanFlightModeSwitchStateChangeListener;-><init>(Lde/telekom/epub/ui/activities/menu/MenuActivity;Lde/telekom/epub/ui/activities/menu/MenuActivity$1;)V

    invoke-virtual {v2, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v1, 0x7f080438

    .line 383
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/activities/menu/MenuActivity$1;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/menu/MenuActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/MenuActivity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f08042f

    .line 389
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/activities/menu/MenuActivity$2;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/menu/MenuActivity$2;-><init>(Lde/telekom/epub/ui/activities/menu/MenuActivity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f0805fc

    .line 396
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mWlanConnectionStateText:Landroid/widget/TextView;

    .line 397
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f080434

    .line 399
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->shopButton:Landroid/widget/LinearLayout;

    .line 400
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f08042e

    .line 402
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->browserButton:Landroid/widget/LinearLayout;

    .line 403
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f080433

    .line 405
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->settingsButton:Landroid/widget/LinearLayout;

    .line 406
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f08042b

    .line 408
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->accountButton:Landroid/widget/LinearLayout;

    .line 409
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 410
    invoke-static {}, Lde/telekom/epub/familysharing/FamilySharing;->isActive()Z

    move-result v1

    if-eqz v1, :cond_0

    const v1, 0x7f08042c

    .line 411
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f0e0392

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 414
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isSkotiActive()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    invoke-static {v1}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v2

    if-nez v2, :cond_1

    const v2, 0x7f080436

    .line 415
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    iput-object v2, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->skotiButton:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    .line 416
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 417
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->skotiButton:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    const v1, 0x7f080430

    .line 420
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->infoButton:Landroid/widget/LinearLayout;

    .line 421
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private setButtonVisibility()V
    .locals 6

    const/4 v0, 0x0

    .line 425
    invoke-static {v0}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v1

    const/16 v2, 0x8

    if-eqz v1, :cond_0

    const v0, 0x7f08042d

    .line 426
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 427
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->accountButton:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 428
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->browserButton:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 429
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->shopButton:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 430
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->loginAndSetupButton:Lde/telekom/epub/ui/views/TelekomButton;

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    goto/16 :goto_0

    .line 432
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v1

    if-eqz v1, :cond_3

    const v1, 0x7f0e0396

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    .line 435
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v5

    invoke-virtual {v5}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringBrandName()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v0

    .line 434
    invoke-virtual {p0, v1, v4}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const v4, 0x7f080435

    .line 436
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v4, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 437
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->shopButton:Landroid/widget/LinearLayout;

    const/16 v4, 0x8

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 439
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result v1

    if-eqz v1, :cond_2

    const v1, 0x7f0e0395

    new-array v3, v3, [Ljava/lang/Object;

    .line 441
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v4

    invoke-virtual {v4}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringBrandName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v0

    invoke-virtual {p0, v1, v3}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 442
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x1e

    if-le v3, v4, :cond_1

    const-string v3, " "

    .line 443
    invoke-virtual {v1, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    .line 444
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v1, v3, 0x1

    const-string v5, "\n"

    invoke-virtual {v4, v3, v1, v5}, Ljava/lang/StringBuilder;->replace(IILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 446
    :cond_1
    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->loginAndSetupButton:Lde/telekom/epub/ui/views/TelekomButton;

    invoke-virtual {v3, v2}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    .line 447
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->loggedInAtBooksellerTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v2, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 448
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->loggedInAtBooksellerTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    goto :goto_0

    .line 450
    :cond_2
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->loggedInAtBooksellerTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    .line 451
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->loginAndSetupButton:Lde/telekom/epub/ui/views/TelekomButton;

    const v2, 0x7f0e02d7

    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomButton;->setText(Ljava/lang/CharSequence;)V

    .line 452
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->loginAndSetupButton:Lde/telekom/epub/ui/views/TelekomButton;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    goto :goto_0

    .line 455
    :cond_3
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->shopButton:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 456
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->loggedInAtBooksellerTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    .line 457
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->loginAndSetupButton:Lde/telekom/epub/ui/views/TelekomButton;

    const v2, 0x7f0e02d2

    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomButton;->setText(Ljava/lang/CharSequence;)V

    .line 458
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->loginAndSetupButton:Lde/telekom/epub/ui/views/TelekomButton;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private setConnectionInfo(Landroid/net/NetworkInfo$DetailedState;)V
    .locals 8

    .line 256
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result v0

    .line 257
    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->isDebugMode:Z

    if-eqz v1, :cond_0

    .line 258
    sget-object v1, Lde/telekom/epub/ui/activities/menu/MenuActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setConnectionInfo detailedState: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    sget-object v1, Lde/telekom/epub/ui/activities/menu/MenuActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CONNECTION INFO"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v3}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v1, 0x0

    const-string v2, ""

    const/4 v3, 0x0

    if-eqz v0, :cond_a

    const/4 v4, 0x1

    if-eq v0, v4, :cond_a

    const/4 v5, 0x2

    if-eq v0, v5, :cond_a

    const/4 v5, 0x3

    const v6, 0x7f0e057e

    if-eq v0, v5, :cond_1

    .line 340
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->wlanFlightModeSwitch:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_a

    .line 341
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mIsConnectedToNetwork:Z

    if-nez p1, :cond_a

    .line 342
    invoke-virtual {p0, v6}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_3

    .line 270
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    .line 271
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    move-object v0, v2

    .line 272
    :goto_0
    iget-boolean v5, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mIsConnectedToNetwork:Z

    if-nez v5, :cond_3

    .line 273
    invoke-virtual {p0, v6}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 275
    :cond_3
    invoke-static {v0}, Lde/telekom/epub/business/hotspot/HotSpot;->isSSIDaTelekomHotspot(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    const v5, 0x7f0e0586

    new-array v6, v4, [Ljava/lang/Object;

    aput-object v0, v6, v3

    .line 276
    invoke-virtual {p0, v5, v6}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :cond_4
    if-eqz p1, :cond_a

    .line 283
    iget-boolean v5, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->isDebugMode:Z

    if-eqz v5, :cond_5

    .line 284
    sget-object v5, Lde/telekom/epub/ui/activities/menu/MenuActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "detailedState in setConnectionInfo: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    if-nez v0, :cond_6

    move-object v0, v2

    .line 290
    :cond_6
    sget-object v5, Lde/telekom/epub/ui/activities/menu/MenuActivity$3;->$SwitchMap$android$net$NetworkInfo$DetailedState:[I

    invoke-virtual {p1}, Landroid/net/NetworkInfo$DetailedState;->ordinal()I

    move-result p1

    aget p1, v5, p1

    const v5, 0x7f0e057a

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_3

    .line 328
    :pswitch_0
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mIsConnectedToNetwork:Z

    goto/16 :goto_3

    .line 325
    :pswitch_1
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mIsConnectedToNetwork:Z

    goto :goto_3

    .line 317
    :pswitch_2
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mIsConnectedToNetwork:Z

    if-nez p1, :cond_7

    const p1, 0x7f0e057d

    new-array v1, v4, [Ljava/lang/Object;

    aput-object v0, v1, v3

    .line 318
    invoke-virtual {p0, p1, v1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_7
    new-array p1, v4, [Ljava/lang/Object;

    aput-object v0, p1, v3

    .line 320
    invoke-virtual {p0, v5, p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 313
    :pswitch_3
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mIsConnectedToNetwork:Z

    const p1, 0x7f0e057c

    .line 314
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :pswitch_4
    const p1, 0x7f0e057b

    new-array v1, v4, [Ljava/lang/Object;

    aput-object v0, v1, v3

    .line 310
    invoke-virtual {p0, p1, v1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_1
    move-object v1, p1

    goto :goto_3

    .line 299
    :pswitch_5
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSupplicantState()Landroid/net/wifi/SupplicantState;

    move-result-object p1

    sget-object v1, Landroid/net/wifi/SupplicantState;->DISCONNECTED:Landroid/net/wifi/SupplicantState;

    if-eq p1, v1, :cond_8

    const/4 p1, 0x1

    goto :goto_2

    :cond_8
    const/4 p1, 0x0

    :goto_2
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mIsConnectedToNetwork:Z

    .line 301
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_9

    move-object v1, v2

    goto :goto_3

    :cond_9
    new-array p1, v4, [Ljava/lang/Object;

    aput-object v0, p1, v3

    .line 304
    invoke-virtual {p0, v5, p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 292
    :pswitch_6
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mIsConnectedToNetwork:Z

    if-nez p1, :cond_a

    const p1, 0x7f0e0579

    new-array v1, v4, [Ljava/lang/Object;

    aput-object v0, v1, v3

    .line 293
    invoke-virtual {p0, p1, v1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_a
    :goto_3
    const/16 p1, 0x8

    if-eqz v1, :cond_b

    .line 349
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mWlanConnectionStateText:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 350
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mWlanConnectionStateText:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getPaintFlags()I

    move-result v2

    or-int/2addr p1, v2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setPaintFlags(I)V

    .line 352
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mWlanConnectionStateText:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 353
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mWlanConnectionStateText:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->invalidate()V

    goto :goto_4

    .line 355
    :cond_b
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mWlanConnectionStateText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 356
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mWlanConnectionStateText:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_4
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private showCurrentWlanState()V
    .locals 1

    .line 539
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 541
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSupplicantState()Landroid/net/wifi/SupplicantState;

    move-result-object v0

    invoke-static {v0}, Landroid/net/wifi/WifiInfo;->getDetailedStateOf(Landroid/net/wifi/SupplicantState;)Landroid/net/NetworkInfo$DetailedState;

    move-result-object v0

    .line 542
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->setConnectionInfo(Landroid/net/NetworkInfo$DetailedState;)V

    :cond_0
    return-void
.end method

.method private updateConnectionState(Landroid/net/NetworkInfo$DetailedState;)V
    .locals 3

    .line 229
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->isDebugMode:Z

    if-eqz v0, :cond_0

    .line 230
    sget-object v0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateConnectionState state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    :cond_0
    sget-object v0, Landroid/net/NetworkInfo$DetailedState;->CONNECTED:Landroid/net/NetworkInfo$DetailedState;

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 243
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->setResult(I)V

    .line 252
    :goto_0
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->setConnectionInfo(Landroid/net/NetworkInfo$DetailedState;)V

    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f08042a

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 468
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b00e2

    .line 469
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->setContentView(I)V

    .line 470
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->fixOrientation()V

    .line 471
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->initCommonViews()V

    .line 472
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "wifi"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 551
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    .line 552
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mReceiver:Lde/telekom/epub/ui/activities/menu/MenuActivity$WifiReceiver;

    if-eqz v0, :cond_0

    .line 554
    :try_start_0
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 500
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 501
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->setButtonVisibility()V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->initMenuBatteryAndMemory(Landroid/app/Activity;)V

    .line 503
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->isSetupProcessStarted:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-boolean v0, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->isAppActivated:Z

    if-nez v0, :cond_0

    .line 504
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->enableHomeButton()V

    .line 505
    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->getInstance()Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->resetResellerConfig()V

    .line 506
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->isSetupProcessStarted:Z

    :cond_0
    const-string v0, "power"

    .line 509
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 510
    invoke-virtual {v0}, Landroid/os/PowerManager;->isScreenOn()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 512
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mReceiver:Lde/telekom/epub/ui/activities/menu/MenuActivity$WifiReceiver;

    if-nez v0, :cond_1

    .line 513
    new-instance v0, Lde/telekom/epub/ui/activities/menu/MenuActivity$WifiReceiver;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lde/telekom/epub/ui/activities/menu/MenuActivity$WifiReceiver;-><init>(Lde/telekom/epub/ui/activities/menu/MenuActivity;Lde/telekom/epub/ui/activities/menu/MenuActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mReceiver:Lde/telekom/epub/ui/activities/menu/MenuActivity$WifiReceiver;

    .line 515
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mReceiverIntentFilter:Landroid/content/IntentFilter;

    if-nez v0, :cond_2

    .line 516
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mReceiverIntentFilter:Landroid/content/IntentFilter;

    const-string v2, "android.net.wifi.STATE_CHANGE"

    .line 517
    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 519
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mReceiver:Lde/telekom/epub/ui/activities/menu/MenuActivity$WifiReceiver;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mReceiverIntentFilter:Landroid/content/IntentFilter;

    invoke-virtual {p0, v0, v2}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 521
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsWifiActive()Z

    move-result v0

    .line 522
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->wlanFlightModeSwitch:Landroid/widget/CheckBox;

    invoke-virtual {v2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v2

    if-eq v0, v2, :cond_3

    .line 523
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->wlanFlightModeSwitch:Landroid/widget/CheckBox;

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    :cond_3
    if-eqz v0, :cond_5

    .line 526
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v0

    if-nez v0, :cond_4

    .line 527
    new-instance v0, Lde/telekom/epub/ui/activities/menu/MenuActivity$EnableWifiAsyncTask;

    const/4 v2, 0x1

    invoke-direct {v0, p0, v2}, Lde/telekom/epub/ui/activities/menu/MenuActivity$EnableWifiAsyncTask;-><init>(Lde/telekom/epub/ui/activities/menu/MenuActivity;Z)V

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/MenuActivity$EnableWifiAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 529
    :cond_4
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/MenuActivity;->showCurrentWlanState()V

    goto :goto_0

    .line 532
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->mWlanConnectionStateText:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 535
    :cond_6
    :goto_0
    sget-object v0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Loading Menu screen finished"

    invoke-static {v0, v1}, Lde/telekom/epub/utils/wifi/PerformanceLoggerUtil;->logEnd(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 1

    .line 565
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->controllerAppSetup:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    if-eqz v0, :cond_0

    .line 566
    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->resetWifiProcessStateForAppSetup()V

    const/4 v0, 0x0

    .line 567
    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->controllerAppSetup:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    :cond_0
    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 1

    .line 577
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->controllerAppSetup:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->isWifiStartedForAppSetup()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 578
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->controllerAppSetup:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->startAppSetupWithEstablishedConnection()V

    .line 579
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/MenuActivity;->controllerAppSetup:Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->resetWifiProcessStateForAppSetup()V

    :cond_0
    return-void
.end method
