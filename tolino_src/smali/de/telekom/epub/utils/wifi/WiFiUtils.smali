.class public Lde/telekom/epub/utils/wifi/WiFiUtils;
.super Ljava/lang/Object;
.source "WiFiUtils.java"


# static fields
.field private static final CHECK_STATE_INTERVAL:I = 0x190

.field private static final DEFAULT_HUGENDUBEL_WELTBILD_PRE_SHARED_KEY:Ljava/lang/String; = "7I5hV8nvwiAmEWvenqC5ulTu"

.field private static final DEFAULT_HUGENDUBEL_WELTBILD_SSID:Ljava/lang/String; = "eBook Reader"

.field private static final DEFAULT_IBS_PASSPHRASE:Ljava/lang/String; = "pe4Uo5Oiloo9aep"

.field private static final DEFAULT_IBS_SSID:Ljava/lang/String; = "TolinoIBS"

.field private static final DEFAULT_LIBRACCIO_PASSPHRASE:Ljava/lang/String; = "Wfg65Hm91c"

.field private static final DEFAULT_LIBRACCIO_SSID:Ljava/lang/String; = "TolinoLibraccio"

.field private static final DEFAULT_MAYERSCHE_PASSPHRASE:Ljava/lang/String; = "MY13.yZ13"

.field private static final DEFAULT_MAYERSCHE_SSID:Ljava/lang/String; = "office_dmz"

.field private static final DEFAULT_OSIANDERSCHE_PASSPHRASE:Ljava/lang/String; = "c3dT7ucVlzUAKVdCGjgyGtcc7GA3hMry"

.field private static final DEFAULT_OSIANDERSCHE_SSID:Ljava/lang/String; = "EBOOKS"

.field private static final DEFAULT_STANDAARDBOEKHANDEL_PRE_SHARED_KEY:Ljava/lang/String; = "rt2mgy85sz"

.field private static final DEFAULT_STANDAARDBOEKHANDEL_SSID:Ljava/lang/String; = "standaardboekhandeltolino"

.field private static final DEFAULT_THALIA_AT_SSID:Ljava/lang/String; = "thalia.FreeWLAN"

.field private static final DEFAULT_THALIA_SSID:Ljava/lang/String; = "Thalia_eReading"

.field private static final LOG_WIFI_EXTRA:Z = true

.field private static final MAX_CHECK_WIFI_STATE_TIMES:I = 0x14

.field private static final MIN_CHECK_WIFI_STATE_TIMES:I = 0x5

.field private static final PRECONFIGURED_FIFTH_PASSPHRASE:Ljava/lang/String; = "b66YQX2jhL6kzkpXH5JcDPLXvsBYEKPUXdVQ"

.field private static final PRECONFIGURED_FIFTH_SSID:Ljava/lang/String; = "f4MctWmQZYKWTJfVDhG4zc85FA8cZCyW"

.field private static final PRECONFIGURED_FIRST_PASSPHRASE:Ljava/lang/String; = "CMts6bMZamKp92mUWaTwncSDHY7dMWwj6JWF"

.field private static final PRECONFIGURED_FIRST_SSID:Ljava/lang/String; = "NwRpJgexMzr37yeuCpsKdZuyABmzSVF4"

.field private static final PRECONFIGURED_FOURTH_PASSPHRASE:Ljava/lang/String; = "kNL67GEyLBWmY8En8m5fseHGHZKFb62NxxhP"

.field private static final PRECONFIGURED_FOURTH_SSID:Ljava/lang/String; = "bVYD5rBnBdcmc3gUTbndKD46xVf2pPbQ"

.field private static final PRECONFIGURED_SECOND_PASSPHRASE:Ljava/lang/String; = "NA75UnmGpm2sRZJFVSSSP6sgFt9ueThaxVzg"

.field private static final PRECONFIGURED_SECOND_SSID:Ljava/lang/String; = "mMvYG5a4TpyEzBHA8KxCwG6494Vdr2bh"

.field private static final PRECONFIGURED_THIRD_PASSPHRASE:Ljava/lang/String; = "cKXqduAepkQsH8cnGzDnawaneBzd98z7tD5E"

.field private static final PRECONFIGURED_THIRD_SSID:Ljava/lang/String; = "gnxue6yune47UYdbG9bpWKwa79394Ckq"

.field private static final SAFE_WIFI_DISABLE_DELAY_FROM_NORMAL_TO_SLEEP:I = 0x190

.field private static final TAG:Ljava/lang/String;

.field private static final WAKELOCK_TAG:Ljava/lang/String; = "0 Backup power lock"

.field private static final WIFILOCK_TAG:Ljava/lang/String; = "0 Backup wifi lock"

.field public static instance:Lde/telekom/epub/utils/wifi/WiFiUtils;

.field private static pair_SSID_Passphrase:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static wifiTimeout:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 78
    const-class v0, Lde/telekom/epub/utils/wifi/WiFiUtils;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 85
    sput-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->pair_SSID_Passphrase:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private WiFiIsEnabled()Z
    .locals 4

    .line 443
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    .line 445
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string/jumbo v2, "wifi_on"

    invoke-static {v0, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1

    :catch_0
    move-exception v0

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "get wifi_on error!!"

    .line 447
    invoke-static {v0, v3, v2}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return v1
.end method

.method public static addNewNetwork(Landroid/net/wifi/WifiConfiguration;)I
    .locals 8

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const-string v3, "addNewNetwork(,%s"

    .line 119
    invoke-static {v3, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p0, :cond_4

    const/4 v1, 0x0

    .line 122
    iput-object v1, p0, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    .line 123
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string/jumbo v3, "wifi"

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    .line 126
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 128
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x1

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/WifiConfiguration;

    if-eqz v5, :cond_0

    .line 129
    iget-object v6, v5, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    if-eqz v6, :cond_0

    iget-object v6, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    if-eqz v6, :cond_0

    .line 130
    iget-object v6, v5, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    iget-object v7, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 132
    iget v4, v5, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iput v4, p0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    const/4 v4, 0x0

    goto :goto_0

    :cond_1
    const/4 v4, 0x1

    :cond_2
    new-array v3, v0, [Ljava/lang/Object;

    .line 137
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    aput-object v5, v3, v2

    const-string v5, "isNewWifi=%s"

    invoke-static {v5, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v4, :cond_3

    .line 140
    invoke-virtual {v1, p0}, Landroid/net/wifi/WifiManager;->addNetwork(Landroid/net/wifi/WifiConfiguration;)I

    move-result p0

    goto :goto_1

    .line 142
    :cond_3
    invoke-virtual {v1, p0}, Landroid/net/wifi/WifiManager;->updateNetwork(Landroid/net/wifi/WifiConfiguration;)I

    move-result p0

    :goto_1
    new-array v0, v0, [Ljava/lang/Object;

    .line 144
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v2

    const-string v1, "add wifi network with netId%s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2

    :cond_4
    const/4 p0, -0x1

    :goto_2
    return p0
.end method

.method private static addPartnerOpenWifi(Ljava/lang/String;)V
    .locals 3

    .line 151
    new-instance v0, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v0}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    .line 153
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    const/4 p0, 0x0

    .line 154
    iput-object p0, v0, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    const/4 p0, 0x1

    .line 155
    iput-boolean p0, v0, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    .line 156
    iput p0, v0, Landroid/net/wifi/WifiConfiguration;->priority:I

    .line 157
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Ljava/util/BitSet;->set(I)V

    .line 158
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/BitSet;->set(I)V

    .line 159
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v1, v2}, Ljava/util/BitSet;->set(I)V

    .line 160
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    invoke-virtual {v1, p0}, Ljava/util/BitSet;->set(I)V

    .line 164
    invoke-static {v0}, Lde/telekom/epub/utils/wifi/WiFiUtils;->addNewNetwork(Landroid/net/wifi/WifiConfiguration;)I

    return-void
.end method

.method public static addPartnerWifis()V
    .locals 3

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "addPartnerWifis()"

    .line 175
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 177
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->pair_SSID_Passphrase:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 178
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->initSSIDPassphraseMap()V

    .line 181
    :cond_0
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->pair_SSID_Passphrase:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 182
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 183
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 184
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    .line 186
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lde/telekom/epub/utils/wifi/WiFiUtils;->addPartnerOpenWifi(Ljava/lang/String;)V

    goto :goto_0

    .line 189
    :cond_1
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v2, v1}, Lde/telekom/epub/utils/wifi/WiFiUtils;->addPartnerWpaWifi(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method private static addPartnerWpaWifi(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 196
    new-instance v0, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v0}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    .line 197
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    const/4 p0, 0x0

    .line 198
    iput-object p0, v0, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    const/4 p0, 0x1

    .line 199
    iput-boolean p0, v0, Landroid/net/wifi/WifiConfiguration;->hiddenSSID:Z

    .line 200
    iput p0, v0, Landroid/net/wifi/WifiConfiguration;->priority:I

    .line 201
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Ljava/util/BitSet;->set(I)V

    .line 202
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->allowedGroupCiphers:Ljava/util/BitSet;

    const/4 v4, 0x3

    invoke-virtual {v1, v4}, Ljava/util/BitSet;->set(I)V

    .line 203
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->allowedAuthAlgorithms:Ljava/util/BitSet;

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Ljava/util/BitSet;->set(I)V

    .line 204
    iget-object v1, v0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v1, p0}, Ljava/util/BitSet;->set(I)V

    .line 205
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 206
    iget-object p1, v0, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    invoke-virtual {p1, p0}, Ljava/util/BitSet;->set(I)V

    .line 207
    iget-object p0, v0, Landroid/net/wifi/WifiConfiguration;->allowedPairwiseCiphers:Ljava/util/BitSet;

    invoke-virtual {p0, v3}, Ljava/util/BitSet;->set(I)V

    .line 209
    invoke-static {v0}, Lde/telekom/epub/utils/wifi/WiFiUtils;->addNewNetwork(Landroid/net/wifi/WifiConfiguration;)I

    return-void
.end method

.method public static getInstance()Lde/telekom/epub/utils/wifi/WiFiUtils;
    .locals 1

    .line 436
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->instance:Lde/telekom/epub/utils/wifi/WiFiUtils;

    if-nez v0, :cond_0

    .line 437
    new-instance v0, Lde/telekom/epub/utils/wifi/WiFiUtils;

    invoke-direct {v0}, Lde/telekom/epub/utils/wifi/WiFiUtils;-><init>()V

    sput-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->instance:Lde/telekom/epub/utils/wifi/WiFiUtils;

    .line 439
    :cond_0
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->instance:Lde/telekom/epub/utils/wifi/WiFiUtils;

    return-object v0
.end method

.method public static initSSIDPassphraseMap()V
    .locals 3

    .line 89
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->pair_SSID_Passphrase:Ljava/util/Map;

    const-string v1, "eBook Reader"

    const-string v2, "7I5hV8nvwiAmEWvenqC5ulTu"

    .line 92
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->pair_SSID_Passphrase:Ljava/util/Map;

    const-string v1, "TolinoIBS"

    const-string v2, "pe4Uo5Oiloo9aep"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->pair_SSID_Passphrase:Ljava/util/Map;

    const-string v1, "office_dmz"

    const-string v2, "MY13.yZ13"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->pair_SSID_Passphrase:Ljava/util/Map;

    const-string v1, "EBOOKS"

    const-string v2, "c3dT7ucVlzUAKVdCGjgyGtcc7GA3hMry"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->pair_SSID_Passphrase:Ljava/util/Map;

    const-string v1, "TolinoLibraccio"

    const-string v2, "Wfg65Hm91c"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->pair_SSID_Passphrase:Ljava/util/Map;

    const-string/jumbo v1, "standaardboekhandeltolino"

    const-string v2, "rt2mgy85sz"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->pair_SSID_Passphrase:Ljava/util/Map;

    const-string v1, "NwRpJgexMzr37yeuCpsKdZuyABmzSVF4"

    const-string v2, "CMts6bMZamKp92mUWaTwncSDHY7dMWwj6JWF"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->pair_SSID_Passphrase:Ljava/util/Map;

    const-string v1, "mMvYG5a4TpyEzBHA8KxCwG6494Vdr2bh"

    const-string v2, "NA75UnmGpm2sRZJFVSSSP6sgFt9ueThaxVzg"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->pair_SSID_Passphrase:Ljava/util/Map;

    const-string v1, "gnxue6yune47UYdbG9bpWKwa79394Ckq"

    const-string v2, "cKXqduAepkQsH8cnGzDnawaneBzd98z7tD5E"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->pair_SSID_Passphrase:Ljava/util/Map;

    const-string v1, "bVYD5rBnBdcmc3gUTbndKD46xVf2pPbQ"

    const-string v2, "kNL67GEyLBWmY8En8m5fseHGHZKFb62NxxhP"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->pair_SSID_Passphrase:Ljava/util/Map;

    const-string v1, "f4MctWmQZYKWTJfVDhG4zc85FA8cZCyW"

    const-string v2, "b66YQX2jhL6kzkpXH5JcDPLXvsBYEKPUXdVQ"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->pair_SSID_Passphrase:Ljava/util/Map;

    const-string v1, "Thalia_eReading"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->pair_SSID_Passphrase:Ljava/util/Map;

    const-string/jumbo v1, "thalia.FreeWLAN"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->pair_SSID_Passphrase:Ljava/util/Map;

    const-string v1, "Telekom"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->pair_SSID_Passphrase:Ljava/util/Map;

    const-string v1, "Telekom_ICE"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->pair_SSID_Passphrase:Ljava/util/Map;

    const-string/jumbo v1, "tmobile"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static isConnectedWithHotSpotOrPartnerNetwork()Z
    .locals 5

    .line 217
    invoke-static {}, Lde/telekom/epub/business/hotspot/HotSpot;->getInstance()Lde/telekom/epub/business/hotspot/HotSpot;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/hotspot/HotSpot;->isJoinedNetworkAHotspot()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_3

    .line 218
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v2, "wifi"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 219
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 220
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 221
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSupplicantState()Landroid/net/wifi/SupplicantState;

    move-result-object v2

    sget-object v3, Landroid/net/wifi/SupplicantState;->COMPLETED:Landroid/net/wifi/SupplicantState;

    if-ne v2, v3, :cond_2

    .line 223
    sget-object v2, Lde/telekom/epub/utils/wifi/WiFiUtils;->pair_SSID_Passphrase:Ljava/util/Map;

    if-nez v2, :cond_0

    .line 224
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->initSSIDPassphraseMap()V

    .line 228
    :cond_0
    sget-object v2, Lde/telekom/epub/utils/wifi/WiFiUtils;->pair_SSID_Passphrase:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 229
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 230
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 231
    invoke-virtual {v3}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    return v1

    :cond_2
    const/4 v0, 0x0

    return v0

    :cond_3
    return v1
.end method

.method public static isSsidAHotSpotOrPartnerNetwork(Ljava/lang/String;)Z
    .locals 3

    .line 251
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->pair_SSID_Passphrase:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 252
    invoke-static {}, Lde/telekom/epub/utils/wifi/WiFiUtils;->initSSIDPassphraseMap()V

    .line 255
    :cond_0
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->pair_SSID_Passphrase:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 256
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 257
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 258
    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public static isWifiConnected()Z
    .locals 2

    .line 270
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    const/4 v1, 0x1

    .line 271
    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 272
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static isWifiEnabled()Z
    .locals 4

    .line 286
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 287
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    .line 288
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "WiFiUtils is wifi enabled %s"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return v0
.end method

.method public static keepOnStart()V
    .locals 3

    .line 297
    invoke-static {}, Lde/telekom/epub/utils/WakeLockManager;->getInstance()Lde/telekom/epub/utils/WakeLockManager;

    move-result-object v0

    const-string v1, "0 Backup power lock"

    const/4 v2, 0x6

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/utils/WakeLockManager;->acquireWakelock(Ljava/lang/String;I)V

    .line 298
    invoke-static {}, Lde/telekom/epub/utils/wifi/WifiLockManager;->getInstance()Lde/telekom/epub/utils/wifi/WifiLockManager;

    move-result-object v0

    const-string v1, "0 Backup wifi lock"

    invoke-virtual {v0, v1}, Lde/telekom/epub/utils/wifi/WifiLockManager;->acquireWifiLock(Ljava/lang/String;)V

    return-void
.end method

.method public static keepOnStop()V
    .locals 1

    .line 306
    invoke-static {}, Lde/telekom/epub/utils/WakeLockManager;->getInstance()Lde/telekom/epub/utils/WakeLockManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/WakeLockManager;->releaseWakelock()V

    .line 307
    invoke-static {}, Lde/telekom/epub/utils/wifi/WifiLockManager;->getInstance()Lde/telekom/epub/utils/wifi/WifiLockManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/wifi/WifiLockManager;->releaseWifiLock()V

    return-void
.end method

.method public static leaveNetwork()V
    .locals 2

    .line 316
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 317
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    .line 318
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v0

    invoke-static {v0}, Lde/telekom/epub/utils/wifi/WiFiUtils;->leaveNetwork(I)V

    return-void
.end method

.method public static leaveNetwork(I)V
    .locals 2

    .line 329
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 330
    invoke-virtual {v0, p0}, Landroid/net/wifi/WifiManager;->disableNetwork(I)Z

    return-void
.end method

.method public static logWifiExtra(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    .line 336
    invoke-static {p0, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static removeWiFiMessage(Lde/telekom/epub/utils/wifi/WifiHandler;)V
    .locals 1

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    .line 348
    invoke-virtual {p0, v0}, Lde/telekom/epub/utils/wifi/WifiHandler;->removeMessages(I)V

    :cond_0
    return-void
.end method

.method public static sendWiFiMessageDelayed(Lde/telekom/epub/utils/wifi/WifiHandler;I)Lde/telekom/epub/utils/wifi/WifiHandler;
    .locals 6

    if-nez p0, :cond_0

    .line 362
    new-instance p0, Lde/telekom/epub/utils/wifi/WifiHandler;

    invoke-direct {p0}, Lde/telekom/epub/utils/wifi/WifiHandler;-><init>()V

    .line 365
    :cond_0
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    const/4 v1, 0x1

    .line 366
    iput v1, v0, Landroid/os/Message;->what:I

    .line 367
    iput p1, v0, Landroid/os/Message;->arg1:I

    .line 368
    sget-wide v2, Lde/telekom/epub/utils/wifi/WiFiUtils;->wifiTimeout:J

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-nez p1, :cond_1

    :try_start_0
    const-string/jumbo p1, "tolino.wifi_timeout"

    const-string v2, "180"

    .line 370
    invoke-static {p1, v2}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->systemProperties_get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 371
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 372
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    mul-int/lit16 p1, p1, 0x3e8

    int-to-long v2, p1

    .line 374
    sput-wide v2, Lde/telekom/epub/utils/wifi/WiFiUtils;->wifiTimeout:J
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 377
    invoke-virtual {p1}, Ljava/lang/NumberFormatException;->printStackTrace()V

    :cond_1
    :goto_0
    new-array p1, v1, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 380
    sget-wide v2, Lde/telekom/epub/utils/wifi/WiFiUtils;->wifiTimeout:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, p1, v1

    const-string v1, "send WiFi Message after %s milliseconds"

    invoke-static {v1, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 381
    sget-wide v1, Lde/telekom/epub/utils/wifi/WiFiUtils;->wifiTimeout:J

    invoke-virtual {p0, v0, v1, v2}, Lde/telekom/epub/utils/wifi/WifiHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-object p0
.end method

.method public static setWifiEnabled(Z)V
    .locals 2

    .line 393
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    if-eqz p0, :cond_0

    .line 395
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v1

    if-nez v1, :cond_0

    .line 396
    invoke-virtual {v0, p0}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    :cond_0
    if-nez p0, :cond_1

    .line 399
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 400
    invoke-virtual {v0, p0}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    :cond_1
    return-void
.end method

.method public static shutdown(Landroid/net/wifi/WifiManager;)Z
    .locals 3

    .line 412
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 414
    :cond_0
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v0

    .line 415
    :goto_0
    invoke-static {}, Lde/telekom/epub/utils/wifi/WifiLockManager;->getInstance()Lde/telekom/epub/utils/wifi/WifiLockManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/utils/wifi/WifiLockManager;->isWifiLockHeld()Z

    move-result v2

    if-nez v2, :cond_1

    .line 416
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->disconnect()Z

    .line 417
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiManager;->disableNetwork(I)Z

    .line 418
    invoke-virtual {p0, v1}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method


# virtual methods
.method public WiFiUnload()V
    .locals 12

    .line 453
    invoke-static {}, Lde/telekom/epub/utils/WakeLockManager;->getInstance()Lde/telekom/epub/utils/WakeLockManager;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    const-wide/32 v3, 0x15f90

    invoke-virtual {v0, v1, v2, v3, v4}, Lde/telekom/epub/utils/WakeLockManager;->acquireWakelock(Ljava/lang/String;IJ)V

    .line 455
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "wifi"

    .line 456
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    const-string v3, "connectivity"

    .line 457
    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 463
    sget-object v3, Lde/telekom/epub/utils/wifi/WiFiUtils;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "-=-=-=-= WiFiUnload-=-=-=-=-=-=-wifi should on "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lde/telekom/epub/utils/wifi/WiFiUtils;->WiFiIsEnabled()Z

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 466
    :goto_0
    invoke-virtual {v0, v2}, Landroid/net/ConnectivityManager;->getNetworkInfo(I)Landroid/net/NetworkInfo;

    move-result-object v6

    .line 467
    sget-object v7, Lde/telekom/epub/utils/wifi/WiFiUtils;->TAG:Ljava/lang/String;

    const-string v8, "-=-=-=-= LOAD new NetInfo -=-=-=-=-=-=-"

    invoke-static {v7, v8}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 468
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result v7

    const-wide/16 v8, 0x190

    const-string v10, "-=-=-=-= mNetInfo.getDetailedState() = "

    if-nez v7, :cond_0

    .line 469
    sget-object v7, Lde/telekom/epub/utils/wifi/WiFiUtils;->TAG:Ljava/lang/String;

    const-string v11, "-=-=-=-= WIFI_STATE_DISABLING-=-=-=-=-=-=-"

    invoke-static {v7, v11}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 470
    sget-object v7, Lde/telekom/epub/utils/wifi/WiFiUtils;->TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Landroid/net/NetworkInfo;->getDetailedState()Landroid/net/NetworkInfo$DetailedState;

    move-result-object v6

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_2

    .line 472
    :cond_0
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result v7

    if-ne v7, v2, :cond_1

    .line 474
    sget-object v7, Lde/telekom/epub/utils/wifi/WiFiUtils;->TAG:Ljava/lang/String;

    const-string v11, "-=-=-=-= WIFI_STATE_DISABLED-=-=-=-=-=-=-"

    invoke-static {v7, v11}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 475
    sget-object v7, Lde/telekom/epub/utils/wifi/WiFiUtils;->TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Landroid/net/NetworkInfo;->getDetailedState()Landroid/net/NetworkInfo$DetailedState;

    move-result-object v6

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v6, "wlan.driver.status"

    const-string/jumbo v7, "unknown"

    .line 477
    invoke-static {v6, v7}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->systemProperties_get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 478
    sget-object v7, Lde/telekom/epub/utils/wifi/WiFiUtils;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "-=-=-=-= WiFiDriverStatus "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " -=-=-=-=-=-=-"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v10}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v7, "ok"

    .line 479
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    .line 480
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->TAG:Ljava/lang/String;

    const-string v1, "-=-=-=-= WIFI_SDIO_Unload-=-=-=-=-=-=-"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4

    .line 483
    :cond_1
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result v7

    const/4 v11, 0x2

    if-ne v7, v11, :cond_2

    .line 484
    sget-object v7, Lde/telekom/epub/utils/wifi/WiFiUtils;->TAG:Ljava/lang/String;

    const-string v11, "-=-=-=-= WIFI_STATE_ENABLING-=-=-=-=-=-=-"

    invoke-static {v7, v11}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 485
    sget-object v7, Lde/telekom/epub/utils/wifi/WiFiUtils;->TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Landroid/net/NetworkInfo;->getDetailedState()Landroid/net/NetworkInfo$DetailedState;

    move-result-object v6

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 487
    :cond_2
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result v7

    const/4 v11, 0x3

    if-ne v7, v11, :cond_8

    .line 488
    sget-object v7, Lde/telekom/epub/utils/wifi/WiFiUtils;->TAG:Ljava/lang/String;

    const-string v11, "-=-=-=-= WIFI_STATE_ENABLED-=-=-=-=-=-=-"

    invoke-static {v7, v11}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 489
    sget-object v7, Lde/telekom/epub/utils/wifi/WiFiUtils;->TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Landroid/net/NetworkInfo;->getDetailedState()Landroid/net/NetworkInfo$DetailedState;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v10}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 491
    invoke-virtual {v6}, Landroid/net/NetworkInfo;->getDetailedState()Landroid/net/NetworkInfo$DetailedState;

    move-result-object v7

    sget-object v10, Landroid/net/NetworkInfo$DetailedState;->IDLE:Landroid/net/NetworkInfo$DetailedState;

    if-eq v7, v10, :cond_4

    .line 492
    invoke-virtual {v6}, Landroid/net/NetworkInfo;->getDetailedState()Landroid/net/NetworkInfo$DetailedState;

    move-result-object v7

    sget-object v10, Landroid/net/NetworkInfo$DetailedState;->CONNECTED:Landroid/net/NetworkInfo$DetailedState;

    if-eq v7, v10, :cond_4

    .line 493
    invoke-virtual {v6}, Landroid/net/NetworkInfo;->getDetailedState()Landroid/net/NetworkInfo$DetailedState;

    move-result-object v6

    sget-object v7, Landroid/net/NetworkInfo$DetailedState;->SCANNING:Landroid/net/NetworkInfo$DetailedState;

    if-eq v6, v7, :cond_4

    const/16 v6, 0x14

    if-le v4, v6, :cond_3

    goto :goto_1

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 495
    :cond_4
    :goto_1
    sget-object v6, Lde/telekom/epub/utils/wifi/WiFiUtils;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "-=-=-=-= mCnt = "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 497
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->disconnect()Z

    .line 498
    invoke-virtual {v1, v3}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    const/4 v6, 0x5

    if-ge v4, v6, :cond_5

    .line 502
    :try_start_0
    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_5
    const/4 v4, 0x0

    .line 518
    :cond_6
    :goto_2
    :try_start_1
    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    nop

    :goto_3
    const/16 v6, 0x3e8

    if-le v5, v6, :cond_7

    .line 523
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->TAG:Ljava/lang/String;

    const-string v1, "-=-=-=-= WIFI_MAX_TRY-=-=-=-=-=-=-"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    :cond_7
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 511
    :cond_8
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->TAG:Ljava/lang/String;

    const-string v1, "-=-=-=-= WIFI_STATE_UNKNOW-=-=-=-=-=-=-"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 512
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Landroid/net/NetworkInfo;->getDetailedState()Landroid/net/NetworkInfo$DetailedState;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 528
    :goto_4
    sget-object v0, Lde/telekom/epub/utils/wifi/WiFiUtils;->TAG:Ljava/lang/String;

    const-string v1, "=========   finish wifi unload   ========="

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 530
    invoke-static {}, Lde/telekom/epub/utils/WakeLockManager;->getInstance()Lde/telekom/epub/utils/WakeLockManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/WakeLockManager;->releaseWakelock()V

    return-void
.end method
