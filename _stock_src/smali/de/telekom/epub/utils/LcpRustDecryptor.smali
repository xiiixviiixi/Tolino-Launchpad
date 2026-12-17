.class public Lde/telekom/epub/utils/LcpRustDecryptor;
.super Ljava/lang/Object;
.source "LcpRustDecryptor.java"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    :try_start_0
    const-string v0, "lcp_decrypt_lib"

    .line 13
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const-string v0, "readium_profile_one"

    .line 14
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 16
    invoke-static {v0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static native checkPassphrase(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)Z
.end method

.method public static checkPassphraseNative(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    .line 81
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v0, v3

    const/4 v2, 0x2

    aput-object p2, v0, v2

    const/4 v2, 0x3

    aput-object p3, v0, v2

    const-string v2, "/--------------------\nCalling native method checkPassphraseNative with <passphrase: %s>, <isSha256: %s>, <contentKeyCheck: %s>, <licenseId: %s>"

    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 82
    invoke-static {p0, p1, p2, p3}, Lde/telekom/epub/utils/LcpRustDecryptor;->checkPassphrase(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)Z

    move-result p0

    new-array p1, v3, [Ljava/lang/Object;

    .line 83
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    aput-object p2, p1, v1

    const-string p2, "native call to checkPassphraseNative done <result: %s> \n\\--------------------"

    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return p0
.end method

.method private static native decryptContentKey(Ljava/lang/String;ZLjava/lang/String;)Ljava/lang/String;
.end method

.method public static decryptContentKeyNative(Ljava/lang/String;ZLjava/lang/String;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    .line 113
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v0, v3

    const/4 v2, 0x2

    aput-object p2, v0, v2

    const-string v2, "/--------------------\nCalling native method decryptContentKeyNative with <passphrase: %s>, <isSha256: %s>, <encryptedContentKey: %s>"

    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 114
    invoke-static {p0, p1, p2}, Lde/telekom/epub/utils/LcpRustDecryptor;->decryptContentKey(Ljava/lang/String;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-array p1, v3, [Ljava/lang/Object;

    aput-object p0, p1, v1

    const-string p2, "native call to decryptContentKeyNative done <result: %s> \n\\--------------------"

    .line 115
    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p0
.end method

.method private static native decryptFile(Ljava/lang/String;[BZ)[B
.end method

.method public static decryptFileNative(Ljava/lang/String;[BZ)[B
    .locals 5

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const/4 v2, 0x1

    aput-object p1, v0, v2

    .line 120
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v0, v4

    const-string v3, "/--------------------\nCalling native method decryptFileNative with <decryptedContentKey: %s>, <encryptedFile: %s>, <decompress: %s>"

    invoke-static {v3, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 121
    invoke-static {p0, p1, p2}, Lde/telekom/epub/utils/LcpRustDecryptor;->decryptFile(Ljava/lang/String;[BZ)[B

    move-result-object p0

    new-array p1, v2, [Ljava/lang/Object;

    .line 122
    array-length p2, p0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, p1, v1

    const-string p2, "native call to decryptFileNative done <result length: %s> \n\\--------------------"

    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p0
.end method

.method private static native decryptKoboDrmFile(Ljava/lang/String;[B)[B
.end method

.method public static decryptKoboDrmFileNative(Ljava/lang/String;[B)[B
    .locals 4

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const/4 v2, 0x1

    aput-object p1, v0, v2

    const-string v3, "/--------------------\nCalling native method decryptKoboDrmFileNative with <decryptedContentKey: %s>, <encryptedFile: %s>"

    .line 127
    invoke-static {v3, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 128
    invoke-static {p0, p1}, Lde/telekom/epub/utils/LcpRustDecryptor;->decryptKoboDrmFile(Ljava/lang/String;[B)[B

    move-result-object p0

    new-array p1, v2, [Ljava/lang/Object;

    .line 129
    array-length v0, p0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p1, v1

    const-string v0, "native call to decryptKoboDrmFileNative done <result length: %s> \n\\--------------------"

    invoke-static {v0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p0
.end method

.method private static native injectLicense(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public static injectLicenseNative(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const/4 v2, 0x1

    aput-object p1, v0, v2

    const-string v2, "/--------------------\nCalling native method injectLicenseNative with <epubPath: %s> and <licensePath: %s>"

    .line 60
    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 61
    invoke-static {p0, p1}, Lde/telekom/epub/utils/LcpRustDecryptor;->injectLicense(Ljava/lang/String;Ljava/lang/String;)V

    new-array p0, v1, [Ljava/lang/Object;

    const-string p1, "native call to injectLicenseNative done \n\\--------------------"

    .line 62
    invoke-static {p1, p0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private static native lcpProfile1IfyTheKey([B)[B
.end method

.method public static lcpProfileOneifyPassphrase(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const-string v3, "/--------------------\nCalling native method lcpProfileOneifyPassphrase with <passphrase: %s>"

    .line 88
    invoke-static {v3, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :try_start_0
    const-string v1, "SHA-256"

    .line 92
    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 93
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 95
    invoke-virtual {p0}, Ljava/security/NoSuchAlgorithmException;->printStackTrace()V

    const/4 p0, 0x0

    .line 98
    :goto_0
    invoke-static {p0}, Lde/telekom/epub/utils/LcpRustDecryptor;->lcpProfile1IfyTheKey([B)[B

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/utils/LcpRustDecryptor;->print([B)Ljava/lang/String;

    move-result-object p0

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p0, v0, v2

    const-string v1, "native call to lcpProfileOneifyPassphrase done <result HEX: %s> \n\\--------------------"

    .line 100
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p0
.end method

.method public static print([B)Ljava/lang/String;
    .locals 6

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 106
    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    aget-byte v4, p0, v3

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    .line 107
    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    aput-object v4, v5, v2

    const-string v4, "%02X"

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 109
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
