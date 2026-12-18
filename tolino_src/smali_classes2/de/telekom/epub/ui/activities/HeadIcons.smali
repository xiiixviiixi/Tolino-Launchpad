.class public final Lde/telekom/epub/ui/activities/HeadIcons;
.super Ljava/lang/Object;
.source "HeadIcons.java"


# static fields
.field private static host:Landroid/app/Activity;

.field private static lastBattery:Ljava/lang/String;

.field private static lastWifi:Ljava/lang/String;

.field private static started:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public static refresh(Landroid/app/Activity;)V
    .locals 3

    if-eqz p0, :done

    sput-object p0, Lde/telekom/epub/ui/activities/HeadIcons;->host:Landroid/app/Activity;

    sget-boolean v0, Lde/telekom/epub/ui/activities/HeadIcons;->started:Z
    if-nez v0, :update

    const/4 v0, 0x1
    sput-boolean v0, Lde/telekom/epub/ui/activities/HeadIcons;->started:Z

    new-instance v0, Landroid/content/IntentFilter;
    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.BATTERY_CHANGED"
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.wifi.RSSI_CHANGED"
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    new-instance v1, Lde/telekom/epub/ui/activities/HeadIcons$Status;
    invoke-direct {v1}, Lde/telekom/epub/ui/activities/HeadIcons$Status;-><init>()V

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual {v2, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :update
    invoke-static {}, Lde/telekom/epub/ui/activities/HeadIcons;->update()V

    :done
    return-void
.end method

.method public static update()V
    .locals 4

    sget-object v0, Lde/telekom/epub/ui/activities/HeadIcons;->host:Landroid/app/Activity;
    if-eqz v0, :done

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HeadIcons;->wifiName(Landroid/app/Activity;)Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lde/telekom/epub/ui/activities/HeadIcons;->lastWifi:Ljava/lang/String;
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :wifi_done

    sput-object v1, Lde/telekom/epub/ui/activities/HeadIcons;->lastWifi:Ljava/lang/String;
    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/HeadIcons;->applyWifi(Landroid/app/Activity;Ljava/lang/String;)V
    invoke-static {v0}, Lde/telekom/epub/ui/activities/HeadIcons;->syncMode(Landroid/app/Activity;)V

    :wifi_done
    invoke-static {v0}, Lde/telekom/epub/ui/activities/HeadIcons;->batteryName(Landroid/app/Activity;)Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lde/telekom/epub/ui/activities/HeadIcons;->lastBattery:Ljava/lang/String;
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :done

    sput-object v1, Lde/telekom/epub/ui/activities/HeadIcons;->lastBattery:Ljava/lang/String;
    const-string v2, "home_activity_battery_button"
    invoke-static {v0, v2, v1}, Lde/telekom/epub/ui/activities/HeadIcons;->apply(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    :done
    return-void
.end method

.method private static apply(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1

    const-string v2, "id"
    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :fail

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v3
    if-eqz v3, :fail

    const-string v2, "drawable"
    invoke-virtual {v0, p2, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :fail

    instance-of v4, v3, Landroid/widget/ImageView;
    if-eqz v4, :fail

    check-cast v3, Landroid/widget/ImageView;
    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    :fail
    return-void
.end method

# Only the Home page and the library pages show the mode switcher.
.method private static isModePage(Landroid/app/Activity;)Z
    .locals 3

    if-eqz p0, :no

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :no

    const-string v1, "de.telekom.epub.ui.activities.HomeActivity"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :not_home

    # On HomeActivity show it on the Home page only (not Notes, Apps or Menu).
    invoke-static {}, Lde/telekom/epub/ui/activities/NavItem;->getActivePage()I
    move-result v1
    if-nez v1, :no
    const/4 v1, 0x1
    return v1

    :not_home
    const-string v1, "de.telekom.epub.ui.activities.ContentActivity"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :yes

    const-string v1, "de.telekom.epub.ui.activities.AuthorsActivity"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :yes

    const-string v1, "de.telekom.epub.ui.activities.CollectionsOverviewActivity"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :yes

    const-string v1, "de.telekom.epub.ui.activities.AuthorContentActivity"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :yes

    const-string v1, "de.telekom.epub.ui.activities.CollectionContentActivity"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :yes

    const-string v1, "de.telekom.epub.ui.activities.ArchiveActivity"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :yes

    :no
    const/4 v1, 0x0
    return v1

    :yes
    const/4 v1, 0x1
    return v1
.end method

# Wi-Fi off: the cloud mode needs a network, so use local mode and hide the
# mode button in the header. Wi-Fi on: show the mode button on Home and
# library pages only.
.method public static syncMode(Landroid/app/Activity;)V
    .locals 6

    if-eqz p0, :done

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1

    const-string v2, "home_activity_main_menu_button_local_cloud"
    const-string v3, "id"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :done

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :done

    # Hide the mode button until setup is complete and the user is logged in.
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;
    move-result-object v3
    invoke-virtual {v3}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isConfigLoaded()Z
    move-result v3
    if-eqz v3, :hide_mode

    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;
    move-result-object v3
    invoke-virtual {v3}, Lde/telekom/epub/business/TokenManager;->hasRefreshToken()Z
    move-result v3
    if-eqz v3, :hide_mode

    # Hide the mode button on every page except Home and library pages.
    invoke-static {p0}, Lde/telekom/epub/ui/activities/HeadIcons;->isModePage(Landroid/app/Activity;)Z
    move-result v5
    if-nez v5, :page_ok
    const/16 v5, 0x8
    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V
    return-void

    :hide_mode
    const/4 v3, 0x0
    sput-boolean v3, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->showCloudBooks:Z
    const/16 v3, 0x8
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V
    return-void

    :page_ok
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;
    move-result-object v3
    const-string v4, "wifi"
    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroid/net/wifi/WifiManager;

    const/4 v4, 0x0
    if-eqz v3, :state
    invoke-virtual {v3}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z
    move-result v4

    :state
    if-nez v4, :online

    const/4 v3, 0x0
    sput-boolean v3, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->showCloudBooks:Z
    const/16 v3, 0x8
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V
    return-void

    :online
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    # icon for the current mode: local mode -> switch picture, cloud mode -> cloud picture
    sget-boolean v3, Lde/telekom/epub/ui/activities/CustomLauncherHelper;->showCloudBooks:Z
    if-eqz v3, :icon_local

    const-string v3, "ic_local_mode"
    goto :icon_set

    :icon_local
    const-string v3, "ic_cloud_mode"

    :icon_set
    const-string v4, "drawable"
    invoke-virtual {v0, v3, v4, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v3
    if-eqz v3, :done

    instance-of v4, v2, Landroid/widget/ImageView;
    if-eqz v4, :done

    check-cast v2, Landroid/widget/ImageView;
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    :done
    return-void
.end method

.method private static applyWifi(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 5

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1

    const-string v2, "home_activity_wifi_button"
    const-string v3, "id"
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v2
    if-eqz v2, :done

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :done

    # Wi-Fi is off: hide the icon, do not draw one.
    const-string v3, "wifi_hidden"
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :show

    const/16 v3, 0x8
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V
    return-void

    :show
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    const-string v3, "drawable"
    invoke-virtual {v0, p1, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v4
    if-eqz v4, :done

    instance-of v3, v2, Landroid/widget/ImageView;
    if-eqz v3, :done

    check-cast v2, Landroid/widget/ImageView;
    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    :done
    return-void
.end method

.method private static wifiName(Landroid/app/Activity;)Ljava/lang/String;
    .locals 5

    const-string v0, "wifi_hidden"

    const-string v4, "wifi"
    invoke-virtual {p0, v4}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v4
    instance-of v1, v4, Landroid/net/wifi/WifiManager;
    if-eqz v1, :done

    check-cast v4, Landroid/net/wifi/WifiManager;
    invoke-virtual {v4}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z
    move-result v1
    if-eqz v1, :done

    invoke-virtual {v4}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;
    move-result-object v2
    if-eqz v2, :done

    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getNetworkId()I
    move-result v3

    const/4 v1, -0x1
    if-ne v3, v1, :wifi_connected

    const-string v0, "head_wifi_disconnected"
    goto :done

    :wifi_connected
    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getRssi()I
    move-result v3

    const/16 v1, -0x3c
    if-ge v3, v1, :full

    const/16 v1, -0x46
    if-ge v3, v1, :high

    const/16 v1, -0x50
    if-ge v3, v1, :low

    const-string v0, "head_wifi_zero"
    goto :done

    :full
    const-string v0, "head_wifi_full"
    goto :done

    :high
    const-string v0, "head_wifi_high"
    goto :done

    :low
    const-string v0, "head_wifi_low"

    :done
    return-object v0
.end method

.method private static batteryName(Landroid/app/Activity;)Ljava/lang/String;
    .locals 7

    const-string v0, "head_battery_full"

    new-instance v1, Landroid/content/IntentFilter;
    const-string v6, "android.intent.action.BATTERY_CHANGED"
    invoke-direct {v1, v6}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v6, 0x0
    invoke-virtual {p0, v6, v1}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    move-result-object v1
    if-eqz v1, :done

    const-string v6, "status"
    const/4 v2, 0x0
    invoke-virtual {v1, v6, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v2

    const-string v6, "level"
    const/4 v3, 0x0
    invoke-virtual {v1, v6, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v3

    const-string v6, "scale"
    const/16 v4, 0x64
    invoke-virtual {v1, v6, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v4

    if-lez v4, :have_scale
    const/16 v4, 0x64

    :have_scale
    mul-int/lit8 v6, v3, 0x64
    div-int v5, v6, v4

    const/4 v6, 0x2
    if-ne v2, v6, :not_charging

    const-string v0, "head_battery_charging"
    goto :done

    :not_charging
    const/16 v6, 0x5
    if-gt v5, v6, :not_empty

    const-string v0, "head_battery_empty"
    goto :done

    :not_empty
    const/16 v6, 0x14
    if-gt v5, v6, :not_low

    const-string v0, "head_battery_low"
    goto :done

    :not_low
    const/16 v6, 0x32
    if-gt v5, v6, :not_medium

    const-string v0, "head_battery_medium1"
    goto :done

    :not_medium
    const/16 v6, 0x5a
    if-gt v5, v6, :done

    const-string v0, "head_battery_medium2"

    :done
    return-object v0
.end method
