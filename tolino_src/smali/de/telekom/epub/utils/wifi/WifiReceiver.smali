.class public Lde/telekom/epub/utils/wifi/WifiReceiver;
.super Landroid/content/BroadcastReceiver;
.source "WifiReceiver.java"


# static fields
.field private static final MAX_WAIT_TIME:J = 0x7530L

.field private static final TAG:Ljava/lang/String;

.field private static instance:Lde/telekom/epub/utils/wifi/WifiReceiver;

.field static receiverIntentFilter:Landroid/content/IntentFilter;


# instance fields
.field private enablingNetwork:Z

.field private final mBaseActivity:Lde/telekom/epub/ui/activities/BaseActivity;

.field private final mForceWifiEnable:Z

.field private final mListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/listener/BusinessServiceListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mLoginToHotspot:Z

.field private final mUseHotspot:Z

.field private makeHotspotLogin:Z

.field private scanCount:I

.field private waitingThread:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 41
    const-class v0, Lde/telekom/epub/utils/wifi/WifiReceiver;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/utils/wifi/WifiReceiver;->TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;ZZZ)V
    .locals 3

    .line 126
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const/4 v0, 0x0

    .line 116
    iput-boolean v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->makeHotspotLogin:Z

    .line 127
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    sput-object v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->receiverIntentFilter:Landroid/content/IntentFilter;

    const-string v2, "android.net.wifi.WIFI_STATE_CHANGED"

    .line 128
    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 129
    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->receiverIntentFilter:Landroid/content/IntentFilter;

    const-string v2, "android.net.wifi.SCAN_RESULTS"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 130
    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->receiverIntentFilter:Landroid/content/IntentFilter;

    const-string v2, "android.net.wifi.NETWORK_IDS_CHANGED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 131
    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->receiverIntentFilter:Landroid/content/IntentFilter;

    const-string v2, "android.net.wifi.supplicant.STATE_CHANGE"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 132
    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->receiverIntentFilter:Landroid/content/IntentFilter;

    const-string v2, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 133
    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->receiverIntentFilter:Landroid/content/IntentFilter;

    const-string v2, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 134
    iput-object p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->mBaseActivity:Lde/telekom/epub/ui/activities/BaseActivity;

    .line 135
    iput-boolean p2, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->mForceWifiEnable:Z

    .line 136
    iput-boolean p3, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->mUseHotspot:Z

    .line 137
    iput-boolean p4, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->mLoginToHotspot:Z

    .line 138
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->mListeners:Ljava/util/List;

    .line 139
    iput v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->scanCount:I

    .line 140
    iput-boolean v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->enablingNetwork:Z

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 39
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiver;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100()Lde/telekom/epub/utils/wifi/WifiReceiver;
    .locals 1

    .line 39
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;

    return-object v0
.end method

.method static synthetic access$200(Lde/telekom/epub/utils/wifi/WifiReceiver;Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Lde/telekom/epub/utils/wifi/WifiReceiver;->finishWithFailure(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V

    return-void
.end method

.method static synthetic access$302(Lde/telekom/epub/utils/wifi/WifiReceiver;Z)Z
    .locals 0

    .line 39
    iput-boolean p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->makeHotspotLogin:Z

    return p1
.end method

.method static synthetic access$400(Lde/telekom/epub/utils/wifi/WifiReceiver;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Lde/telekom/epub/utils/wifi/WifiReceiver;->finishSuccessful()V

    return-void
.end method

.method private declared-synchronized finishSuccessful()V
    .locals 3

    monitor-enter p0

    const/4 v0, 0x0

    .line 159
    :try_start_0
    iput-boolean v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->enablingNetwork:Z

    .line 160
    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;

    if-eqz v1, :cond_0

    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;

    iget-object v1, v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->waitingThread:Ljava/lang/Thread;

    if-eqz v1, :cond_0

    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;

    iget-object v1, v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->waitingThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "interrupted waiting thread"

    new-array v2, v0, [Ljava/lang/Object;

    .line 161
    invoke-static {v1, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 162
    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;

    iget-object v1, v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->waitingThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    :cond_0
    const-string v1, "finish Successful"

    new-array v0, v0, [Ljava/lang/Object;

    .line 164
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 165
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v0, :cond_2

    .line 167
    :try_start_1
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->mBaseActivity:Lde/telekom/epub/ui/activities/BaseActivity;

    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 169
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    const/4 v0, 0x0

    .line 171
    sput-object v0, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;

    .line 172
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->mListeners:Ljava/util/List;

    if-eqz v0, :cond_2

    .line 173
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->mListeners:Ljava/util/List;

    monitor-enter v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 174
    :try_start_3
    iget-object v1, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->mListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/listener/BusinessServiceListener;

    .line 175
    invoke-interface {v2}, Lde/telekom/epub/business/listener/BusinessServiceListener;->onCallFinished()V

    goto :goto_1

    .line 177
    :cond_1
    monitor-exit v0

    goto :goto_2

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 180
    :cond_2
    :goto_2
    monitor-exit p0

    return-void

    :catchall_2
    move-exception v0

    monitor-exit p0

    goto :goto_4

    :goto_3
    throw v0

    :goto_4
    goto :goto_3
.end method

.method private declared-synchronized finishWithFailure(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 3

    monitor-enter p0

    const/4 v0, 0x0

    .line 184
    :try_start_0
    iput-boolean v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->enablingNetwork:Z

    .line 185
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->leaveNetwork()V

    .line 186
    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;

    if-eqz v1, :cond_0

    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;

    iget-object v1, v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->waitingThread:Ljava/lang/Thread;

    if-eqz v1, :cond_0

    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;

    iget-object v1, v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->waitingThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "interrupted waiting thread"

    new-array v2, v0, [Ljava/lang/Object;

    .line 187
    invoke-static {v1, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 188
    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;

    iget-object v1, v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->waitingThread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    :cond_0
    const-string v1, "finish with failure"

    new-array v2, v0, [Ljava/lang/Object;

    .line 190
    invoke-static {v1, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 191
    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v1, :cond_3

    .line 193
    :try_start_1
    iget-object v1, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->mBaseActivity:Lde/telekom/epub/ui/activities/BaseActivity;

    sget-object v2, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/activities/BaseActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 195
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    const/4 v1, 0x0

    .line 197
    sput-object v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;

    const-string/jumbo v1, "unregister Receiver"

    new-array v0, v0, [Ljava/lang/Object;

    .line 198
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 199
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->mListeners:Ljava/util/List;

    if-eqz v0, :cond_3

    .line 200
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->mListeners:Ljava/util/List;

    monitor-enter v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 201
    :try_start_3
    iget-object v1, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->mListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/listener/BusinessServiceListener;

    if-nez p1, :cond_1

    .line 203
    new-instance p1, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    invoke-direct {p1}, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;-><init>()V

    .line 205
    :cond_1
    invoke-interface {v2, p1}, Lde/telekom/epub/business/listener/BusinessServiceListener;->onCallFailed(Ljava/lang/Throwable;)V

    goto :goto_1

    .line 207
    :cond_2
    monitor-exit v0

    goto :goto_2

    :catchall_1
    move-exception p1

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 210
    :cond_3
    :goto_2
    monitor-exit p0

    return-void

    :catchall_2
    move-exception p1

    monitor-exit p0

    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method

.method public static declared-synchronized getInstance(Lde/telekom/epub/ui/activities/BaseActivity;ZZZ)Lde/telekom/epub/utils/wifi/WifiReceiver;
    .locals 2

    const-class v0, Lde/telekom/epub/utils/wifi/WifiReceiver;

    monitor-enter v0

    .line 66
    :try_start_0
    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;

    if-nez v1, :cond_2

    .line 67
    new-instance v1, Lde/telekom/epub/utils/wifi/WifiReceiver;

    invoke-direct {v1, p0, p1, p2, p3}, Lde/telekom/epub/utils/wifi/WifiReceiver;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;ZZZ)V

    sput-object v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 69
    invoke-static {p1}, Lde/telekom/epub/utils/wifi/WiFiUtils;->setWifiEnabled(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 72
    :cond_0
    :try_start_1
    sget-object p1, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;

    sget-object p2, Lde/telekom/epub/utils/wifi/WifiReceiver;->receiverIntentFilter:Landroid/content/IntentFilter;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/activities/BaseActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 73
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string/jumbo p1, "wifi"

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;

    .line 74
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->startScan()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 76
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 78
    :goto_0
    sget-object p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-nez p0, :cond_1

    const/4 p0, 0x0

    .line 79
    monitor-exit v0

    return-object p0

    .line 81
    :cond_1
    :try_start_3
    sget-object p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;

    new-instance p1, Lde/telekom/epub/utils/wifi/WifiReceiver$1;

    invoke-direct {p1}, Lde/telekom/epub/utils/wifi/WifiReceiver$1;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->waitingThread:Ljava/lang/Thread;

    .line 99
    sget-object p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;

    iget-object p0, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->waitingThread:Ljava/lang/Thread;

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    goto :goto_1

    .line 101
    :cond_2
    sget-object p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;

    const/4 p1, 0x0

    iput p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->scanCount:I

    .line 103
    :goto_1
    sget-object p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    monitor-exit v0

    return-object p0

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static isTryingToConnect()Z
    .locals 4

    .line 109
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    new-array v0, v2, [Ljava/lang/Object;

    .line 110
    sget-object v3, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v0, v1

    const-string v3, "isTryingToConnect(): %s"

    invoke-static {v3, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 112
    :cond_1
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiver;->instance:Lde/telekom/epub/utils/wifi/WifiReceiver;

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method private onNetworkStateChangedAction(Landroid/content/Intent;)V
    .locals 4

    const-string v0, "networkInfo"

    .line 213
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/net/NetworkInfo;

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 214
    invoke-virtual {p1}, Landroid/net/NetworkInfo;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "NETWORK_STATE_CHANGED_ACTION NetworkInfo: %s"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 216
    invoke-virtual {p1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p1

    if-eqz p1, :cond_3

    new-array p1, v3, [Ljava/lang/Object;

    const-string v1, "NETWORK_STATE_CHANGED_ACTION is connected, check if its a telekom hotspot"

    .line 217
    invoke-static {v1, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 218
    invoke-static {}, Lde/telekom/epub/business/hotspot/HotSpot;->getInstance()Lde/telekom/epub/business/hotspot/HotSpot;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/business/hotspot/HotSpot;->isJoinedNetworkAHotspot()Z

    move-result p1

    if-nez p1, :cond_0

    new-array p1, v3, [Ljava/lang/Object;

    const-string v0, "NETWORK_STATE_CHANGED_ACTION: successfully connected to another network than hotspot"

    .line 220
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 228
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lde/telekom/epub/utils/wifi/-$$Lambda$WifiReceiver$0kqG5tNpeZ8tHz3G078lmZa1jG0;

    invoke-direct {v0, p0}, Lde/telekom/epub/utils/wifi/-$$Lambda$WifiReceiver$0kqG5tNpeZ8tHz3G078lmZa1jG0;-><init>(Lde/telekom/epub/utils/wifi/WifiReceiver;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 242
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    goto :goto_0

    .line 244
    :cond_0
    iget-boolean p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->mLoginToHotspot:Z

    if-eqz p1, :cond_1

    new-array p1, v3, [Ljava/lang/Object;

    const-string v1, "NETWORK_STATE_CHANGED_ACTION is connected to a hotspot, should make Hotspot Login because we are in a hotspot network"

    .line 245
    invoke-static {v1, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 246
    iget-boolean p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->makeHotspotLogin:Z

    if-nez p1, :cond_3

    .line 248
    iput-boolean v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->makeHotspotLogin:Z

    .line 249
    invoke-static {}, Lde/telekom/epub/business/hotspot/HotSpot;->getInstance()Lde/telekom/epub/business/hotspot/HotSpot;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/utils/wifi/WifiReceiver$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/utils/wifi/WifiReceiver$2;-><init>(Lde/telekom/epub/utils/wifi/WifiReceiver;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/business/hotspot/HotSpot;->login(Lde/telekom/epub/business/listener/BusinessServiceListener;)V

    goto :goto_0

    .line 268
    :cond_1
    iget-boolean p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->mUseHotspot:Z

    if-eqz p1, :cond_2

    new-array p1, v3, [Ljava/lang/Object;

    const-string v0, "NETWORK_STATE_CHANGED_ACTION: should use hotspot and is connected with one, no login necessary"

    .line 269
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 270
    invoke-direct {p0}, Lde/telekom/epub/utils/wifi/WifiReceiver;->finishSuccessful()V

    goto :goto_0

    :cond_2
    new-array p1, v3, [Ljava/lang/Object;

    const-string v0, "NETWORK_STATE_CHANGED_ACTION: in hotspot. should not use the hotspot. leave network"

    .line 272
    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 273
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->leaveNetwork()V

    .line 274
    new-instance p1, Lde/telekom/epub/business/exceptions/network/HotSpotNotAllowedException;

    invoke-direct {p1}, Lde/telekom/epub/business/exceptions/network/HotSpotNotAllowedException;-><init>()V

    invoke-direct {p0, p1}, Lde/telekom/epub/utils/wifi/WifiReceiver;->finishWithFailure(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private onScanResultsAvailableAction()V
    .locals 12

    .line 309
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiver;->TAG:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "onScanResultsAvailableAction"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {v0, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 310
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->mBaseActivity:Lde/telekom/epub/ui/activities/BaseActivity;

    new-instance v2, Lde/telekom/epub/utils/wifi/-$$Lambda$WifiReceiver$nQ1gng-fMw0GS00r5RaTrtuTo_Q;

    invoke-direct {v2, p0}, Lde/telekom/epub/utils/wifi/-$$Lambda$WifiReceiver$nQ1gng-fMw0GS00r5RaTrtuTo_Q;-><init>(Lde/telekom/epub/utils/wifi/WifiReceiver;)V

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 312
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v2, "wifi"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 313
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getScanResults()Ljava/util/List;

    move-result-object v2

    .line 314
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v3

    if-eqz v2, :cond_7

    if-eqz v3, :cond_7

    .line 316
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    :cond_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/net/wifi/ScanResult;

    .line 317
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\""

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v8, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 318
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_1
    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_0

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/net/wifi/WifiConfiguration;

    .line 319
    iget-object v11, v10, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v8, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1

    .line 321
    iget-object v7, v10, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v7}, Lde/telekom/epub/business/hotspot/HotSpot;->isSSIDaTelekomHotspot(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    iget-boolean v7, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->mUseHotspot:Z

    if-eqz v7, :cond_2

    .line 322
    iget v6, v10, Landroid/net/wifi/WifiConfiguration;->networkId:I

    goto :goto_1

    .line 324
    :cond_2
    iget v4, v10, Landroid/net/wifi/WifiConfiguration;->networkId:I

    :goto_1
    const/4 v7, 0x1

    goto :goto_0

    :cond_3
    if-lez v4, :cond_4

    .line 332
    invoke-virtual {v0, v4, v1}, Landroid/net/wifi/WifiManager;->enableNetwork(IZ)Z

    goto :goto_2

    :cond_4
    if-lez v6, :cond_5

    .line 335
    invoke-virtual {v0, v6, v1}, Landroid/net/wifi/WifiManager;->enableNetwork(IZ)Z

    :cond_5
    :goto_2
    if-nez v7, :cond_6

    .line 339
    invoke-direct {p0, v0, v2}, Lde/telekom/epub/utils/wifi/WifiReceiver;->tryDisabledOrDeletedPartnerNetworks(Landroid/net/wifi/WifiManager;Ljava/util/List;)Z

    move-result v7

    :cond_6
    if-nez v7, :cond_7

    .line 343
    new-instance v0, Lde/telekom/epub/business/exceptions/network/NoWifiConnectionEstablishedException;

    invoke-direct {v0}, Lde/telekom/epub/business/exceptions/network/NoWifiConnectionEstablishedException;-><init>()V

    invoke-direct {p0, v0}, Lde/telekom/epub/utils/wifi/WifiReceiver;->finishWithFailure(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V

    :cond_7
    return-void
.end method

.method private onSupplicantStateChangedAction(Landroid/content/Intent;)V
    .locals 4

    .line 366
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiver;->TAG:Ljava/lang/String;

    const-string v1, "android.net.wifi.supplicant.STATE_CHANGE"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "newState"

    .line 367
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/SupplicantState;

    .line 368
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiver;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "state="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 369
    sget-object v0, Landroid/net/wifi/SupplicantState;->COMPLETED:Landroid/net/wifi/SupplicantState;

    if-ne p1, v0, :cond_0

    .line 370
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string/jumbo v0, "wifi"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    .line 371
    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v0

    .line 372
    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiver;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "ssid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_0

    .line 373
    invoke-static {v0}, Lde/telekom/epub/business/hotspot/HotSpot;->isSSIDaTelekomHotspot(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 374
    iget-boolean v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->mUseHotspot:Z

    if-nez v0, :cond_0

    .line 375
    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/net/wifi/WifiManager;->disableNetwork(I)Z

    :cond_0
    return-void
.end method

.method private onWifiStateChangedAction(Landroid/content/Intent;)V
    .locals 7

    const-string/jumbo v0, "wifi_state"

    const/4 v1, -0x1

    .line 384
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 385
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 387
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x1

    if-eqz v1, :cond_5

    if-eqz p1, :cond_4

    if-eq p1, v5, :cond_3

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2

    if-eq p1, v4, :cond_1

    if-eq p1, v3, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    const-string/jumbo v1, "wifi state unknown"

    goto :goto_0

    :cond_1
    const-string/jumbo v1, "wifi state enabled"

    goto :goto_0

    :cond_2
    const-string/jumbo v1, "wifi state enabling"

    goto :goto_0

    :cond_3
    const-string/jumbo v1, "wifi state disabled"

    goto :goto_0

    :cond_4
    const-string/jumbo v1, "wifi state disabling"

    :goto_0
    new-array v6, v5, [Ljava/lang/Object;

    aput-object v1, v6, v2

    const-string v1, "WIFI_STATE_CHANGED_ACTION: state: %s"

    .line 406
    invoke-static {v1, v6}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_5
    if-ne p1, v4, :cond_6

    .line 409
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 410
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->startScan()Z

    .line 411
    sget-object p1, Lde/telekom/epub/utils/wifi/WifiReceiver;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "addPartnerWifis(): "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v1

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_6
    if-eq p1, v5, :cond_7

    if-eqz p1, :cond_7

    if-ne p1, v3, :cond_8

    .line 414
    :cond_7
    iget-boolean p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->mForceWifiEnable:Z

    if-eqz p1, :cond_8

    .line 415
    invoke-virtual {v0, v5}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    .line 416
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->startScan()Z

    .line 417
    iput v2, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->scanCount:I

    .line 418
    iget-object p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->mBaseActivity:Lde/telekom/epub/ui/activities/BaseActivity;

    new-instance v0, Lde/telekom/epub/utils/wifi/-$$Lambda$WifiReceiver$w1y8FogybzRwnke1R5hK_SsX4OQ;

    invoke-direct {v0, p0}, Lde/telekom/epub/utils/wifi/-$$Lambda$WifiReceiver$w1y8FogybzRwnke1R5hK_SsX4OQ;-><init>(Lde/telekom/epub/utils/wifi/WifiReceiver;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_8
    :goto_1
    return-void
.end method

.method private tryDisabledOrDeletedPartnerNetworks(Landroid/net/wifi/WifiManager;Ljava/util/List;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/wifi/WifiManager;",
            "Ljava/util/List<",
            "Landroid/net/wifi/ScanResult;",
            ">;)Z"
        }
    .end annotation

    .line 350
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/ScanResult;

    .line 351
    iget-object v1, v0, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-static {v1}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isSsidAHotSpotOrPartnerNetwork(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 352
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->addPartnerWifis()V

    .line 353
    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiConfiguration;

    .line 354
    iget-object v3, v2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 355
    iget p2, v2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Landroid/net/wifi/WifiManager;->enableNetwork(IZ)Z

    return v0

    :cond_2
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public addListener(Lde/telekom/epub/business/listener/BusinessServiceListener;)V
    .locals 2

    .line 152
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->mListeners:Ljava/util/List;

    monitor-enter v0

    .line 153
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->mListeners:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 154
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public synthetic lambda$onNetworkStateChangedAction$0$WifiReceiver()V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x1e

    if-ge v0, v1, :cond_1

    .line 230
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isWifiConnected()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    :cond_0
    const-wide/16 v1, 0x64

    .line 234
    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 236
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 241
    :cond_1
    :goto_2
    invoke-direct {p0}, Lde/telekom/epub/utils/wifi/WifiReceiver;->finishSuccessful()V

    return-void
.end method

.method public synthetic lambda$onScanResultsAvailableAction$1$WifiReceiver()V
    .locals 2

    .line 310
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->mBaseActivity:Lde/telekom/epub/ui/activities/BaseActivity;

    const v1, 0x7f0e0625

    .line 311
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 310
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->updateProgressDialogMessage(Ljava/lang/String;)V

    return-void
.end method

.method public synthetic lambda$onWifiStateChangedAction$2$WifiReceiver()V
    .locals 2

    .line 418
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiver;->mBaseActivity:Lde/telekom/epub/ui/activities/BaseActivity;

    const v1, 0x7f0e0624

    .line 419
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 418
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->updateProgressDialogMessage(Ljava/lang/String;)V

    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    const/4 p1, 0x1

    new-array v0, p1, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string v2, "onReceive: %s"

    .line 286
    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 287
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v2, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 288
    invoke-direct {p0, p2}, Lde/telekom/epub/utils/wifi/WifiReceiver;->onNetworkStateChangedAction(Landroid/content/Intent;)V

    goto :goto_0

    .line 289
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v2, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "newRssi"

    .line 290
    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, p1, v1

    const-string p2, "RSSI_CHANGED_ACTION - EXTRA_NEW_RSSI: %s"

    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 291
    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.net.wifi.SCAN_RESULTS"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 292
    invoke-direct {p0}, Lde/telekom/epub/utils/wifi/WifiReceiver;->onScanResultsAvailableAction()V

    goto :goto_0

    .line 293
    :cond_2
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 294
    invoke-direct {p0, p2}, Lde/telekom/epub/utils/wifi/WifiReceiver;->onWifiStateChangedAction(Landroid/content/Intent;)V

    goto :goto_0

    .line 299
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.net.wifi.supplicant.STATE_CHANGE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 300
    invoke-direct {p0, p2}, Lde/telekom/epub/utils/wifi/WifiReceiver;->onSupplicantStateChangedAction(Landroid/content/Intent;)V

    :cond_4
    :goto_0
    return-void
.end method
