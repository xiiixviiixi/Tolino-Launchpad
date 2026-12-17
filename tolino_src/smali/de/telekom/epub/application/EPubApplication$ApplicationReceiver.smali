.class final Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;
.super Landroid/content/BroadcastReceiver;
.source "EPubApplication.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/application/EPubApplication;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ApplicationReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/application/EPubApplication;


# direct methods
.method private constructor <init>(Lde/telekom/epub/application/EPubApplication;)V
    .locals 0

    .line 153
    iput-object p1, p0, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;->this$0:Lde/telekom/epub/application/EPubApplication;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/application/EPubApplication;Lde/telekom/epub/application/EPubApplication$1;)V
    .locals 0

    .line 153
    invoke-direct {p0, p1}, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;-><init>(Lde/telekom/epub/application/EPubApplication;)V

    return-void
.end method

.method private receiverAppRefresh(Landroid/content/Intent;)V
    .locals 4

    .line 339
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 340
    new-instance v1, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver$3;-><init>(Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;)V

    const-string v2, "delay"

    .line 347
    invoke-virtual {p1, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 348
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    :cond_0
    const/16 p1, 0x12c

    :goto_0
    int-to-long v2, p1

    .line 352
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private receiverConnectivity()V
    .locals 4

    .line 260
    iget-object v0, p0, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;->this$0:Lde/telekom/epub/application/EPubApplication;

    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 261
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 262
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getIpAddress()I

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    .line 263
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getIpAddress()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v1

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x1

    aput-object v0, v2, v3

    const-string/jumbo v0, "sync ApplicationReceiver CONNECTIVITY_ACTION get ip %d ssid %s"

    invoke-static {v0, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 264
    sget-boolean v0, Lde/telekom/epub/application/EPubApplication;->isReadyToPull:Z

    if-eqz v0, :cond_2

    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isWifiEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    new-array v0, v1, [Ljava/lang/Object;

    const-string/jumbo v2, "sync ApplicationReceiver start sync"

    .line 265
    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 266
    sput-boolean v1, Lde/telekom/epub/application/EPubApplication;->isReadyToPull:Z

    .line 269
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->getCurrentActivity()Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    instance-of v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    if-eqz v0, :cond_0

    .line 270
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->getCurrentActivity()Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;

    .line 271
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getDeliverable()Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    goto :goto_0

    .line 273
    :cond_0
    invoke-static {v3, v3}, Lde/telekom/epub/business/DataFacade;->getDeliverableOfLastReading(ZZ)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_2

    .line 276
    new-instance v1, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver$2;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver$2;-><init>(Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->synchronizeOnWakeUpNotDeleteToken(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/listener/BusinessServiceListener;)V

    goto :goto_1

    :cond_1
    new-array v0, v1, [Ljava/lang/Object;

    const-string/jumbo v1, "sync ApplicationReceiver CONNECTIVITY_ACTION get no ip "

    .line 332
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2
    :goto_1
    return-void
.end method

.method private receiverScreenOn()V
    .locals 4

    .line 229
    sget-boolean v0, Lde/telekom/epub/application/EPubApplication;->isGoingToSleep:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 230
    sput-boolean v1, Lde/telekom/epub/application/EPubApplication;->isGoingToSleep:Z

    .line 231
    iget-object v0, p0, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;->this$0:Lde/telekom/epub/application/EPubApplication;

    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/CTMUtil;->enableCTM(Landroid/content/Context;)V

    .line 233
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsWifiActive()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->is2StepsSuspend()Z

    move-result v0

    if-nez v0, :cond_2

    .line 235
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isWifiConnected()Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    .line 236
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isWifiEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 237
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->getCurrentActivity()Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    if-eqz v0, :cond_1

    new-array v0, v1, [Ljava/lang/Object;

    const-string/jumbo v3, "sync ApplicationReceiver connect wifi by app"

    .line 238
    invoke-static {v3, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 239
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->getCurrentActivity()Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    new-instance v3, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver$1;

    invoke-direct {v3, p0}, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver$1;-><init>(Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;)V

    invoke-virtual {v0, v1, v1, v2, v3}, Lde/telekom/epub/ui/activities/BaseActivity;->connectToWifiIfUserHasNotDisableWifi(ZZZLde/telekom/epub/business/listener/BusinessServiceListener;)V

    .line 255
    :cond_1
    sput-boolean v2, Lde/telekom/epub/application/EPubApplication;->isReadyToPull:Z

    :cond_2
    return-void
.end method

.method private receiverScreenshot(Landroid/content/Intent;)V
    .locals 3

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "== Screenshot receiver =="

    .line 356
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v0, "android.intent.EXTRA_FB_SCREENSHOT_DELAY"

    .line 359
    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    const/16 v2, 0x5dc

    if-eqz v1, :cond_0

    .line 360
    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 362
    :cond_0
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v0, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver$4;

    invoke-direct {v0, p0}, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver$4;-><init>(Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;)V

    int-to-long v1, v2

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private receiverSleepMode()V
    .locals 1

    const/4 v0, 0x0

    .line 215
    sput-boolean v0, Lde/telekom/epub/application/EPubApplication;->isReadyToPull:Z

    const/4 v0, 0x1

    .line 216
    sput-boolean v0, Lde/telekom/epub/application/EPubApplication;->isGoingToSleep:Z

    return-void
.end method

.method private receiverTimeActions(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 220
    sget-boolean v0, Lde/telekom/epub/application/EPubApplication;->isGoingToSleep:Z

    if-nez v0, :cond_0

    .line 221
    invoke-static {p1, p2}, Lde/telekom/epub/utils/CTMUtil;->updateCTM(Landroid/content/Context;Landroid/content/Intent;)V

    .line 225
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;->this$0:Lde/telekom/epub/application/EPubApplication;

    invoke-virtual {p1}, Lde/telekom/epub/application/EPubApplication;->getCurrentActivity()Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/debug/BatteryLogger;->write(Landroid/app/Activity;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5

    .line 156
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const-string v0, "power"

    .line 157
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 158
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "sync ApplicationReceiver broadcast receiver "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " connected "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 159
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isWifiConnected()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " enabled "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 160
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isWifiEnabled()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " active "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsWifiActive()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " isReadyToPull "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v3, Lde/telekom/epub/application/EPubApplication;->isReadyToPull:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " isScreenOn "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_0

    .line 163
    invoke-virtual {v0}, Landroid/os/PowerManager;->isScreenOn()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "n/a"

    :goto_0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v2, v1, [Ljava/lang/Object;

    .line 158
    invoke-static {v0, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 166
    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    new-array p1, v1, [Ljava/lang/Object;

    const-string p2, "The received action in EPubApplication was NULL"

    .line 167
    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 171
    :cond_2
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const/4 v2, -0x1

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v4, 0x1

    sparse-switch v3, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    const-string v3, "android.intent.action.mtp_storage_add"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/16 v2, 0x9

    goto/16 :goto_1

    :sswitch_1
    const-string v3, "android.intent.action.TIME_SET"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v2, 0x2

    goto/16 :goto_1

    :sswitch_2
    const-string v3, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v2, 0x3

    goto/16 :goto_1

    :sswitch_3
    const-string v3, "android.net.wifi.supplicant.CONNECTION_CHANGE"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v2, 0x5

    goto :goto_1

    :sswitch_4
    const-string v3, "ACTION_SLEEP_MODE_START"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v2, 0x0

    goto :goto_1

    :sswitch_5
    const-string v3, "android.intent.POWER_MENU_OPENED"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/16 v2, 0xb

    goto :goto_1

    :sswitch_6
    const-string v3, "android.intent.action.EINK_APPLICATION_REFRESH"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v2, 0x7

    goto :goto_1

    :sswitch_7
    const-string v3, "android.intent.POWER_MENU_CLOSED"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/16 v2, 0xc

    goto :goto_1

    :sswitch_8
    const-string v3, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v2, 0x6

    goto :goto_1

    :sswitch_9
    const-string v3, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v2, 0x4

    goto :goto_1

    :sswitch_a
    const-string v3, "android.intent.action.TIME_TICK"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v2, 0x1

    goto :goto_1

    :sswitch_b
    const-string v3, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/16 v2, 0xa

    goto :goto_1

    :sswitch_c
    const-string v3, "android.intent.action.SCREENSHOT"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/16 v2, 0x8

    :cond_3
    :goto_1
    packed-switch v2, :pswitch_data_0

    :pswitch_0
    goto :goto_2

    .line 206
    :pswitch_1
    sget-boolean p1, Lde/telekom/epub/utils/ScreenHelper;->wasPreloaderEnabledFlag:Z

    if-eqz p1, :cond_4

    .line 207
    sput-boolean v1, Lde/telekom/epub/utils/ScreenHelper;->wasPreloaderEnabledFlag:Z

    .line 208
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->entryPreloading()Z

    goto :goto_2

    .line 200
    :pswitch_2
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->isPreloading()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 201
    sput-boolean v4, Lde/telekom/epub/utils/ScreenHelper;->wasPreloaderEnabledFlag:Z

    .line 202
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    goto :goto_2

    .line 196
    :pswitch_3
    iget-object v0, p0, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;->this$0:Lde/telekom/epub/application/EPubApplication;

    invoke-static {v0, p1, p2}, Lde/telekom/epub/application/EPubApplication;->access$000(Lde/telekom/epub/application/EPubApplication;Landroid/content/Context;Landroid/content/Intent;)V

    .line 197
    iget-object p1, p0, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;->this$0:Lde/telekom/epub/application/EPubApplication;

    invoke-static {p1, p2}, Lde/telekom/epub/application/EPubApplication;->access$100(Lde/telekom/epub/application/EPubApplication;Landroid/content/Intent;)V

    goto :goto_2

    .line 192
    :pswitch_4
    invoke-direct {p0, p2}, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;->receiverScreenshot(Landroid/content/Intent;)V

    goto :goto_2

    .line 189
    :pswitch_5
    invoke-direct {p0, p2}, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;->receiverAppRefresh(Landroid/content/Intent;)V

    goto :goto_2

    .line 186
    :pswitch_6
    invoke-direct {p0}, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;->receiverConnectivity()V

    goto :goto_2

    .line 181
    :pswitch_7
    invoke-direct {p0}, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;->receiverScreenOn()V

    goto :goto_2

    .line 178
    :pswitch_8
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;->receiverTimeActions(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_2

    .line 173
    :pswitch_9
    invoke-direct {p0}, Lde/telekom/epub/application/EPubApplication$ApplicationReceiver;->receiverSleepMode()V

    :cond_4
    :goto_2
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x7ede7815 -> :sswitch_c
        -0x5bb23923 -> :sswitch_b
        -0x5a2f0b56 -> :sswitch_a
        -0x56ac2893 -> :sswitch_9
        -0x45e5283a -> :sswitch_8
        -0x44bb2041 -> :sswitch_7
        -0x39f77b6d -> :sswitch_6
        -0x300d3944 -> :sswitch_5
        -0x1c302be9 -> :sswitch_4
        0x41ccaef -> :sswitch_3
        0x1df32313 -> :sswitch_2
        0x1e1f7f95 -> :sswitch_1
        0x36a439e2 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
