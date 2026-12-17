.class public Lde/telekom/epub/utils/wifi/WifiAccessPoint;
.super Ljava/lang/Object;
.source "WifiAccessPoint.java"


# static fields
.field public static final SECURITY_EAP:I = 0x3

.field public static final SECURITY_NONE:I = 0x0

.field public static final SECURITY_PSK:I = 0x2

.field public static final SECURITY_WEP:I = 0x1


# instance fields
.field private isTkip:Z

.field private final mBssid:Ljava/lang/String;

.field private mConfig:Landroid/net/wifi/WifiConfiguration;

.field private mInfo:Landroid/net/wifi/WifiInfo;

.field private mRssi:I

.field private mState:Landroid/net/NetworkInfo$DetailedState;

.field private networkId:I

.field final security:I

.field final ssid:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/net/wifi/ScanResult;)V
    .locals 3

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 106
    iput-boolean v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->isTkip:Z

    .line 110
    iget-object v1, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    iput-object v1, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->ssid:Ljava/lang/String;

    .line 111
    invoke-static {p1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSecurity(Landroid/net/wifi/ScanResult;)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->security:I

    const/4 v1, -0x1

    .line 112
    iput v1, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->networkId:I

    .line 113
    iget v1, p1, Landroid/net/wifi/ScanResult;->level:I

    iput v1, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->mRssi:I

    .line 114
    iget-object v1, p1, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    iput-object v1, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->mBssid:Ljava/lang/String;

    .line 115
    iget-object v1, p1, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    const-string v2, "TKIP"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object p1, p1, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    const-string v1, "CCMP"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 v0, 0x1

    :cond_0
    iput-boolean v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->isTkip:Z

    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/WifiConfiguration;)V
    .locals 1

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 106
    iput-boolean v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->isTkip:Z

    .line 121
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->removeDoubleQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->ssid:Ljava/lang/String;

    .line 122
    invoke-static {p1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSecurity(Landroid/net/wifi/WifiConfiguration;)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->security:I

    .line 123
    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iput v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->networkId:I

    .line 124
    iput-object p1, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->mConfig:Landroid/net/wifi/WifiConfiguration;

    const v0, 0x7fffffff

    .line 125
    iput v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->mRssi:I

    .line 126
    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->BSSID:Ljava/lang/String;

    iput-object p1, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->mBssid:Ljava/lang/String;

    return-void
.end method

.method public static convertToQuotedString(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 51
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getSecurity(Landroid/net/wifi/ScanResult;)I
    .locals 2

    .line 67
    iget-object v0, p0, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    const-string v1, "WEP"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 69
    :cond_0
    iget-object v0, p0, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    const-string v1, "PSK"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x2

    return p0

    .line 71
    :cond_1
    iget-object p0, p0, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;

    const-string v0, "EAP"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x3

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method static getSecurity(Landroid/net/wifi/WifiConfiguration;)I
    .locals 3

    .line 56
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    const/4 v2, 0x2

    if-eqz v0, :cond_0

    return v2

    .line 59
    :cond_0
    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v0, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    const/4 v2, 0x3

    if-nez v0, :cond_3

    iget-object v0, p0, Landroid/net/wifi/WifiConfiguration;->allowedKeyManagement:Ljava/util/BitSet;

    invoke-virtual {v0, v2}, Ljava/util/BitSet;->get(I)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 62
    :cond_1
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->wepKeys:[Ljava/lang/String;

    const/4 v0, 0x0

    aget-object p0, p0, v0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    return v1

    :cond_3
    :goto_1
    return v2
.end method

.method public static removeDoubleQuotes(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 83
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    const/4 v2, 0x0

    .line 84
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x22

    if-ne v2, v3, :cond_1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, v3, :cond_1

    .line 85
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method


# virtual methods
.method public clearNetworkId()V
    .locals 1

    const/4 v0, -0x1

    .line 142
    iput v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->networkId:I

    const/4 v0, 0x0

    .line 143
    iput-object v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->mState:Landroid/net/NetworkInfo$DetailedState;

    return-void
.end method

.method public compareTo(Lde/telekom/epub/utils/wifi/WifiAccessPoint;)I
    .locals 6

    .line 153
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->mInfo:Landroid/net/wifi/WifiInfo;

    iget-object v1, p1, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->mInfo:Landroid/net/wifi/WifiInfo;

    const/4 v2, 0x1

    const/4 v3, -0x1

    if-eq v0, v1, :cond_1

    if-eqz v0, :cond_0

    const/4 v2, -0x1

    :cond_0
    return v2

    .line 157
    :cond_1
    iget v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->mRssi:I

    iget v1, p1, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->mRssi:I

    xor-int v4, v0, v1

    if-gez v4, :cond_3

    const p1, 0x7fffffff

    if-eq v0, p1, :cond_2

    const/4 v2, -0x1

    :cond_2
    return v2

    .line 161
    :cond_3
    iget v4, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->networkId:I

    iget v5, p1, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->networkId:I

    xor-int/2addr v5, v4

    if-gez v5, :cond_5

    if-eq v4, v3, :cond_4

    const/4 v2, -0x1

    :cond_4
    return v2

    .line 165
    :cond_5
    invoke-static {v1, v0}, Landroid/net/wifi/WifiManager;->compareSignalLevel(II)I

    move-result v0

    if-eqz v0, :cond_6

    return v0

    .line 170
    :cond_6
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->ssid:Ljava/lang/String;

    iget-object p1, p1, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->ssid:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public getBssid()Ljava/lang/String;
    .locals 1

    .line 175
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->mBssid:Ljava/lang/String;

    return-object v0
.end method

.method public getConfig()Landroid/net/wifi/WifiConfiguration;
    .locals 1

    .line 180
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->mConfig:Landroid/net/wifi/WifiConfiguration;

    return-object v0
.end method

.method public getInfo()Landroid/net/wifi/WifiInfo;
    .locals 1

    .line 185
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->mInfo:Landroid/net/wifi/WifiInfo;

    return-object v0
.end method

.method public getIsTkip()Z
    .locals 1

    .line 147
    iget-boolean v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->isTkip:Z

    return v0
.end method

.method public getLevel()I
    .locals 2

    .line 190
    iget v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->mRssi:I

    const v1, 0x7fffffff

    if-ne v0, v1, :cond_0

    const/4 v0, -0x1

    return v0

    :cond_0
    const/4 v1, 0x5

    .line 193
    invoke-static {v0, v1}, Landroid/net/wifi/WifiManager;->calculateSignalLevel(II)I

    move-result v0

    return v0
.end method

.method public getNetworkId()I
    .locals 1

    .line 198
    iget v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->networkId:I

    return v0
.end method

.method public getSecurity()I
    .locals 1

    .line 203
    iget v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->security:I

    return v0
.end method

.method public getSsid()Ljava/lang/String;
    .locals 1

    .line 208
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->ssid:Ljava/lang/String;

    return-object v0
.end method

.method public getState()Landroid/net/NetworkInfo$DetailedState;
    .locals 1

    .line 213
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->mState:Landroid/net/NetworkInfo$DetailedState;

    return-object v0
.end method

.method public update(Landroid/net/wifi/WifiInfo;Landroid/net/NetworkInfo$DetailedState;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 230
    iget v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->networkId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 231
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->mRssi:I

    .line 232
    iput-object p1, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->mInfo:Landroid/net/wifi/WifiInfo;

    .line 233
    iput-object p2, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->mState:Landroid/net/NetworkInfo$DetailedState;

    goto :goto_0

    .line 234
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->mInfo:Landroid/net/wifi/WifiInfo;

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    .line 235
    iput-object p1, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->mInfo:Landroid/net/wifi/WifiInfo;

    .line 236
    iput-object p1, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->mState:Landroid/net/NetworkInfo$DetailedState;

    :cond_1
    :goto_0
    return-void
.end method

.method public update(Landroid/net/wifi/ScanResult;)Z
    .locals 2

    .line 219
    iget-object v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->ssid:Ljava/lang/String;

    iget-object v1, p1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->security:I

    invoke-static {p1}, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->getSecurity(Landroid/net/wifi/ScanResult;)I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 220
    iget v0, p1, Landroid/net/wifi/ScanResult;->level:I

    iget v1, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->mRssi:I

    invoke-static {v0, v1}, Landroid/net/wifi/WifiManager;->compareSignalLevel(II)I

    move-result v0

    if-lez v0, :cond_0

    .line 221
    iget p1, p1, Landroid/net/wifi/ScanResult;->level:I

    iput p1, p0, Lde/telekom/epub/utils/wifi/WifiAccessPoint;->mRssi:I

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method
