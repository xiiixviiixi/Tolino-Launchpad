.class public Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;
.super Landroid/content/BroadcastReceiver;
.source "WifiReceiverInApplicationContext.java"


# static fields
.field private static final MAX_WAIT_TIME:J = 0x7530L

.field private static final TAG:Ljava/lang/String;

.field private static instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

.field static receiverIntentFilter:Landroid/content/IntentFilter;


# instance fields
.field private enablingNetwork:Z

.field private final mApplication:Lde/telekom/epub/application/EPubApplication;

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

    .line 45
    const-class v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Lde/telekom/epub/application/EPubApplication;ZZZ)V
    .locals 3

    .line 123
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const/4 v0, 0x0

    .line 111
    iput-boolean v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->enablingNetwork:Z

    .line 112
    iput-boolean v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->makeHotspotLogin:Z

    .line 124
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    sput-object v1, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->receiverIntentFilter:Landroid/content/IntentFilter;

    const-string v2, "android.net.wifi.WIFI_STATE_CHANGED"

    .line 125
    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 126
    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->receiverIntentFilter:Landroid/content/IntentFilter;

    const-string v2, "android.net.wifi.SCAN_RESULTS"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 127
    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->receiverIntentFilter:Landroid/content/IntentFilter;

    const-string v2, "android.net.wifi.NETWORK_IDS_CHANGED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 128
    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->receiverIntentFilter:Landroid/content/IntentFilter;

    const-string v2, "android.net.wifi.supplicant.STATE_CHANGE"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 129
    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->receiverIntentFilter:Landroid/content/IntentFilter;

    const-string v2, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 130
    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->receiverIntentFilter:Landroid/content/IntentFilter;

    const-string v2, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 131
    iput-object p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mApplication:Lde/telekom/epub/application/EPubApplication;

    .line 132
    iput-boolean p2, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mForceWifiEnable:Z

    .line 133
    iput-boolean p3, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mUseHotspot:Z

    .line 134
    iput-boolean p4, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mLoginToHotspot:Z

    .line 135
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mListeners:Ljava/util/List;

    .line 136
    iput v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->scanCount:I

    .line 137
    iput-boolean v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->enablingNetwork:Z

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 37
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100()Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;
    .locals 1

    .line 37
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    return-object v0
.end method

.method static synthetic access$200(Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->finishWithFailure(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V

    return-void
.end method

.method static synthetic access$302(Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;Z)Z
    .locals 0

    .line 37
    iput-boolean p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->makeHotspotLogin:Z

    return p1
.end method

.method static synthetic access$400(Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->finishSuccessful()V

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;)Lde/telekom/epub/application/EPubApplication;
    .locals 0

    .line 37
    iget-object p0, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mApplication:Lde/telekom/epub/application/EPubApplication;

    return-object p0
.end method

.method private declared-synchronized finishSuccessful()V
    .locals 3

    monitor-enter p0

    const/4 v0, 0x0

    .line 161
    :try_start_0
    iput-boolean v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->enablingNetwork:Z

    .line 162
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    if-eqz v0, :cond_1

    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    iget-object v0, v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->waitingThread:Ljava/lang/Thread;

    if-eqz v0, :cond_1

    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    iget-object v0, v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->waitingThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 163
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 164
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->TAG:Ljava/lang/String;

    const-string v1, "interuppted waiting thread"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    :cond_0
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    iget-object v0, v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->waitingThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 168
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 169
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->TAG:Ljava/lang/String;

    const-string v1, "finish Successful"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    :cond_2
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v0, :cond_4

    .line 173
    :try_start_1
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mApplication:Lde/telekom/epub/application/EPubApplication;

    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/EPubApplication;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 175
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    const/4 v0, 0x0

    .line 177
    sput-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    .line 178
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mListeners:Ljava/util/List;

    if-eqz v0, :cond_4

    .line 179
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mListeners:Ljava/util/List;

    monitor-enter v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 180
    :try_start_3
    iget-object v1, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/listener/BusinessServiceListener;

    .line 181
    invoke-interface {v2}, Lde/telekom/epub/business/listener/BusinessServiceListener;->onCallFinished()V

    goto :goto_1

    .line 183
    :cond_3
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

    .line 186
    :cond_4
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

    .line 190
    :try_start_0
    iput-boolean v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->enablingNetwork:Z

    .line 191
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->leaveNetwork()V

    .line 192
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    if-eqz v0, :cond_1

    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    iget-object v0, v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->waitingThread:Ljava/lang/Thread;

    if-eqz v0, :cond_1

    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    iget-object v0, v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->waitingThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 193
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 194
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->TAG:Ljava/lang/String;

    const-string v1, "interuppted waiting thread"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    :cond_0
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    iget-object v0, v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->waitingThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 198
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 199
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->TAG:Ljava/lang/String;

    const-string v1, "finish with failure"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    :cond_2
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v0, :cond_6

    .line 203
    :try_start_1
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mApplication:Lde/telekom/epub/application/EPubApplication;

    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/EPubApplication;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 205
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    const/4 v0, 0x0

    .line 207
    sput-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    .line 208
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 209
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "unregister Receiver"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 211
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mListeners:Ljava/util/List;

    if-eqz v0, :cond_6

    .line 212
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mListeners:Ljava/util/List;

    monitor-enter v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 213
    :try_start_3
    iget-object v1, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/listener/BusinessServiceListener;

    if-nez p1, :cond_4

    .line 215
    new-instance p1, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    invoke-direct {p1}, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;-><init>()V

    .line 217
    :cond_4
    invoke-interface {v2, p1}, Lde/telekom/epub/business/listener/BusinessServiceListener;->onCallFailed(Ljava/lang/Throwable;)V

    goto :goto_1

    .line 219
    :cond_5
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

    .line 222
    :cond_6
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

.method public static declared-synchronized getInstance(Lde/telekom/epub/application/EPubApplication;ZZZ)Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;
    .locals 2

    const-class v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    monitor-enter v0

    .line 67
    :try_start_0
    sget-object v1, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    if-nez v1, :cond_1

    .line 68
    new-instance v1, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    invoke-direct {v1, p0, p1, p2, p3}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;-><init>(Lde/telekom/epub/application/EPubApplication;ZZZ)V

    sput-object v1, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 70
    invoke-static {p1}, Lde/telekom/epub/utils/wifi/WiFiUtils;->setWifiEnabled(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 73
    :cond_0
    :try_start_1
    sget-object p1, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    sget-object p2, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->receiverIntentFilter:Landroid/content/IntentFilter;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/application/EPubApplication;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const-string/jumbo p1, "wifi"

    .line 74
    invoke-virtual {p0, p1}, Lde/telekom/epub/application/EPubApplication;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;

    .line 75
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->startScan()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 77
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 79
    :goto_0
    sget-object p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    new-instance p1, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext$1;

    invoke-direct {p1}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext$1;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->waitingThread:Ljava/lang/Thread;

    .line 97
    sget-object p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    iget-object p0, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->waitingThread:Ljava/lang/Thread;

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    goto :goto_1

    .line 99
    :cond_1
    sget-object p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    const/4 p1, 0x0

    iput p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->scanCount:I

    .line 101
    :goto_1
    sget-object p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit v0

    return-object p0

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static isTryingToConnect()Z
    .locals 5

    .line 107
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isTryingToConnect():"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->instance:Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    return v3
.end method

.method private onNetworkStateChangedAction(Landroid/content/Intent;)V
    .locals 3

    .line 225
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 226
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->TAG:Ljava/lang/String;

    const-string v1, "NETWORK_STATE_CANGED_ACTION"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const-string v0, "networkInfo"

    .line 228
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/net/NetworkInfo;

    .line 229
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 230
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "NETWORK_STATE_CANGED_ACTION NetworkInfo: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/net/NetworkInfo;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    :cond_1
    invoke-virtual {p1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result p1

    if-eqz p1, :cond_a

    .line 233
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 234
    sget-object p1, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->TAG:Ljava/lang/String;

    const-string v0, "NETWORK_STATE_CANGED_ACTION is connected, check if its a telekom hotspot"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    :cond_2
    invoke-static {}, Lde/telekom/epub/business/hotspot/HotSpot;->getInstance()Lde/telekom/epub/business/hotspot/HotSpot;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/business/hotspot/HotSpot;->isJoinedNetworkAHotspot()Z

    move-result p1

    if-nez p1, :cond_4

    .line 237
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 238
    sget-object p1, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->TAG:Ljava/lang/String;

    const-string v0, "NETWORK_STATE_CANGED_ACTION: succesfully connected to another network than hotspot"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    :cond_3
    invoke-direct {p0}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->finishSuccessful()V

    goto :goto_0

    .line 242
    :cond_4
    iget-boolean p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mLoginToHotspot:Z

    if-eqz p1, :cond_6

    .line 243
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 244
    sget-object p1, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "NETWORK_STATE_CANGED_ACTION is connected to a hotspot, should make Hotspot Login because we are in a hotspot network: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mLoginToHotspot:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    :cond_5
    iget-boolean p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->makeHotspotLogin:Z

    if-nez p1, :cond_a

    const/4 p1, 0x1

    .line 249
    iput-boolean p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->makeHotspotLogin:Z

    .line 250
    invoke-static {}, Lde/telekom/epub/business/hotspot/HotSpot;->getInstance()Lde/telekom/epub/business/hotspot/HotSpot;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext$2;-><init>(Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/business/hotspot/HotSpot;->login(Lde/telekom/epub/business/listener/BusinessServiceListener;)V

    goto :goto_0

    .line 278
    :cond_6
    iget-boolean p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mUseHotspot:Z

    if-eqz p1, :cond_8

    .line 279
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 280
    sget-object p1, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->TAG:Ljava/lang/String;

    const-string v0, "NETWORK_STATE_CANGED_ACTION: should use hotspot and is connected with one, no login neccassary"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 283
    :cond_7
    invoke-direct {p0}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->finishSuccessful()V

    goto :goto_0

    .line 285
    :cond_8
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 286
    sget-object p1, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->TAG:Ljava/lang/String;

    const-string v0, "NETWORK_STATE_CANGED_ACTION: in hotspot. should not use the hotspot. leave network"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    :cond_9
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->leaveNetwork()V

    .line 289
    new-instance p1, Lde/telekom/epub/business/exceptions/network/HotSpotNotAllowedException;

    invoke-direct {p1}, Lde/telekom/epub/business/exceptions/network/HotSpotNotAllowedException;-><init>()V

    invoke-direct {p0, p1}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->finishWithFailure(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V

    :cond_a
    :goto_0
    return-void
.end method

.method private onScanResultsAvailableAction(Landroid/content/Context;)V
    .locals 10

    .line 328
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->TAG:Ljava/lang/String;

    const-string v1, "onScanResultsAvailableAction"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 330
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mApplication:Lde/telekom/epub/application/EPubApplication;

    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->getCurrentActivity()Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext$3;-><init>(Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    const-string/jumbo v0, "wifi"

    .line 338
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    .line 339
    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->getScanResults()Ljava/util/List;

    move-result-object v0

    .line 340
    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v1

    if-eqz v0, :cond_6

    if-eqz v1, :cond_6

    .line 342
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/ScanResult;

    .line 343
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\""

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v5, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 344
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_1
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/net/wifi/WifiConfiguration;

    .line 345
    iget-object v9, v8, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v5, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 347
    iget-object v4, v8, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v4}, Lde/telekom/epub/business/hotspot/HotSpot;->isSSIDaTelekomHotspot(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    iget-boolean v4, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mUseHotspot:Z

    if-eqz v4, :cond_2

    .line 348
    iget v3, v8, Landroid/net/wifi/WifiConfiguration;->networkId:I

    goto :goto_1

    .line 350
    :cond_2
    iget v2, v8, Landroid/net/wifi/WifiConfiguration;->networkId:I

    :goto_1
    const/4 v4, 0x1

    goto :goto_0

    :cond_3
    if-lez v2, :cond_4

    .line 358
    invoke-virtual {p1, v2, v6}, Landroid/net/wifi/WifiManager;->enableNetwork(IZ)Z

    goto :goto_2

    :cond_4
    if-lez v3, :cond_5

    .line 361
    invoke-virtual {p1, v3, v6}, Landroid/net/wifi/WifiManager;->enableNetwork(IZ)Z

    :cond_5
    :goto_2
    if-nez v4, :cond_6

    .line 365
    new-instance p1, Lde/telekom/epub/business/exceptions/network/NoWifiConnectionEstablishedException;

    invoke-direct {p1}, Lde/telekom/epub/business/exceptions/network/NoWifiConnectionEstablishedException;-><init>()V

    invoke-direct {p0, p1}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->finishWithFailure(Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;)V

    :cond_6
    return-void
.end method

.method private onSupplicantStateChangedAction(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .line 371
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->TAG:Ljava/lang/String;

    const-string v1, "android.net.wifi.supplicant.STATE_CHANGE"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "newState"

    .line 372
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p2

    check-cast p2, Landroid/net/wifi/SupplicantState;

    .line 373
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "state="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    .line 374
    sget-object v0, Landroid/net/wifi/SupplicantState;->COMPLETED:Landroid/net/wifi/SupplicantState;

    if-ne p2, v0, :cond_0

    const-string/jumbo p2, "wifi"

    .line 375
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    .line 376
    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object p2

    .line 377
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "ssid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    .line 378
    invoke-static {p2}, Lde/telekom/epub/business/hotspot/HotSpot;->isSSIDaTelekomHotspot(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 379
    iget-boolean p2, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mUseHotspot:Z

    if-nez p2, :cond_0

    .line 380
    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiManager;->disableNetwork(I)Z

    :cond_0
    return-void
.end method

.method private onWifiStateChangedAction(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 7

    const-string/jumbo v0, "wifi"

    .line 389
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/WifiManager;

    const-string/jumbo v0, "wifi_state"

    const/4 v1, -0x1

    .line 391
    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    .line 392
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-eqz v0, :cond_5

    if-eqz p2, :cond_4

    if-eq p2, v3, :cond_3

    const/4 v0, 0x2

    if-eq p2, v0, :cond_2

    if-eq p2, v2, :cond_1

    if-eq p2, v1, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    const-string/jumbo v0, "wifi state unknown"

    goto :goto_0

    :cond_1
    const-string/jumbo v0, "wifi state enabled"

    goto :goto_0

    :cond_2
    const-string/jumbo v0, "wifi state enabling"

    goto :goto_0

    :cond_3
    const-string/jumbo v0, "wifi state disabled"

    goto :goto_0

    :cond_4
    const-string/jumbo v0, "wifi state disabling"

    .line 411
    :goto_0
    sget-object v4, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "WIFI_STATE_CHANGED_ACTION: state: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    if-ne p2, v2, :cond_6

    .line 414
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 415
    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->startScan()Z

    .line 417
    sget-object p1, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addPartnerWifis(): "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    invoke-virtual {p2, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " ms"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_6
    if-eq p2, v3, :cond_7

    if-eqz p2, :cond_7

    if-ne p2, v1, :cond_8

    .line 420
    :cond_7
    iget-boolean p2, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mForceWifiEnable:Z

    if-eqz p2, :cond_8

    .line 421
    invoke-virtual {p1, v3}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    .line 422
    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->startScan()Z

    const/4 p1, 0x0

    .line 423
    iput p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->scanCount:I

    .line 424
    iget-object p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mApplication:Lde/telekom/epub/application/EPubApplication;

    invoke-virtual {p1}, Lde/telekom/epub/application/EPubApplication;->getCurrentActivity()Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object p1

    new-instance p2, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext$4;

    invoke-direct {p2, p0}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext$4;-><init>(Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;)V

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_8
    :goto_1
    return-void
.end method


# virtual methods
.method public addListener(Lde/telekom/epub/business/listener/BusinessServiceListener;)V
    .locals 5

    .line 149
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mListeners:Ljava/util/List;

    monitor-enter v0

    .line 150
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mListeners:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 151
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 152
    iget-object p1, p0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->mListeners:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/listener/BusinessServiceListener;

    .line 153
    sget-object v2, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Collection of WifiReceiverListeners: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 156
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .line 301
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 302
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onReceive: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 305
    invoke-direct {p0, p2}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->onNetworkStateChangedAction(Landroid/content/Intent;)V

    goto :goto_0

    .line 306
    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 307
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 308
    sget-object p1, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RSSI_CHANGED_ACTION - EXTRA_NEW_RSSI: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    const-string v2, "newRssi"

    invoke-virtual {p2, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 310
    :cond_2
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.net.wifi.SCAN_RESULTS"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 311
    invoke-direct {p0, p1}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->onScanResultsAvailableAction(Landroid/content/Context;)V

    goto :goto_0

    .line 312
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 313
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->onWifiStateChangedAction(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_0

    .line 318
    :cond_4
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.net.wifi.supplicant.STATE_CHANGE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 319
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/utils/wifi/WifiReceiverInApplicationContext;->onSupplicantStateChangedAction(Landroid/content/Context;Landroid/content/Intent;)V

    :cond_5
    :goto_0
    return-void
.end method
