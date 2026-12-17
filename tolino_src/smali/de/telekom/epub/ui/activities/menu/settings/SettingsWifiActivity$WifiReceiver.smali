.class Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SettingsWifiActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "WifiReceiver"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V
    .locals 0

    .line 581
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$1;)V
    .locals 0

    .line 581
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5

    .line 585
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v4, "WifiReceiver begin onReceive: %s"

    .line 586
    invoke-static {v4, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v2, "android.net.wifi.WIFI_STATE_CHANGED"

    .line 588
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 590
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    const/4 v0, 0x4

    const-string/jumbo v1, "wifi_state"

    invoke-virtual {p2, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$3000(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;I)V

    goto/16 :goto_3

    :cond_0
    const-string v2, "android.net.wifi.SCAN_RESULTS"

    .line 591
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 620
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$600(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V

    .line 621
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$3100(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Z

    move-result p2

    if-eqz p2, :cond_a

    const-string p2, "connectivity"

    .line 623
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    .line 624
    invoke-virtual {p1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 625
    invoke-virtual {p1}, Landroid/net/NetworkInfo;->isConnectedOrConnecting()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_a

    .line 627
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$3200(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)J

    move-result-wide p1

    const-wide/32 v0, 0x9c40

    add-long/2addr p1, v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    cmp-long v2, p1, v0

    if-gez v2, :cond_a

    .line 628
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1, v3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$3102(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Z)Z

    new-array p1, v3, [Ljava/lang/Object;

    const-string p2, "scan results avaialbe and disconnected now..."

    .line 629
    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 630
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Landroid/net/wifi/WifiManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/wifi/WifiManager;->disconnect()Z

    .line 631
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)Landroid/net/wifi/WifiManager;

    move-result-object p1

    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$3300()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/net/wifi/WifiManager;->disableNetwork(I)Z

    .line 632
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->hideProgressDialog()V

    goto/16 :goto_3

    :cond_2
    const-string p1, "android.net.wifi.NETWORK_IDS_CHANGED"

    .line 635
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 636
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$600(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;)V

    goto/16 :goto_3

    :cond_3
    const-string p1, "android.net.wifi.supplicant.STATE_CHANGE"

    .line 637
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    const-string p1, "newState"

    .line 638
    invoke-virtual {p2, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 639
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/SupplicantState;

    new-array v2, v1, [Ljava/lang/Object;

    .line 640
    invoke-virtual {v0}, Landroid/net/wifi/SupplicantState;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v3

    const-string v0, "dschmidt: supplicant new state : %s"

    invoke-static {v0, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4
    const-string/jumbo v0, "supplicantError"

    .line 643
    invoke-virtual {p2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 644
    invoke-virtual {p2, v0, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    new-array p2, v3, [Ljava/lang/Object;

    const-string v0, "dschmidt intent has extra supplicant ERRROR"

    .line 645
    invoke-static {v0, p2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Object;

    .line 647
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p2, v3

    if-ne p1, v1, :cond_5

    const/4 v0, 0x1

    goto :goto_1

    :cond_5
    const/4 v0, 0x0

    :goto_1
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    aput-object v0, p2, v1

    const-string v0, "error during supplicant state changed: error code: %d error Authenticating: %s"

    .line 646
    invoke-static {v0, p2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 648
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    if-ne p1, v1, :cond_6

    goto :goto_2

    :cond_6
    const/4 v1, 0x0

    :goto_2
    invoke-static {p2, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$3400(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Z)V

    goto :goto_3

    .line 650
    :cond_7
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    .line 651
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/SupplicantState;

    .line 650
    invoke-static {p1}, Landroid/net/wifi/WifiInfo;->getDetailedStateOf(Landroid/net/wifi/SupplicantState;)Landroid/net/NetworkInfo$DetailedState;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$3500(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Landroid/net/NetworkInfo$DetailedState;)V

    goto :goto_3

    :cond_8
    const-string p1, "android.net.wifi.STATE_CHANGE"

    .line 653
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 654
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    const-string v0, "networkInfo"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p2

    check-cast p2, Landroid/net/NetworkInfo;

    .line 655
    invoke-virtual {p2}, Landroid/net/NetworkInfo;->getDetailedState()Landroid/net/NetworkInfo$DetailedState;

    move-result-object p2

    .line 654
    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$3500(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Landroid/net/NetworkInfo$DetailedState;)V

    goto :goto_3

    :cond_9
    const-string p1, "android.net.wifi.RSSI_CHANGED"

    .line 656
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 657
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiReceiver;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;->access$3500(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity;Landroid/net/NetworkInfo$DetailedState;)V

    :cond_a
    :goto_3
    return-void
.end method
