.class final Lde/telekom/epub/ui/news/Tls12SocketFactory$CompositeTrustManager;
.super Ljava/lang/Object;
.source "Tls12SocketFactory.java"

# interfaces
.implements Ljavax/net/ssl/X509TrustManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/news/Tls12SocketFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CompositeTrustManager"
.end annotation


# instance fields
.field private final delegates:[Ljavax/net/ssl/X509TrustManager;


# direct methods
.method constructor <init>([Ljavax/net/ssl/X509TrustManager;)V
    .registers 2

    .line 260
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 261
    iput-object p1, p0, Lde/telekom/epub/ui/news/Tls12SocketFactory$CompositeTrustManager;->delegates:[Ljavax/net/ssl/X509TrustManager;

    .line 262
    return-void
.end method


# virtual methods
.method public checkClientTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    .line 267
    nop

    .line 268
    iget-object v0, p0, Lde/telekom/epub/ui/news/Tls12SocketFactory$CompositeTrustManager;->delegates:[Ljavax/net/ssl/X509TrustManager;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_6
    if-ge v3, v1, :cond_13

    aget-object v2, v0, v3

    .line 270
    :try_start_a
    invoke-interface {v2, p1, p2}, Ljavax/net/ssl/X509TrustManager;->checkClientTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    :try_end_d
    .catch Ljava/security/cert/CertificateException; {:try_start_a .. :try_end_d} :catch_e

    .line 271
    return-void

    .line 272
    :catch_e
    move-exception v2

    .line 273
    nop

    .line 268
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 276
    :cond_13
    if-eqz v2, :cond_16

    goto :goto_1d

    :cond_16
    new-instance v2, Ljava/security/cert/CertificateException;

    const-string p1, "No trust manager"

    invoke-direct {v2, p1}, Ljava/security/cert/CertificateException;-><init>(Ljava/lang/String;)V

    :goto_1d
    goto :goto_1f

    :goto_1e
    throw v2

    :goto_1f
    goto :goto_1e
.end method

.method public checkServerTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    .line 282
    nop

    .line 283
    iget-object v0, p0, Lde/telekom/epub/ui/news/Tls12SocketFactory$CompositeTrustManager;->delegates:[Ljavax/net/ssl/X509TrustManager;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_6
    if-ge v3, v1, :cond_13

    aget-object v2, v0, v3

    .line 285
    :try_start_a
    invoke-interface {v2, p1, p2}, Ljavax/net/ssl/X509TrustManager;->checkServerTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    :try_end_d
    .catch Ljava/security/cert/CertificateException; {:try_start_a .. :try_end_d} :catch_e

    .line 286
    return-void

    .line 287
    :catch_e
    move-exception v2

    .line 288
    nop

    .line 283
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 291
    :cond_13
    if-eqz v2, :cond_16

    goto :goto_1d

    :cond_16
    new-instance v2, Ljava/security/cert/CertificateException;

    const-string p1, "No trust manager"

    invoke-direct {v2, p1}, Ljava/security/cert/CertificateException;-><init>(Ljava/lang/String;)V

    :goto_1d
    goto :goto_1f

    :goto_1e
    throw v2

    :goto_1f
    goto :goto_1e
.end method

.method public getAcceptedIssuers()[Ljava/security/cert/X509Certificate;
    .registers 10

    .line 296
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 297
    iget-object v1, p0, Lde/telekom/epub/ui/news/Tls12SocketFactory$CompositeTrustManager;->delegates:[Ljavax/net/ssl/X509TrustManager;

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_a
    if-ge v4, v2, :cond_26

    aget-object v5, v1, v4

    .line 298
    invoke-interface {v5}, Ljavax/net/ssl/X509TrustManager;->getAcceptedIssuers()[Ljava/security/cert/X509Certificate;

    move-result-object v5

    .line 299
    if-nez v5, :cond_15

    goto :goto_23

    .line 300
    :cond_15
    array-length v6, v5

    const/4 v7, 0x0

    :goto_17
    if-ge v7, v6, :cond_23

    aget-object v8, v5, v7

    .line 301
    if-eqz v8, :cond_20

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 300
    :cond_20
    add-int/lit8 v7, v7, 0x1

    goto :goto_17

    .line 297
    :cond_23
    :goto_23
    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    .line 304
    :cond_26
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Ljava/security/cert/X509Certificate;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/security/cert/X509Certificate;

    return-object v0
.end method
