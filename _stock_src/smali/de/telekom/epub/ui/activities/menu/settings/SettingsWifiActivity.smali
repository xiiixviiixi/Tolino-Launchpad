.class public Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "SettingsWifiActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;,
        Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;,
        Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanViewHolder;,
        Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;,
        Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanFlightModeSwitchStateChangeListener;,
        Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$HotSpotLoginAsyncTask;,
        Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$EnableWifiAsyncTask;,
        Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;,
        Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;
    }
.end annotation


# static fields
.field public static isDuringWalledGardenLogin:Z = false

.field private static mIsCaptivePortalFirstTime:Z = true

.field private static mLastTriedNetworkIdToConnect:I = -0x1

.field private static mNumberOfApsPerPage:I

.field private static mOpenNetworkText:Ljava/lang/String;

.field private static mSavedNetworkText:Ljava/lang/String;

.field private static mSecuredNetworkText:Ljava/lang/String;


# instance fields
.field private final MAX_TIME_TO_CONNECT_IN_MS:J

.field private continueFtuButton:Lde/telekom/epub/ui/views/TelekomButton;

.field private flightModeAreaActive:Landroid/widget/LinearLayout;

.field private flightModeAreaInactive:Landroid/widget/LinearLayout;

.field private final isFirstTimeUsage:Z

.field private isUserTriggeredConnect:Z

.field private lastConnectionInfo:Ljava/lang/String;

.field private mCloseAfterConnected:Z

.field private mConnectedAP:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

.field private mDialog:Lde/telekom/epub/ui/dialog/WifiDialog;

.field private mErrorDialog:Landroid/app/Dialog;

.field private mIsConnectedToNetwork:Z

.field private mIsTryingToConnect:Z

.field private mLastConnectedSsid:Ljava/lang/String;

.field private mLastDetailedState:Landroid/net/NetworkInfo$DetailedState;

.field private mLastPriority:I

.field private mReceiver:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;

.field private mReceiverIntentFilter:Landroid/content/IntentFilter;

.field private mScanWlanButton:Landroid/view/View;

.field private mSelectedAP:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

.field private mTipArea:Landroid/widget/LinearLayout;

.field private mTipText:Landroid/widget/TextView;

.field private mTryingToConnectSince:J

.field private mWPSButton:Landroid/view/View;

.field private mWPSWifiArea:Landroid/widget/LinearLayout;

.field private mWifiAccessPoints:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/utils/wifi/WifiAccessPoint;",
            ">;"
        }
    .end annotation
.end field

.field private mWifiListAdapter:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;

.field private mWifiListView:Lde/telekom/epub/ui/views/PagingView;

.field private mWifiManager:Landroid/net/wifi/WifiManager;

.field private mWlanConnectionStateText:Landroid/widget/TextView;

.field private waitingForConnectedAsyncTask:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;

.field private wlanFlightModeSwitch:Lde/telekom/epub/ui/views/TelekomWlanSwitchButton;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 90
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, 0x0

    .line 669
    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->lastConnectionInfo:Ljava/lang/String;

    const-wide/32 v0, 0x9c40

    .line 670
    iput-wide v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->MAX_TIME_TO_CONNECT_IN_MS:J

    const/4 v0, 0x0

    .line 671
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mCloseAfterConnected:Z

    .line 674
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mIsConnectedToNetwork:Z

    .line 687
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiAccessPoints:Ljava/util/List;

    const-string v1, ""

    .line 698
    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mLastConnectedSsid:Ljava/lang/String;

    .line 705
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    .line 706
    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefFirstTimeUsage()Z

    move-result v1

    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->isFirstTimeUsage:Z

    .line 708
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->isUserTriggeredConnect:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V
    .locals 0

    .line 90
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->finishActivity()V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Z
    .locals 0

    .line 90
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mCloseAfterConnected:Z

    return p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Z)V
    .locals 0

    .line 90
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->updateTipText(Z)V

    return-void
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;
    .locals 0

    .line 90
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiListAdapter:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;

    return-object p0
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Lde/telekom/epub/utils/wifi/WifiAccessPoint;ZZ)V
    .locals 0

    .line 90
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->showDialog(Lde/telekom/epub/utils/wifi/WifiAccessPoint;ZZ)V

    return-void
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Ljava/util/List;
    .locals 0

    .line 90
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiAccessPoints:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;
    .locals 0

    .line 90
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mSelectedAP:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    return-object p0
.end method

.method static synthetic access$1402(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Lde/telekom/epub/utils/wifi/WifiAccessPoint;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;
    .locals 0

    .line 90
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mSelectedAP:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    return-object p1
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/utils/wifi/WifiAccessPoint;
    .locals 0

    .line 90
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mConnectedAP:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    return-object p0
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Landroid/net/wifi/WifiConfiguration;)Z
    .locals 0

    .line 90
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->requireKeyStore(Landroid/net/wifi/WifiConfiguration;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;ILjava/lang/String;)V
    .locals 0

    .line 90
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->connect(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Landroid/net/wifi/WifiManager;
    .locals 0

    .line 90
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    return-object p0
.end method

.method static synthetic access$2500()I
    .locals 1

    .line 90
    sget v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mNumberOfApsPerPage:I

    return v0
.end method

.method static synthetic access$2600()Ljava/lang/String;
    .locals 1

    .line 90
    sget-object v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mSavedNetworkText:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2700()Ljava/lang/String;
    .locals 1

    .line 90
    sget-object v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mSecuredNetworkText:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2800()Ljava/lang/String;
    .locals 1

    .line 90
    sget-object v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mOpenNetworkText:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2900(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Z
    .locals 0

    .line 90
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mIsConnectedToNetwork:Z

    return p0
.end method

.method static synthetic access$300()Z
    .locals 1

    .line 90
    sget-boolean v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mIsCaptivePortalFirstTime:Z

    return v0
.end method

.method static synthetic access$3000(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;I)V
    .locals 0

    .line 90
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->updateWifiState(I)V

    return-void
.end method

.method static synthetic access$302(Z)Z
    .locals 0

    .line 90
    sput-boolean p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mIsCaptivePortalFirstTime:Z

    return p0
.end method

.method static synthetic access$3100(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Z
    .locals 0

    .line 90
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mIsTryingToConnect:Z

    return p0
.end method

.method static synthetic access$3102(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Z)Z
    .locals 0

    .line 90
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mIsTryingToConnect:Z

    return p1
.end method

.method static synthetic access$3200(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)J
    .locals 2

    .line 90
    iget-wide v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mTryingToConnectSince:J

    return-wide v0
.end method

.method static synthetic access$3300()I
    .locals 1

    .line 90
    sget v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mLastTriedNetworkIdToConnect:I

    return v0
.end method

.method static synthetic access$3400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Z)V
    .locals 0

    .line 90
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->handleUnexceptedError(Z)V

    return-void
.end method

.method static synthetic access$3500(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Landroid/net/NetworkInfo$DetailedState;)V
    .locals 0

    .line 90
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->updateConnectionState(Landroid/net/NetworkInfo$DetailedState;)V

    return-void
.end method

.method static synthetic access$3900(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;I)V
    .locals 0

    .line 90
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->forget(I)V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V
    .locals 0

    .line 90
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->appInitialization()V

    return-void
.end method

.method static synthetic access$4000(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Landroid/app/Dialog;
    .locals 0

    .line 90
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mErrorDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$4002(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 90
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mErrorDialog:Landroid/app/Dialog;

    return-object p1
.end method

.method static synthetic access$4102(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Landroid/net/NetworkInfo$DetailedState;)Landroid/net/NetworkInfo$DetailedState;
    .locals 0

    .line 90
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mLastDetailedState:Landroid/net/NetworkInfo$DetailedState;

    return-object p1
.end method

.method static synthetic access$4200(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V
    .locals 0

    .line 90
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->proceedActivationProcess()V

    return-void
.end method

.method static synthetic access$4300(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/ui/views/TelekomWlanSwitchButton;
    .locals 0

    .line 90
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->wlanFlightModeSwitch:Lde/telekom/epub/ui/views/TelekomWlanSwitchButton;

    return-object p0
.end method

.method static synthetic access$4400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/ui/views/TelekomButton;
    .locals 0

    .line 90
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->continueFtuButton:Lde/telekom/epub/ui/views/TelekomButton;

    return-object p0
.end method

.method static synthetic access$4600(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;
    .locals 0

    .line 90
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mReceiver:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;

    return-object p0
.end method

.method static synthetic access$4700(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Landroid/content/IntentFilter;
    .locals 0

    .line 90
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mReceiverIntentFilter:Landroid/content/IntentFilter;

    return-object p0
.end method

.method static synthetic access$4800(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V
    .locals 0

    .line 90
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->updateStateOfContinueFtuButton()V

    return-void
.end method

.method static synthetic access$4900(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/ui/views/PagingView;
    .locals 0

    .line 90
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiListView:Lde/telekom/epub/ui/views/PagingView;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Ljava/lang/String;
    .locals 0

    .line 90
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->lastConnectionInfo:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$502(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 90
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->lastConnectionInfo:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V
    .locals 0

    .line 90
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->updateAccessPoints()V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Lde/telekom/epub/ui/dialog/WifiDialog;
    .locals 0

    .line 90
    iget-object p0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mDialog:Lde/telekom/epub/ui/dialog/WifiDialog;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;ZZ)V
    .locals 0

    .line 90
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->enableFlightMode(ZZ)V

    return-void
.end method

.method private appInitialization()V
    .locals 3

    .line 726
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->isFirstTimeUsage:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 727
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->continueFtuButton:Lde/telekom/epub/ui/views/TelekomButton;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setEnabled(Z)V

    .line 728
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->proceedActivationProcess()V

    goto :goto_0

    .line 729
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z

    move-result v0

    if-nez v0, :cond_1

    .line 730
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSelectedResellerId()I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_1

    const/4 v0, 0x0

    .line 731
    invoke-virtual {p0, v1, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->showProgressDialog(ZZ)V

    .line 732
    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AppInitializationListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$1;)V

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->initializeApplication(Lde/telekom/epub/business/listener/BusinessServiceListener;)Lde/telekom/epub/business/BusinessCall;

    goto :goto_0

    .line 733
    :cond_1
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mCloseAfterConnected:Z

    if-eqz v0, :cond_2

    .line 734
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->finishActivity()V

    :cond_2
    :goto_0
    return-void
.end method

.method private connect(ILjava/lang/String;)V
    .locals 5

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 743
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->isUserTriggeredConnect:Z

    const-string v2, ""

    if-nez p2, :cond_1

    move-object p2, v2

    .line 744
    :cond_1
    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mLastConnectedSsid:Ljava/lang/String;

    const-string v3, "\""

    .line 745
    invoke-virtual {p2, v3, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mLastConnectedSsid:Ljava/lang/String;

    new-array p2, v1, [Ljava/lang/Object;

    .line 746
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, p2, v3

    const-string v2, "connect to wifi network id: %s"

    invoke-static {v2, p2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 748
    sput p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mLastTriedNetworkIdToConnect:I

    .line 751
    iget p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mLastPriority:I

    const v2, 0xf4240

    if-le p2, v2, :cond_4

    new-array p2, v3, [Ljava/lang/Object;

    const-string v2, "mLastPriority > 1000000"

    .line 752
    invoke-static {v2, p2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 753
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiAccessPoints:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    sub-int/2addr p2, v1

    :goto_0
    if-ltz p2, :cond_3

    .line 754
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiAccessPoints:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    .line 755
    invoke-virtual {v2}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getNetworkId()I

    move-result v4

    if-eq v4, v0, :cond_2

    .line 756
    new-instance v4, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v4}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    .line 757
    invoke-virtual {v2}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getNetworkId()I

    move-result v2

    iput v2, v4, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 758
    iput v3, v4, Landroid/net/wifi/WifiConfiguration;->priority:I

    .line 759
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v2, v4}, Landroid/net/wifi/WifiManager;->updateNetwork(Landroid/net/wifi/WifiConfiguration;)I

    :cond_2
    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    .line 762
    :cond_3
    iput v3, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mLastPriority:I

    .line 766
    :cond_4
    new-instance p2, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {p2}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    .line 767
    iput p1, p2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 768
    iget v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mLastPriority:I

    add-int/2addr v0, v1

    iput v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mLastPriority:I

    iput v0, p2, Landroid/net/wifi/WifiConfiguration;->priority:I

    new-array v0, v1, [Ljava/lang/Object;

    .line 769
    iget v2, p2, Landroid/net/wifi/WifiConfiguration;->priority:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v3

    const-string v2, "config.priority=%s"

    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 770
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0, p2}, Landroid/net/wifi/WifiManager;->updateNetwork(Landroid/net/wifi/WifiConfiguration;)I

    move-result p2

    new-array v0, v1, [Ljava/lang/Object;

    .line 771
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v0, v3

    const-string/jumbo p2, "updateNetwork()=%s"

    invoke-static {p2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 772
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->saveNetworks()V

    .line 774
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {p2, p1, v1}, Landroid/net/wifi/WifiManager;->enableNetwork(IZ)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 775
    sput-boolean v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mIsCaptivePortalFirstTime:Z

    .line 776
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mIsTryingToConnect:Z

    .line 777
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mTryingToConnectSince:J

    .line 779
    :cond_5
    invoke-virtual {p0, v1, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->showProgressDialog(ZZ)V

    .line 780
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->reconnect()Z

    return-void
.end method

.method private connectListeners()V
    .locals 3

    .line 785
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiListView:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 786
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiListView:Lde/telekom/epub/ui/views/PagingView;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PagingView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 787
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->wlanFlightModeSwitch:Lde/telekom/epub/ui/views/TelekomWlanSwitchButton;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanFlightModeSwitchStateChangeListener;

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WlanFlightModeSwitchStateChangeListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomWlanSwitchButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v0, 0x7f0800f1

    .line 788
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 794
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWPSButton:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$2;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private enableFlightMode(ZZ)V
    .locals 1

    if-eqz p2, :cond_0

    .line 713
    invoke-static {p1, p0}, Lde/telekom/epub/utils/Utils;->switchFlightMode(ZLandroid/content/Context;)V

    .line 715
    :cond_0
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->wlanFlightModeSwitch:Lde/telekom/epub/ui/views/TelekomWlanSwitchButton;

    xor-int/lit8 v0, p1, 0x1

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/views/TelekomWlanSwitchButton;->setChecked(Z)V

    const/4 p2, 0x0

    const/16 v0, 0x8

    if-eqz p1, :cond_1

    .line 717
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->flightModeAreaInactive:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 718
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->flightModeAreaActive:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 720
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->flightModeAreaActive:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 721
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->flightModeAreaInactive:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private finishActivity()V
    .locals 3

    .line 805
    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$3;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->checkNetworkConnectionAsync(ZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;Z)V

    return-void
.end method

.method private forget(I)V
    .locals 1

    .line 840
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->refreshWifiState()V

    .line 841
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0, p1}, Landroid/net/wifi/WifiManager;->removeNetwork(I)Z

    .line 842
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->saveNetworks()V

    return-void
.end method

.method private handleIntent(Landroid/content/Intent;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 857
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    const-string v0, "de.telekom.epub.intent.ACTION_WIFI_SETTINGS_CLOSE_ON_CONNECTION"

    .line 859
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mCloseAfterConnected:Z

    :cond_1
    return-void
.end method

.method private handleUnexceptedError(Z)V
    .locals 1

    .line 865
    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$4;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$4;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Z)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private initCommonViews()V
    .locals 5

    .line 968
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->initHeaderViews()V

    .line 969
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->isFirstTimeUsage:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 970
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->initFirstTimeUsageViews()V

    goto :goto_0

    :cond_0
    const v0, 0x7f0800f1

    .line 972
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    const v0, 0x7f0800c0

    .line 974
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f080600

    .line 975
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mTipArea:Landroid/widget/LinearLayout;

    const v0, 0x7f0805fe

    .line 976
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mTipText:Landroid/widget/TextView;

    const v0, 0x7f080601

    .line 978
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    iput-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWPSWifiArea:Landroid/widget/LinearLayout;

    const v2, 0x7f080603

    .line 980
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/TelekomWlanSwitchButton;

    iput-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->wlanFlightModeSwitch:Lde/telekom/epub/ui/views/TelekomWlanSwitchButton;

    const v2, 0x7f080602

    .line 982
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    new-instance v3, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$8;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$8;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, 0x7f0805fb

    .line 988
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    new-instance v3, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$9;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$9;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, 0x7f0805f7

    .line 995
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    iput-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->flightModeAreaActive:Landroid/widget/LinearLayout;

    const v2, 0x7f0805f8

    .line 996
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    iput-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->flightModeAreaInactive:Landroid/widget/LinearLayout;

    .line 998
    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->isFirstTimeUsage:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    .line 999
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    invoke-virtual {v2, v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefIsWifiActive(Z)V

    .line 1000
    invoke-direct {p0, v1, v3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->enableFlightMode(ZZ)V

    goto :goto_1

    .line 1002
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsWifiActive()Z

    move-result v2

    xor-int/2addr v2, v3

    .line 1003
    invoke-direct {p0, v2, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->enableFlightMode(ZZ)V

    .line 1007
    :goto_1
    new-instance v2, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;

    invoke-direct {v2, p0, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Landroid/content/Context;)V

    iput-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiListAdapter:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;

    const v2, 0x7f0800e6

    .line 1009
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/PagingView;

    iput-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiListView:Lde/telekom/epub/ui/views/PagingView;

    .line 1010
    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/PagingView;->setLongClickable(Z)V

    .line 1011
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiListView:Lde/telekom/epub/ui/views/PagingView;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiListAdapter:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;

    sget v4, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mNumberOfApsPerPage:I

    invoke-virtual {v2, v3, v4}, Lde/telekom/epub/ui/views/PagingView;->setListAdapter(Landroid/widget/ListAdapter;I)V

    const v2, 0x7f0805fc

    .line 1014
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWlanConnectionStateText:Landroid/widget/TextView;

    const v2, 0x7f0805ee

    .line 1015
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mScanWlanButton:Landroid/view/View;

    .line 1016
    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1017
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWPSButton:Landroid/view/View;

    .line 1019
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->connectListeners()V

    return-void
.end method

.method private initFirstTimeUsageViews()V
    .locals 5

    const v0, 0x7f0805fa

    .line 898
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const/16 v1, 0x8

    .line 899
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    const v0, 0x7f0805f5

    .line 901
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const v1, 0x7f0805f6

    .line 903
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 904
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0e0550

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 906
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "${PRODUCT_NAME}"

    .line 905
    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 907
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x0

    .line 908
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const v0, 0x7f0800c2

    .line 910
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    .line 911
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const v0, 0x7f0805f9

    .line 913
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 914
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 915
    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$5;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$5;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initHeaderViews()V
    .locals 2

    const v0, 0x7f0800b9

    .line 934
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 935
    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->isFirstTimeUsage:Z

    if-eqz v1, :cond_0

    const v1, 0x7f0e058b

    .line 936
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    const v0, 0x7f0800bc

    .line 937
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->continueFtuButton:Lde/telekom/epub/ui/views/TelekomButton;

    const v1, 0x7f0e008f

    .line 938
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setText(I)V

    .line 939
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->continueFtuButton:Lde/telekom/epub/ui/views/TelekomButton;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$6;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$6;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 946
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->continueFtuButton:Lde/telekom/epub/ui/views/TelekomButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setEnabled(Z)V

    .line 947
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->continueFtuButton:Lde/telekom/epub/ui/views/TelekomButton;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const v1, 0x7f0e058a

    .line 949
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    :goto_0
    const v0, 0x7f0800ba

    .line 951
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 952
    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$7;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$7;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, 0x7f060108

    .line 963
    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    return-void
.end method

.method private proceedActivationProcess()V
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 1233
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->showProgressDialog(ZZ)V

    .line 1235
    :try_start_0
    invoke-static {}, Lde/telekom/epub/business/DataFacade;->useTimeFromServerAsSystemSetting()V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1237
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 1239
    :goto_0
    invoke-static {}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->getInstance()Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;

    move-result-object v0

    .line 1240
    new-instance v1, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;

    iget-boolean v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->isFirstTimeUsage:Z

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/listeners/FirstTimeUsageRequestListenerImpl;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Z)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->addRequestListener(Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager$FirstTimeUsageRequestListener;)V

    .line 1242
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/utils/FirstTimeUsageRequestsManager;->selectLanguage(Ljava/util/Locale;)V

    return-void
.end method

.method private refreshWifiState()V
    .locals 4

    .line 1207
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsWifiActive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1208
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mTipArea:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1209
    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$EnableWifiAsyncTask;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$EnableWifiAsyncTask;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$1;)V

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Boolean;

    const/4 v3, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    aput-object v1, v2, v3

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$EnableWifiAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_0
    return-void
.end method

.method private requireKeyStore(Landroid/net/wifi/WifiConfiguration;)Z
    .locals 1

    .line 1248
    invoke-static {p1}, Lde/telekom/epub/ui/dialog/WifiDialog;->requireKeyStore(Landroid/net/wifi/WifiConfiguration;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    invoke-static {}, Lde/telekom/epub/utils/wifi/KeyStore;->getInstance()Lde/telekom/epub/utils/wifi/KeyStore;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/utils/wifi/KeyStore;->test()I

    move-result p1

    if-eq p1, v0, :cond_0

    .line 1249
    invoke-static {}, Lde/telekom/epub/utils/wifi/Credentials;->getInstance()Lde/telekom/epub/utils/wifi/Credentials;

    move-result-object p1

    invoke-virtual {p1, p0}, Lde/telekom/epub/utils/wifi/Credentials;->unlock(Landroid/content/Context;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private saveNetworks()V
    .locals 1

    .line 1257
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->saveConfiguration()Z

    .line 1258
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->updateAccessPoints()V

    return-void
.end method

.method private setConnectionInfo(Landroid/net/NetworkInfo$DetailedState;)V
    .locals 7

    .line 1263
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string v4, "setConnectionInfo detailedState: %s"

    .line 1266
    invoke-static {v4, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v2, v1, [Ljava/lang/Object;

    .line 1267
    iget-object v4, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v4}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v4

    aput-object v4, v2, v3

    const-string v4, "CONNECTION INFO %s"

    invoke-static {v4, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v2, ""

    const/4 v4, 0x0

    if-eqz v0, :cond_e

    if-eq v0, v1, :cond_e

    const/4 v5, 0x2

    if-eq v0, v5, :cond_e

    const/4 v5, 0x3

    const v6, 0x7f0e057e

    if-eq v0, v5, :cond_1

    .line 1367
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->wlanFlightModeSwitch:Lde/telekom/epub/ui/views/TelekomWlanSwitchButton;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TelekomWlanSwitchButton;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1368
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mIsConnectedToNetwork:Z

    if-nez p1, :cond_0

    .line 1369
    invoke-virtual {p0, v6}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    :cond_0
    :goto_0
    const/4 p1, 0x0

    goto/16 :goto_6

    .line 1280
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    .line 1281
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    move-object v0, v2

    .line 1282
    :goto_1
    iget-boolean v5, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mIsConnectedToNetwork:Z

    if-nez v5, :cond_3

    .line 1283
    invoke-virtual {p0, v6}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 1285
    :cond_3
    invoke-static {v0}, Lde/telekom/epub/business/hotspot/HotSpot;->isSSIDaTelekomHotspot(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    const v5, 0x7f0e0586

    new-array v6, v1, [Ljava/lang/Object;

    aput-object v0, v6, v3

    .line 1286
    invoke-virtual {p0, v5, v6}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :cond_4
    if-nez p1, :cond_5

    .line 1289
    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mLastDetailedState:Landroid/net/NetworkInfo$DetailedState;

    if-eqz v5, :cond_0

    :cond_5
    if-nez p1, :cond_6

    .line 1291
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mLastDetailedState:Landroid/net/NetworkInfo$DetailedState;

    :cond_6
    new-array v5, v1, [Ljava/lang/Object;

    aput-object p1, v5, v3

    const-string v6, "detailedState in setConnectionInfo: %s"

    .line 1294
    invoke-static {v6, v5}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1296
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_7

    .line 1297
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mLastConnectedSsid:Ljava/lang/String;

    .line 1299
    :cond_7
    sget-object v5, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$14;->$SwitchMap$android$net$NetworkInfo$DetailedState:[I

    invoke-virtual {p1}, Landroid/net/NetworkInfo$DetailedState;->ordinal()I

    move-result p1

    aget p1, v5, p1

    const v5, 0x7f0e057a

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 1352
    :pswitch_0
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mIsConnectedToNetwork:Z

    goto/16 :goto_5

    .line 1346
    :pswitch_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->hideProgressDialog()V

    .line 1347
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mIsConnectedToNetwork:Z

    goto/16 :goto_5

    .line 1339
    :pswitch_2
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mIsConnectedToNetwork:Z

    if-nez p1, :cond_8

    const p1, 0x7f0e057d

    new-array v4, v1, [Ljava/lang/Object;

    aput-object v0, v4, v3

    .line 1340
    invoke-virtual {p0, p1, v4}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_4

    :cond_8
    new-array p1, v1, [Ljava/lang/Object;

    aput-object v0, p1, v3

    .line 1342
    invoke-virtual {p0, v5, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_4

    .line 1333
    :pswitch_3
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mIsConnectedToNetwork:Z

    const p1, 0x7f0e057c

    .line 1335
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 1336
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->lastConnectionInfo:Ljava/lang/String;

    move-object v4, p1

    goto/16 :goto_5

    .line 1326
    :pswitch_4
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mIsConnectedToNetwork:Z

    if-nez p1, :cond_9

    .line 1327
    invoke-virtual {p0, v1, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->showProgressDialog(ZZ)V

    :cond_9
    const p1, 0x7f0e057b

    new-array v4, v1, [Ljava/lang/Object;

    aput-object v0, v4, v3

    .line 1329
    invoke-virtual {p0, p1, v4}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1330
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->lastConnectionInfo:Ljava/lang/String;

    goto :goto_4

    .line 1308
    :pswitch_5
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getSupplicantState()Landroid/net/wifi/SupplicantState;

    move-result-object p1

    sget-object v4, Landroid/net/wifi/SupplicantState;->DISCONNECTED:Landroid/net/wifi/SupplicantState;

    if-eq p1, v4, :cond_a

    const/4 p1, 0x1

    goto :goto_2

    :cond_a
    const/4 p1, 0x0

    :goto_2
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mIsConnectedToNetwork:Z

    .line 1309
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->hideProgressDialog()V

    .line 1310
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_b

    move-object p1, v2

    goto :goto_3

    :cond_b
    new-array p1, v1, [Ljava/lang/Object;

    aput-object v0, p1, v3

    .line 1313
    invoke-virtual {p0, v5, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1315
    :goto_3
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->lastConnectionInfo:Ljava/lang/String;

    .line 1316
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->updateAccessPoints()V

    .line 1317
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mDialog:Lde/telekom/epub/ui/dialog/WifiDialog;

    if-eqz v0, :cond_d

    .line 1318
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->isFirstTimeUsage:Z

    if-eqz v0, :cond_c

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->continueFtuButton:Lde/telekom/epub/ui/views/TelekomButton;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomButton;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_c

    .line 1319
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->continueFtuButton:Lde/telekom/epub/ui/views/TelekomButton;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setEnabled(Z)V

    .line 1320
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->continueFtuButton:Lde/telekom/epub/ui/views/TelekomButton;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomButton;->performClick()Z

    .line 1322
    :cond_c
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mDialog:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->dismiss()V

    goto :goto_4

    .line 1301
    :pswitch_6
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mIsConnectedToNetwork:Z

    if-nez p1, :cond_0

    const p1, 0x7f0e0579

    new-array v4, v1, [Ljava/lang/Object;

    aput-object v0, v4, v3

    .line 1302
    invoke-virtual {p0, p1, v4}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :cond_d
    :goto_4
    move-object v4, p1

    goto/16 :goto_0

    :cond_e
    :goto_5
    :pswitch_7
    const/4 p1, 0x1

    :goto_6
    new-array v0, v1, [Ljava/lang/Object;

    .line 1375
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    aput-object v5, v0, v3

    const-string v5, "setConnectionInfo shouldShowTip: %s"

    invoke-static {v5, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1377
    sget v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mNumberOfApsPerPage:I

    const v5, 0x7f090028

    if-eqz p1, :cond_f

    .line 1379
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v5}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    sub-int/2addr p1, v1

    sput p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mNumberOfApsPerPage:I

    goto :goto_7

    .line 1381
    :cond_f
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v5}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    sput p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mNumberOfApsPerPage:I

    .line 1383
    :goto_7
    sget p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mNumberOfApsPerPage:I

    if-eq v0, p1, :cond_10

    .line 1384
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->updateAccessPoints()V

    :cond_10
    if-eqz v4, :cond_11

    .line 1387
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWlanConnectionStateText:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1388
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWlanConnectionStateText:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1389
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWlanConnectionStateText:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->invalidate()V

    goto :goto_8

    .line 1391
    :cond_11
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWlanConnectionStateText:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1392
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWlanConnectionStateText:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_8
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_7
        :pswitch_7
        :pswitch_7
    .end packed-switch
.end method

.method private showDialog(Lde/telekom/epub/utils/wifi/WifiAccessPoint;ZZ)V
    .locals 7

    .line 1398
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mDialog:Lde/telekom/epub/ui/dialog/WifiDialog;

    if-eqz v0, :cond_0

    .line 1399
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->dismiss()V

    .line 1401
    :cond_0
    new-instance v0, Lde/telekom/epub/ui/dialog/WifiDialog;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p0

    move-object v4, p1

    move v5, p2

    move v6, p3

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/ui/dialog/WifiDialog;-><init>(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;Lde/telekom/epub/utils/wifi/WifiAccessPoint;ZZ)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mDialog:Lde/telekom/epub/ui/dialog/WifiDialog;

    .line 1402
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->isFinishing()Z

    move-result p2

    if-nez p2, :cond_2

    if-eqz p1, :cond_1

    .line 1403
    invoke-virtual {p1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSecurity()I

    move-result p1

    const/4 p2, 0x3

    if-ne p1, p2, :cond_1

    .line 1404
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mDialog:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/WifiDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    const/16 p2, 0x31

    .line 1405
    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/4 p2, 0x0

    .line 1406
    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 1407
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mDialog:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-virtual {p2}, Lde/telekom/epub/ui/dialog/WifiDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 1409
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mDialog:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/WifiDialog;->show()V

    :cond_2
    return-void
.end method

.method private startWPS()V
    .locals 2

    .line 1567
    new-instance v0, Landroid/net/wifi/WpsInfo;

    invoke-direct {v0}, Landroid/net/wifi/WpsInfo;-><init>()V

    const/4 v1, 0x0

    .line 1568
    iput v1, v0, Landroid/net/wifi/WpsInfo;->setup:I

    .line 1569
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-static {v1, v0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->startWpsPbc(Landroid/net/wifi/WifiManager;Landroid/net/wifi/WpsInfo;)V

    return-void
.end method

.method private updateAccessPoints()V
    .locals 10

    const/4 v0, 0x0

    .line 1415
    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mConnectedAP:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    .line 1417
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    .line 1418
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->removeDoubleQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1419
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1421
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v2}, Landroid/net/wifi/WifiManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_3

    .line 1423
    iput v4, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mLastPriority:I

    .line 1424
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/WifiConfiguration;

    new-array v6, v3, [Ljava/lang/Object;

    .line 1425
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "\n"

    const-string v9, "; "

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v4

    const-string v7, "config=%s"

    invoke-static {v7, v6}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1426
    iget v6, v5, Landroid/net/wifi/WifiConfiguration;->priority:I

    iget v7, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mLastPriority:I

    if-le v6, v7, :cond_0

    .line 1427
    iget v6, v5, Landroid/net/wifi/WifiConfiguration;->priority:I

    iput v6, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mLastPriority:I

    new-array v7, v3, [Ljava/lang/Object;

    .line 1428
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v7, v4

    const-string v6, "mLastPriority:=%s"

    invoke-static {v6, v7}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1431
    :cond_0
    iget v6, v5, Landroid/net/wifi/WifiConfiguration;->status:I

    if-nez v6, :cond_1

    const/4 v6, 0x2

    .line 1432
    iput v6, v5, Landroid/net/wifi/WifiConfiguration;->status:I

    .line 1434
    :cond_1
    new-instance v6, Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    invoke-direct {v6, v5}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    if-eqz v0, :cond_2

    .line 1435
    invoke-virtual {v6}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSsid()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 1436
    iput-object v6, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mConnectedAP:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    goto :goto_0

    .line 1438
    :cond_2
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1443
    :cond_3
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v2}, Landroid/net/wifi/WifiManager;->getScanResults()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_a

    .line 1445
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/ScanResult;

    .line 1447
    iget-object v6, v5, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    if-eqz v6, :cond_4

    iget-object v6, v5, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-eqz v6, :cond_4

    iget-object v6, v5, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    const-string v7, "[IBSS]"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_5

    goto :goto_1

    .line 1451
    :cond_5
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v7, 0x0

    :cond_6
    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    .line 1452
    invoke-virtual {v8, v5}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->update(Landroid/net/wifi/ScanResult;)Z

    move-result v8

    if-eqz v8, :cond_6

    const/4 v7, 0x1

    goto :goto_2

    :cond_7
    if-nez v7, :cond_4

    .line 1457
    new-instance v6, Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    invoke-direct {v6, v5}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;-><init>(Landroid/net/wifi/ScanResult;)V

    if-eqz v0, :cond_9

    .line 1458
    invoke-virtual {v6}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSsid()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    .line 1459
    iget-object v7, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mConnectedAP:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    if-eqz v7, :cond_8

    .line 1460
    invoke-virtual {v7, v5}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->update(Landroid/net/wifi/ScanResult;)Z

    goto :goto_1

    .line 1462
    :cond_8
    iput-object v6, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mConnectedAP:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    goto :goto_1

    .line 1465
    :cond_9
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1471
    :cond_a
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiAccessPoints:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1472
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    .line 1474
    invoke-virtual {v1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSsid()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isSsidAHotSpotOrPartnerNetwork(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_c

    invoke-virtual {v1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getLevel()I

    move-result v2

    const/4 v5, -0x1

    if-eq v2, v5, :cond_d

    .line 1475
    :cond_c
    invoke-virtual {v1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getLevel()I

    move-result v2

    if-le v2, v3, :cond_b

    .line 1476
    :cond_d
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiAccessPoints:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 1479
    :cond_e
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiAccessPoints:Ljava/util/List;

    new-instance v1, Lde/telekom/epub/utils/wifi/WifiAccessPointComparator;

    invoke-direct {v1}, Lde/telekom/epub/utils/wifi/WifiAccessPointComparator;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1481
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mConnectedAP:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    if-eqz v0, :cond_f

    .line 1482
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiAccessPoints:Ljava/util/List;

    invoke-interface {v1, v4, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 1484
    :cond_f
    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$13;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$13;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private updateConnectionState(Landroid/net/NetworkInfo$DetailedState;)V
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string/jumbo v3, "updateConnectionState state: %s"

    .line 1504
    invoke-static {v3, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1506
    sget-object v1, Landroid/net/NetworkInfo$DetailedState;->CONNECTED:Landroid/net/NetworkInfo$DetailedState;

    if-ne p1, v1, :cond_2

    .line 1507
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->waitingForConnectedAsyncTask:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;

    if-eqz v1, :cond_0

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;->access$5000(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1508
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string/jumbo v1, "wifi is connected, now we start the waiting for completed Task"

    .line 1509
    invoke-static {v1}, Lde/telekom/epub/utils/wifi/WiFiUtils;->logWifiExtra(Ljava/lang/String;)V

    .line 1511
    :cond_1
    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->isUserTriggeredConnect:Z

    if-eqz v1, :cond_3

    .line 1512
    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;

    const/4 v3, 0x0

    invoke-direct {v1, p0, v3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$1;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->waitingForConnectedAsyncTask:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;

    new-array v2, v2, [Ljava/lang/Void;

    .line 1513
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$AyncTaskWaitForConnected;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 1517
    :cond_2
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->setResult(I)V

    :cond_3
    :goto_0
    if-eqz p1, :cond_5

    .line 1520
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mLastDetailedState:Landroid/net/NetworkInfo$DetailedState;

    sget-object v2, Landroid/net/NetworkInfo$DetailedState;->AUTHENTICATING:Landroid/net/NetworkInfo$DetailedState;

    if-ne v1, v2, :cond_4

    sget-object v1, Landroid/net/NetworkInfo$DetailedState;->DISCONNECTED:Landroid/net/NetworkInfo$DetailedState;

    if-ne p1, v1, :cond_4

    .line 1521
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->handleUnexceptedError(Z)V

    .line 1523
    :cond_4
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mLastDetailedState:Landroid/net/NetworkInfo$DetailedState;

    .line 1526
    :cond_5
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->setConnectionInfo(Landroid/net/NetworkInfo$DetailedState;)V

    return-void
.end method

.method private updateStateOfContinueFtuButton()V
    .locals 2

    .line 1024
    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$10;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$10;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->checkNetworkConnectionAsync(ZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;Z)V

    return-void
.end method

.method private updateTipText(Z)V
    .locals 4

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 1531
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string/jumbo v1, "updateTipText: %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const v0, 0x7f0800f1

    if-eqz p1, :cond_0

    .line 1533
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mTipText:Landroid/widget/TextView;

    const v1, 0x7f0e0589

    const v3, 0x7f0e0329

    invoke-static {p0, v1, v3}, Lde/telekom/epub/ui/utils/IconFontUtils;->createIconFontSpannableString(Landroid/content/Context;II)Landroid/text/SpannableString;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1535
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 1537
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mTipText:Landroid/widget/TextView;

    const v1, 0x7f0e0588

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1538
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private updateWifiState(I)V
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 1544
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string/jumbo v2, "updateWifiState: %s"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v1, 0x0

    const/4 v2, 0x3

    if-ne p1, v2, :cond_0

    .line 1546
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->hideProgressDialog()V

    .line 1547
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiListView:Lde/telekom/epub/ui/views/PagingView;

    const v0, 0x7f0e0626

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/PagingView;->setEmptyViewText(Ljava/lang/String;)V

    .line 1548
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->startScan()Z

    .line 1549
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->updateAccessPoints()V

    goto :goto_0

    :cond_0
    if-ne p1, v0, :cond_1

    .line 1551
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->hideProgressDialog()V

    .line 1552
    iput-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mLastDetailedState:Landroid/net/NetworkInfo$DetailedState;

    .line 1553
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiAccessPoints:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 1554
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiListView:Lde/telekom/epub/ui/views/PagingView;

    const-string v0, ""

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/PagingView;->setEmptyViewText(Ljava/lang/String;)V

    .line 1556
    :cond_1
    :goto_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsWifiActive()Z

    move-result p1

    .line 1558
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->wlanFlightModeSwitch:Lde/telekom/epub/ui/views/TelekomWlanSwitchButton;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomWlanSwitchButton;->setChecked(Z)V

    .line 1559
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiListAdapter:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->setShowAddNetworkItem(Z)V

    .line 1560
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiListAdapter:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiListAdapter;->notifyDataSetChanged()V

    .line 1561
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWlanConnectionStateText:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    const/16 v3, 0x8

    :goto_1
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1562
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->updateTipText(Z)V

    .line 1563
    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->setConnectionInfo(Landroid/net/NetworkInfo$DetailedState;)V

    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f0805f4

    return v0
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    const/4 v0, 0x0

    .line 1050
    :try_start_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, -0x3

    const/4 v1, -0x1

    if-ne p2, p1, :cond_2

    .line 1056
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mSelectedAP:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    if-eqz p1, :cond_2

    .line 1057
    invoke-virtual {p1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getNetworkId()I

    move-result p1

    .line 1058
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mConnectedAP:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    if-eqz p2, :cond_1

    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mSelectedAP:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    invoke-virtual {p2}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSsid()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mConnectedAP:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    invoke-virtual {v0}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSsid()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    if-ne p1, v1, :cond_0

    .line 1061
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result p1

    .line 1063
    :cond_0
    sput v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mLastTriedNetworkIdToConnect:I

    .line 1064
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {p2}, Landroid/net/wifi/WifiManager;->disconnect()Z

    .line 1066
    :cond_1
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->forget(I)V

    goto/16 :goto_0

    :cond_2
    if-eq p2, v1, :cond_3

    const p1, 0x11111111

    if-ne p2, p1, :cond_a

    .line 1067
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mDialog:Lde/telekom/epub/ui/dialog/WifiDialog;

    if-eqz p1, :cond_a

    .line 1069
    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/WifiDialog;->getConfig()Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    if-nez p1, :cond_4

    .line 1072
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mSelectedAP:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getConfig()Landroid/net/wifi/WifiConfiguration;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->requireKeyStore(Landroid/net/wifi/WifiConfiguration;)Z

    move-result p1

    if-nez p1, :cond_a

    .line 1073
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mSelectedAP:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    invoke-virtual {p1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getNetworkId()I

    move-result p1

    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mSelectedAP:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    invoke-virtual {p2}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSsid()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->connect(ILjava/lang/String;)V

    goto/16 :goto_0

    .line 1075
    :cond_4
    iget-object p2, p1, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    aget-object p2, p2, v0

    const/4 v2, 0x1

    if-nez p2, :cond_5

    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mSelectedAP:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSecurity()I

    move-result p2

    if-ne p2, v2, :cond_5

    .line 1076
    invoke-direct {p0, v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->handleUnexceptedError(Z)V

    goto :goto_0

    .line 1077
    :cond_5
    iget p2, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-eq p2, v1, :cond_7

    .line 1078
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {p2, p1}, Landroid/net/wifi/WifiManager;->updateNetwork(Landroid/net/wifi/WifiConfiguration;)I

    .line 1079
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->saveNetworks()V

    .line 1080
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mDialog:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-virtual {p2}, Lde/telekom/epub/ui/dialog/WifiDialog;->isEdit()Z

    move-result p2

    if-nez p2, :cond_6

    .line 1081
    iget p2, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-direct {p0, p2, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->connect(ILjava/lang/String;)V

    goto :goto_0

    .line 1083
    :cond_6
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->disconnect()Z

    move-result p1

    if-eqz p1, :cond_a

    .line 1084
    sput-boolean v2, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mIsCaptivePortalFirstTime:Z

    .line 1085
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mIsTryingToConnect:Z

    .line 1086
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mTryingToConnectSince:J

    .line 1087
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->reconnect()Z

    goto :goto_0

    .line 1091
    :cond_7
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {p2, p1}, Landroid/net/wifi/WifiManager;->addNetwork(Landroid/net/wifi/WifiConfiguration;)I

    move-result p2

    if-eq p2, v1, :cond_a

    .line 1093
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v1, p2, v0}, Landroid/net/wifi/WifiManager;->enableNetwork(IZ)Z

    .line 1094
    iput p2, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 1095
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mDialog:Lde/telekom/epub/ui/dialog/WifiDialog;

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/WifiDialog;->isEdit()Z

    move-result v0

    if-nez v0, :cond_8

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->requireKeyStore(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1096
    :cond_8
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->saveNetworks()V

    .line 1098
    :cond_9
    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-direct {p0, p2, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->connect(ILjava/lang/String;)V

    :cond_a
    :goto_0
    const/4 p1, 0x0

    .line 1102
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mSelectedAP:Lde/telekom/epub/utils/wifi/WifiAccessPoint;

    return-void

    :catch_0
    move-exception p1

    new-array p2, v0, [Ljava/lang/Object;

    const-string v0, "Dialog button has been pressed but the activity seems not to be available anymore. Fix this quick fix if you know a real solution."

    .line 1052
    invoke-static {p1, v0, p2}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 1111
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 1112
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f090028

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    sput p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mNumberOfApsPerPage:I

    .line 1113
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->showStatusBarNonFullscreen()V

    const p1, 0x7f0b012e

    .line 1114
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->setContentView(I)V

    .line 1115
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->handleIntent(Landroid/content/Intent;)V

    .line 1116
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->isFirstTimeUsage:Z

    if-eqz p1, :cond_0

    .line 1117
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->disableHomeButton()V

    .line 1119
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->initCommonViews()V

    .line 1121
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string/jumbo v0, "wifi"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiManager:Landroid/net/wifi/WifiManager;

    const p1, 0x7f0e0582

    .line 1123
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mOpenNetworkText:Ljava/lang/String;

    const p1, 0x7f0e0583

    .line 1124
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mSavedNetworkText:Ljava/lang/String;

    const p1, 0x7f0e0584

    .line 1125
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mSecuredNetworkText:Ljava/lang/String;

    .line 1126
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->disableShowMandataryUpdate()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 1135
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 1136
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    .line 1137
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mReceiver:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;

    if-eqz v0, :cond_0

    .line 1139
    :try_start_0
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 1141
    invoke-static {v0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 4

    .line 1164
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    const-string v0, "power"

    .line 1165
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 1166
    invoke-virtual {v0}, Landroid/os/PowerManager;->isScreenOn()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1168
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mReceiver:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;

    if-nez v0, :cond_0

    .line 1169
    new-instance v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mReceiver:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;

    .line 1171
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mReceiverIntentFilter:Landroid/content/IntentFilter;

    if-nez v0, :cond_1

    .line 1172
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mReceiverIntentFilter:Landroid/content/IntentFilter;

    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    .line 1173
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1174
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mReceiverIntentFilter:Landroid/content/IntentFilter;

    const-string v1, "android.net.wifi.SCAN_RESULTS"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1175
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mReceiverIntentFilter:Landroid/content/IntentFilter;

    const-string v1, "android.net.wifi.NETWORK_IDS_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1176
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mReceiverIntentFilter:Landroid/content/IntentFilter;

    const-string v1, "android.net.wifi.supplicant.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1177
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mReceiverIntentFilter:Landroid/content/IntentFilter;

    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1178
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mReceiverIntentFilter:Landroid/content/IntentFilter;

    const-string v1, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1180
    :cond_1
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$11;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$11;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1186
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->refreshWifiState()V

    .line 1188
    :cond_2
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->isFirstTimeUsage:Z

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    .line 1189
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->isUserTriggeredConnect:Z

    .line 1190
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->disableHomeButton()V

    .line 1191
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$12;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$12;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1197
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_0

    :cond_3
    const/4 v0, 0x1

    .line 1199
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->isUserTriggeredConnect:Z

    .line 1202
    :goto_0
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->mWifiListView:Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/PagingView;->getPageButtonViewListener()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    return-void
.end method

.method protected onStop()V
    .locals 0

    .line 1148
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onStop()V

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
