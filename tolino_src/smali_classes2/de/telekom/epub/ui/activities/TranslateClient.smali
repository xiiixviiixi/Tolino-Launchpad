.class final Lde/telekom/epub/ui/activities/TranslateClient;
.super Ljava/lang/Object;
.source "TranslateClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/TranslateClient$TlsEnabledFactory;
    }
.end annotation


# static fields
.field private static final CACHE:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAX_CACHE:I = 0x20

.field private static tlsFactory:Ljavax/net/ssl/SSLSocketFactory;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 28
    new-instance v0, Lde/telekom/epub/ui/activities/TranslateClient$1;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x10

    invoke-direct {v0, v3, v1, v2}, Lde/telekom/epub/ui/activities/TranslateClient$1;-><init>(IFZ)V

    sput-object v0, Lde/telekom/epub/ui/activities/TranslateClient;->CACHE:Ljava/util/LinkedHashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static declared-synchronized clearCache()V
    .registers 2

    const-class v0, Lde/telekom/epub/ui/activities/TranslateClient;

    monitor-enter v0

    .line 39
    :try_start_3
    sget-object v1, Lde/telekom/epub/ui/activities/TranslateClient;->CACHE:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_a

    .line 40
    monitor-exit v0

    return-void

    .line 38
    :catchall_a
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static parseResponse(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 82
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 83
    const/4 p0, 0x0

    invoke-virtual {v1, p0}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v1

    .line 84
    if-nez v1, :cond_e

    return-object v0

    .line 85
    :cond_e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 86
    const/4 v3, 0x0

    :goto_14
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_35

    .line 87
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v4

    .line 88
    if-eqz v4, :cond_32

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-nez v5, :cond_27

    goto :goto_32

    .line 89
    :cond_27
    const-string v5, ""

    invoke-virtual {v4, p0, v5}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 90
    if-eqz v4, :cond_32

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    :cond_32
    :goto_32
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    .line 92
    :cond_35
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_39
    .catchall {:try_start_1 .. :try_end_39} :catchall_3a

    return-object p0

    .line 93
    :catchall_3a
    move-exception p0

    .line 94
    return-object v0
.end method

.method private static readAll(Ljava/io/InputStream;)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 99
    const/4 v0, 0x0

    if-nez p0, :cond_6

    new-array p0, v0, [B

    return-object p0

    .line 101
    :cond_6
    :try_start_6
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 102
    const/16 v2, 0x1000

    new-array v2, v2, [B

    .line 104
    :goto_f
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_19

    invoke-virtual {v1, v2, v0, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_f

    .line 105
    :cond_19
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_1d
    .catchall {:try_start_6 .. :try_end_1d} :catchall_23

    .line 107
    :try_start_1d
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_20} :catch_21

    goto :goto_22

    :catch_21
    move-exception p0

    .line 105
    :goto_22
    return-object v0

    .line 107
    :catchall_23
    move-exception v0

    :try_start_24
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_27
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_27} :catch_28

    goto :goto_29

    :catch_28
    move-exception p0

    .line 108
    :goto_29
    goto :goto_2b

    :goto_2a
    throw v0

    :goto_2b
    goto :goto_2a
.end method

.method static declared-synchronized tls12Factory()Ljavax/net/ssl/SSLSocketFactory;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lde/telekom/epub/ui/activities/TranslateClient;

    monitor-enter v0

    .line 112
    :try_start_3
    sget-object v1, Lde/telekom/epub/ui/activities/TranslateClient;->tlsFactory:Ljavax/net/ssl/SSLSocketFactory;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_32

    if-eqz v1, :cond_9

    monitor-exit v0

    return-object v1

    .line 114
    :cond_9
    :try_start_9
    const-string v1, "TLS"

    invoke-static {v1}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v1

    .line 115
    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2, v2}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 116
    new-instance v2, Lde/telekom/epub/ui/activities/TranslateClient$TlsEnabledFactory;

    invoke-virtual {v1}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v1

    invoke-direct {v2, v1}, Lde/telekom/epub/ui/activities/TranslateClient$TlsEnabledFactory;-><init>(Ljavax/net/ssl/SSLSocketFactory;)V

    sput-object v2, Lde/telekom/epub/ui/activities/TranslateClient;->tlsFactory:Ljavax/net/ssl/SSLSocketFactory;
    :try_end_1e
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_9 .. :try_end_1e} :catch_29
    .catch Ljava/security/KeyManagementException; {:try_start_9 .. :try_end_1e} :catch_20
    .catchall {:try_start_9 .. :try_end_1e} :catchall_32

    .line 117
    monitor-exit v0

    return-object v2

    .line 120
    :catch_20
    move-exception v1

    .line 121
    :try_start_21
    new-instance v1, Ljava/io/IOException;

    const-string v2, "TLS init failed"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 118
    :catch_29
    move-exception v1

    .line 119
    new-instance v1, Ljava/io/IOException;

    const-string v2, "TLS not available"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_32
    .catchall {:try_start_21 .. :try_end_32} :catchall_32

    .line 111
    :catchall_32
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static translate(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    if-eqz p0, :cond_113

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_113

    .line 44
    if-eqz p1, :cond_14

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16

    :cond_14
    const-string p1, "en"

    .line 45
    :cond_16
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 46
    const-class v1, Lde/telekom/epub/ui/activities/TranslateClient;

    monitor-enter v1

    .line 47
    :try_start_30
    sget-object v2, Lde/telekom/epub/ui/activities/TranslateClient;->CACHE:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 48
    if-eqz v3, :cond_3c

    monitor-exit v1

    return-object v3

    .line 49
    :cond_3c
    monitor-exit v1
    :try_end_3d
    .catchall {:try_start_30 .. :try_end_3d} :catchall_110

    .line 50
    nop

    .line 51
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0x7d0

    if-le v1, v3, :cond_4b

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 52
    :cond_4b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&tl="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "UTF-8"

    .line 53
    invoke-static {p1, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "&dt=t&q="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "UTF-8"

    .line 54
    invoke-static {p0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 55
    nop

    .line 57
    const/4 p1, 0x0

    :try_start_76
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 58
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_81
    .catchall {:try_start_76 .. :try_end_81} :catchall_104

    .line 59
    :try_start_81
    instance-of p1, p0, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz p1, :cond_8f

    .line 60
    move-object p1, p0

    check-cast p1, Ljavax/net/ssl/HttpsURLConnection;

    invoke-static {}, Lde/telekom/epub/ui/activities/TranslateClient;->tls12Factory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 62
    :cond_8f
    const/16 p1, 0x2328

    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 63
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 64
    const-string p1, "User-Agent"

    const-string v1, "Mozilla/5.0 (Linux; Android 4.4.2)"

    invoke-virtual {p0, p1, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    .line 66
    const/16 v1, 0x12c

    const/16 v3, 0xc8

    if-lt p1, v3, :cond_af

    if-ge p1, v1, :cond_af

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    goto :goto_b3

    :cond_af
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v4

    .line 67
    :goto_b3
    new-instance v5, Ljava/lang/String;

    invoke-static {v4}, Lde/telekom/epub/ui/activities/TranslateClient;->readAll(Ljava/io/InputStream;)[B

    move-result-object v4

    const-string v6, "UTF-8"

    invoke-direct {v5, v4, v6}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 68
    if-lt p1, v3, :cond_e9

    if-ge p1, v1, :cond_e9

    .line 69
    invoke-static {v5}, Lde/telekom/epub/ui/activities/TranslateClient;->parseResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 70
    if-eqz p1, :cond_e1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_e1

    .line 71
    const-class v1, Lde/telekom/epub/ui/activities/TranslateClient;

    monitor-enter v1
    :try_end_d1
    .catchall {:try_start_81 .. :try_end_d1} :catchall_102

    .line 72
    :try_start_d1
    invoke-virtual {v2, v0, p1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    monitor-exit v1
    :try_end_d5
    .catchall {:try_start_d1 .. :try_end_d5} :catchall_de

    .line 74
    nop

    .line 76
    if-eqz p0, :cond_dd

    :try_start_d8
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_db
    .catchall {:try_start_d8 .. :try_end_db} :catchall_dc

    goto :goto_dd

    :catchall_dc
    move-exception p0

    .line 74
    :cond_dd
    :goto_dd
    return-object p1

    .line 73
    :catchall_de
    move-exception p1

    :try_start_df
    monitor-exit v1
    :try_end_e0
    .catchall {:try_start_df .. :try_end_e0} :catchall_de

    :try_start_e0
    throw p1

    .line 70
    :cond_e1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "empty translation"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 68
    :cond_e9
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HTTP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_102
    .catchall {:try_start_e0 .. :try_end_102} :catchall_102

    .line 76
    :catchall_102
    move-exception p1

    goto :goto_108

    :catchall_104
    move-exception p0

    move-object v7, p1

    move-object p1, p0

    move-object p0, v7

    :goto_108
    if-eqz p0, :cond_10f

    :try_start_10a
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_10d
    .catchall {:try_start_10a .. :try_end_10d} :catchall_10e

    goto :goto_10f

    :catchall_10e
    move-exception p0

    .line 77
    :cond_10f
    :goto_10f
    throw p1

    .line 49
    :catchall_110
    move-exception p0

    :try_start_111
    monitor-exit v1
    :try_end_112
    .catchall {:try_start_111 .. :try_end_112} :catchall_110

    throw p0

    .line 43
    :cond_113
    new-instance p0, Ljava/io/IOException;

    const-string p1, "empty text"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
