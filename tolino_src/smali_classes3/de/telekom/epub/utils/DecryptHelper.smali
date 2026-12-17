.class public Lde/telekom/epub/utils/DecryptHelper;
.super Ljava/lang/Object;
.source "DecryptHelper.java"


# static fields
.field protected static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private device:[B

.field private ss:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 41
    const-class v0, Lde/telekom/epub/utils/DecryptHelper;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/utils/DecryptHelper;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 47
    iput-object v0, p0, Lde/telekom/epub/utils/DecryptHelper;->device:[B

    .line 64
    invoke-virtual {p0, p1}, Lde/telekom/epub/utils/DecryptHelper;->decodeUrlSafeB64(Ljava/lang/String;)[B

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/utils/DecryptHelper;->init([B)V

    return-void
.end method

.method public constructor <init>([B)V
    .locals 1

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 47
    iput-object v0, p0, Lde/telekom/epub/utils/DecryptHelper;->device:[B

    .line 55
    invoke-direct {p0, p1}, Lde/telekom/epub/utils/DecryptHelper;->init([B)V

    return-void
.end method

.method private decryptCBC(Ljava/lang/String;Ljava/lang/String;[B)Ljava/lang/String;
    .locals 1

    .line 121
    :try_start_0
    new-instance v0, Ljava/lang/String;

    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/utils/DecryptHelper;->decryptCBCtoBytes(Ljava/lang/String;Ljava/lang/String;[B)[B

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

.method private decryptCBC([B[B[B)Ljava/lang/String;
    .locals 1

    .line 99
    :try_start_0
    new-instance v0, Ljava/lang/String;

    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/utils/DecryptHelper;->decryptCBCtoBytes([B[B[B)[B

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

.method private decryptCBCtoBytes(Ljava/lang/String;Ljava/lang/String;[B)[B
    .locals 0

    .line 165
    invoke-virtual {p0, p1}, Lde/telekom/epub/utils/DecryptHelper;->decodeUrlSafeB64(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p2}, Lde/telekom/epub/utils/DecryptHelper;->decodeUrlSafeB64(Ljava/lang/String;)[B

    move-result-object p2

    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/utils/DecryptHelper;->decryptCBCtoBytes([B[B[B)[B

    move-result-object p1

    return-object p1
.end method

.method private decryptCBCtoBytes([B[B[B)[B
    .locals 2

    .line 141
    :try_start_0
    new-instance v0, Ljavax/crypto/spec/IvParameterSpec;

    invoke-direct {v0, p1}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    .line 142
    new-instance p1, Ljavax/crypto/spec/SecretKeySpec;

    const-string v1, "AES"

    invoke-direct {p1, p2, v1}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    const-string p2, "AES/CBC/PKCS5Padding"

    .line 143
    invoke-static {p2}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object p2

    const/4 v1, 0x2

    .line 144
    invoke-virtual {p2, v1, p1, v0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    const/4 p1, 0x0

    .line 145
    array-length v0, p3

    invoke-virtual {p2, p3, p1, v0}, Ljavax/crypto/Cipher;->doFinal([BII)[B

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 147
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method

.method private decryptECB(Ljava/lang/String;[B)Ljava/lang/String;
    .locals 1

    .line 199
    :try_start_0
    new-instance v0, Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Lde/telekom/epub/utils/DecryptHelper;->decryptECBtoBytes(Ljava/lang/String;[B)[B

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

.method private decryptECB([B[B)Ljava/lang/String;
    .locals 1

    .line 180
    :try_start_0
    new-instance v0, Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Lde/telekom/epub/utils/DecryptHelper;->decryptECBtoBytes([B[B)[B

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

    .line 238
    invoke-virtual {p0, p1}, Lde/telekom/epub/utils/DecryptHelper;->decodeUrlSafeB64(Ljava/lang/String;)[B

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lde/telekom/epub/utils/DecryptHelper;->decryptECBtoBytes([B[B)[B

    move-result-object p1

    return-object p1
.end method

.method private decryptECBtoBytes([B[B)[B
    .locals 2

    .line 217
    :try_start_0
    new-instance v0, Ljavax/crypto/spec/SecretKeySpec;

    const-string v1, "AES"

    invoke-direct {v0, p1, v1}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    const-string p1, "AES/ECB/NoPadding"

    .line 218
    invoke-static {p1}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object p1

    const/4 v1, 0x2

    .line 219
    invoke-virtual {p1, v1, v0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    const/4 v0, 0x0

    .line 220
    array-length v1, p2

    invoke-virtual {p1, p2, v0, v1}, Ljavax/crypto/Cipher;->doFinal([BII)[B

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 222
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public static handleTolinoEncryption(Lde/telekom/epub/business/beans/BeanDeliverable;)Lde/telekom/epub/reader/model/Crypto;
    .locals 6

    .line 397
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentTolinoEncrypted()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_0

    new-array v0, v2, [Ljava/lang/Object;

    .line 398
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v0, v1

    const-string p0, "handleTolinoEncryption: book is not tolino encrypted: %s"

    invoke-static {p0, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v3

    .line 403
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result v0

    if-nez v0, :cond_1

    .line 404
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getDownloadInfoDao()Lde/telekom/epub/persistence/db/DownloadInfoDao;

    move-result-object v0

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v4

    invoke-interface {v0, v4, v5}, Lde/telekom/epub/persistence/db/DownloadInfoDao;->getDownloadInfoForDeliverable(J)Lde/telekom/epub/persistence/db/DownloadInfo;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v3

    :goto_0
    if-nez v0, :cond_2

    new-array v0, v2, [Ljava/lang/Object;

    .line 408
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v0, v1

    const-string p0, "handleTolinoEncryption: No keys for book available (side loaded book?) : %s"

    invoke-static {p0, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v3

    .line 412
    :cond_2
    new-instance p0, Lde/telekom/epub/utils/DecryptHelper;

    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/TokenManager;->getDeviceKey()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lde/telekom/epub/utils/DecryptHelper;-><init>(Ljava/lang/String;)V

    .line 413
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DownloadInfo;->getEncryptionKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lde/telekom/epub/utils/DecryptHelper;->decryptPublicationKeyToBytes(Ljava/lang/String;)[B

    move-result-object v1

    .line 414
    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DownloadInfo;->getInitializationVector()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lde/telekom/epub/utils/DecryptHelper;->decodeUrlSafeB64(Ljava/lang/String;)[B

    move-result-object p0

    .line 416
    new-instance v2, Lde/telekom/epub/reader/model/Crypto;

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DownloadInfo;->getEncryptionKey()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lde/telekom/epub/persistence/db/DownloadInfo;->getInitializationVector()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v3, v0, p0, v1}, Lde/telekom/epub/reader/model/Crypto;-><init>(Ljava/lang/String;Ljava/lang/String;[B[B)V

    return-object v2
.end method

.method private init([B)V
    .locals 1

    .line 360
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getApplicationSecretBytes()[B

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/utils/DecryptHelper;->ss:[B

    .line 364
    invoke-direct {p0, v0, p1}, Lde/telekom/epub/utils/DecryptHelper;->decryptECBtoBytes([B[B)[B

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/utils/DecryptHelper;->device:[B

    return-void
.end method


# virtual methods
.method public decodeUrlSafeB64(Ljava/lang/String;)[B
    .locals 2

    const-string v0, "_"

    const-string v1, "/"

    .line 76
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "-"

    const-string v1, "+"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 77
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    rem-int/lit8 v0, v0, 0x4

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "=="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 79
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    rem-int/lit8 v0, v0, 0x4

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    .line 80
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 82
    :cond_1
    :goto_0
    invoke-static {p1}, Lde/telekom/epub/utils/Base64Coder;->decode(Ljava/lang/String;)[B

    move-result-object p1

    return-object p1
.end method

.method public decryptFile(Ljava/lang/String;Ljava/lang/String;[B)Ljava/lang/String;
    .locals 2

    .line 254
    iget-object v0, p0, Lde/telekom/epub/utils/DecryptHelper;->device:[B

    if-nez v0, :cond_0

    .line 255
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 256
    sget-object v0, Lde/telekom/epub/utils/DecryptHelper;->LOG_TAG:Ljava/lang/String;

    const-string v1, "device key is null!"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    :cond_0
    invoke-virtual {p0, p1}, Lde/telekom/epub/utils/DecryptHelper;->decodeUrlSafeB64(Ljava/lang/String;)[B

    move-result-object p1

    .line 260
    iget-object v0, p0, Lde/telekom/epub/utils/DecryptHelper;->device:[B

    invoke-virtual {p0, p2}, Lde/telekom/epub/utils/DecryptHelper;->decodeUrlSafeB64(Ljava/lang/String;)[B

    move-result-object p2

    invoke-direct {p0, v0, p2}, Lde/telekom/epub/utils/DecryptHelper;->decryptECBtoBytes([B[B)[B

    move-result-object p2

    .line 265
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/utils/DecryptHelper;->decryptCBC([B[B[B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public decryptPublicationKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 277
    invoke-virtual {p0, p1}, Lde/telekom/epub/utils/DecryptHelper;->decodeUrlSafeB64(Ljava/lang/String;)[B

    move-result-object p1

    .line 281
    iget-object v0, p0, Lde/telekom/epub/utils/DecryptHelper;->device:[B

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/utils/DecryptHelper;->decryptECB([B[B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public decryptPublicationKeyB64(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 301
    invoke-virtual {p0, p1}, Lde/telekom/epub/utils/DecryptHelper;->decodeUrlSafeB64(Ljava/lang/String;)[B

    move-result-object p1

    .line 302
    iget-object v0, p0, Lde/telekom/epub/utils/DecryptHelper;->device:[B

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/utils/DecryptHelper;->decryptECBtoBytes([B[B)[B

    move-result-object p1

    .line 303
    new-instance v0, Ljava/lang/String;

    invoke-static {p1}, Lde/telekom/epub/utils/Base64Coder;->encode([B)[C

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>([C)V

    return-object v0
.end method

.method public decryptPublicationKeyFromB64ToHexString(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 322
    invoke-virtual {p0, p1}, Lde/telekom/epub/utils/DecryptHelper;->decodeUrlSafeB64(Ljava/lang/String;)[B

    move-result-object p1

    .line 323
    iget-object v0, p0, Lde/telekom/epub/utils/DecryptHelper;->device:[B

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/utils/DecryptHelper;->decryptECBtoBytes([B[B)[B

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, ""

    return-object p1

    .line 327
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v1, 0x0

    .line 328
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_2

    .line 329
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    const/16 v3, 0x10

    if-ge v2, v3, :cond_1

    const-string v2, "0"

    .line 330
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 332
    :cond_1
    aget-byte v2, p1, v1

    and-int/lit16 v2, v2, 0xff

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 340
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public decryptPublicationKeyToBytes(Ljava/lang/String;)[B
    .locals 1

    .line 285
    invoke-virtual {p0, p1}, Lde/telekom/epub/utils/DecryptHelper;->decodeUrlSafeB64(Ljava/lang/String;)[B

    move-result-object p1

    .line 289
    iget-object v0, p0, Lde/telekom/epub/utils/DecryptHelper;->device:[B

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/utils/DecryptHelper;->decryptECBtoBytes([B[B)[B

    move-result-object p1

    return-object p1
.end method

.method public loadFile(Ljava/lang/String;)[B
    .locals 4

    .line 376
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 378
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/net/URI;

    invoke-direct {v3, p1}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/net/URI;)V

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/16 p1, 0x400

    new-array p1, p1, [B

    .line 382
    :goto_0
    invoke-virtual {v1, p1}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    if-gez v2, :cond_0

    .line 388
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 393
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v3, 0x0

    .line 386
    :try_start_1
    invoke-virtual {v0, p1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 390
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method
