.class Lnet/oauth/signature/HMAC_SHA1;
.super Lnet/oauth/signature/OAuthSignatureMethod;
.source "HMAC_SHA1.java"


# static fields
.field private static final ENCODING:Ljava/lang/String; = "UTF-8"

.field private static final MAC_NAME:Ljava/lang/String; = "HmacSHA1"


# instance fields
.field private key:Ljavax/crypto/SecretKey;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Lnet/oauth/signature/OAuthSignatureMethod;-><init>()V

    const/4 v0, 0x0

    .line 86
    iput-object v0, p0, Lnet/oauth/signature/HMAC_SHA1;->key:Ljavax/crypto/SecretKey;

    return-void
.end method

.method private computeSignature(Ljava/lang/String;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;,
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 66
    monitor-enter p0

    .line 67
    :try_start_0
    iget-object v0, p0, Lnet/oauth/signature/HMAC_SHA1;->key:Ljavax/crypto/SecretKey;

    if-nez v0, :cond_0

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lnet/oauth/signature/HMAC_SHA1;->getConsumerSecret()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lnet/oauth/OAuth;->percentEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x26

    .line 69
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lnet/oauth/signature/HMAC_SHA1;->getTokenSecret()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lnet/oauth/OAuth;->percentEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UTF-8"

    .line 70
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 71
    new-instance v1, Ljavax/crypto/spec/SecretKeySpec;

    const-string v2, "HmacSHA1"

    invoke-direct {v1, v0, v2}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    iput-object v1, p0, Lnet/oauth/signature/HMAC_SHA1;->key:Ljavax/crypto/SecretKey;

    .line 73
    :cond_0
    iget-object v0, p0, Lnet/oauth/signature/HMAC_SHA1;->key:Ljavax/crypto/SecretKey;

    .line 66
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "HmacSHA1"

    .line 75
    invoke-static {v1}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object v1

    .line 76
    invoke-virtual {v1, v0}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    const-string v0, "UTF-8"

    .line 77
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 78
    invoke-virtual {v1, p1}, Ljavax/crypto/Mac;->doFinal([B)[B

    move-result-object p1

    return-object p1

    :catchall_0
    move-exception p1

    .line 66
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method


# virtual methods
.method protected getSignature(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/oauth/OAuthException;
        }
    .end annotation

    .line 40
    :try_start_0
    invoke-direct {p0, p1}, Lnet/oauth/signature/HMAC_SHA1;->computeSignature(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p1}, Lnet/oauth/signature/HMAC_SHA1;->base64Encode([B)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 45
    new-instance v0, Lnet/oauth/OAuthException;

    invoke-direct {v0, p1}, Lnet/oauth/OAuthException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :catch_1
    move-exception p1

    .line 43
    new-instance v0, Lnet/oauth/OAuthException;

    invoke-direct {v0, p1}, Lnet/oauth/OAuthException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method protected isValid(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/oauth/OAuthException;
        }
    .end annotation

    .line 53
    :try_start_0
    invoke-direct {p0, p2}, Lnet/oauth/signature/HMAC_SHA1;->computeSignature(Ljava/lang/String;)[B

    move-result-object p2

    .line 54
    invoke-static {p1}, Lnet/oauth/signature/HMAC_SHA1;->decodeBase64(Ljava/lang/String;)[B

    move-result-object p1

    .line 55
    invoke-static {p2, p1}, Lnet/oauth/signature/HMAC_SHA1;->equals([B[B)Z

    move-result p1
    :try_end_0
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 59
    new-instance p2, Lnet/oauth/OAuthException;

    invoke-direct {p2, p1}, Lnet/oauth/OAuthException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :catch_1
    move-exception p1

    .line 57
    new-instance p2, Lnet/oauth/OAuthException;

    invoke-direct {p2, p1}, Lnet/oauth/OAuthException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public setConsumerSecret(Ljava/lang/String;)V
    .locals 1

    .line 90
    monitor-enter p0

    const/4 v0, 0x0

    .line 91
    :try_start_0
    iput-object v0, p0, Lnet/oauth/signature/HMAC_SHA1;->key:Ljavax/crypto/SecretKey;

    .line 90
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 93
    invoke-super {p0, p1}, Lnet/oauth/signature/OAuthSignatureMethod;->setConsumerSecret(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p1

    .line 90
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public setTokenSecret(Ljava/lang/String;)V
    .locals 1

    .line 98
    monitor-enter p0

    const/4 v0, 0x0

    .line 99
    :try_start_0
    iput-object v0, p0, Lnet/oauth/signature/HMAC_SHA1;->key:Ljavax/crypto/SecretKey;

    .line 98
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 101
    invoke-super {p0, p1}, Lnet/oauth/signature/OAuthSignatureMethod;->setTokenSecret(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p1

    .line 98
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
