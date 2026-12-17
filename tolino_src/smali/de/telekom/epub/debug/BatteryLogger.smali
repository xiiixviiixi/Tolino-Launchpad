.class public Lde/telekom/epub/debug/BatteryLogger;
.super Ljava/lang/Object;
.source "BatteryLogger.java"


# static fields
.field private static final LOGGING_FORMAT:Ljava/text/SimpleDateFormat;

.field private static lastScreenOff:J

.field private static lastScreenOn:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 32
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string/jumbo v1, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/debug/BatteryLogger;->LOGGING_FORMAT:Ljava/text/SimpleDateFormat;

    const-wide/16 v0, 0x0

    .line 33
    sput-wide v0, Lde/telekom/epub/debug/BatteryLogger;->lastScreenOn:J

    .line 34
    sput-wide v0, Lde/telekom/epub/debug/BatteryLogger;->lastScreenOff:J

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getRegisterScreenOnOffReceiver(Landroid/app/Activity;)Landroid/content/BroadcastReceiver;
    .locals 2

    .line 152
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 153
    new-instance v0, Lde/telekom/epub/debug/BatteryLogger$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/debug/BatteryLogger$1;-><init>(Landroid/app/Activity;)V

    return-object v0
.end method

.method public static write(Landroid/app/Activity;)V
    .locals 1

    const/4 v0, 0x0

    .line 37
    invoke-static {p0, v0}, Lde/telekom/epub/debug/BatteryLogger;->write(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public static write(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 18

    const-string v0, ""

    .line 52
    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_c

    if-eqz p0, :cond_c

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsBatteryLogEnabled()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_8

    .line 57
    :cond_0
    :try_start_0
    new-instance v2, Ljava/io/File;

    sget-object v3, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    const-string v4, "battery_log.csv"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 59
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_2

    .line 60
    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    .line 63
    :cond_1
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "Cannot create battery log file!"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    const/4 v3, 0x0

    .line 68
    :goto_0
    sget-object v5, Lde/telekom/epub/debug/BatteryLogger;->LOGGING_FORMAT:Ljava/text/SimpleDateFormat;

    new-instance v6, Ljava/util/Date;

    invoke-direct {v6}, Ljava/util/Date;-><init>()V

    invoke-virtual {v5, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    .line 69
    sget-object v6, Lde/telekom/epub/debug/BatteryLogger;->LOGGING_FORMAT:Ljava/text/SimpleDateFormat;

    new-instance v7, Ljava/util/Date;

    sget-wide v8, Lde/telekom/epub/debug/BatteryLogger;->lastScreenOn:J

    invoke-direct {v7, v8, v9}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v6, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v6

    .line 70
    sget-object v7, Lde/telekom/epub/debug/BatteryLogger;->LOGGING_FORMAT:Ljava/text/SimpleDateFormat;

    new-instance v8, Ljava/util/Date;

    sget-wide v9, Lde/telekom/epub/debug/BatteryLogger;->lastScreenOff:J

    invoke-direct {v8, v9, v10}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v7, v8}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    if-nez p1, :cond_3

    .line 71
    invoke-static {}, Lde/telekom/epub/utils/Utils;->getTopActivity()Ljava/lang/String;

    move-result-object v8

    goto :goto_1

    :cond_3
    move-object/from16 v8, p1

    .line 72
    :goto_1
    invoke-static {}, Lde/telekom/epub/application/Globals;->getBatteryVoltage()Ljava/lang/String;

    move-result-object v9

    .line 73
    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/utils/UsbUtils;->getBatteryFillPercentage(Landroid/app/Activity;)I

    move-result v10

    .line 74
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->is2StepsSuspend()Z

    move-result v11

    .line 75
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isWifiEnabled()Z

    move-result v12

    .line 76
    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/utils/UsbUtils;->isCharging(Landroid/content/Context;)Z

    move-result v13

    .line 79
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v14

    const-string v15, "screen_off_timeout"

    const v1, 0x493e0

    invoke-static {v14, v15, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    const-string/jumbo v1, "unknown setting"

    goto :goto_2

    :sswitch_0
    const-string v1, "60min"

    goto :goto_2

    :sswitch_1
    const-string v1, "30min"

    goto :goto_2

    :sswitch_2
    const-string v1, "15min"

    goto :goto_2

    :sswitch_3
    const-string v1, "5min"

    goto :goto_2

    :sswitch_4
    const-string v1, "never"

    .line 103
    :goto_2
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_FRONTLIGHT_DEVICE()Z

    move-result v14

    if-eqz v14, :cond_4

    .line 104
    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->isFrontLightEnabled(Landroid/content/Context;)Z

    move-result v14

    if-eqz v14, :cond_4

    .line 105
    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getCurrentBrightness(Landroid/content/Context;)I

    move-result v14

    .line 106
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_CTM_DEVICE()Z

    move-result v15

    if-eqz v15, :cond_5

    .line 107
    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getCurrentFrontLightTemperature(Landroid/content/Context;)I

    move-result v15

    goto :goto_3

    :cond_4
    const/4 v14, 0x0

    :cond_5
    const/4 v15, 0x0

    .line 112
    :goto_3
    new-instance v4, Ljava/io/BufferedWriter;

    move-object/from16 v16, v7

    new-instance v7, Ljava/io/FileWriter;

    move-object/from16 v17, v6

    const/4 v6, 0x1

    invoke-direct {v7, v2, v6}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V

    invoke-direct {v4, v7}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    if-eqz v3, :cond_6

    const-string/jumbo v3, "time;[activity];%;uV;charging;WLAN;brightness;color;is2ssON;sleepTimer;PrefIsWifiActive;wakelock;wifilock;screenRefresh;timeScreenOn;timeScreenOff\r\n"

    .line 115
    invoke-virtual {v4, v3}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    :cond_6
    const-string v3, "%1s;[%2s];%3s;%4s;%5s;%6s;%7s;%8s;%9s;%10s;%11s;%12s;%13s;%14s;%15s\r\n"

    const/16 v6, 0x10

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v5, v6, v7

    const/4 v5, 0x1

    aput-object v8, v6, v5

    const/4 v5, 0x2

    .line 118
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v5

    const/4 v5, 0x3

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v5, 0x4

    const-string v7, "1"

    const-string v8, "0"

    if-eqz v13, :cond_7

    move-object v9, v7

    goto :goto_4

    :cond_7
    move-object v9, v8

    :goto_4
    :try_start_1
    aput-object v9, v6, v5

    const/4 v5, 0x5

    if-eqz v12, :cond_8

    move-object v9, v7

    goto :goto_5

    :cond_8
    move-object v9, v8

    :goto_5
    aput-object v9, v6, v5

    const/4 v5, 0x6

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v6, v5

    const/4 v5, 0x7

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v6, v5

    const/16 v0, 0x8

    if-eqz v11, :cond_9

    goto :goto_6

    :cond_9
    move-object v7, v8

    :goto_6
    aput-object v7, v6, v0

    const/16 v0, 0x9

    aput-object v1, v6, v0

    const/16 v0, 0xa

    .line 129
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsWifiActive()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    aput-object v1, v6, v0

    const/16 v0, 0xb

    .line 130
    invoke-static {}, Lde/telekom/epub/utils/WakeLockManager;->getInstance()Lde/telekom/epub/utils/WakeLockManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/utils/WakeLockManager;->isWakeLockHeld()Z

    move-result v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const-string v5, "null"

    if-eqz v1, :cond_a

    :try_start_2
    invoke-static {}, Lde/telekom/epub/utils/WakeLockManager;->getInstance()Lde/telekom/epub/utils/WakeLockManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/utils/WakeLockManager;->getLastAccessInformation()Ljava/lang/String;

    move-result-object v1

    goto :goto_7

    :cond_a
    move-object v1, v5

    :goto_7
    aput-object v1, v6, v0

    const/16 v0, 0xc

    .line 131
    invoke-static {}, Lde/telekom/epub/utils/wifi/WifiLockManager;->getInstance()Lde/telekom/epub/utils/wifi/WifiLockManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/utils/wifi/WifiLockManager;->isWifiLockHeld()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-static {}, Lde/telekom/epub/utils/wifi/WifiLockManager;->getInstance()Lde/telekom/epub/utils/wifi/WifiLockManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/utils/wifi/WifiLockManager;->getLastAccessInformation()Ljava/lang/String;

    move-result-object v5

    :cond_b
    aput-object v5, v6, v0

    const/16 v0, 0xd

    .line 132
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefsRefreshrate()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v6, v0

    const/16 v0, 0xe

    aput-object v17, v6, v0

    const/16 v0, 0xf

    aput-object v16, v6, v0

    .line 118
    invoke-static {v3, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 137
    invoke-virtual {v4, v0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    const-string v1, "batterylog %s"

    const/4 v3, 0x1

    new-array v5, v3, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v5, v3

    .line 138
    invoke-static {v1, v5}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 139
    invoke-virtual {v4}, Ljava/io/BufferedWriter;->close()V

    .line 141
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 143
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x0

    invoke-static {v0, v1, v2, v2}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_8

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "Error while writing to battery log file!"

    .line 147
    invoke-static {v0, v2, v1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_c
    :goto_8
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x1 -> :sswitch_4
        0x493e0 -> :sswitch_3
        0xdbba0 -> :sswitch_2
        0x1b7740 -> :sswitch_1
        0x36ee80 -> :sswitch_0
        0x7fffffff -> :sswitch_4
    .end sparse-switch
.end method

.method public static write(Landroid/app/Activity;Z)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    if-eqz p1, :cond_0

    const-string v1, "ON"

    goto :goto_0

    :cond_0
    const-string v1, "OFF"

    :goto_0
    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "Screen was turned %s"

    .line 41
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_1

    .line 43
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lde/telekom/epub/debug/BatteryLogger;->lastScreenOn:J

    goto :goto_1

    .line 45
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lde/telekom/epub/debug/BatteryLogger;->lastScreenOff:J

    :goto_1
    const/4 p1, 0x0

    .line 47
    invoke-static {p0, p1}, Lde/telekom/epub/debug/BatteryLogger;->write(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
