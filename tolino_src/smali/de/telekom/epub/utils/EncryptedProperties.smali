.class public Lde/telekom/epub/utils/EncryptedProperties;
.super Ljava/lang/Object;
.source "EncryptedProperties.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "EncryptedProperties"

.field private static final STATIC_KEY:[B


# instance fields
.field private final appId:Ljava/lang/String;

.field private final context:Landroid/content/Context;

.field private final filename:Ljava/lang/String;

.field private key:Ljava/security/Key;

.field private final properties:Ljava/util/Properties;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x20

    new-array v0, v0, [B

    .line 44
    fill-array-data v0, :array_0

    sput-object v0, Lde/telekom/epub/utils/EncryptedProperties;->STATIC_KEY:[B

    return-void

    :array_0
    .array-data 1
        0x74t
        -0x51t
        0x12t
        -0x14t
        -0x45t
        0x64t
        0x41t
        0x42t
        0x55t
        0x1ft
        -0x17t
        -0x50t
        -0x72t
        0x68t
        -0x3ft
        -0x3bt
        -0x37t
        -0x14t
        0xbt
        0x74t
        0x5bt
        -0x4ft
        -0x26t
        -0x14t
        -0x64t
        0x53t
        0x4t
        -0x61t
        0x6at
        -0x2et
        -0x4ft
        0x4dt
    .end array-data
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p2, :cond_0

    .line 75
    iput-object p1, p0, Lde/telekom/epub/utils/EncryptedProperties;->appId:Ljava/lang/String;

    .line 76
    iput-object p2, p0, Lde/telekom/epub/utils/EncryptedProperties;->context:Landroid/content/Context;

    .line 77
    iput-object p3, p0, Lde/telekom/epub/utils/EncryptedProperties;->filename:Ljava/lang/String;

    .line 78
    new-instance p1, Ljava/util/Properties;

    invoke-direct {p1}, Ljava/util/Properties;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/utils/EncryptedProperties;->properties:Ljava/util/Properties;

    .line 79
    invoke-direct {p0}, Lde/telekom/epub/utils/EncryptedProperties;->load()Z

    return-void

    .line 72
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "The parameter Context has to be NonNull"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private generateKey()Ljava/security/Key;
    .locals 4

    const-string v0, "UTF-8"

    :try_start_0
    const-string v1, "SHA-256"

    .line 94
    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_1

    .line 98
    sget-object v2, Lde/telekom/epub/utils/EncryptedProperties;->STATIC_KEY:[B

    invoke-virtual {v1, v2}, Ljava/security/MessageDigest;->update([B)V

    .line 100
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v2

    int-to-byte v3, v2

    .line 101
    invoke-virtual {v1, v3}, Ljava/security/MessageDigest;->update(B)V

    shr-int/lit8 v3, v2, 0x8

    int-to-byte v3, v3

    .line 102
    invoke-virtual {v1, v3}, Ljava/security/MessageDigest;->update(B)V

    shr-int/lit8 v3, v2, 0x10

    int-to-byte v3, v3

    .line 103
    invoke-virtual {v1, v3}, Ljava/security/MessageDigest;->update(B)V

    shr-int/lit8 v2, v2, 0x18

    int-to-byte v2, v2

    .line 104
    invoke-virtual {v1, v2}, Ljava/security/MessageDigest;->update(B)V

    .line 106
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lde/telekom/epub/utils/Installation;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    .line 109
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "EncryptedProperties"

    const-string v3, "Unknown installation ID!"

    .line 110
    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const-string v2, "Unknown installation ID"

    .line 114
    :cond_1
    :try_start_1
    invoke-virtual {v2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/security/MessageDigest;->update([B)V

    .line 115
    iget-object v2, p0, Lde/telekom/epub/utils/EncryptedProperties;->appId:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/security/MessageDigest;->update([B)V
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_0

    .line 120
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    .line 121
    new-instance v1, Ljavax/crypto/spec/SecretKeySpec;

    const-string v2, "AES"

    invoke-direct {v1, v0, v2}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    return-object v1

    :catch_0
    move-exception v0

    .line 117
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catch_1
    move-exception v0

    .line 96
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private declared-synchronized getKey()Ljava/security/Key;
    .locals 1

    monitor-enter p0

    .line 127
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/utils/EncryptedProperties;->key:Ljava/security/Key;

    if-nez v0, :cond_0

    .line 128
    invoke-direct {p0}, Lde/telekom/epub/utils/EncryptedProperties;->generateKey()Ljava/security/Key;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/utils/EncryptedProperties;->key:Ljava/security/Key;

    .line 130
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/utils/EncryptedProperties;->key:Ljava/security/Key;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private load()Z
    .locals 3

    const-string v0, "EncryptedProperties"

    .line 169
    iget-object v1, p0, Lde/telekom/epub/utils/EncryptedProperties;->properties:Ljava/util/Properties;

    invoke-virtual {v1}, Ljava/util/Properties;->clear()V

    .line 171
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/utils/EncryptedProperties;->context:Landroid/content/Context;

    iget-object v2, p0, Lde/telekom/epub/utils/EncryptedProperties;->filename:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/content/Context;->openFileInput(Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 173
    :try_start_1
    iget-object v2, p0, Lde/telekom/epub/utils/EncryptedProperties;->properties:Ljava/util/Properties;

    invoke-virtual {v2, v1}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 175
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    const/4 v0, 0x1

    return v0

    :catchall_0
    move-exception v2

    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 176
    throw v2
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception v1

    .line 184
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "Could not load properties, continuing with empty properties"

    .line 185
    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 186
    invoke-static {v1}, Lde/telekom/epub/application/exception/LogUtils;->logWarning(Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_1
    move-exception v1

    .line 179
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "File does not exist yet"

    .line 180
    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    invoke-static {v1}, Lde/telekom/epub/application/exception/LogUtils;->logWarning(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public declared-synchronized clearKey()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x0

    .line 86
    :try_start_0
    iput-object v0, p0, Lde/telekom/epub/utils/EncryptedProperties;->key:Ljava/security/Key;

    .line 87
    invoke-static {}, Ljava/lang/System;->gc()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 88
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 142
    iget-object v0, p0, Lde/telekom/epub/utils/EncryptedProperties;->properties:Ljava/util/Properties;

    invoke-virtual {v0, p1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 146
    :cond_0
    invoke-static {v0}, Lde/telekom/epub/utils/Base64Coder;->decode(Ljava/lang/String;)[B

    move-result-object v0

    .line 148
    invoke-direct {p0}, Lde/telekom/epub/utils/EncryptedProperties;->getKey()Ljava/security/Key;

    move-result-object v1

    :try_start_0
    const-string v2, "AES"

    .line 150
    invoke-static {v2}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v2

    const/4 v3, 0x2

    .line 151
    invoke-virtual {v2, v3, v1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 152
    invoke-virtual {v2, v0}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v0

    .line 153
    new-instance v1, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception p1

    .line 157
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :catch_1
    move-exception v0

    .line 155
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Could not decrypt value for property "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public removeProperty(Ljava/lang/String;)V
    .locals 1

    .line 198
    iget-object v0, p0, Lde/telekom/epub/utils/EncryptedProperties;->properties:Ljava/util/Properties;

    invoke-virtual {v0, p1}, Ljava/util/Properties;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public save()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 209
    iget-object v0, p0, Lde/telekom/epub/utils/EncryptedProperties;->context:Landroid/content/Context;

    iget-object v1, p0, Lde/telekom/epub/utils/EncryptedProperties;->filename:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object v0

    .line 211
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/utils/EncryptedProperties;->properties:Ljava/util/Properties;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Saved on "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/Properties;->store(Ljava/io/OutputStream;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 213
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    return-void

    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 214
    throw v1
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 227
    invoke-direct {p0}, Lde/telekom/epub/utils/EncryptedProperties;->getKey()Ljava/security/Key;

    move-result-object v0

    :try_start_0
    const-string v1, "AES"

    .line 229
    invoke-static {v1}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v1

    const/4 v2, 0x1

    .line 230
    invoke-virtual {v1, v2, v0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    const-string v0, "UTF-8"

    .line 231
    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {v1, p2}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p2

    .line 233
    invoke-static {p2}, Lde/telekom/epub/utils/Base64Coder;->encode([B)[C

    move-result-object p2

    .line 234
    iget-object v0, p0, Lde/telekom/epub/utils/EncryptedProperties;->properties:Ljava/util/Properties;

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p2}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {v0, p1, v1}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 238
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :catch_1
    move-exception p2

    .line 236
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Could not encrypt value for property "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method
