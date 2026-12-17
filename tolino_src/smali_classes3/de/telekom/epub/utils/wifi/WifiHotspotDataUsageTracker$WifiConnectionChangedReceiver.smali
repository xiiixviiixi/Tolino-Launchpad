.class public Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker$WifiConnectionChangedReceiver;
.super Landroid/content/BroadcastReceiver;
.source "WifiHotspotDataUsageTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "WifiConnectionChangedReceiver"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    const-string p2, "connectivity"

    .line 55
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    .line 56
    invoke-virtual {p1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 57
    invoke-virtual {p1}, Landroid/net/NetworkInfo;->getType()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->isConnectedWithHotSpotOrPartnerNetwork()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 58
    invoke-static {}, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker;->access$000()V

    goto :goto_0

    .line 60
    :cond_0
    invoke-static {}, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker;->access$100()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 61
    invoke-static {}, Lde/telekom/epub/utils/wifi/WifiHotspotDataUsageTracker;->access$200()V

    .line 64
    :cond_1
    :goto_0
    invoke-static {}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->resetCheckTimeout()V

    .line 65
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/utils/service/RecoveryUtils;->triggerDataRecoveryService(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 66
    invoke-static {p1}, Lde/telekom/epub/business/AutoSyncManager;->triggerAutoSync(Z)V

    return-void
.end method
