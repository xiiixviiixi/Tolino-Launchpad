.class public Lnet/oauth/signature/RSA_SHA1;
.super Lnet/oauth/signature/OAuthSignatureMethod;
.source "RSA_SHA1.java"


# static fields
.field public static final PRIVATE_KEY:Ljava/lang/String; = "RSA-SHA1.PrivateKey"

.field public static final PUBLIC_KEY:Ljava/lang/String; = "RSA-SHA1.PublicKey"

.field public static final X509_CERTIFICATE:Ljava/lang/String; = "RSA-SHA1.X509Certificate"


# instance fields
.field private privateKey:Ljava/security/PrivateKey;

.field private publicKey:Ljava/security/PublicKey;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 86
    invoke-direct {p0}, Lnet/oauth/signature/OAuthSignatureMethod;-><init>()V

    const/4 v0, 0x0

    .line 92
    iput-object v0, p0, Lnet/oauth/signature/RSA_SHA1;->privateKey:Ljava/security/PrivateKey;

    .line 93
    iput-object v0, p0, Lnet/oauth/signature/RSA_SHA1;->publicKey:Ljava/security/PublicKey;

    return-void
.end method

.method private getPrivateKeyFromDer([B)Ljava/security/PrivateKey;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    const-string v0, "RSA"

    .line 165
    invoke-static {v0}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object v0

    .line 166
    new-instance v1, Ljava/security/spec/PKCS8EncodedKeySpec;

    invoke-direct {v1, p1}, Ljava/security/spec/PKCS8EncodedKeySpec;-><init>([B)V

    .line 167
    invoke-virtual {v0, v1}, Ljava/security/KeyFactory;->generatePrivate(Ljava/security/spec/KeySpec;)Ljava/security/PrivateKey;

    move-result-object p1

    return-object p1
.end method

.method private getPrivateKeyFromPem(Ljava/lang/String;)Ljava/security/PrivateKey;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 173
    new-instance v0, Ljava/io/ByteArrayInputStream;

    const-string v1, "UTF-8"

    .line 174
    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 173
    invoke-direct {v0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 176
    new-instance p1, Lnet/oauth/signature/pem/PEMReader;

    invoke-direct {p1, v0}, Lnet/oauth/signature/pem/PEMReader;-><init>(Ljava/io/InputStream;)V

    .line 177
    invoke-virtual {p1}, Lnet/oauth/signature/pem/PEMReader;->getDerBytes()[B

    move-result-object v0

    .line 180
    invoke-virtual {p1}, Lnet/oauth/signature/pem/PEMReader;->getBeginMarker()Ljava/lang/String;

    move-result-object v1

    const-string v2, "-----BEGIN RSA PRIVATE KEY-----"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 181
    new-instance p1, Lnet/oauth/signature/pem/PKCS1EncodedKeySpec;

    invoke-direct {p1, v0}, Lnet/oauth/signature/pem/PKCS1EncodedKeySpec;-><init>([B)V

    invoke-virtual {p1}, Lnet/oauth/signature/pem/PKCS1EncodedKeySpec;->getKeySpec()Ljava/security/spec/RSAPrivateCrtKeySpec;

    move-result-object p1

    goto :goto_0

    .line 182
    :cond_0
    invoke-virtual {p1}, Lnet/oauth/signature/pem/PEMReader;->getBeginMarker()Ljava/lang/String;

    move-result-object v1

    const-string v2, "-----BEGIN PRIVATE KEY-----"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 183
    new-instance p1, Ljava/security/spec/PKCS8EncodedKeySpec;

    invoke-direct {p1, v0}, Ljava/security/spec/PKCS8EncodedKeySpec;-><init>([B)V

    :goto_0
    const-string v0, "RSA"

    .line 189
    invoke-static {v0}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object v0

    .line 190
    invoke-virtual {v0, p1}, Ljava/security/KeyFactory;->generatePrivate(Ljava/security/spec/KeySpec;)Ljava/security/PrivateKey;

    move-result-object p1

    return-object p1

    .line 185
    :cond_1
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid PEM file: Unknown marker for private key "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 186
    invoke-virtual {p1}, Lnet/oauth/signature/pem/PEMReader;->getBeginMarker()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 185
    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private getPublicKeyFromDer([B)Ljava/security/PublicKey;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    const-string v0, "RSA"

    .line 134
    invoke-static {v0}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object v0

    .line 135
    new-instance v1, Ljava/security/spec/X509EncodedKeySpec;

    invoke-direct {v1, p1}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    .line 136
    invoke-virtual {v0, v1}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object p1

    return-object p1
.end method

.method private getPublicKeyFromDerCert([B)Ljava/security/PublicKey;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    const-string v0, "X509"

    .line 126
    invoke-static {v0}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v0

    .line 127
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 128
    invoke-virtual {v0, v1}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object p1

    check-cast p1, Ljava/security/cert/X509Certificate;

    .line 129
    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object p1

    return-object p1
.end method

.method private getPublicKeyFromPem(Ljava/lang/String;)Ljava/security/PublicKey;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 142
    new-instance v0, Ljava/io/ByteArrayInputStream;

    const-string v1, "UTF-8"

    .line 143
    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 142
    invoke-direct {v0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 145
    new-instance p1, Lnet/oauth/signature/pem/PEMReader;

    invoke-direct {p1, v0}, Lnet/oauth/signature/pem/PEMReader;-><init>(Ljava/io/InputStream;)V

    .line 146
    invoke-virtual {p1}, Lnet/oauth/signature/pem/PEMReader;->getDerBytes()[B

    move-result-object v0

    .line 149
    invoke-virtual {p1}, Lnet/oauth/signature/pem/PEMReader;->getBeginMarker()Ljava/lang/String;

    move-result-object v1

    const-string v2, "-----BEGIN PUBLIC KEY-----"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 150
    new-instance p1, Ljava/security/spec/X509EncodedKeySpec;

    invoke-direct {p1, v0}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    const-string v0, "RSA"

    .line 151
    invoke-static {v0}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object v0

    .line 152
    invoke-virtual {v0, p1}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object p1

    goto :goto_0

    .line 153
    :cond_0
    invoke-virtual {p1}, Lnet/oauth/signature/pem/PEMReader;->getBeginMarker()Ljava/lang/String;

    move-result-object v1

    const-string v2, "-----BEGIN CERTIFICATE-----"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 154
    invoke-direct {p0, v0}, Lnet/oauth/signature/RSA_SHA1;->getPublicKeyFromDerCert([B)Ljava/security/PublicKey;

    move-result-object p1

    :goto_0
    return-object p1

    .line 156
    :cond_1
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid PEM fileL: Unknown marker for  public key or cert "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 157
    invoke-virtual {p1}, Lnet/oauth/signature/pem/PEMReader;->getBeginMarker()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 156
    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private loadPrivateKey(Ljava/lang/Object;)Ljava/security/PrivateKey;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 260
    instance-of v0, p1, Ljava/security/PrivateKey;

    if-eqz v0, :cond_0

    .line 261
    check-cast p1, Ljava/security/PrivateKey;

    goto :goto_0

    .line 262
    :cond_0
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 265
    :try_start_0
    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lnet/oauth/signature/RSA_SHA1;->getPrivateKeyFromPem(Ljava/lang/String;)Ljava/security/PrivateKey;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 269
    :catch_0
    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lnet/oauth/signature/RSA_SHA1;->decodeBase64(Ljava/lang/String;)[B

    move-result-object p1

    .line 268
    invoke-direct {p0, p1}, Lnet/oauth/signature/RSA_SHA1;->getPrivateKeyFromDer([B)Ljava/security/PrivateKey;

    move-result-object p1

    goto :goto_0

    .line 271
    :cond_1
    instance-of v0, p1, [B

    if-eqz v0, :cond_2

    .line 272
    check-cast p1, [B

    invoke-direct {p0, p1}, Lnet/oauth/signature/RSA_SHA1;->getPrivateKeyFromDer([B)Ljava/security/PrivateKey;

    move-result-object p1

    :goto_0
    return-object p1

    .line 274
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 275
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Private key set through RSA_SHA1.PRIVATE_KEY must be of type PrivateKey, String or byte[] and not "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 277
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 275
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 274
    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private loadPublicKey(Ljava/lang/Object;Z)Ljava/security/PublicKey;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 304
    instance-of v0, p1, Ljava/security/PublicKey;

    if-eqz v0, :cond_0

    .line 305
    check-cast p1, Ljava/security/PublicKey;

    goto :goto_0

    .line 306
    :cond_0
    instance-of v0, p1, Ljava/security/cert/X509Certificate;

    if-eqz v0, :cond_1

    .line 307
    check-cast p1, Ljava/security/cert/X509Certificate;

    invoke-virtual {p1}, Ljava/security/cert/X509Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object p1

    goto :goto_0

    .line 308
    :cond_1
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_3

    .line 310
    :try_start_0
    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lnet/oauth/signature/RSA_SHA1;->getPublicKeyFromPem(Ljava/lang/String;)Ljava/security/PublicKey;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    if-nez p2, :cond_2

    .line 316
    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lnet/oauth/signature/RSA_SHA1;->decodeBase64(Ljava/lang/String;)[B

    move-result-object p1

    .line 315
    invoke-direct {p0, p1}, Lnet/oauth/signature/RSA_SHA1;->getPublicKeyFromDer([B)Ljava/security/PublicKey;

    move-result-object p1

    goto :goto_0

    .line 314
    :cond_2
    throw v0

    .line 318
    :cond_3
    instance-of v0, p1, [B

    if-eqz v0, :cond_5

    if-eqz p2, :cond_4

    .line 320
    check-cast p1, [B

    invoke-direct {p0, p1}, Lnet/oauth/signature/RSA_SHA1;->getPublicKeyFromDerCert([B)Ljava/security/PublicKey;

    move-result-object p1

    goto :goto_0

    .line 322
    :cond_4
    check-cast p1, [B

    invoke-direct {p0, p1}, Lnet/oauth/signature/RSA_SHA1;->getPublicKeyFromDer([B)Ljava/security/PublicKey;

    move-result-object p1

    :goto_0
    return-object p1

    :cond_5
    if-eqz p2, :cond_6

    const-string p2, "RSA_SHA1.X509_CERTIFICATE"

    goto :goto_1

    :cond_6
    const-string p2, "RSA_SHA1.PUBLIC_KEY"

    .line 329
    :goto_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 330
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Public key or certificate set through "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " must be of "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "type PublicKey, String or byte[], and not "

    .line 331
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 332
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 330
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 329
    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private sign([B)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 219
    iget-object v0, p0, Lnet/oauth/signature/RSA_SHA1;->privateKey:Ljava/security/PrivateKey;

    if-eqz v0, :cond_0

    const-string v0, "SHA1withRSA"

    .line 224
    invoke-static {v0}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object v0

    .line 225
    iget-object v1, p0, Lnet/oauth/signature/RSA_SHA1;->privateKey:Ljava/security/PrivateKey;

    invoke-virtual {v0, v1}, Ljava/security/Signature;->initSign(Ljava/security/PrivateKey;)V

    .line 226
    invoke-virtual {v0, p1}, Ljava/security/Signature;->update([B)V

    .line 227
    invoke-virtual {v0}, Ljava/security/Signature;->sign()[B

    move-result-object p1

    return-object p1

    .line 220
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "need to set private key with OAuthConsumer.setProperty when generating RSA-SHA1 signatures."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private verify([B[B)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 232
    iget-object v0, p0, Lnet/oauth/signature/RSA_SHA1;->publicKey:Ljava/security/PublicKey;

    if-eqz v0, :cond_0

    const-string v0, "SHA1withRSA"

    .line 237
    invoke-static {v0}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object v0

    .line 238
    iget-object v1, p0, Lnet/oauth/signature/RSA_SHA1;->publicKey:Ljava/security/PublicKey;

    invoke-virtual {v0, v1}, Ljava/security/Signature;->initVerify(Ljava/security/PublicKey;)V

    .line 239
    invoke-virtual {v0, p2}, Ljava/security/Signature;->update([B)V

    .line 240
    invoke-virtual {v0, p1}, Ljava/security/Signature;->verify([B)Z

    move-result p1

    return p1

    .line 233
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "need to set public key with  OAuthConsumer.setProperty when verifying RSA-SHA1 signatures."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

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

    :try_start_0
    const-string v0, "UTF-8"

    .line 196
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-direct {p0, p1}, Lnet/oauth/signature/RSA_SHA1;->sign([B)[B

    move-result-object p1

    .line 197
    invoke-static {p1}, Lnet/oauth/signature/RSA_SHA1;->base64Encode([B)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 201
    new-instance v0, Lnet/oauth/OAuthException;

    invoke-direct {v0, p1}, Lnet/oauth/OAuthException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :catch_1
    move-exception p1

    .line 199
    new-instance v0, Lnet/oauth/OAuthException;

    invoke-direct {v0, p1}, Lnet/oauth/OAuthException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method protected initialize(Ljava/lang/String;Lnet/oauth/OAuthAccessor;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/oauth/OAuthException;
        }
    .end annotation

    .line 98
    invoke-super {p0, p1, p2}, Lnet/oauth/signature/OAuthSignatureMethod;->initialize(Ljava/lang/String;Lnet/oauth/OAuthAccessor;)V

    .line 103
    :try_start_0
    iget-object p1, p2, Lnet/oauth/OAuthAccessor;->consumer:Lnet/oauth/OAuthConsumer;

    const-string v0, "RSA-SHA1.PrivateKey"

    invoke-virtual {p1, v0}, Lnet/oauth/OAuthConsumer;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 105
    invoke-direct {p0, p1}, Lnet/oauth/signature/RSA_SHA1;->loadPrivateKey(Ljava/lang/Object;)Ljava/security/PrivateKey;

    move-result-object p1

    iput-object p1, p0, Lnet/oauth/signature/RSA_SHA1;->privateKey:Ljava/security/PrivateKey;

    .line 108
    :cond_0
    iget-object p1, p2, Lnet/oauth/OAuthAccessor;->consumer:Lnet/oauth/OAuthConsumer;

    const-string v0, "RSA-SHA1.PublicKey"

    invoke-virtual {p1, v0}, Lnet/oauth/OAuthConsumer;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 p2, 0x0

    .line 110
    invoke-direct {p0, p1, p2}, Lnet/oauth/signature/RSA_SHA1;->loadPublicKey(Ljava/lang/Object;Z)Ljava/security/PublicKey;

    move-result-object p1

    iput-object p1, p0, Lnet/oauth/signature/RSA_SHA1;->publicKey:Ljava/security/PublicKey;

    goto :goto_0

    .line 112
    :cond_1
    iget-object p1, p2, Lnet/oauth/OAuthAccessor;->consumer:Lnet/oauth/OAuthConsumer;

    const-string p2, "RSA-SHA1.X509Certificate"

    invoke-virtual {p1, p2}, Lnet/oauth/OAuthConsumer;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_2

    const/4 p2, 0x1

    .line 114
    invoke-direct {p0, p1, p2}, Lnet/oauth/signature/RSA_SHA1;->loadPublicKey(Ljava/lang/Object;Z)Ljava/security/PublicKey;

    move-result-object p1

    iput-object p1, p0, Lnet/oauth/signature/RSA_SHA1;->publicKey:Ljava/security/PublicKey;
    :try_end_0
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_0
    return-void

    :catch_0
    move-exception p1

    .line 120
    new-instance p2, Lnet/oauth/OAuthException;

    invoke-direct {p2, p1}, Lnet/oauth/OAuthException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :catch_1
    move-exception p1

    .line 118
    new-instance p2, Lnet/oauth/OAuthException;

    invoke-direct {p2, p1}, Lnet/oauth/OAuthException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method protected isValid(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lnet/oauth/OAuthException;
        }
    .end annotation

    .line 209
    :try_start_0
    invoke-static {p1}, Lnet/oauth/signature/RSA_SHA1;->decodeBase64(Ljava/lang/String;)[B

    move-result-object p1

    const-string v0, "UTF-8"

    .line 210
    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    .line 209
    invoke-direct {p0, p1, p2}, Lnet/oauth/signature/RSA_SHA1;->verify([B[B)Z

    move-result p1
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 214
    new-instance p2, Lnet/oauth/OAuthException;

    invoke-direct {p2, p1}, Lnet/oauth/OAuthException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :catch_1
    move-exception p1

    .line 212
    new-instance p2, Lnet/oauth/OAuthException;

    invoke-direct {p2, p1}, Lnet/oauth/OAuthException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method
