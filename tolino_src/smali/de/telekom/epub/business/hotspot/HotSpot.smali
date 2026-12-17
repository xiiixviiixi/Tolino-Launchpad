.class public Lde/telekom/epub/business/hotspot/HotSpot;
.super Ljava/lang/Object;
.source "HotSpot.java"


# static fields
.field private static final DEFAULT_LOGIN_URL:Ljava/lang/String; = "https://hotspot.t-mobile.net/wisp/gis_login.do"

.field private static final DEFAULT_LOGOUT_URL:Ljava/lang/String; = "https://hotspot.t-mobile.net/wisp/gis_logoff.do"

.field private static final EXPECTED_RESPONSE_LOGGED_IN:Ljava/lang/String; = "google"

.field private static final TAG:Ljava/lang/String;

.field public static final TELEKOM_ICE_SSID:Ljava/lang/String; = "Telekom_ICE"

.field public static final TELEKOM_LH_LOUNGE_NEW_SSID:Ljava/lang/String; = "Telekom_LH-Lounges"

.field public static final TELEKOM_LH_LOUNGE_SSID:Ljava/lang/String; = "tmobile"

.field public static final TELEKOM_SSID:Ljava/lang/String; = "Telekom"

.field private static final TEST_URL:Ljava/lang/String; = "http://www.google.de"

.field private static final USER_AGENT:Ljava/lang/String; = "WISPr!PagePlace - eInc"

.field private static instance:Lde/telekom/epub/business/hotspot/HotSpot;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mWispr:Lde/telekom/epub/business/hotspot/wispr/Wispr;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    const-class v0, Lde/telekom/epub/business/hotspot/HotSpot;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/business/hotspot/HotSpot;->TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 4

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/business/hotspot/HotSpot;->mContext:Landroid/content/Context;

    .line 102
    new-instance v0, Lde/telekom/epub/business/hotspot/wispr/HttpHandler;

    invoke-direct {v0}, Lde/telekom/epub/business/hotspot/wispr/HttpHandler;-><init>()V

    .line 103
    new-instance v1, Lde/telekom/epub/business/hotspot/wispr/Wispr;

    invoke-direct {v1}, Lde/telekom/epub/business/hotspot/wispr/Wispr;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/business/hotspot/HotSpot;->mWispr:Lde/telekom/epub/business/hotspot/wispr/Wispr;

    const-string v2, "WISPr!PagePlace - eInc"

    const-string v3, "http://www.google.de"

    .line 104
    invoke-virtual {v1, v0, v2, v3}, Lde/telekom/epub/business/hotspot/wispr/Wispr;->setHttpParams(Lde/telekom/epub/business/hotspot/wispr/IHttpHandler;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 34
    sget-object v0, Lde/telekom/epub/business/hotspot/HotSpot;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lde/telekom/epub/business/hotspot/HotSpot;)Z
    .locals 0

    .line 34
    invoke-direct {p0}, Lde/telekom/epub/business/hotspot/HotSpot;->makeLogin()Z

    move-result p0

    return p0
.end method

.method public static getInstance()Lde/telekom/epub/business/hotspot/HotSpot;
    .locals 1

    .line 71
    sget-object v0, Lde/telekom/epub/business/hotspot/HotSpot;->instance:Lde/telekom/epub/business/hotspot/HotSpot;

    if-nez v0, :cond_0

    .line 72
    new-instance v0, Lde/telekom/epub/business/hotspot/HotSpot;

    invoke-direct {v0}, Lde/telekom/epub/business/hotspot/HotSpot;-><init>()V

    sput-object v0, Lde/telekom/epub/business/hotspot/HotSpot;->instance:Lde/telekom/epub/business/hotspot/HotSpot;

    .line 74
    :cond_0
    sget-object v0, Lde/telekom/epub/business/hotspot/HotSpot;->instance:Lde/telekom/epub/business/hotspot/HotSpot;

    return-object v0
.end method

.method public static isSSIDaTelekomHotspot(Ljava/lang/String;)Z
    .locals 3

    const-string v0, "\""

    .line 86
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 87
    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 89
    :cond_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 90
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    const-string v0, "Telekom"

    .line 92
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Telekom_ICE"

    .line 93
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string/jumbo v0, "tmobile"

    .line 94
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Telekom_LH-Lounges"

    .line 95
    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :cond_3
    :goto_0
    return v2
.end method

.method private makeLogin()Z
    .locals 9

    .line 353
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/TokenManager;->getHotspotUserName()Ljava/lang/String;

    move-result-object v0

    .line 354
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/TokenManager;->getHotspotPW()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    if-eqz v0, :cond_5

    .line 356
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_5

    const-string v3, "https://hotspot.t-mobile.net/wisp/gis_login.do"

    const/4 v4, 0x0

    const/4 v5, 0x0

    :cond_0
    :goto_0
    if-nez v4, :cond_4

    const/4 v6, 0x3

    if-ge v5, v6, :cond_4

    .line 360
    iget-object v4, p0, Lde/telekom/epub/business/hotspot/HotSpot;->mWispr:Lde/telekom/epub/business/hotspot/wispr/Wispr;

    iget-object v6, p0, Lde/telekom/epub/business/hotspot/HotSpot;->mContext:Landroid/content/Context;

    invoke-virtual {v4, v6}, Lde/telekom/epub/business/hotspot/wispr/Wispr;->getLoginUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    move-object v3, v4

    .line 364
    :cond_1
    iget-object v4, p0, Lde/telekom/epub/business/hotspot/HotSpot;->mWispr:Lde/telekom/epub/business/hotspot/wispr/Wispr;

    invoke-virtual {v4, v3, v0, v1}, Lde/telekom/epub/business/hotspot/wispr/Wispr;->login(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    move-result-object v4

    sget-object v6, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;->LoginSucceeded:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    if-ne v4, v6, :cond_2

    const/4 v4, 0x1

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    if-nez v4, :cond_3

    .line 367
    invoke-virtual {p0}, Lde/telekom/epub/business/hotspot/HotSpot;->isLoggedIn()Z

    move-result v4

    :cond_3
    add-int/lit8 v5, v5, 0x1

    .line 370
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 371
    sget-object v6, Lde/telekom/epub/business/hotspot/HotSpot;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "hotspot login try "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " successful -> "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_4
    move v2, v4

    goto :goto_2

    .line 375
    :cond_5
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 376
    sget-object v0, Lde/telekom/epub/business/hotspot/HotSpot;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "username or passwort is empty"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    :goto_2
    return v2
.end method


# virtual methods
.method public isHotSpotAvailable()Z
    .locals 2

    .line 114
    iget-object v0, p0, Lde/telekom/epub/business/hotspot/HotSpot;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 115
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 117
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getScanResults()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 119
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/ScanResult;

    .line 120
    iget-object v1, v1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-static {v1}, Lde/telekom/epub/business/hotspot/HotSpot;->isSSIDaTelekomHotspot(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 121
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 122
    sget-object v0, Lde/telekom/epub/business/hotspot/HotSpot;->TAG:Ljava/lang/String;

    const-string v1, "Hotspot is available"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    const/4 v0, 0x1

    return v0

    .line 129
    :cond_2
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 130
    sget-object v0, Lde/telekom/epub/business/hotspot/HotSpot;->TAG:Ljava/lang/String;

    const-string v1, "Hotspot isn\'t available"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    const/4 v0, 0x0

    return v0
.end method

.method public isJoinedNetworkAHotspot()Z
    .locals 4

    .line 143
    iget-object v0, p0, Lde/telekom/epub/business/hotspot/HotSpot;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 144
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 146
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 147
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSupplicantState()Landroid/net/wifi/SupplicantState;

    move-result-object v1

    sget-object v2, Landroid/net/wifi/SupplicantState;->COMPLETED:Landroid/net/wifi/SupplicantState;

    if-ne v1, v2, :cond_0

    .line 148
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/business/hotspot/HotSpot;->isSSIDaTelekomHotspot(Ljava/lang/String;)Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 150
    :goto_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 151
    sget-object v1, Lde/telekom/epub/business/hotspot/HotSpot;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "is joined network a hotspot: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return v0
.end method

.method public isLoggedIn()Z
    .locals 5

    .line 162
    invoke-static {}, Lde/telekom/epub/business/NetworkManager;->resetInternetConnectinTimestamps()V

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 164
    :try_start_0
    invoke-static {v1}, Lde/telekom/epub/business/NetworkManager;->checkNetworkConnection(Z)V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException; {:try_start_0 .. :try_end_0} :catch_0

    .line 170
    iget-object v2, p0, Lde/telekom/epub/business/hotspot/HotSpot;->mWispr:Lde/telekom/epub/business/hotspot/wispr/Wispr;

    iget-object v3, p0, Lde/telekom/epub/business/hotspot/HotSpot;->mContext:Landroid/content/Context;

    const-string v4, "google"

    invoke-virtual {v2, v4, v3}, Lde/telekom/epub/business/hotspot/wispr/Wispr;->getLoginStatus(Ljava/lang/String;Landroid/content/Context;)Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    move-result-object v2

    .line 171
    sget-object v3, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;->LoginSucceeded:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    if-ne v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_1

    .line 174
    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/business/TokenManager;->hasHotspotCredentials()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v0, 0x1

    .line 175
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 176
    sget-object v1, Lde/telekom/epub/business/hotspot/HotSpot;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Device is logged in in Hotspot: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :catch_0
    :cond_2
    return v0
.end method

.method public joinHotSpotNetwork()Z
    .locals 7

    .line 188
    iget-object v0, p0, Lde/telekom/epub/business/hotspot/HotSpot;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 190
    invoke-virtual {p0}, Lde/telekom/epub/business/hotspot/HotSpot;->isJoinedNetworkAHotspot()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    return v2

    .line 195
    :cond_0
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, -0x1

    const/4 v4, -0x1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/WifiConfiguration;

    .line 196
    iget-object v6, v5, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v6}, Lde/telekom/epub/business/hotspot/HotSpot;->isSSIDaTelekomHotspot(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 197
    iget v4, v5, Landroid/net/wifi/WifiConfiguration;->networkId:I

    goto :goto_0

    :cond_2
    if-ne v4, v3, :cond_4

    .line 201
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getScanResults()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 203
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/wifi/ScanResult;

    .line 204
    iget-object v5, v3, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-static {v5}, Lde/telekom/epub/business/hotspot/HotSpot;->isSSIDaTelekomHotspot(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 205
    new-instance v1, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v1}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    .line 207
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v3, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 208
    iget-object v3, v3, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    iput-object v3, v1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    .line 209
    iput v2, v1, Landroid/net/wifi/WifiConfiguration;->priority:I

    .line 210
    iget-object v3, v1, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Ljava/util/BitSet;->set(I)V

    .line 211
    iget-object v3, v1, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Ljava/util/BitSet;->set(I)V

    .line 212
    iget-object v3, v1, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v3, v5}, Ljava/util/BitSet;->set(I)V

    .line 214
    iput v4, v1, Landroid/net/wifi/WifiConfiguration;->status:I

    .line 215
    invoke-static {v1}, Lde/telekom/epub/utils/wifi/WiFiUtils;->addNewNetwork(Landroid/net/wifi/WifiConfiguration;)I

    move-result v4

    :cond_4
    if-ltz v4, :cond_5

    .line 223
    invoke-virtual {v0, v4, v2}, Landroid/net/wifi/WifiManager;->enableNetwork(IZ)Z

    .line 225
    :cond_5
    invoke-virtual {p0}, Lde/telekom/epub/business/hotspot/HotSpot;->isJoinedNetworkAHotspot()Z

    move-result v0

    .line 226
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 227
    sget-object v1, Lde/telekom/epub/business/hotspot/HotSpot;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "joined Hotspot successful? "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    return v0
.end method

.method public login(Lde/telekom/epub/business/listener/BusinessServiceListener;)V
    .locals 1

    .line 280
    new-instance v0, Lde/telekom/epub/business/hotspot/HotSpot$1;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/business/hotspot/HotSpot$1;-><init>(Lde/telekom/epub/business/hotspot/HotSpot;Lde/telekom/epub/business/listener/BusinessServiceListener;)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Void;

    .line 334
    invoke-virtual {v0, p1}, Lde/telekom/epub/business/hotspot/HotSpot$1;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public login()Z
    .locals 3

    .line 240
    invoke-virtual {p0}, Lde/telekom/epub/business/hotspot/HotSpot;->isHotSpotAvailable()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 241
    invoke-virtual {p0}, Lde/telekom/epub/business/hotspot/HotSpot;->joinHotSpotNetwork()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 242
    invoke-virtual {p0}, Lde/telekom/epub/business/hotspot/HotSpot;->isLoggedIn()Z

    move-result v0

    if-nez v0, :cond_3

    .line 243
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 244
    sget-object v0, Lde/telekom/epub/business/hotspot/HotSpot;->TAG:Ljava/lang/String;

    const-string v2, "not logged in to hotspot, try login"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/business/hotspot/HotSpot;->makeLogin()Z

    move-result v0

    if-nez v0, :cond_1

    .line 249
    :try_start_0
    new-instance v0, Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData;

    invoke-direct {v0}, Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData;-><init>()V

    invoke-virtual {v0}, Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData;->executeCommand()Lde/telekom/epub/business/beans/BeanWifiAccessData;

    .line 250
    invoke-direct {p0}, Lde/telekom/epub/business/hotspot/HotSpot;->makeLogin()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    goto :goto_0

    :cond_1
    move v1, v0

    :goto_0
    if-nez v1, :cond_2

    .line 257
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 258
    sget-object v0, Lde/telekom/epub/business/hotspot/HotSpot;->TAG:Ljava/lang/String;

    const-string v2, "login not successful, leave network."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return v1

    :cond_3
    const/4 v0, 0x1

    return v0

    :cond_4
    return v1
.end method

.method public logout()Z
    .locals 2

    .line 344
    iget-object v0, p0, Lde/telekom/epub/business/hotspot/HotSpot;->mWispr:Lde/telekom/epub/business/hotspot/wispr/Wispr;

    invoke-virtual {v0}, Lde/telekom/epub/business/hotspot/wispr/Wispr;->getLogoffUrl()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "https://hotspot.t-mobile.net/wisp/gis_logoff.do"

    .line 348
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/business/hotspot/HotSpot;->mWispr:Lde/telekom/epub/business/hotspot/wispr/Wispr;

    invoke-virtual {v1, v0}, Lde/telekom/epub/business/hotspot/wispr/Wispr;->logoff(Ljava/lang/String;)Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;->LogoutSucceeded:Lde/telekom/epub/business/hotspot/wispr/IWispr$WisprResponseCode;

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
