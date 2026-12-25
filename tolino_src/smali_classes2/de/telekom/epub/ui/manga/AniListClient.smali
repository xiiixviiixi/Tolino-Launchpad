.class final Lde/telekom/epub/ui/manga/AniListClient;
.super Ljava/lang/Object;
.source "AniListClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/manga/AniListClient$AniListException;
    }
.end annotation


# static fields
.field private static final API:Ljava/lang/String; = "https://graphql.anilist.co"

.field private static final DEFAULT_429_WAIT_MS:J = 0xea60L

.field static final KIND_API:I = 0x4

.field static final KIND_AUTH:I = 0x2

.field static final KIND_NETWORK:I = 0x1

.field static final KIND_RATE:I = 0x3

.field private static final MAX_429_RETRIES:I = 0x2

.field private static final MAX_RETRY_WAIT_MS:J = 0x2bf20L

.field private static final MEDIA_FIELDS:Ljava/lang/String; = "id averageScore chapters startDate { year month day } coverImage { large } title { romaji english }"

.field private static final MIN_GAP_MS:J = 0x5dcL

.field private static final RATE_LOCK:Ljava/lang/Object;

.field private static final TAG:Ljava/lang/String; = "TOLINO_ANILIST"

.field private static final USER_AGENT:Ljava/lang/String; = "TolinoLaunchpadManga/1.0 (Android 4.4.2)"

.field private static blockedUntilMs:J

.field private static nextAllowedMs:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 30
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/manga/AniListClient;->RATE_LOCK:Ljava/lang/Object;

    .line 31
    const-wide/16 v0, 0x0

    sput-wide v0, Lde/telekom/epub/ui/manga/AniListClient;->nextAllowedMs:J

    .line 32
    sput-wide v0, Lde/telekom/epub/ui/manga/AniListClient;->blockedUntilMs:J

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    return-void
.end method

.method private static applyTls(Ljava/net/HttpURLConnection;)V
    .registers 7

    .line 95
    instance-of v0, p0, Ljavax/net/ssl/HttpsURLConnection;

    if-nez v0, :cond_5

    return-void

    .line 97
    :cond_5
    :try_start_5
    const-string v0, "de.telekom.epub.ui.news.Tls12SocketFactory"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 98
    const-string v1, "apply"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljavax/net/ssl/HttpsURLConnection;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    check-cast p0, Ljavax/net/ssl/HttpsURLConnection;

    aput-object p0, v1, v5

    .line 99
    const/4 p0, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_23
    .catchall {:try_start_5 .. :try_end_23} :catchall_24

    .line 102
    goto :goto_3d

    .line 100
    :catchall_24
    move-exception p0

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "TLS 1.2 helper unavailable: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "TOLINO_ANILIST"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    :goto_3d
    return-void
.end method

.method private static isNotFound(Lde/telekom/epub/ui/manga/AniListClient$AniListException;)Z
    .registers 3

    .line 268
    if-eqz p0, :cond_21

    iget v0, p0, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->kind:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_21

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_e

    goto :goto_21

    .line 269
    :cond_e
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 270
    const-string v0, "not found"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 268
    :cond_21
    :goto_21
    const/4 p0, 0x0

    return p0
.end method

.method static mediaListProgress(Ljava/lang/String;I)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/ui/manga/AniListClient$AniListException;
        }
    .end annotation

    .line 376
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 377
    :goto_9
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_40

    .line 380
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 382
    :try_start_14
    const-string v1, "mediaId"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_19
    .catchall {:try_start_14 .. :try_end_19} :catchall_1a

    .line 384
    goto :goto_1b

    .line 383
    :catchall_1a
    move-exception p1

    .line 385
    :goto_1b
    const-string p1, "query ($mediaId: Int) { Media(id: $mediaId) { mediaListEntry { progress } } }"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/manga/AniListClient;->query(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    .line 388
    const-string p1, "Media"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 389
    if-nez p0, :cond_2b

    const/4 p0, 0x0

    goto :goto_31

    :cond_2b
    const-string p1, "mediaListEntry"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 390
    :goto_31
    const/4 p1, 0x0

    if-nez p0, :cond_35

    return p1

    .line 391
    :cond_35
    const-string v0, "progress"

    invoke-virtual {p0, v0, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    .line 378
    :cond_40
    new-instance p0, Lde/telekom/epub/ui/manga/AniListClient$AniListException;

    const/4 p1, 0x2

    const-string v0, "AniList token missing."

    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;-><init>(ILjava/lang/String;)V

    throw p0
.end method

.method private static noteRateLimit(J)V
    .registers 6

    .line 73
    sget-object v0, Lde/telekom/epub/ui/manga/AniListClient;->RATE_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 74
    :try_start_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    add-long/2addr v1, p0

    .line 75
    sget-wide p0, Lde/telekom/epub/ui/manga/AniListClient;->blockedUntilMs:J

    cmp-long v3, v1, p0

    if-lez v3, :cond_10

    sput-wide v1, Lde/telekom/epub/ui/manga/AniListClient;->blockedUntilMs:J

    .line 76
    :cond_10
    sget-wide p0, Lde/telekom/epub/ui/manga/AniListClient;->nextAllowedMs:J

    cmp-long v3, v1, p0

    if-lez v3, :cond_18

    sput-wide v1, Lde/telekom/epub/ui/manga/AniListClient;->nextAllowedMs:J

    .line 77
    :cond_18
    monitor-exit v0

    .line 78
    return-void

    .line 77
    :catchall_1a
    move-exception p0

    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_1a

    throw p0
.end method

.method private static noteRemaining(Ljava/lang/String;)V
    .registers 6

    .line 81
    if-nez p0, :cond_3

    return-void

    .line 83
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_3c

    .line 84
    const-wide/16 v2, 0x0

    const-string p0, "TOLINO_ANILIST"

    cmp-long v4, v0, v2

    if-gtz v4, :cond_1f

    .line 85
    :try_start_13
    const-string v0, "X-RateLimit-Remaining=0, pausing 60s"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    const-wide/32 v0, 0xea60

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/AniListClient;->noteRateLimit(J)V

    goto :goto_3b

    .line 87
    :cond_1f
    const-wide/16 v2, 0x5

    cmp-long v4, v0, v2

    if-gtz v4, :cond_3b

    .line 88
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "X-RateLimit-Remaining="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3b
    .catchall {:try_start_13 .. :try_end_3b} :catchall_3c

    .line 91
    :cond_3b
    :goto_3b
    goto :goto_3d

    .line 90
    :catchall_3c
    move-exception p0

    .line 92
    :goto_3d
    return-void
.end method

.method private static query(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/ui/manga/AniListClient$AniListException;
        }
    .end annotation

    .line 107
    const/4 v0, 0x2

    invoke-static {p0, p1, p2, v0}, Lde/telekom/epub/ui/manga/AniListClient;->query(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;I)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static query(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;I)Lorg/json/JSONObject;
    .registers 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/ui/manga/AniListClient$AniListException;
        }
    .end annotation

    .line 114
    move-object/from16 v0, p2

    move/from16 v1, p3

    const-string v2, "application/json"

    const-string v3, "AniList request failed: "

    const/4 v4, 0x4

    :try_start_9
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 115
    const-string v6, "query"

    move-object/from16 v7, p1

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 116
    if-eqz v0, :cond_1c

    const-string v6, "variables"

    invoke-virtual {v5, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 117
    :cond_1c
    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v5, "UTF-8"

    invoke-virtual {v0, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v5
    :try_end_26
    .catchall {:try_start_9 .. :try_end_26} :catchall_2bc

    .line 120
    nop

    .line 121
    const-string v6, ""

    if-nez p0, :cond_2d

    move-object v0, v6

    goto :goto_31

    :cond_2d
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 122
    :goto_31
    const/4 v8, 0x1

    const/4 v9, 0x0

    const-string v10, "Bearer "

    const/4 v11, 0x0

    const/4 v12, 0x7

    move-object v7, v0

    invoke-virtual/range {v7 .. v12}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v7

    if-eqz v7, :cond_49

    .line 123
    const/4 v7, 0x7

    invoke-virtual {v0, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    move-object v7, v0

    goto :goto_4a

    .line 122
    :cond_49
    move-object v7, v0

    .line 125
    :goto_4a
    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 127
    :goto_4c
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListClient;->waitForSlot()V

    .line 128
    nop

    .line 130
    const/4 v10, 0x0

    const/4 v11, 0x1

    :try_start_52
    new-instance v0, Ljava/net/URL;

    const-string v12, "https://graphql.anilist.co"

    invoke-direct {v0, v12}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 131
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Ljava/net/HttpURLConnection;
    :try_end_60
    .catch Lde/telekom/epub/ui/manga/AniListClient$AniListException; {:try_start_52 .. :try_end_60} :catch_2b0
    .catch Ljava/io/IOException; {:try_start_52 .. :try_end_60} :catch_287
    .catchall {:try_start_52 .. :try_end_60} :catchall_260

    .line 132
    :try_start_60
    invoke-static {v12}, Lde/telekom/epub/ui/manga/AniListClient;->applyTls(Ljava/net/HttpURLConnection;)V

    .line 133
    invoke-virtual {v12, v8}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 134
    const/16 v0, 0x2ee0

    invoke-virtual {v12, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 135
    const/16 v0, 0x61a8

    invoke-virtual {v12, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 136
    const-string v0, "POST"

    invoke-virtual {v12, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 137
    invoke-virtual {v12, v11}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 138
    const-string v0, "Content-Type"

    invoke-virtual {v12, v0, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    const-string v0, "Accept"

    invoke-virtual {v12, v0, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    const-string v0, "User-Agent"

    const-string v13, "TolinoLaunchpadManga/1.0 (Android 4.4.2)"

    invoke-virtual {v12, v0, v13}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_a7

    .line 142
    const-string v0, "Authorization"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Bearer "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v0, v13}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    :cond_a7
    array-length v0, v5

    invoke-virtual {v12, v0}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 145
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v13
    :try_end_af
    .catch Lde/telekom/epub/ui/manga/AniListClient$AniListException; {:try_start_60 .. :try_end_af} :catch_25d
    .catch Ljava/io/IOException; {:try_start_60 .. :try_end_af} :catch_25a
    .catchall {:try_start_60 .. :try_end_af} :catchall_257

    .line 147
    :try_start_af
    invoke-virtual {v13, v5}, Ljava/io/OutputStream;->write([B)V

    .line 148
    invoke-virtual {v13}, Ljava/io/OutputStream;->flush()V
    :try_end_b5
    .catchall {:try_start_af .. :try_end_b5} :catchall_24f

    .line 151
    :try_start_b5
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V
    :try_end_b8
    .catchall {:try_start_b5 .. :try_end_b8} :catchall_b9

    .line 153
    goto :goto_bb

    .line 152
    :catchall_b9
    move-exception v0

    .line 154
    nop

    .line 155
    :goto_bb
    :try_start_bb
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v13

    .line 156
    const-string v0, "X-RateLimit-Remaining"

    invoke-virtual {v12, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 157
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListClient;->noteRemaining(Ljava/lang/String;)V

    .line 158
    const/16 v0, 0x190

    if-lt v13, v0, :cond_d1

    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    goto :goto_d5

    :cond_d1
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 159
    :goto_d5
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListClient;->readStream(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0
    :try_end_d9
    .catch Lde/telekom/epub/ui/manga/AniListClient$AniListException; {:try_start_bb .. :try_end_d9} :catch_25d
    .catch Ljava/io/IOException; {:try_start_bb .. :try_end_d9} :catch_25a
    .catchall {:try_start_bb .. :try_end_d9} :catchall_257

    .line 160
    const/16 v14, 0x1ad

    const/4 v15, 0x3

    if-ne v13, v14, :cond_15a

    .line 161
    if-ge v9, v1, :cond_152

    .line 165
    nop

    .line 167
    const-wide/16 v13, 0x3e8

    const-wide/32 v15, 0xea60

    :try_start_e6
    const-string v0, "Retry-After"

    invoke-virtual {v12, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 168
    if-eqz v0, :cond_100

    .line 169
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v17
    :try_end_f6
    .catchall {:try_start_e6 .. :try_end_f6} :catchall_101

    mul-long v17, v17, v13

    .line 170
    const-wide/16 v19, 0x0

    cmp-long v0, v17, v19

    if-lez v0, :cond_100

    move-wide/from16 v15, v17

    .line 173
    :cond_100
    goto :goto_102

    .line 172
    :catchall_101
    move-exception v0

    .line 174
    :goto_102
    const-wide/32 v17, 0x2bf20

    cmp-long v0, v15, v17

    if-lez v0, :cond_10b

    move-wide/from16 v15, v17

    .line 175
    :cond_10b
    add-int/lit8 v9, v9, 0x1

    .line 176
    :try_start_10d
    const-string v0, "TOLINO_ANILIST"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "rate limited (HTTP 429), waiting "

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    div-long v13, v15, v13

    invoke-virtual {v8, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, "s and retrying ("

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, "/"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, ")"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    invoke-static/range {v15 .. v16}, Lde/telekom/epub/ui/manga/AniListClient;->noteRateLimit(J)V

    .line 179
    invoke-static/range {v15 .. v16}, Lde/telekom/epub/ui/manga/AniListClient;->sleepQuiet(J)V
    :try_end_147
    .catch Lde/telekom/epub/ui/manga/AniListClient$AniListException; {:try_start_10d .. :try_end_147} :catch_25d
    .catch Ljava/io/IOException; {:try_start_10d .. :try_end_147} :catch_25a
    .catchall {:try_start_10d .. :try_end_147} :catchall_257

    .line 234
    if-eqz v12, :cond_14f

    .line 236
    :try_start_149
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_14c
    .catchall {:try_start_149 .. :try_end_14c} :catchall_14d

    .line 238
    :goto_14c
    goto :goto_14f

    .line 237
    :catchall_14d
    move-exception v0

    goto :goto_14c

    .line 127
    :cond_14f
    :goto_14f
    const/4 v8, 0x0

    goto/16 :goto_4c

    .line 162
    :cond_152
    :try_start_152
    new-instance v0, Lde/telekom/epub/ui/manga/AniListClient$AniListException;

    const-string v1, "AniList rate limit reached. Try again later."

    invoke-direct {v0, v15, v1}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;-><init>(ILjava/lang/String;)V

    throw v0
    :try_end_15a
    .catch Lde/telekom/epub/ui/manga/AniListClient$AniListException; {:try_start_152 .. :try_end_15a} :catch_25d
    .catch Ljava/io/IOException; {:try_start_152 .. :try_end_15a} :catch_25a
    .catchall {:try_start_152 .. :try_end_15a} :catchall_257

    .line 182
    :cond_15a
    const/16 v1, 0x191

    const/4 v2, 0x2

    if-eq v13, v1, :cond_247

    const/16 v1, 0x193

    if-eq v13, v1, :cond_247

    .line 186
    nop

    .line 188
    :try_start_164
    new-instance v1, Lorg/json/JSONObject;

    if-nez v0, :cond_169

    move-object v0, v6

    :cond_169
    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_16c
    .catchall {:try_start_164 .. :try_end_16c} :catchall_16e

    .line 190
    move-object v10, v1

    goto :goto_16f

    .line 189
    :catchall_16e
    move-exception v0

    .line 191
    :goto_16f
    const-string v0, "AniList returned HTTP "

    const/16 v1, 0x12c

    const/16 v5, 0xc8

    if-nez v10, :cond_19b

    .line 192
    if-lt v13, v5, :cond_184

    if-lt v13, v1, :cond_17c

    goto :goto_184

    .line 195
    :cond_17c
    :try_start_17c
    new-instance v0, Lde/telekom/epub/ui/manga/AniListClient$AniListException;

    const-string v1, "Unexpected AniList response."

    invoke-direct {v0, v4, v1}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;-><init>(ILjava/lang/String;)V

    throw v0

    .line 193
    :cond_184
    :goto_184
    new-instance v1, Lde/telekom/epub/ui/manga/AniListClient$AniListException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v11, v0}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;-><init>(ILjava/lang/String;)V

    throw v1

    .line 197
    :cond_19b
    const-string v7, "errors"

    invoke-virtual {v10, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    .line 198
    if-eqz v7, :cond_213

    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-lez v8, :cond_213

    .line 199
    const/4 v1, 0x0

    invoke-virtual {v7, v1}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v0

    .line 200
    const-string v1, "AniList error"

    .line 201
    instance-of v5, v0, Lorg/json/JSONObject;

    if-eqz v5, :cond_1c4

    .line 202
    check-cast v0, Lorg/json/JSONObject;

    const-string v5, "message"

    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 203
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_1cb

    move-object v1, v0

    goto :goto_1cb

    .line 204
    :cond_1c4
    if-eqz v0, :cond_1cb

    .line 205
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1cc

    .line 204
    :cond_1cb
    :goto_1cb
    nop

    .line 207
    :goto_1cc
    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 208
    const-string v5, "invalid token"

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_20d

    const-string v5, "unauthorized"

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_20d

    const-string v5, "jwt"

    .line 209
    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_20d

    const-string v5, "authenticated"

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_20d

    .line 212
    const-string v2, "rate limit"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_207

    const-string v2, "too many"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_201

    goto :goto_207

    .line 215
    :cond_201
    new-instance v0, Lde/telekom/epub/ui/manga/AniListClient$AniListException;

    invoke-direct {v0, v4, v1}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;-><init>(ILjava/lang/String;)V

    throw v0

    .line 213
    :cond_207
    :goto_207
    new-instance v0, Lde/telekom/epub/ui/manga/AniListClient$AniListException;

    invoke-direct {v0, v15, v1}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;-><init>(ILjava/lang/String;)V

    throw v0

    .line 210
    :cond_20d
    new-instance v0, Lde/telekom/epub/ui/manga/AniListClient$AniListException;

    invoke-direct {v0, v2, v1}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;-><init>(ILjava/lang/String;)V

    throw v0

    .line 217
    :cond_213
    if-lt v13, v5, :cond_230

    if-ge v13, v1, :cond_230

    .line 220
    const-string v0, "data"

    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_21d
    .catch Lde/telekom/epub/ui/manga/AniListClient$AniListException; {:try_start_17c .. :try_end_21d} :catch_25d
    .catch Ljava/io/IOException; {:try_start_17c .. :try_end_21d} :catch_25a
    .catchall {:try_start_17c .. :try_end_21d} :catchall_257

    .line 221
    if-eqz v1, :cond_228

    .line 224
    nop

    .line 234
    if-eqz v12, :cond_227

    .line 236
    :try_start_222
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_225
    .catchall {:try_start_222 .. :try_end_225} :catchall_226

    .line 238
    goto :goto_227

    .line 237
    :catchall_226
    move-exception v0

    .line 224
    :cond_227
    :goto_227
    return-object v1

    .line 222
    :cond_228
    :try_start_228
    new-instance v0, Lde/telekom/epub/ui/manga/AniListClient$AniListException;

    const-string v1, "AniList returned no data."

    invoke-direct {v0, v4, v1}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;-><init>(ILjava/lang/String;)V

    throw v0

    .line 218
    :cond_230
    new-instance v1, Lde/telekom/epub/ui/manga/AniListClient$AniListException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v11, v0}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;-><init>(ILjava/lang/String;)V

    throw v1

    .line 183
    :cond_247
    new-instance v0, Lde/telekom/epub/ui/manga/AniListClient$AniListException;

    const-string v1, "Your AniList token is missing or not valid."

    invoke-direct {v0, v2, v1}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;-><init>(ILjava/lang/String;)V

    throw v0
    :try_end_24f
    .catch Lde/telekom/epub/ui/manga/AniListClient$AniListException; {:try_start_228 .. :try_end_24f} :catch_25d
    .catch Ljava/io/IOException; {:try_start_228 .. :try_end_24f} :catch_25a
    .catchall {:try_start_228 .. :try_end_24f} :catchall_257

    .line 150
    :catchall_24f
    move-exception v0

    move-object v1, v0

    .line 151
    :try_start_251
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V
    :try_end_254
    .catchall {:try_start_251 .. :try_end_254} :catchall_255

    .line 153
    goto :goto_256

    .line 152
    :catchall_255
    move-exception v0

    .line 154
    :goto_256
    :try_start_256
    throw v1
    :try_end_257
    .catch Lde/telekom/epub/ui/manga/AniListClient$AniListException; {:try_start_256 .. :try_end_257} :catch_25d
    .catch Ljava/io/IOException; {:try_start_256 .. :try_end_257} :catch_25a
    .catchall {:try_start_256 .. :try_end_257} :catchall_257

    .line 230
    :catchall_257
    move-exception v0

    move-object v10, v12

    goto :goto_261

    .line 227
    :catch_25a
    move-exception v0

    move-object v10, v12

    goto :goto_288

    .line 225
    :catch_25d
    move-exception v0

    move-object v10, v12

    goto :goto_2b1

    .line 230
    :catchall_260
    move-exception v0

    .line 231
    :goto_261
    :try_start_261
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_26c

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_270

    :cond_26c
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 232
    :goto_270
    new-instance v1, Lde/telekom/epub/ui/manga/AniListClient$AniListException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v11, v0}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;-><init>(ILjava/lang/String;)V

    throw v1

    .line 227
    :catch_287
    move-exception v0

    .line 228
    :goto_288
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_293

    invoke-virtual {v0}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_297

    :cond_293
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 229
    :goto_297
    new-instance v1, Lde/telekom/epub/ui/manga/AniListClient$AniListException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AniList network error: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v11, v0}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;-><init>(ILjava/lang/String;)V

    throw v1

    .line 225
    :catch_2b0
    move-exception v0

    .line 226
    :goto_2b1
    throw v0
    :try_end_2b2
    .catchall {:try_start_261 .. :try_end_2b2} :catchall_2b2

    .line 234
    :catchall_2b2
    move-exception v0

    move-object v1, v0

    if-eqz v10, :cond_2bb

    .line 236
    :try_start_2b6
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2b9
    .catchall {:try_start_2b6 .. :try_end_2b9} :catchall_2ba

    .line 238
    goto :goto_2bb

    .line 237
    :catchall_2ba
    move-exception v0

    .line 240
    :cond_2bb
    :goto_2bb
    throw v1

    .line 118
    :catchall_2bc
    move-exception v0

    .line 119
    new-instance v1, Lde/telekom/epub/ui/manga/AniListClient$AniListException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v4, v0}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;-><init>(ILjava/lang/String;)V

    goto :goto_2d5

    :goto_2d4
    throw v1

    :goto_2d5
    goto :goto_2d4
.end method

.method private static readStream(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 245
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 246
    :cond_5
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 247
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 250
    :cond_e
    :try_start_e
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_20

    .line 251
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 252
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2
    :try_end_1c
    .catchall {:try_start_e .. :try_end_1c} :catchall_32

    const/high16 v3, 0x80000

    if-le v2, v3, :cond_e

    .line 256
    :cond_20
    :try_start_20
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_23
    .catchall {:try_start_20 .. :try_end_23} :catchall_24

    .line 258
    goto :goto_26

    .line 257
    :catchall_24
    move-exception p0

    .line 259
    nop

    .line 260
    :goto_26
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p0

    .line 255
    :catchall_32
    move-exception v0

    .line 256
    :try_start_33
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_36
    .catchall {:try_start_33 .. :try_end_36} :catchall_37

    .line 258
    goto :goto_38

    .line 257
    :catchall_37
    move-exception p0

    .line 259
    :goto_38
    goto :goto_3a

    :goto_39
    throw v0

    :goto_3a
    goto :goto_39
.end method

.method static saveProgress(Ljava/lang/String;IILjava/lang/String;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/ui/manga/AniListClient$AniListException;
        }
    .end annotation

    .line 397
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 398
    :goto_9
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_41

    .line 401
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 403
    :try_start_14
    const-string v1, "mediaId"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 404
    const-string p1, "progress"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 405
    const-string p1, "status"

    if-eqz p3, :cond_28

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_2a

    :cond_28
    const-string p3, "CURRENT"

    :cond_2a
    invoke-virtual {v0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2d
    .catchall {:try_start_14 .. :try_end_2d} :catchall_2e

    .line 407
    goto :goto_2f

    .line 406
    :catchall_2e
    move-exception p1

    .line 408
    :goto_2f
    const-string p1, "mutation ($mediaId: Int, $progress: Int, $status: MediaListStatus) { SaveMediaListEntry(mediaId: $mediaId, progress: $progress, status: $status) { id progress status } }"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/manga/AniListClient;->query(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    .line 412
    const-string p1, "SaveMediaListEntry"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_3f

    const/4 p0, 0x1

    goto :goto_40

    :cond_3f
    const/4 p0, 0x0

    :goto_40
    return p0

    .line 399
    :cond_41
    new-instance p0, Lde/telekom/epub/ui/manga/AniListClient$AniListException;

    const/4 p1, 0x2

    const-string p2, "AniList token missing."

    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;-><init>(ILjava/lang/String;)V

    throw p0
.end method

.method static searchMeta(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/ui/manga/AniListClient$AniListException;
        }
    .end annotation

    .line 275
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 276
    :goto_9
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_11

    return-object v1

    .line 277
    :cond_11
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 279
    :try_start_16
    const-string v2, "search"

    invoke-virtual {v0, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1b
    .catchall {:try_start_16 .. :try_end_1b} :catchall_1c

    .line 281
    goto :goto_1d

    .line 280
    :catchall_1c
    move-exception p0

    .line 284
    :goto_1d
    :try_start_1d
    const-string p0, "query ($search: String) { Media(search: $search, type: MANGA) { id averageScore chapters startDate { year month day } coverImage { large } title { romaji english } } }"

    invoke-static {v1, p0, v0}, Lde/telekom/epub/ui/manga/AniListClient;->query(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_23
    .catch Lde/telekom/epub/ui/manga/AniListClient$AniListException; {:try_start_1d .. :try_end_23} :catch_2b

    .line 290
    nop

    .line 291
    const-string v0, "Media"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 287
    :catch_2b
    move-exception p0

    .line 288
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListClient;->isNotFound(Lde/telekom/epub/ui/manga/AniListClient$AniListException;)Z

    move-result v0

    if-eqz v0, :cond_33

    return-object v1

    .line 289
    :cond_33
    throw p0
.end method

.method static searchMetaBatch([Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/ui/manga/AniListClient$AniListException;
        }
    .end annotation

    .line 296
    if-eqz p0, :cond_e6

    array-length v0, p0

    if-nez v0, :cond_7

    goto/16 :goto_e6

    .line 297
    :cond_7
    const/4 v0, 0x5

    array-length v1, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 298
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "query ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 299
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_16
    if-ge v3, v0, :cond_31

    .line 300
    if-lez v3, :cond_1f

    const-string v4, ", "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 301
    :cond_1f
    const-string v4, "$q"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": String"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 299
    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    .line 303
    :cond_31
    const-string v3, ") { "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 304
    const/4 v3, 0x0

    :goto_37
    const-string v4, "m"

    if-ge v3, v0, :cond_61

    .line 305
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": Media(search: $q"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 306
    const-string v5, ", type: MANGA) { "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "id averageScore chapters startDate { year month day } coverImage { large } title { romaji english }"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " } "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 304
    add-int/lit8 v3, v3, 0x1

    goto :goto_37

    .line 308
    :cond_61
    const-string v3, "}"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 309
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 311
    const/4 v5, 0x0

    :goto_6c
    if-ge v5, v0, :cond_94

    .line 312
    :try_start_6e
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "q"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    aget-object v7, p0, v5

    if-nez v7, :cond_88

    const-string v7, ""

    goto :goto_8c

    :cond_88
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    :goto_8c
    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_8f
    .catchall {:try_start_6e .. :try_end_8f} :catchall_92

    .line 311
    add-int/lit8 v5, v5, 0x1

    goto :goto_6c

    .line 314
    :catchall_92
    move-exception v5

    goto :goto_95

    .line 315
    :cond_94
    nop

    .line 316
    :goto_95
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 317
    nop

    .line 319
    const/4 v6, 0x0

    :try_start_9c
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1, v3}, Lde/telekom/epub/ui/manga/AniListClient;->query(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v6
    :try_end_a4
    .catch Lde/telekom/epub/ui/manga/AniListClient$AniListException; {:try_start_9c .. :try_end_a4} :catch_a5

    .line 324
    goto :goto_ac

    .line 320
    :catch_a5
    move-exception v1

    .line 323
    invoke-static {v1}, Lde/telekom/epub/ui/manga/AniListClient;->isNotFound(Lde/telekom/epub/ui/manga/AniListClient$AniListException;)Z

    move-result v3

    if-eqz v3, :cond_e5

    .line 325
    :goto_ac
    if-eqz v6, :cond_d1

    .line 326
    nop

    :goto_af
    if-ge v2, v0, :cond_d0

    .line 327
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v6, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 328
    if-nez p0, :cond_ca

    sget-object p0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :cond_ca
    invoke-virtual {v5, p0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 326
    add-int/lit8 v2, v2, 0x1

    goto :goto_af

    .line 330
    :cond_d0
    return-object v5

    .line 332
    :cond_d1
    nop

    :goto_d2
    if-ge v2, v0, :cond_e4

    .line 333
    aget-object v1, p0, v2

    invoke-static {v1}, Lde/telekom/epub/ui/manga/AniListClient;->searchMeta(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 334
    if-nez v1, :cond_de

    sget-object v1, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :cond_de
    invoke-virtual {v5, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 332
    add-int/lit8 v2, v2, 0x1

    goto :goto_d2

    .line 336
    :cond_e4
    return-object v5

    .line 323
    :cond_e5
    throw v1

    .line 296
    :cond_e6
    :goto_e6
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    return-object p0
.end method

.method private static sleepQuiet(J)V
    .registers 5

    .line 52
    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_7

    return-void

    .line 54
    :cond_7
    :try_start_7
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_a
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_a} :catch_b

    .line 57
    goto :goto_13

    .line 55
    :catch_b
    move-exception p0

    .line 56
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    .line 58
    :goto_13
    return-void
.end method

.method static suggest(Ljava/lang/String;I)Ljava/util/ArrayList;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/ui/manga/AniListClient$AniListException;
        }
    .end annotation

    .line 341
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 342
    if-nez p0, :cond_a

    const-string p0, ""

    goto :goto_e

    :cond_a
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 343
    :goto_e
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_16

    return-object v0

    .line 344
    :cond_16
    if-gtz p1, :cond_1a

    const/16 p1, 0xa

    .line 345
    :cond_1a
    const/16 v1, 0xf

    if-le p1, v1, :cond_20

    const/16 p1, 0xf

    .line 346
    :cond_20
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 348
    :try_start_25
    const-string v2, "search"

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 349
    const-string p0, "perPage"

    invoke-virtual {v1, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_2f
    .catchall {:try_start_25 .. :try_end_2f} :catchall_30

    .line 351
    goto :goto_31

    .line 350
    :catchall_30
    move-exception p0

    .line 352
    :goto_31
    const-string p0, "query ($search: String, $perPage: Int) { Page(perPage: $perPage) { media(search: $search, type: MANGA, sort: SEARCH_MATCH) { id title { romaji english } } } }"

    const/4 p1, 0x0

    invoke-static {p1, p0, v1}, Lde/telekom/epub/ui/manga/AniListClient;->query(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    .line 356
    const-string v1, "Page"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 357
    if-nez p0, :cond_41

    goto :goto_47

    :cond_41
    const-string p1, "media"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 358
    :goto_47
    if-nez p1, :cond_4a

    return-object v0

    .line 359
    :cond_4a
    const/4 p0, 0x0

    :goto_4b
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge p0, v1, :cond_6e

    .line 360
    invoke-virtual {p1, p0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 361
    if-nez v1, :cond_58

    goto :goto_6b

    .line 362
    :cond_58
    invoke-static {v1}, Lde/telekom/epub/ui/manga/AniListStore;->displayTitle(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    .line 363
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_6b

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6b

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 359
    :cond_6b
    :goto_6b
    add-int/lit8 p0, p0, 0x1

    goto :goto_4b

    .line 365
    :cond_6e
    return-object v0
.end method

.method static viewer(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/ui/manga/AniListClient$AniListException;
        }
    .end annotation

    .line 370
    const/4 v0, 0x0

    const/4 v1, 0x0

    const-string v2, "query { Viewer { id name } }"

    invoke-static {p0, v2, v0, v1}, Lde/telekom/epub/ui/manga/AniListClient;->query(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;I)Lorg/json/JSONObject;

    move-result-object p0

    .line 371
    const-string v0, "Viewer"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static waitForSlot()V
    .registers 7

    .line 63
    sget-object v0, Lde/telekom/epub/ui/manga/AniListClient;->RATE_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 64
    :try_start_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 65
    sget-wide v3, Lde/telekom/epub/ui/manga/AniListClient;->nextAllowedMs:J

    sget-wide v5, Lde/telekom/epub/ui/manga/AniListClient;->blockedUntilMs:J

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    .line 66
    const-wide/16 v5, 0x5dc

    add-long/2addr v5, v3

    sput-wide v5, Lde/telekom/epub/ui/manga/AniListClient;->nextAllowedMs:J

    .line 67
    sub-long/2addr v3, v1

    .line 68
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_24

    .line 69
    const-wide/16 v0, 0x0

    cmp-long v2, v3, v0

    if-lez v2, :cond_23

    invoke-static {v3, v4}, Lde/telekom/epub/ui/manga/AniListClient;->sleepQuiet(J)V

    .line 70
    :cond_23
    return-void

    .line 68
    :catchall_24
    move-exception v1

    :try_start_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_25 .. :try_end_26} :catchall_24

    throw v1
.end method
