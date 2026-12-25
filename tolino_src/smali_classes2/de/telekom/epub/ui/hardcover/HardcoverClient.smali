.class final Lde/telekom/epub/ui/hardcover/HardcoverClient;
.super Ljava/lang/Object;
.source "HardcoverClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError;,
        Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError;
    }
.end annotation


# static fields
.field private static final API:Ljava/lang/String; = "https://api.hardcover.app/v1/graphql"

.field private static final MAX_429_RETRIES:I = 0x4

.field private static final MAX_RETRY_WAIT_MS:J = 0x7530L

.field private static final MAX_TOKENS:D = 10.0

.field private static final RATE_LOCK:Ljava/lang/Object;

.field private static final REFILL_PER_MS:D = 0.001

.field static final STATUS_FINISHED:I = 0x3

.field static final STATUS_READING:I = 0x2

.field static final STATUS_TO_READ:I = 0x1

.field private static final USER_AGENT:Ljava/lang/String; = "hardcoverapp.koplugin/1.0 (TolinoLaunchpad; Android 4.4.2)"

.field private static lastRefillMs:J

.field private static tokens:D


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 25
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/hardcover/HardcoverClient;->RATE_LOCK:Ljava/lang/Object;

    .line 30
    const-wide/high16 v0, 0x4020000000000000L    # 8.0

    sput-wide v0, Lde/telekom/epub/ui/hardcover/HardcoverClient;->tokens:D

    .line 31
    const-wide/16 v0, 0x0

    sput-wide v0, Lde/telekom/epub/ui/hardcover/HardcoverClient;->lastRefillMs:J

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    return-void
.end method

.method private static applyTls(Ljava/net/HttpURLConnection;)V
    .registers 7

    .line 86
    instance-of v0, p0, Ljavax/net/ssl/HttpsURLConnection;

    if-nez v0, :cond_5

    return-void

    .line 88
    :cond_5
    :try_start_5
    const-string v0, "de.telekom.epub.ui.news.Tls12SocketFactory"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 89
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

    .line 90
    const/4 p0, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_23
    .catchall {:try_start_5 .. :try_end_23} :catchall_24

    .line 93
    goto :goto_3d

    .line 91
    :catchall_24
    move-exception p0

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "TLS 1.2 helper unavailable: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "TOLINO_HARDCOVER"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    :goto_3d
    return-void
.end method

.method static createRead(Ljava/lang/String;IIILjava/lang/String;)Lorg/json/JSONObject;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 337
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 338
    const-string v1, "id"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 339
    const-string p1, "pages"

    invoke-virtual {v0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 340
    if-lez p2, :cond_16

    const-string p1, "editionId"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 341
    :cond_16
    if-eqz p4, :cond_23

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_23

    const-string p1, "startedAt"

    invoke-virtual {v0, p1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 342
    :cond_23
    const-string p1, "mutation ($id: Int!, $pages: Int, $editionId: Int, $startedAt: date) { insert_user_book_read(user_book_id: $id, user_book_read: { progress_pages: $pages, edition_id: $editionId, started_at: $startedAt }) { error user_book_read { id started_at finished_at edition_id progress_pages } } }"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/hardcover/HardcoverClient;->query(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    .line 345
    const-string p1, "insert_user_book_read"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 346
    if-eqz p0, :cond_55

    .line 347
    const-string p1, "error"

    const-string p2, ""

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 348
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_4e

    const-string p2, "null"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_48

    goto :goto_4e

    :cond_48
    new-instance p0, Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError;-><init>(Ljava/lang/String;)V

    throw p0

    .line 349
    :cond_4e
    :goto_4e
    const-string p1, "user_book_read"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 346
    :cond_55
    new-instance p0, Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError;

    const-string p1, "Hardcover did not return the reading progress."

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static findDefaultEdition(Ljava/lang/String;II)Lorg/json/JSONObject;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 376
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 377
    const-string v1, "bookId"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 378
    const-string p1, "userId"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 379
    const-string p1, "query ($bookId: Int!, $userId: Int!) { user_books(limit: 1, where: { book_id: { _eq: $bookId }, user_id: { _eq: $userId } }) { edition { id pages } user_book_reads(limit: 1, order_by: { id: asc }) { edition { id pages } } } books_by_pk(id: $bookId) { default_ebook_edition { id pages } default_physical_edition { id pages } } editions(limit: 1, where: { book_id: { _eq: $bookId } }, order_by: { users_count: desc_nulls_last }) { id pages } }"

    const/4 p2, 0x3

    invoke-static {p0, p1, v0, p2}, Lde/telekom/epub/ui/hardcover/HardcoverClient;->query(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;I)Lorg/json/JSONObject;

    move-result-object p0

    .line 382
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 383
    const-string p2, "user_books"

    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    .line 384
    const-string v0, "id"

    const-string v1, "edition_id"

    const-string v2, "pages"

    const/4 v3, 0x0

    if-eqz p2, :cond_75

    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-lez v4, :cond_75

    .line 385
    invoke-virtual {p2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p2

    .line 386
    const/4 v4, 0x0

    if-nez p2, :cond_39

    move-object v5, v4

    goto :goto_3f

    :cond_39
    const-string v5, "user_book_reads"

    invoke-virtual {p2, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 387
    :goto_3f
    nop

    .line 388
    const-string v6, "edition"

    if-eqz v5, :cond_53

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-lez v7, :cond_53

    .line 389
    invoke-virtual {v5, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    goto :goto_54

    .line 391
    :cond_53
    move-object v5, v4

    :goto_54
    if-nez v5, :cond_5e

    if-nez p2, :cond_59

    goto :goto_5d

    :cond_59
    invoke-virtual {p2, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    :goto_5d
    move-object v5, v4

    .line 392
    :cond_5e
    if-eqz v5, :cond_75

    invoke-virtual {v5, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    if-lez p2, :cond_75

    .line 393
    invoke-virtual {v5, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {p1, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 394
    invoke-virtual {v5, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {p1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 395
    return-object p1

    .line 398
    :cond_75
    const-string p2, "books_by_pk"

    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    .line 399
    if-eqz p2, :cond_a2

    .line 400
    const-string v4, "default_ebook_edition"

    invoke-virtual {p2, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 401
    if-nez v4, :cond_8b

    const-string v4, "default_physical_edition"

    invoke-virtual {p2, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 402
    :cond_8b
    if-eqz v4, :cond_a2

    invoke-virtual {v4, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    if-lez p2, :cond_a2

    .line 403
    invoke-virtual {v4, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {p1, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 404
    invoke-virtual {v4, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {p1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 405
    return-object p1

    .line 408
    :cond_a2
    const-string p2, "editions"

    invoke-virtual {p0, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 409
    if-eqz p0, :cond_cb

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-lez p2, :cond_cb

    .line 410
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    .line 411
    if-eqz p0, :cond_cb

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    if-lez p2, :cond_cb

    .line 412
    invoke-virtual {p0, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    invoke-virtual {p1, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 413
    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {p1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 414
    return-object p1

    .line 417
    :cond_cb
    invoke-virtual {p1, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 418
    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 419
    return-object p1
.end method

.method static findUserBook(Ljava/lang/String;II)Lorg/json/JSONObject;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 303
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 304
    const-string v1, "id"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 305
    const-string p1, "userId"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 306
    const-string p1, "query ($id: Int!, $userId: Int!) { user_books(where: { book_id: { _eq: $id }, user_id: { _eq: $userId } }) { id book_id status_id edition_id privacy_setting_id user_book_reads(order_by: { id: asc }) { id started_at finished_at progress_pages edition_id } } }"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/hardcover/HardcoverClient;->query(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    .line 309
    const-string p1, "user_books"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 310
    if-eqz p0, :cond_2a

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-nez p1, :cond_24

    goto :goto_2a

    .line 311
    :cond_24
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 310
    :cond_2a
    :goto_2a
    const/4 p0, 0x0

    return-object p0
.end method

.method static me(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError;,
            Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 261
    const-string v0, "query { me { id username account_privacy_setting_id } }"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lde/telekom/epub/ui/hardcover/HardcoverClient;->query(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    .line 263
    const-string v0, "me"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 264
    if-eqz p0, :cond_21

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-eqz v0, :cond_21

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_21

    .line 267
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 265
    :cond_21
    new-instance p0, Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError;

    const-string v0, "Could not read the Hardcover account."

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static noteRateLimited(J)V
    .registers 7

    .line 79
    sget-object v0, Lde/telekom/epub/ui/hardcover/HardcoverClient;->RATE_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 80
    const-wide/16 v1, 0x0

    :try_start_5
    sput-wide v1, Lde/telekom/epub/ui/hardcover/HardcoverClient;->tokens:D

    .line 81
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    mul-long p0, p0, v3

    add-long/2addr v1, p0

    sput-wide v1, Lde/telekom/epub/ui/hardcover/HardcoverClient;->lastRefillMs:J

    .line 82
    monitor-exit v0

    .line 83
    return-void

    .line 82
    :catchall_14
    move-exception p0

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_5 .. :try_end_16} :catchall_14

    throw p0
.end method

.method private static pace(I)V
    .registers 12

    .line 53
    const/4 v0, 0x1

    if-ge p0, v0, :cond_4

    const/4 p0, 0x1

    .line 54
    :cond_4
    nop

    .line 55
    sget-object v0, Lde/telekom/epub/ui/hardcover/HardcoverClient;->RATE_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 56
    :try_start_8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 57
    sget-wide v3, Lde/telekom/epub/ui/hardcover/HardcoverClient;->lastRefillMs:J

    const-wide v5, 0x3f50624dd2f1a9fcL    # 0.001

    const-wide/16 v7, 0x0

    cmp-long v9, v3, v7

    if-nez v9, :cond_1c

    .line 58
    sput-wide v1, Lde/telekom/epub/ui/hardcover/HardcoverClient;->lastRefillMs:J

    goto :goto_35

    .line 59
    :cond_1c
    cmp-long v9, v1, v3

    if-lez v9, :cond_35

    .line 60
    sget-wide v9, Lde/telekom/epub/ui/hardcover/HardcoverClient;->tokens:D
    :try_end_22
    .catchall {:try_start_8 .. :try_end_22} :catchall_5d

    sub-long v3, v1, v3

    long-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v5

    add-double/2addr v9, v3

    const-wide/high16 v3, 0x4024000000000000L    # 10.0

    :try_start_2d
    invoke-static {v3, v4, v9, v10}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    sput-wide v3, Lde/telekom/epub/ui/hardcover/HardcoverClient;->tokens:D

    .line 61
    sput-wide v1, Lde/telekom/epub/ui/hardcover/HardcoverClient;->lastRefillMs:J

    .line 63
    :cond_35
    :goto_35
    sget-wide v3, Lde/telekom/epub/ui/hardcover/HardcoverClient;->tokens:D
    :try_end_37
    .catchall {:try_start_2d .. :try_end_37} :catchall_5d

    int-to-double v9, p0

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v3, v9

    :try_start_3c
    sput-wide v3, Lde/telekom/epub/ui/hardcover/HardcoverClient;->tokens:D

    .line 64
    const-wide/16 v9, 0x0

    cmpg-double p0, v3, v9

    if-gez p0, :cond_51

    .line 65
    neg-double v3, v3

    div-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-long v3, v3

    .line 66
    add-long/2addr v1, v3

    sput-wide v1, Lde/telekom/epub/ui/hardcover/HardcoverClient;->lastRefillMs:J

    .line 67
    sput-wide v9, Lde/telekom/epub/ui/hardcover/HardcoverClient;->tokens:D

    goto :goto_52

    .line 64
    :cond_51
    move-wide v3, v7

    .line 69
    :goto_52
    monitor-exit v0
    :try_end_53
    .catchall {:try_start_3c .. :try_end_53} :catchall_5d

    .line 70
    cmp-long p0, v3, v7

    if-lez p0, :cond_5c

    .line 72
    :try_start_57
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5a
    .catch Ljava/lang/InterruptedException; {:try_start_57 .. :try_end_5a} :catch_5b

    .line 74
    goto :goto_5c

    .line 73
    :catch_5b
    move-exception p0

    .line 76
    :cond_5c
    :goto_5c
    return-void

    .line 69
    :catchall_5d
    move-exception p0

    :try_start_5e
    monitor-exit v0
    :try_end_5f
    .catchall {:try_start_5e .. :try_end_5f} :catchall_5d

    throw p0
.end method

.method private static query(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError;,
            Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 98
    const/4 v0, 0x1

    invoke-static {p0, p1, p2, v0}, Lde/telekom/epub/ui/hardcover/HardcoverClient;->query(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;I)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static query(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;I)Lorg/json/JSONObject;
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError;,
            Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 103
    move-object/from16 v1, p2

    const-string v2, "application/json"

    const-string v3, "Hardcover request failed: "

    const-string v4, ""

    if-nez p0, :cond_c

    move-object v5, v4

    goto :goto_10

    :cond_c
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 104
    :goto_10
    const/4 v7, 0x1

    const/4 v8, 0x0

    const-string v9, "Bearer "

    const/4 v10, 0x0

    const/4 v11, 0x7

    move-object v6, v5

    invoke-virtual/range {v6 .. v11}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v6

    if-eqz v6, :cond_26

    .line 105
    const/4 v6, 0x7

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 107
    :cond_26
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-eqz v6, :cond_2e5

    .line 112
    :try_start_2c
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 113
    const-string v7, "query"

    move-object/from16 v8, p1

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 114
    if-eqz v1, :cond_3f

    const-string v7, "variables"

    invoke-virtual {v6, v7, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 115
    :cond_3f
    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v6, "UTF-8"

    invoke-virtual {v1, v6}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1
    :try_end_49
    .catchall {:try_start_2c .. :try_end_49} :catchall_2cc

    .line 118
    nop

    .line 119
    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 121
    :cond_4c
    :goto_4c
    invoke-static/range {p3 .. p3}, Lde/telekom/epub/ui/hardcover/HardcoverClient;->pace(I)V

    .line 122
    nop

    .line 124
    const/4 v8, 0x0

    :try_start_51
    new-instance v9, Ljava/net/URL;

    const-string v10, "https://api.hardcover.app/v1/graphql"

    invoke-direct {v9, v10}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 125
    invoke-virtual {v9}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v9

    check-cast v9, Ljava/net/HttpURLConnection;
    :try_end_5e
    .catch Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError; {:try_start_51 .. :try_end_5e} :catch_2bf
    .catch Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError; {:try_start_51 .. :try_end_5e} :catch_2bc
    .catch Ljava/io/IOException; {:try_start_51 .. :try_end_5e} :catch_2b9
    .catchall {:try_start_51 .. :try_end_5e} :catchall_291

    .line 126
    :try_start_5e
    invoke-static {v9}, Lde/telekom/epub/ui/hardcover/HardcoverClient;->applyTls(Ljava/net/HttpURLConnection;)V

    .line 127
    invoke-virtual {v9, v6}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 128
    const/16 v10, 0x2ee0

    invoke-virtual {v9, v10}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 129
    const/16 v10, 0x61a8

    invoke-virtual {v9, v10}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 130
    const-string v10, "POST"

    invoke-virtual {v9, v10}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 131
    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 132
    const-string v10, "Content-Type"

    invoke-virtual {v9, v10, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 133
    const-string v10, "Accept"

    invoke-virtual {v9, v10, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    const-string v10, "User-Agent"

    const-string v11, "hardcoverapp.koplugin/1.0 (TolinoLaunchpad; Android 4.4.2)"

    invoke-virtual {v9, v10, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    const-string v10, "Authorization"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Bearer "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    array-length v10, v1

    invoke-virtual {v9, v10}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 137
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v10
    :try_end_a8
    .catch Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError; {:try_start_5e .. :try_end_a8} :catch_28d
    .catch Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError; {:try_start_5e .. :try_end_a8} :catch_289
    .catch Ljava/io/IOException; {:try_start_5e .. :try_end_a8} :catch_285
    .catchall {:try_start_5e .. :try_end_a8} :catchall_281

    .line 139
    :try_start_a8
    invoke-virtual {v10, v1}, Ljava/io/OutputStream;->write([B)V

    .line 140
    invoke-virtual {v10}, Ljava/io/OutputStream;->flush()V
    :try_end_ae
    .catchall {:try_start_a8 .. :try_end_ae} :catchall_279

    .line 143
    :try_start_ae
    invoke-virtual {v10}, Ljava/io/OutputStream;->close()V
    :try_end_b1
    .catchall {:try_start_ae .. :try_end_b1} :catchall_b2

    .line 145
    goto :goto_b4

    .line 144
    :catchall_b2
    move-exception v0

    .line 146
    nop

    .line 147
    :goto_b4
    :try_start_b4
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v10

    .line 148
    const/16 v11, 0x190

    if-lt v10, v11, :cond_c1

    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v11

    goto :goto_c5

    :cond_c1
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v11

    .line 149
    :goto_c5
    invoke-static {v11}, Lde/telekom/epub/ui/hardcover/HardcoverClient;->readStream(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v11
    :try_end_c9
    .catch Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError; {:try_start_b4 .. :try_end_c9} :catch_28d
    .catch Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError; {:try_start_b4 .. :try_end_c9} :catch_289
    .catch Ljava/io/IOException; {:try_start_b4 .. :try_end_c9} :catch_285
    .catchall {:try_start_b4 .. :try_end_c9} :catchall_281

    .line 150
    const/16 v12, 0x1ad

    if-ne v10, v12, :cond_144

    .line 151
    const/4 v8, 0x4

    if-ge v7, v8, :cond_13c

    .line 154
    nop

    .line 156
    const-wide/16 v10, 0x3

    :try_start_d3
    const-string v12, "Retry-After"

    invoke-virtual {v9, v12}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 157
    if-eqz v12, :cond_ea

    .line 158
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v12
    :try_end_e3
    .catchall {:try_start_d3 .. :try_end_e3} :catchall_eb

    .line 159
    const-wide/16 v14, 0x0

    cmp-long v16, v12, v14

    if-lez v16, :cond_ea

    move-wide v10, v12

    .line 162
    :cond_ea
    goto :goto_ec

    .line 161
    :catchall_eb
    move-exception v0

    .line 163
    :goto_ec
    const-wide/16 v12, 0x1e

    cmp-long v14, v10, v12

    if-lez v14, :cond_f3

    move-wide v10, v12

    .line 164
    :cond_f3
    add-int/lit8 v7, v7, 0x1

    .line 165
    :try_start_f5
    const-string v12, "TOLINO_HARDCOVER"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "rate limited (HTTP 429), waiting "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "s and retrying ("

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "/"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v13, ")"

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v12, v8}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    invoke-static {v10, v11}, Lde/telekom/epub/ui/hardcover/HardcoverClient;->noteRateLimited(J)V
    :try_end_12a
    .catch Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError; {:try_start_f5 .. :try_end_12a} :catch_28d
    .catch Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError; {:try_start_f5 .. :try_end_12a} :catch_289
    .catch Ljava/io/IOException; {:try_start_f5 .. :try_end_12a} :catch_285
    .catchall {:try_start_f5 .. :try_end_12a} :catchall_281

    .line 169
    const-wide/16 v12, 0x3e8

    mul-long v10, v10, v12

    :try_start_12e
    invoke-static {v10, v11}, Ljava/lang/Thread;->sleep(J)V
    :try_end_131
    .catch Ljava/lang/InterruptedException; {:try_start_12e .. :try_end_131} :catch_132
    .catch Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError; {:try_start_12e .. :try_end_131} :catch_28d
    .catch Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError; {:try_start_12e .. :try_end_131} :catch_289
    .catch Ljava/io/IOException; {:try_start_12e .. :try_end_131} :catch_285
    .catchall {:try_start_12e .. :try_end_131} :catchall_281

    .line 171
    goto :goto_133

    .line 170
    :catch_132
    move-exception v0

    .line 230
    :goto_133
    if-eqz v9, :cond_4c

    .line 232
    :try_start_135
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_138
    .catchall {:try_start_135 .. :try_end_138} :catchall_13a

    .line 234
    :goto_138
    goto/16 :goto_4c

    .line 233
    :catchall_13a
    move-exception v0

    goto :goto_138

    .line 152
    :cond_13c
    :try_start_13c
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Hardcover rate limit reached. Try again later."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_144
    .catch Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError; {:try_start_13c .. :try_end_144} :catch_28d
    .catch Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError; {:try_start_13c .. :try_end_144} :catch_289
    .catch Ljava/io/IOException; {:try_start_13c .. :try_end_144} :catch_285
    .catchall {:try_start_13c .. :try_end_144} :catchall_281

    .line 174
    :cond_144
    const/16 v1, 0x191

    const-string v2, "Your Hardcover API key is not valid."

    if-eq v10, v1, :cond_273

    const/16 v1, 0x193

    if-eq v10, v1, :cond_273

    .line 177
    nop

    .line 179
    :try_start_14f
    new-instance v1, Lorg/json/JSONObject;

    if-nez v11, :cond_154

    move-object v11, v4

    :cond_154
    invoke-direct {v1, v11}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_157
    .catchall {:try_start_14f .. :try_end_157} :catchall_159

    .line 181
    move-object v8, v1

    goto :goto_15a

    .line 180
    :catchall_159
    move-exception v0

    .line 182
    :goto_15a
    const-string v1, "Hardcover returned HTTP "

    const/16 v5, 0x12c

    const/16 v7, 0xc8

    if-nez v8, :cond_186

    .line 183
    if-lt v10, v7, :cond_16f

    if-lt v10, v5, :cond_167

    goto :goto_16f

    .line 186
    :cond_167
    :try_start_167
    new-instance v1, Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError;

    const-string v2, "Unexpected Hardcover response."

    invoke-direct {v1, v2}, Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError;-><init>(Ljava/lang/String;)V

    throw v1

    .line 184
    :cond_16f
    :goto_16f
    new-instance v2, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 188
    :cond_186
    const-string v11, "errors"

    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11
    :try_end_18c
    .catch Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError; {:try_start_167 .. :try_end_18c} :catch_28d
    .catch Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError; {:try_start_167 .. :try_end_18c} :catch_289
    .catch Ljava/io/IOException; {:try_start_167 .. :try_end_18c} :catch_285
    .catchall {:try_start_167 .. :try_end_18c} :catchall_281

    .line 189
    const-string v12, "token"

    if-eqz v11, :cond_1f9

    :try_start_190
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-lez v13, :cond_1f9

    .line 190
    invoke-virtual {v11, v6}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v1

    .line 191
    const-string v2, "Hardcover error"

    .line 192
    instance-of v5, v1, Lorg/json/JSONObject;

    if-eqz v5, :cond_1eb

    .line 193
    check-cast v1, Lorg/json/JSONObject;

    .line 194
    const-string v5, "message"

    invoke-virtual {v1, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 195
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_1af

    move-object v2, v5

    .line 196
    :cond_1af
    const-string v6, "extensions"

    invoke-virtual {v1, v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 197
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    const-string v6, "jwt"

    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1e3

    .line 198
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1e3

    .line 199
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    const-string v5, "unauthorized"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1e3

    .line 200
    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v4, "invalid-jwt"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1f2

    .line 201
    :cond_1e3
    new-instance v1, Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError;

    const-string v2, "Your Hardcover API key is not valid or has expired."

    invoke-direct {v1, v2}, Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError;-><init>(Ljava/lang/String;)V

    throw v1

    .line 203
    :cond_1eb
    if-eqz v1, :cond_1f2

    .line 204
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1f3

    .line 203
    :cond_1f2
    nop

    .line 206
    :goto_1f3
    new-instance v1, Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError;

    invoke-direct {v1, v2}, Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError;-><init>(Ljava/lang/String;)V

    throw v1

    .line 208
    :cond_1f9
    if-lt v10, v7, :cond_217

    if-lt v10, v5, :cond_1fe

    goto :goto_217

    .line 217
    :cond_1fe
    const-string v1, "data"

    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_204
    .catch Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError; {:try_start_190 .. :try_end_204} :catch_28d
    .catch Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError; {:try_start_190 .. :try_end_204} :catch_289
    .catch Ljava/io/IOException; {:try_start_190 .. :try_end_204} :catch_285
    .catchall {:try_start_190 .. :try_end_204} :catchall_281

    .line 218
    if-eqz v1, :cond_20f

    .line 219
    nop

    .line 230
    if-eqz v9, :cond_20e

    .line 232
    :try_start_209
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_20c
    .catchall {:try_start_209 .. :try_end_20c} :catchall_20d

    .line 234
    goto :goto_20e

    .line 233
    :catchall_20d
    move-exception v0

    .line 219
    :cond_20e
    :goto_20e
    return-object v1

    .line 218
    :cond_20f
    :try_start_20f
    new-instance v1, Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError;

    const-string v2, "Hardcover returned no data."

    invoke-direct {v1, v2}, Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError;-><init>(Ljava/lang/String;)V

    throw v1

    .line 209
    :cond_217
    :goto_217
    const-string v5, "error_description"

    const-string v6, "error"

    invoke-virtual {v8, v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 210
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    const-string v7, "authorization"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_26d

    .line 211
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_26d

    .line 214
    new-instance v2, Ljava/io/IOException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 215
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_261

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ": "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_261
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 212
    :cond_26d
    new-instance v1, Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError;

    invoke-direct {v1, v2}, Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError;-><init>(Ljava/lang/String;)V

    throw v1

    .line 175
    :cond_273
    new-instance v1, Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError;

    invoke-direct {v1, v2}, Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_279
    .catch Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError; {:try_start_20f .. :try_end_279} :catch_28d
    .catch Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError; {:try_start_20f .. :try_end_279} :catch_289
    .catch Ljava/io/IOException; {:try_start_20f .. :try_end_279} :catch_285
    .catchall {:try_start_20f .. :try_end_279} :catchall_281

    .line 142
    :catchall_279
    move-exception v0

    move-object v1, v0

    .line 143
    :try_start_27b
    invoke-virtual {v10}, Ljava/io/OutputStream;->close()V
    :try_end_27e
    .catchall {:try_start_27b .. :try_end_27e} :catchall_27f

    .line 145
    goto :goto_280

    .line 144
    :catchall_27f
    move-exception v0

    .line 146
    :goto_280
    :try_start_280
    throw v1
    :try_end_281
    .catch Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError; {:try_start_280 .. :try_end_281} :catch_28d
    .catch Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError; {:try_start_280 .. :try_end_281} :catch_289
    .catch Ljava/io/IOException; {:try_start_280 .. :try_end_281} :catch_285
    .catchall {:try_start_280 .. :try_end_281} :catchall_281

    .line 226
    :catchall_281
    move-exception v0

    move-object v1, v0

    move-object v8, v9

    goto :goto_293

    .line 224
    :catch_285
    move-exception v0

    move-object v1, v0

    move-object v8, v9

    goto :goto_2bb

    .line 222
    :catch_289
    move-exception v0

    move-object v1, v0

    move-object v8, v9

    goto :goto_2be

    .line 220
    :catch_28d
    move-exception v0

    move-object v1, v0

    move-object v8, v9

    goto :goto_2c1

    .line 226
    :catchall_291
    move-exception v0

    move-object v1, v0

    .line 227
    :goto_293
    :try_start_293
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_29e

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2a2

    :cond_29e
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    .line 228
    :goto_2a2
    new-instance v2, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 224
    :catch_2b9
    move-exception v0

    move-object v1, v0

    .line 225
    :goto_2bb
    throw v1

    .line 222
    :catch_2bc
    move-exception v0

    move-object v1, v0

    .line 223
    :goto_2be
    throw v1

    .line 220
    :catch_2bf
    move-exception v0

    move-object v1, v0

    .line 221
    :goto_2c1
    throw v1
    :try_end_2c2
    .catchall {:try_start_293 .. :try_end_2c2} :catchall_2c2

    .line 230
    :catchall_2c2
    move-exception v0

    move-object v1, v0

    if-eqz v8, :cond_2cb

    .line 232
    :try_start_2c6
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2c9
    .catchall {:try_start_2c6 .. :try_end_2c9} :catchall_2ca

    .line 234
    goto :goto_2cb

    .line 233
    :catchall_2ca
    move-exception v0

    .line 236
    :cond_2cb
    :goto_2cb
    throw v1

    .line 116
    :catchall_2cc
    move-exception v0

    move-object v1, v0

    .line 117
    new-instance v2, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 108
    :cond_2e5
    new-instance v1, Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError;

    const-string v2, "Not signed in."

    invoke-direct {v1, v2}, Lde/telekom/epub/ui/hardcover/HardcoverClient$AuthError;-><init>(Ljava/lang/String;)V

    goto :goto_2ee

    :goto_2ed
    throw v1

    :goto_2ee
    goto :goto_2ed
.end method

.method private static readStream(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 241
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 242
    :cond_5
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 243
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 246
    :cond_e
    :try_start_e
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_20

    .line 247
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 248
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2
    :try_end_1c
    .catchall {:try_start_e .. :try_end_1c} :catchall_32

    const/high16 v3, 0x400000

    if-le v2, v3, :cond_e

    .line 252
    :cond_20
    :try_start_20
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_23
    .catchall {:try_start_20 .. :try_end_23} :catchall_24

    .line 254
    goto :goto_26

    .line 253
    :catchall_24
    move-exception p0

    .line 255
    nop

    .line 256
    :goto_26
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p0

    .line 251
    :catchall_32
    move-exception v0

    .line 252
    :try_start_33
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_36
    .catchall {:try_start_33 .. :try_end_36} :catchall_37

    .line 254
    goto :goto_38

    .line 253
    :catchall_37
    move-exception p0

    .line 255
    :goto_38
    goto :goto_3a

    :goto_39
    throw v0

    :goto_3a
    goto :goto_39
.end method

.method static searchBooks(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 273
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 274
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    if-nez p1, :cond_f

    move-object p1, v2

    :cond_f
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-nez p2, :cond_1c

    move-object p2, v2

    :cond_1c
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 275
    const-string p2, "query"

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 276
    const-string p1, "page"

    const/4 p2, 0x1

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 277
    const-string p1, "query ($query: String!, $page: Int!) { search(query: $query, per_page: 10, page: $page, query_type: \"Book\") { ids } }"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/hardcover/HardcoverClient;->query(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    .line 280
    const-string p2, "search"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 281
    const-string p2, "ids"

    if-nez p1, :cond_45

    const/4 p1, 0x0

    goto :goto_49

    :cond_45
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 282
    :goto_49
    if-eqz p1, :cond_a6

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_52

    goto :goto_a6

    .line 283
    :cond_52
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 284
    const/4 v1, 0x0

    :goto_58
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_7e

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/16 v3, 0xa

    if-ge v2, v3, :cond_7e

    .line 286
    :try_start_66
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 287
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;
    :try_end_79
    .catchall {:try_start_66 .. :try_end_79} :catchall_7a

    .line 289
    goto :goto_7b

    .line 288
    :catchall_7a
    move-exception v2

    .line 284
    :goto_7b
    add-int/lit8 v1, v1, 0x1

    goto :goto_58

    .line 291
    :cond_7e
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-nez p1, :cond_8a

    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    return-object p0

    .line 292
    :cond_8a
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 293
    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 294
    const-string p2, "query ($ids: [Int!]!) { books(where: { id: { _in: $ids } }) { id title pages release_year } }"

    invoke-static {p0, p2, p1}, Lde/telekom/epub/ui/hardcover/HardcoverClient;->query(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    .line 297
    const-string p1, "books"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 298
    if-nez p0, :cond_a5

    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    :cond_a5
    return-object p0

    .line 282
    :cond_a6
    :goto_a6
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    return-object p0
.end method

.method static updateRead(Ljava/lang/String;IIILjava/lang/String;)Lorg/json/JSONObject;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 355
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 356
    const-string v1, "id"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 357
    const-string p1, "pages"

    invoke-virtual {v0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 358
    if-lez p2, :cond_16

    const-string p1, "editionId"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 359
    :cond_16
    if-eqz p4, :cond_23

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_23

    const-string p1, "startedAt"

    invoke-virtual {v0, p1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 360
    :cond_23
    const-string p1, "mutation ($id: Int!, $pages: Int, $editionId: Int, $startedAt: date) { update_user_book_read(id: $id, object: { progress_pages: $pages, edition_id: $editionId, started_at: $startedAt }) { error user_book_read { id started_at finished_at edition_id progress_pages } } }"

    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/hardcover/HardcoverClient;->query(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    .line 363
    const-string p1, "update_user_book_read"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 364
    if-eqz p0, :cond_55

    .line 365
    const-string p1, "error"

    const-string p2, ""

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 366
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_4e

    const-string p2, "null"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_48

    goto :goto_4e

    :cond_48
    new-instance p0, Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError;-><init>(Ljava/lang/String;)V

    throw p0

    .line 367
    :cond_4e
    :goto_4e
    const-string p1, "user_book_read"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 364
    :cond_55
    new-instance p0, Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError;

    const-string p1, "Hardcover did not return the reading progress."

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static upsertUserBook(Ljava/lang/String;IIII)Lorg/json/JSONObject;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 317
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 318
    const-string v1, "book_id"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 319
    const-string p1, "status_id"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 320
    if-lez p3, :cond_12

    goto :goto_13

    :cond_12
    const/4 p3, 0x1

    :goto_13
    const-string p1, "privacy_setting_id"

    invoke-virtual {v0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 321
    if-lez p4, :cond_1f

    const-string p1, "edition_id"

    invoke-virtual {v0, p1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 322
    :cond_1f
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 323
    const-string p2, "object"

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 324
    const-string p2, "mutation ($object: UserBookCreateInput!) { insert_user_book(object: $object) { error user_book { id book_id status_id edition_id privacy_setting_id user_book_reads(order_by: { id: asc }) { id started_at finished_at progress_pages edition_id } } } }"

    invoke-static {p0, p2, p1}, Lde/telekom/epub/ui/hardcover/HardcoverClient;->query(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    .line 327
    const-string p1, "insert_user_book"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 328
    if-eqz p0, :cond_5b

    .line 329
    const-string p1, "error"

    const-string p2, ""

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 330
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_54

    const-string p2, "null"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4e

    goto :goto_54

    :cond_4e
    new-instance p0, Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError;-><init>(Ljava/lang/String;)V

    throw p0

    .line 331
    :cond_54
    :goto_54
    const-string p1, "user_book"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    .line 328
    :cond_5b
    new-instance p0, Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError;

    const-string p1, "Hardcover did not return the book state."

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/hardcover/HardcoverClient$ApiError;-><init>(Ljava/lang/String;)V

    throw p0
.end method
