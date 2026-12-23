.class final Lde/telekom/epub/ui/chess/ChessHeader;
.super Ljava/lang/Object;
.source "ChessHeader.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "TOLINO_CHESS"


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final batteryIcon:Landroid/widget/ImageView;

.field private statusReceiver:Landroid/content/BroadcastReceiver;

.field private final wifiIcon:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 3

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessHeader;->activity:Landroid/app/Activity;

    .line 25
    const-string v0, "chess_wifi"

    invoke-static {p1, v0}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lde/telekom/epub/ui/chess/ChessHeader;->wifiIcon:Landroid/widget/ImageView;

    .line 26
    const-string v0, "chess_battery"

    invoke-static {p1, v0}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/chess/ChessHeader;->batteryIcon:Landroid/widget/ImageView;

    .line 27
    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/chess/ChessHeader;)Landroid/app/Activity;
    .registers 1

    .line 15
    iget-object p0, p0, Lde/telekom/epub/ui/chess/ChessHeader;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/chess/ChessHeader;)V
    .registers 1

    .line 15
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessHeader;->updateStatusIcons()V

    return-void
.end method

.method private applyLightButton()V
    .registers 7

    .line 58
    :try_start_0
    const-string v0, "de.telekom.epub.ui.activities.LightButton"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 59
    const-string v1, "apply"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/app/Activity;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    iget-object v2, p0, Lde/telekom/epub/ui/chess/ChessHeader;->activity:Landroid/app/Activity;

    aput-object v2, v1, v5

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1e
    .catchall {:try_start_0 .. :try_end_1e} :catchall_1f

    .line 62
    goto :goto_38

    .line 60
    :catchall_1f
    move-exception v0

    .line 61
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "light button unavailable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_CHESS"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    :goto_38
    return-void
.end method

.method private registerStatus()V
    .registers 4

    .line 66
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessHeader;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_5

    return-void

    .line 67
    :cond_5
    new-instance v0, Lde/telekom/epub/ui/chess/ChessHeader$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/chess/ChessHeader$2;-><init>(Lde/telekom/epub/ui/chess/ChessHeader;)V

    iput-object v0, p0, Lde/telekom/epub/ui/chess/ChessHeader;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 74
    :try_start_c
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 75
    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 76
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 77
    const-string v1, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 78
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 79
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessHeader;->activity:Landroid/app/Activity;

    iget-object v2, p0, Lde/telekom/epub/ui/chess/ChessHeader;->statusReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_2c
    .catchall {:try_start_c .. :try_end_2c} :catchall_2d

    .line 82
    goto :goto_46

    .line 80
    :catchall_2d
    move-exception v0

    .line 81
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "status receiver failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_CHESS"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    :goto_46
    return-void
.end method

.method private setHeaderIcon(Landroid/widget/ImageView;Ljava/lang/String;)V
    .registers 5

    .line 131
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessHeader;->activity:Landroid/app/Activity;

    const-string v1, "drawable"

    invoke-static {v0, p2, v1}, Lde/telekom/epub/ui/chess/ChessUi;->res(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 132
    if-eqz p2, :cond_d

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 133
    :cond_d
    return-void
.end method

.method private updateBatteryIcon()V
    .registers 7

    .line 110
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessHeader;->batteryIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 111
    :cond_5
    const-string v0, "head_battery_full"

    .line 113
    :try_start_7
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessHeader;->activity:Landroid/app/Activity;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v1

    .line 114
    if-eqz v1, :cond_55

    .line 115
    const-string v2, "status"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 116
    const-string v4, "level"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 117
    const-string v4, "scale"

    const/16 v5, 0x64

    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 118
    if-gtz v1, :cond_30

    const/16 v1, 0x64

    .line 119
    :cond_30
    mul-int/lit8 v3, v3, 0x64

    div-int/2addr v3, v1

    .line 120
    const/4 v1, 0x2

    if-ne v2, v1, :cond_39

    const-string v0, "head_battery_charging"

    goto :goto_55

    .line 121
    :cond_39
    const/4 v1, 0x5

    if-gt v3, v1, :cond_3f

    const-string v0, "head_battery_empty"

    goto :goto_55

    .line 122
    :cond_3f
    const/16 v1, 0x14

    if-gt v3, v1, :cond_46

    const-string v0, "head_battery_low"

    goto :goto_55

    .line 123
    :cond_46
    const/16 v1, 0x32

    if-gt v3, v1, :cond_4d

    const-string v0, "head_battery_medium1"

    goto :goto_55

    .line 124
    :cond_4d
    const/16 v1, 0x5a

    if-gt v3, v1, :cond_55

    const-string v0, "head_battery_medium2"
    :try_end_53
    .catchall {:try_start_7 .. :try_end_53} :catchall_54

    goto :goto_55

    .line 126
    :catchall_54
    move-exception v1

    :cond_55
    :goto_55
    nop

    .line 127
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessHeader;->batteryIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/chess/ChessHeader;->setHeaderIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 128
    return-void
.end method

.method private updateStatusIcons()V
    .registers 1

    .line 86
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessHeader;->updateWifiIcon()V

    .line 87
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessHeader;->updateBatteryIcon()V

    .line 88
    return-void
.end method

.method private updateWifiIcon()V
    .registers 5

    .line 91
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessHeader;->wifiIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    .line 92
    :cond_5
    const-string v0, "head_wifi_disconnected"

    .line 94
    :try_start_7
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessHeader;->activity:Landroid/app/Activity;

    const-string v2, "wifi"

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    .line 95
    if-eqz v1, :cond_43

    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v2

    if-eqz v2, :cond_43

    .line 96
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    .line 97
    if-eqz v1, :cond_43

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_43

    .line 98
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v1

    .line 99
    const/16 v2, -0x3c

    if-lt v1, v2, :cond_31

    const-string v0, "head_wifi_full"

    goto :goto_43

    .line 100
    :cond_31
    const/16 v2, -0x46

    if-lt v1, v2, :cond_38

    const-string v0, "head_wifi_high"

    goto :goto_43

    .line 101
    :cond_38
    const/16 v2, -0x50

    if-lt v1, v2, :cond_3f

    const-string v0, "head_wifi_low"

    goto :goto_43

    .line 102
    :cond_3f
    const-string v0, "head_wifi_zero"
    :try_end_41
    .catchall {:try_start_7 .. :try_end_41} :catchall_42

    goto :goto_43

    .line 105
    :catchall_42
    move-exception v1

    :cond_43
    :goto_43
    nop

    .line 106
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessHeader;->wifiIcon:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/chess/ChessHeader;->setHeaderIcon(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 107
    return-void
.end method


# virtual methods
.method bind()V
    .registers 3

    .line 30
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessHeader;->activity:Landroid/app/Activity;

    const-string v1, "chess_back"

    invoke-static {v0, v1}, Lde/telekom/epub/ui/chess/ChessUi;->id(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 31
    if-eqz v0, :cond_18

    .line 32
    new-instance v1, Lde/telekom/epub/ui/chess/ChessHeader$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/chess/ChessHeader$1;-><init>(Lde/telekom/epub/ui/chess/ChessHeader;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 39
    :cond_18
    return-void
.end method

.method pause()V
    .registers 3

    .line 48
    iget-object v0, p0, Lde/telekom/epub/ui/chess/ChessHeader;->statusReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_f

    .line 50
    :try_start_4
    iget-object v1, p0, Lde/telekom/epub/ui/chess/ChessHeader;->activity:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_9
    .catchall {:try_start_4 .. :try_end_9} :catchall_a

    goto :goto_b

    .line 51
    :catchall_a
    move-exception v0

    :goto_b
    nop

    .line 52
    const/4 v0, 0x0

    iput-object v0, p0, Lde/telekom/epub/ui/chess/ChessHeader;->statusReceiver:Landroid/content/BroadcastReceiver;

    .line 54
    :cond_f
    return-void
.end method

.method resume()V
    .registers 1

    .line 42
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessHeader;->applyLightButton()V

    .line 43
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessHeader;->registerStatus()V

    .line 44
    invoke-direct {p0}, Lde/telekom/epub/ui/chess/ChessHeader;->updateStatusIcons()V

    .line 45
    return-void
.end method
