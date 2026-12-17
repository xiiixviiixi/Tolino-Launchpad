.class public Lnet/oauth/signature/pem/PKCS1EncodedKeySpec;
.super Ljava/lang/Object;
.source "PKCS1EncodedKeySpec.java"


# instance fields
.field private keySpec:Ljava/security/spec/RSAPrivateCrtKeySpec;


# direct methods
.method public constructor <init>([B)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    invoke-direct {p0, p1}, Lnet/oauth/signature/pem/PKCS1EncodedKeySpec;->decode([B)V

    return-void
.end method

.method private decode([B)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    new-instance v0, Lnet/oauth/signature/pem/DerParser;

    invoke-direct {v0, p1}, Lnet/oauth/signature/pem/DerParser;-><init>([B)V

    .line 95
    invoke-virtual {v0}, Lnet/oauth/signature/pem/DerParser;->read()Lnet/oauth/signature/pem/Asn1Object;

    move-result-object p1

    .line 96
    invoke-virtual {p1}, Lnet/oauth/signature/pem/Asn1Object;->getType()I

    move-result v0

    const/16 v1, 0x10

    if-ne v0, v1, :cond_0

    .line 100
    invoke-virtual {p1}, Lnet/oauth/signature/pem/Asn1Object;->getParser()Lnet/oauth/signature/pem/DerParser;

    move-result-object p1

    .line 102
    invoke-virtual {p1}, Lnet/oauth/signature/pem/DerParser;->read()Lnet/oauth/signature/pem/Asn1Object;

    .line 103
    invoke-virtual {p1}, Lnet/oauth/signature/pem/DerParser;->read()Lnet/oauth/signature/pem/Asn1Object;

    move-result-object v0

    invoke-virtual {v0}, Lnet/oauth/signature/pem/Asn1Object;->getInteger()Ljava/math/BigInteger;

    move-result-object v2

    .line 104
    invoke-virtual {p1}, Lnet/oauth/signature/pem/DerParser;->read()Lnet/oauth/signature/pem/Asn1Object;

    move-result-object v0

    invoke-virtual {v0}, Lnet/oauth/signature/pem/Asn1Object;->getInteger()Ljava/math/BigInteger;

    move-result-object v3

    .line 105
    invoke-virtual {p1}, Lnet/oauth/signature/pem/DerParser;->read()Lnet/oauth/signature/pem/Asn1Object;

    move-result-object v0

    invoke-virtual {v0}, Lnet/oauth/signature/pem/Asn1Object;->getInteger()Ljava/math/BigInteger;

    move-result-object v4

    .line 106
    invoke-virtual {p1}, Lnet/oauth/signature/pem/DerParser;->read()Lnet/oauth/signature/pem/Asn1Object;

    move-result-object v0

    invoke-virtual {v0}, Lnet/oauth/signature/pem/Asn1Object;->getInteger()Ljava/math/BigInteger;

    move-result-object v5

    .line 107
    invoke-virtual {p1}, Lnet/oauth/signature/pem/DerParser;->read()Lnet/oauth/signature/pem/Asn1Object;

    move-result-object v0

    invoke-virtual {v0}, Lnet/oauth/signature/pem/Asn1Object;->getInteger()Ljava/math/BigInteger;

    move-result-object v6

    .line 108
    invoke-virtual {p1}, Lnet/oauth/signature/pem/DerParser;->read()Lnet/oauth/signature/pem/Asn1Object;

    move-result-object v0

    invoke-virtual {v0}, Lnet/oauth/signature/pem/Asn1Object;->getInteger()Ljava/math/BigInteger;

    move-result-object v7

    .line 109
    invoke-virtual {p1}, Lnet/oauth/signature/pem/DerParser;->read()Lnet/oauth/signature/pem/Asn1Object;

    move-result-object v0

    invoke-virtual {v0}, Lnet/oauth/signature/pem/Asn1Object;->getInteger()Ljava/math/BigInteger;

    move-result-object v8

    .line 110
    invoke-virtual {p1}, Lnet/oauth/signature/pem/DerParser;->read()Lnet/oauth/signature/pem/Asn1Object;

    move-result-object p1

    invoke-virtual {p1}, Lnet/oauth/signature/pem/Asn1Object;->getInteger()Ljava/math/BigInteger;

    move-result-object v9

    .line 112
    new-instance p1, Ljava/security/spec/RSAPrivateCrtKeySpec;

    move-object v1, p1

    .line 114
    invoke-direct/range {v1 .. v9}, Ljava/security/spec/RSAPrivateCrtKeySpec;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;)V

    .line 112
    iput-object p1, p0, Lnet/oauth/signature/pem/PKCS1EncodedKeySpec;->keySpec:Ljava/security/spec/RSAPrivateCrtKeySpec;

    return-void

    .line 97
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Invalid DER: not a sequence"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public getKeySpec()Ljava/security/spec/RSAPrivateCrtKeySpec;
    .locals 1

    .line 61
    iget-object v0, p0, Lnet/oauth/signature/pem/PKCS1EncodedKeySpec;->keySpec:Ljava/security/spec/RSAPrivateCrtKeySpec;

    return-object v0
.end method
