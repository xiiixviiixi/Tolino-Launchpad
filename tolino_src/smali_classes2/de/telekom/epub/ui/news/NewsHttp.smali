.class final Lde/telekom/epub/ui/news/NewsHttp;
.super Ljava/lang/Object;
.source "NewsHttp.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static fetch(Ljava/lang/String;I)[B
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 16
    if-eqz p0, :cond_c3

    .line 17
    nop

    .line 19
    const/4 v0, 0x0

    :try_start_4
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 20
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    .line 21
    instance-of v2, v1, Ljava/net/HttpURLConnection;

    if-eqz v2, :cond_a0

    .line 22
    check-cast v1, Ljava/net/HttpURLConnection;
    :try_end_13
    .catchall {:try_start_4 .. :try_end_13} :catchall_b9

    .line 23
    :try_start_13
    instance-of p0, v1, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz p0, :cond_1d

    .line 24
    move-object p0, v1

    check-cast p0, Ljavax/net/ssl/HttpsURLConnection;

    invoke-static {p0}, Lde/telekom/epub/ui/news/Tls12SocketFactory;->apply(Ljavax/net/ssl/HttpsURLConnection;)V

    .line 26
    :cond_1d
    const/16 p0, 0x2ee0

    invoke-virtual {v1, p0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 27
    const/16 p0, 0x4650

    invoke-virtual {v1, p0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 28
    const/4 p0, 0x1

    invoke-virtual {v1, p0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 29
    const-string p0, "User-Agent"

    const-string v0, "Mozilla/5.0 (Linux; Android 4.4.2) TolinoLaunchpadNews/1.0"

    invoke-virtual {v1, p0, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    const-string p0, "Accept"

    const-string v0, "application/rss+xml, application/xml, text/xml, image/*, */*"

    invoke-virtual {v1, p0, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p0

    .line 34
    const/16 v0, 0xc8

    if-lt p0, v0, :cond_84

    const/16 v0, 0x12c

    if-ge p0, v0, :cond_84

    .line 35
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0
    :try_end_49
    .catchall {:try_start_13 .. :try_end_49} :catchall_9d

    .line 37
    :try_start_49
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 38
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 40
    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 41
    :goto_54
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_69

    .line 42
    add-int/2addr v4, v5

    .line 43
    if-gt v4, p1, :cond_61

    .line 44
    invoke-virtual {v0, v2, v3, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_54

    .line 43
    :cond_61
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Response too large"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 46
    :cond_69
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_6d
    .catchall {:try_start_49 .. :try_end_6d} :catchall_7c

    .line 49
    :try_start_6d
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_70
    .catchall {:try_start_6d .. :try_end_70} :catchall_71

    .line 50
    :goto_70
    goto :goto_73

    :catchall_71
    move-exception p0

    goto :goto_70

    .line 53
    :goto_73
    if-eqz v1, :cond_7b

    .line 55
    :try_start_75
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_78
    .catchall {:try_start_75 .. :try_end_78} :catchall_79

    .line 56
    :goto_78
    goto :goto_7b

    :catchall_79
    move-exception p0

    goto :goto_78

    .line 46
    :cond_7b
    :goto_7b
    return-object p1

    .line 48
    :catchall_7c
    move-exception p1

    .line 49
    :try_start_7d
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_80
    .catchall {:try_start_7d .. :try_end_80} :catchall_81

    .line 50
    :goto_80
    goto :goto_83

    :catchall_81
    move-exception p0

    goto :goto_80

    .line 51
    :goto_83
    :try_start_83
    throw p1

    .line 34
    :cond_84
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HTTP "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_9d
    .catchall {:try_start_83 .. :try_end_9d} :catchall_9d

    .line 53
    :catchall_9d
    move-exception p0

    move-object v0, v1

    goto :goto_ba

    .line 21
    :cond_a0
    :try_start_a0
    new-instance p1, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Not HTTP: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_b9
    .catchall {:try_start_a0 .. :try_end_b9} :catchall_b9

    .line 53
    :catchall_b9
    move-exception p0

    :goto_ba
    if-eqz v0, :cond_c2

    .line 55
    :try_start_bc
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_bf
    .catchall {:try_start_bc .. :try_end_bf} :catchall_c0

    .line 56
    :goto_bf
    goto :goto_c2

    :catchall_c0
    move-exception p1

    goto :goto_bf

    .line 58
    :cond_c2
    :goto_c2
    throw p0

    .line 16
    :cond_c3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Empty URL"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_cc

    :goto_cb
    throw p0

    :goto_cc
    goto :goto_cb
.end method
