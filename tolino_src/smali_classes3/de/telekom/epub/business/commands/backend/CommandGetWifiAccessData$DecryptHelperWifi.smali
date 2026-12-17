.class Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData$DecryptHelperWifi;
.super Ljava/lang/Object;
.source "CommandGetWifiAccessData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DecryptHelperWifi"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData;


# direct methods
.method private constructor <init>(Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData$DecryptHelperWifi;->this$0:Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData;Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData$1;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData$DecryptHelperWifi;-><init>(Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData;)V

    return-void
.end method

.method private decryptECB(Ljava/lang/String;[B)Ljava/lang/String;
    .locals 1

    .line 51
    :try_start_0
    new-instance v0, Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData$DecryptHelperWifi;->decryptECBtoBytes(Ljava/lang/String;[B)[B

    move-result-object p1

    const-string p2, "UTF-8"

    invoke-direct {v0, p1, p2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private decryptECBtoBytes(Ljava/lang/String;[B)[B
    .locals 0

    .line 81
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData$DecryptHelperWifi;->decryptECBtoBytes([B[B)[B

    move-result-object p1

    return-object p1
.end method

.method private decryptECBtoBytes([B[B)[B
    .locals 2

    const-string v0, "AES"

    .line 60
    :try_start_0
    new-instance v1, Ljavax/crypto/spec/SecretKeySpec;

    invoke-direct {v1, p1, v0}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 61
    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object p1

    const/4 v0, 0x2

    .line 62
    invoke-virtual {p1, v0, v1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    const/4 v0, 0x0

    .line 63
    array-length v1, p2

    invoke-virtual {p1, p2, v0, v1}, Ljavax/crypto/Cipher;->doFinal([BII)[B

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 65
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public decryptString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p2, :cond_0

    .line 95
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 96
    invoke-static {p2}, Lde/telekom/epub/utils/Base64Coder;->decode(Ljava/lang/String;)[B

    move-result-object p2

    .line 97
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/business/commands/backend/CommandGetWifiAccessData$DecryptHelperWifi;->decryptECB(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    return-object p1
.end method
