.class public final Lde/telekom/epub/ui/activities/MenuPage;
.super Ljava/lang/Object;
.source "MenuPage.java"

# In-launcher Menu page: inflates the stock menu_activity layout into
# home_activity_content_area so the launcher header and bottom nav stay visible.
# Rows are wired here instead of by MenuActivity. The stock header row stays
# visible: only its back arrow is rewired, the Setup now / Log in now button
# keeps stock behaviour.

.field public static pageView:Landroid/view/View;

.field private static wifiHost:Landroid/app/Activity;

.field private static wifiReceiver:Landroid/content/BroadcastReceiver;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static hide()V
    .locals 3

    invoke-static {}, Lde/telekom/epub/ui/activities/MenuPage;->unwatchWifi()V

    sget-object v0, Lde/telekom/epub/ui/activities/MenuPage;->pageView:Landroid/view/View;
    if-eqz v0, :done

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    instance-of v2, v1, Landroid/view/ViewGroup;
    if-eqz v2, :cleared
    check-cast v1, Landroid/view/ViewGroup;
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cleared
    const/4 v0, 0x0
    sput-object v0, Lde/telekom/epub/ui/activities/MenuPage;->pageView:Landroid/view/View;

    :done
    return-void
.end method

.method public static show(Landroid/app/Activity;)V
    .locals 7

    if-eqz p0, :done

    invoke-static {p0}, Lde/telekom/epub/ui/activities/MenuPage;->updateWifiLabel(Landroid/app/Activity;)V

    sget-object v0, Lde/telekom/epub/ui/activities/MenuPage;->pageView:Landroid/view/View;
    if-nez v0, :done

    # Container: the FrameLayout between the header and the bottom nav
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1

    const-string v2, "home_activity_content_area"
    const-string v3, "id"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :done

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    instance-of v3, v2, Landroid/view/ViewGroup;
    if-eqz v3, :done
    check-cast v2, Landroid/view/ViewGroup;

    const-string v3, "menu_activity"
    const-string v4, "layout"
    invoke-virtual {v0, v3, v4, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :done

    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;
    move-result-object v4
    const/4 v5, 0x0
    invoke-virtual {v4, v3, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :done

    # Opaque page background: the stock menu sections are partly transparent.
    const v4, -0x1
    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    # Swallow touches on blank areas so they cannot reach the bookshelf below.
    const/4 v4, 0x1
    invoke-virtual {v3, v4}, Landroid/view/View;->setClickable(Z)V

    # Drop the stock menu header row (back arrow, "Menu" title, Setup now).
    # The launcher header and the bottom nav stay visible; the Setup now
    # button moved to the My accounts page.
    move-object v4, v3
    check-cast v4, Landroid/view/ViewGroup;
    const/4 v5, 0x0
    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v4
    if-eqz v4, :add
    const/16 v5, 0x8
    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    :add
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v5, -0x1
    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual {v2, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    # Keep the page above the bookshelf grid that lives in the same container.
    invoke-virtual {v3}, Landroid/view/View;->bringToFront()V

    sput-object v3, Lde/telekom/epub/ui/activities/MenuPage;->pageView:Landroid/view/View;

    invoke-static {p0}, Lde/telekom/epub/ui/activities/MenuPage;->wire(Landroid/app/Activity;)V

    :done
    return-void
.end method

.method private static wire(Landroid/app/Activity;)V
    .locals 5

    if-eqz p0, :done

    # Battery percentage and storage figures, same helper the stock menu uses.
    invoke-static {p0}, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->initMenuBatteryAndMemory(Landroid/app/Activity;)V

    new-instance v0, Lde/telekom/epub/ui/activities/MenuPage$Click;
    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/MenuPage$Click;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v2

    const-string v3, "menu_activity_wlan"
    invoke-static {p0, v1, v2, v3, v0}, Lde/telekom/epub/ui/activities/MenuPage;->bind(Landroid/app/Activity;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    const-string v3, "menu_activity_flightmode"
    invoke-static {p0, v1, v2, v3, v0}, Lde/telekom/epub/ui/activities/MenuPage;->bind(Landroid/app/Activity;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    const-string v3, "menu_activity_files_button"
    invoke-static {p0, v1, v2, v3, v0}, Lde/telekom/epub/ui/activities/MenuPage;->bind(Landroid/app/Activity;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    const-string v3, "menu_activity_settings_button"
    invoke-static {p0, v1, v2, v3, v0}, Lde/telekom/epub/ui/activities/MenuPage;->bind(Landroid/app/Activity;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    const-string v3, "menu_activity_account_button"
    invoke-static {p0, v1, v2, v3, v0}, Lde/telekom/epub/ui/activities/MenuPage;->bind(Landroid/app/Activity;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    const-string v3, "menu_activity_info_button"
    invoke-static {p0, v1, v2, v3, v0}, Lde/telekom/epub/ui/activities/MenuPage;->bind(Landroid/app/Activity;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    # Reflect the real WLAN state before listening, so setting it cannot loop.
    invoke-static {p0}, Lde/telekom/epub/ui/activities/MenuPage;->syncWifiState(Landroid/app/Activity;)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/MenuPage;->updateWifiLabel(Landroid/app/Activity;)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/MenuPage;->watchWifi(Landroid/app/Activity;)V

    const-string v3, "settings_wifi_activity_wlan_switch_button"
    const-string v4, "id"
    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :done

    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    instance-of v4, v3, Landroid/widget/CheckBox;
    if-eqz v4, :done
    check-cast v3, Landroid/widget/CheckBox;

    new-instance v4, Lde/telekom/epub/ui/activities/MenuPage$Switch;
    invoke-direct {v4, p0}, Lde/telekom/epub/ui/activities/MenuPage$Switch;-><init>(Landroid/app/Activity;)V
    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    :done
    return-void
.end method

# The WLAN text must follow the real state while the page is open: enable or
# disable, connect or lose the network. Listen to the Wi-Fi broadcasts.
.method private static watchWifi(Landroid/app/Activity;)V
    .locals 4

    if-eqz p0, :done

    invoke-static {}, Lde/telekom/epub/ui/activities/MenuPage;->unwatchWifi()V

    :try_start
    new-instance v0, Lde/telekom/epub/ui/activities/MenuPage$Wifi;
    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/MenuPage$Wifi;-><init>(Landroid/app/Activity;)V

    new-instance v1, Landroid/content/IntentFilter;
    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    const-string v2, "android.net.wifi.WIFI_STATE_CHANGED"
    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "android.net.wifi.STATE_CHANGE"
    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "android.net.conn.CONNECTIVITY_CHANGE"
    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :done

    sput-object v0, Lde/telekom/epub/ui/activities/MenuPage;->wifiReceiver:Landroid/content/BroadcastReceiver;
    sput-object p0, Lde/telekom/epub/ui/activities/MenuPage;->wifiHost:Landroid/app/Activity;

    :done
    return-void
.end method

.method private static unwatchWifi()V
    .locals 2

    sget-object v0, Lde/telekom/epub/ui/activities/MenuPage;->wifiReceiver:Landroid/content/BroadcastReceiver;
    sget-object v1, Lde/telekom/epub/ui/activities/MenuPage;->wifiHost:Landroid/app/Activity;
    if-eqz v0, :clear
    if-eqz v1, :clear

    :try_start
    invoke-virtual {v1, v0}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :clear

    :clear
    const/4 v0, 0x0
    sput-object v0, Lde/telekom/epub/ui/activities/MenuPage;->wifiReceiver:Landroid/content/BroadcastReceiver;
    sput-object v0, Lde/telekom/epub/ui/activities/MenuPage;->wifiHost:Landroid/app/Activity;
    return-void
.end method

.method private static bind(Landroid/app/Activity;Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 2

    const-string v0, "id"
    invoke-virtual {p1, p3, v0, p2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    if-eqz v0, :done

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :done

    invoke-virtual {v1, p4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :done
    return-void
.end method

.method public static setWifi(Landroid/app/Activity;Z)V
    .locals 4

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1

    const-string v2, "settings_wifi_activity_wlan_switch_button"
    const-string v3, "id"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :done

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    instance-of v3, v2, Landroid/widget/CheckBox;
    if-eqz v3, :done
    check-cast v2, Landroid/widget/CheckBox;

    invoke-virtual {v2, p1}, Landroid/widget/CheckBox;->setChecked(Z)V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/MenuPage;->updateWifiLabel(Landroid/app/Activity;)V

    :done
    return-void
.end method

.method public static syncWifiState(Landroid/app/Activity;)V
    .locals 6

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1

    const-string v2, "settings_wifi_activity_wlan_switch_button"
    const-string v3, "id"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :done

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    instance-of v3, v2, Landroid/widget/CheckBox;
    if-eqz v3, :done
    check-cast v2, Landroid/widget/CheckBox;

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    const-string v3, "wifi"
    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/net/wifi/WifiManager;
    if-eqz v0, :done

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z
    move-result v0
    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    :done
    return-void
.end method

.method public static updateWifiLabel(Landroid/app/Activity;)V
    .locals 8

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1

    const-string v2, "menu_activity_wlan"
    const-string v3, "id"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :done

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    instance-of v3, v2, Landroid/widget/TextView;
    if-eqz v3, :done
    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;
    move-result-object v3
    const-string v4, "wifi"
    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroid/net/wifi/WifiManager;
    if-eqz v3, :done

    invoke-virtual {v3}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z
    move-result v4
    if-eqz v4, :label_off

    invoke-virtual {v3}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;
    move-result-object v4
    if-eqz v4, :label_connect

    invoke-virtual {v4}, Landroid/net/wifi/WifiInfo;->getNetworkId()I
    move-result v5
    const/4 v6, -0x1
    if-eq v5, v6, :label_connect

    invoke-virtual {v4}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;
    move-result-object v5
    if-eqz v5, :label_connect

    invoke-virtual {v5}, Ljava/lang/String;->length()I
    move-result v6
    const/4 v7, 0x2
    if-ge v6, v7, :label_ssid_ready

    const/4 v7, 0x1
    add-int/lit8 v6, v6, -0x1
    invoke-virtual {v5, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v5

    :label_ssid_ready
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void

    :label_connect
    const-string v5, "Connect"
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const-string v5, "TOLINO_WIFI"
    const-string v6, "connect"
    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    return-void

    :label_off
    const-string v5, "settings_wifi_activity_wlan"
    const-string v6, "string"
    invoke-virtual {v0, v5, v6, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v5
    if-eqz v5, :label_off_default
    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void

    :label_off_default
    const-string v5, "WLAN"
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :done
    const-string v5, "TOLINO_WIFI"
    const-string v6, "off_or_fail"
    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method public static start(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 2

    if-eqz p0, :done

    new-instance v0, Landroid/content/Intent;
    invoke-direct {v0}, Landroid/content/Intent;-><init>()V
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    :done
    return-void
.end method
