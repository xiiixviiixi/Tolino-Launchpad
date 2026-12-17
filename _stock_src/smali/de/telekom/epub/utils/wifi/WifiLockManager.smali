.class public Lde/telekom/epub/utils/wifi/WifiLockManager;
.super Ljava/lang/Object;
.source "WifiLockManager.java"


# static fields
.field private static volatile instance:Lde/telekom/epub/utils/wifi/WifiLockManager;

.field private static wifiLock:Landroid/net/wifi/WifiManager$WifiLock;


# instance fields
.field private wifiLockTag:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private acquireWifiLock()V
    .locals 2

    .line 34
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    if-eqz v0, :cond_0

    .line 36
    iget-object v1, p0, Lde/telekom/epub/utils/wifi/WifiLockManager;->wifiLockTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager;->createWifiLock(Ljava/lang/String;)Landroid/net/wifi/WifiManager$WifiLock;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/utils/wifi/WifiLockManager;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    const/4 v1, 0x0

    .line 37
    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager$WifiLock;->setReferenceCounted(Z)V

    .line 38
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiLockManager;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->acquire()V

    :cond_0
    return-void
.end method

.method public static getInstance()Lde/telekom/epub/utils/wifi/WifiLockManager;
    .locals 2

    .line 16
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiLockManager;->instance:Lde/telekom/epub/utils/wifi/WifiLockManager;

    if-nez v0, :cond_0

    .line 17
    const-class v0, Lde/telekom/epub/utils/wifi/WifiLockManager;

    monitor-enter v0

    .line 18
    :try_start_0
    new-instance v1, Lde/telekom/epub/utils/wifi/WifiLockManager;

    invoke-direct {v1}, Lde/telekom/epub/utils/wifi/WifiLockManager;-><init>()V

    sput-object v1, Lde/telekom/epub/utils/wifi/WifiLockManager;->instance:Lde/telekom/epub/utils/wifi/WifiLockManager;

    .line 19
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 21
    :cond_0
    :goto_0
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiLockManager;->instance:Lde/telekom/epub/utils/wifi/WifiLockManager;

    return-object v0
.end method


# virtual methods
.method public acquireWifiLock(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string v1, "acquireWifiLock: %s"

    .line 27
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 28
    invoke-virtual {p0}, Lde/telekom/epub/utils/wifi/WifiLockManager;->releaseWifiLock()V

    .line 29
    iput-object p1, p0, Lde/telekom/epub/utils/wifi/WifiLockManager;->wifiLockTag:Ljava/lang/String;

    .line 30
    invoke-direct {p0}, Lde/telekom/epub/utils/wifi/WifiLockManager;->acquireWifiLock()V

    return-void
.end method

.method public getLastAccessInformation()Ljava/lang/String;
    .locals 1

    .line 57
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiLockManager;->wifiLockTag:Ljava/lang/String;

    return-object v0
.end method

.method public isWifiLockHeld()Z
    .locals 1

    .line 53
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiLockManager;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public releaseWifiLock()V
    .locals 3

    .line 43
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiLockManager;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 44
    iget-object v2, p0, Lde/telekom/epub/utils/wifi/WifiLockManager;->wifiLockTag:Ljava/lang/String;

    aput-object v2, v0, v1

    const-string v1, "releaseWifiLock: %s, "

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 45
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiLockManager;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 46
    sget-object v0, Lde/telekom/epub/utils/wifi/WifiLockManager;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$WifiLock;->release()V

    :cond_0
    const/4 v0, 0x0

    .line 48
    sput-object v0, Lde/telekom/epub/utils/wifi/WifiLockManager;->wifiLock:Landroid/net/wifi/WifiManager$WifiLock;

    :cond_1
    return-void
.end method
