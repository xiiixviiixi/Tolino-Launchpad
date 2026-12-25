.class final Lde/telekom/epub/ui/manga/AniListSync;
.super Ljava/lang/Object;
.source "AniListSync.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/manga/AniListSync$Callback;
    }
.end annotation


# static fields
.field static final COVER_ERROR:I = 0x2

.field static final COVER_NO_MATCH:I = 0x1

.field static final COVER_OK:I = 0x0

.field private static final FLUSH_LOCK:Ljava/lang/Object;

.field private static final IN_FLIGHT:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "TOLINO_ANILIST"

.field private static final WORKER:Ljava/util/concurrent/ExecutorService;

.field private static flushing:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 32
    new-instance v0, Lde/telekom/epub/ui/manga/AniListSync$1;

    invoke-direct {v0}, Lde/telekom/epub/ui/manga/AniListSync$1;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/manga/AniListSync;->WORKER:Ljava/util/concurrent/ExecutorService;

    .line 41
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/manga/AniListSync;->IN_FLIGHT:Ljava/util/HashSet;

    .line 42
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/manga/AniListSync;->FLUSH_LOCK:Ljava/lang/Object;

    .line 43
    const/4 v0, 0x0

    sput-boolean v0, Lde/telekom/epub/ui/manga/AniListSync;->flushing:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Z)Z
    .registers 4

    .line 21
    invoke-static {p0, p1, p2, p3}, Lde/telekom/epub/ui/manga/AniListSync;->fetchMetadataBlocking(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static synthetic access$100()Ljava/util/HashSet;
    .registers 1

    .line 21
    sget-object v0, Lde/telekom/epub/ui/manga/AniListSync;->IN_FLIGHT:Ljava/util/HashSet;

    return-object v0
.end method

.method static synthetic access$200(Landroid/content/Context;)V
    .registers 1

    .line 21
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListSync;->flushQueueBlocking(Landroid/content/Context;)V

    return-void
.end method

.method private static chapterProgressFor(Ljava/io/File;Ljava/io/File;)I
    .registers 9

    .line 207
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 208
    :cond_4
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    .line 210
    :try_start_8
    invoke-static {p1}, Lde/telekom/epub/ui/manga/AniListStore;->chapterNumsFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    .line 211
    if-eqz v1, :cond_30

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_30

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_30

    .line 212
    invoke-static {v1}, Lde/telekom/epub/ui/manga/AniListStore;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 213
    if-eqz v1, :cond_30

    .line 214
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 215
    invoke-virtual {v2, p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1
    :try_end_2d
    .catchall {:try_start_8 .. :try_end_2d} :catchall_31

    .line 216
    if-lez v1, :cond_30

    return v1

    .line 220
    :cond_30
    goto :goto_32

    .line 219
    :catchall_31
    move-exception v1

    .line 221
    :goto_32
    nop

    .line 222
    const/16 v1, 0x2e

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 223
    if-lez v1, :cond_40

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_41

    :cond_40
    move-object v1, p0

    .line 224
    :goto_41
    invoke-static {v1}, Lde/telekom/epub/ui/manga/AniListSync;->parseFirstNumber(Ljava/lang/String;)D

    move-result-wide v1

    .line 225
    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_5c

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    cmpl-double v3, v1, v5

    if-ltz v3, :cond_5c

    .line 226
    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide p0

    double-to-int p0, p0

    invoke-static {v4, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    .line 229
    :cond_5c
    if-nez p1, :cond_60

    const/4 p1, 0x0

    goto :goto_64

    :cond_60
    :try_start_60
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    .line 230
    :goto_64
    if-eqz p1, :cond_b0

    .line 231
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 232
    const/4 v2, 0x0

    :goto_6c
    array-length v3, p1

    if-ge v2, v3, :cond_8b

    .line 233
    aget-object v3, p1, v2

    .line 234
    if-eqz v3, :cond_88

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "."

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_88

    invoke-static {v3}, Lde/telekom/epub/ui/manga/MangaStore;->isSupported(Ljava/io/File;)Z

    move-result v5

    if-eqz v5, :cond_88

    .line 235
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 232
    :cond_88
    add-int/lit8 v2, v2, 0x1

    goto :goto_6c

    .line 238
    :cond_8b
    new-array p1, v0, [Ljava/io/File;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/io/File;

    .line 239
    new-instance v1, Lde/telekom/epub/ui/manga/AniListSync$3;

    invoke-direct {v1}, Lde/telekom/epub/ui/manga/AniListSync$3;-><init>()V

    invoke-static {p1, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 245
    nop

    :goto_9c
    array-length v1, p1

    if-ge v0, v1, :cond_b0

    .line 246
    aget-object v1, p1, v0

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_a9
    .catchall {:try_start_60 .. :try_end_a9} :catchall_b1

    if-eqz v1, :cond_ad

    add-int/2addr v0, v4

    return v0

    .line 245
    :cond_ad
    add-int/lit8 v0, v0, 0x1

    goto :goto_9c

    .line 250
    :cond_b0
    goto :goto_b2

    .line 249
    :catchall_b1
    move-exception p0

    .line 251
    :goto_b2
    return v4
.end method

.method private static copy(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 3

    .line 385
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    return-object v0

    .line 386
    :catchall_a
    move-exception v0

    .line 387
    return-object p0
.end method

.method static downloadAniListCoverBlocking(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)I
    .registers 7

    .line 173
    const/4 p0, 0x2

    if-eqz p1, :cond_a3

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_a3

    if-eqz p2, :cond_a3

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_17

    goto/16 :goto_a3

    .line 176
    :cond_17
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 177
    invoke-static {p1}, Lde/telekom/epub/ui/manga/AniListStore;->readMetadata(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v0

    .line 178
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListStore;->coverUrl(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    .line 179
    const/4 v2, 0x1

    const-string v3, "TOLINO_ANILIST"

    if-eqz v0, :cond_2e

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_57

    .line 182
    :cond_2e
    :try_start_2e
    invoke-static {p2}, Lde/telekom/epub/ui/manga/AniListClient;->searchMeta(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_32
    .catch Lde/telekom/epub/ui/manga/AniListClient$AniListException; {:try_start_2e .. :try_end_32} :catch_7d

    .line 187
    nop

    .line 188
    if-nez v0, :cond_4c

    .line 189
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "no AniList match for cover "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    return v2

    .line 192
    :cond_4c
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/AniListStore;->writeMetadata(Ljava/io/File;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    .line 193
    if-nez v0, :cond_53

    return p0

    .line 194
    :cond_53
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListStore;->coverUrl(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    .line 196
    :cond_57
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_5e

    return v2

    .line 197
    :cond_5e
    invoke-static {p1, p2, v1}, Lde/telekom/epub/ui/manga/MangaStore;->saveAniListCover(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    .line 198
    if-nez p1, :cond_65

    return p0

    .line 199
    :cond_65
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "AniList cover menu saved for "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    const/4 p0, 0x0

    return p0

    .line 183
    :catch_7d
    move-exception p1

    .line 184
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AniList cover lookup failed for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ": "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 185
    invoke-virtual {p1}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 184
    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    return p0

    .line 174
    :cond_a3
    :goto_a3
    return p0
.end method

.method private static enqueue(Lorg/json/JSONObject;)V
    .registers 18

    .line 327
    move-object/from16 v0, p0

    const-string v1, "series"

    const-string v2, "title"

    const-string v3, ""

    const-string v4, "timestamp"

    if-nez v0, :cond_d

    return-void

    .line 328
    :cond_d
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->readQueue()Lorg/json/JSONArray;

    move-result-object v5

    .line 329
    const-string v6, "mediaId"

    const/4 v7, 0x0

    invoke-virtual {v0, v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    .line 330
    const-string v9, "progress"

    invoke-virtual {v0, v9, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    .line 331
    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/manga/AniListSync;->sameKey(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v11

    .line 332
    const/4 v12, 0x0

    :goto_23
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v12, v13, :cond_bb

    .line 333
    invoke-virtual {v5, v12}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    .line 334
    if-nez v13, :cond_30

    goto :goto_54

    .line 335
    :cond_30
    invoke-virtual {v13, v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v14

    .line 336
    nop

    .line 337
    if-lez v8, :cond_3b

    if-ne v14, v8, :cond_3b

    .line 338
    const/4 v15, 0x1

    goto :goto_52

    .line 339
    :cond_3b
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v16

    if-lez v16, :cond_51

    invoke-static {v13}, Lde/telekom/epub/ui/manga/AniListSync;->sameKey(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_51

    if-eqz v8, :cond_4f

    if-nez v14, :cond_51

    .line 341
    :cond_4f
    const/4 v15, 0x1

    goto :goto_52

    .line 343
    :cond_51
    const/4 v15, 0x0

    :goto_52
    if-nez v15, :cond_57

    .line 332
    :goto_54
    add-int/lit8 v12, v12, 0x1

    goto :goto_23

    .line 344
    :cond_57
    invoke-virtual {v13, v9, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    .line 345
    if-le v10, v9, :cond_96

    .line 346
    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/manga/AniListSync;->copy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v4

    .line 348
    :try_start_61
    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-gtz v0, :cond_6c

    if-lez v14, :cond_6c

    .line 349
    invoke-virtual {v4, v6, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 351
    :cond_6c
    invoke-virtual {v4, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_7d

    .line 352
    invoke-virtual {v13, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 354
    :cond_7d
    invoke-virtual {v4, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_8e

    .line 355
    invoke-virtual {v13, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_8e
    .catchall {:try_start_61 .. :try_end_8e} :catchall_8f

    .line 358
    :cond_8e
    goto :goto_90

    .line 357
    :catchall_8f
    move-exception v0

    .line 360
    :goto_90
    :try_start_90
    invoke-virtual {v5, v12, v4}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;
    :try_end_93
    .catchall {:try_start_90 .. :try_end_93} :catchall_94

    .line 362
    goto :goto_95

    .line 361
    :catchall_94
    move-exception v0

    .line 363
    :goto_95
    goto :goto_b7

    .line 365
    :cond_96
    const-wide/16 v1, 0x0

    :try_start_98
    invoke-virtual {v13, v4, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    .line 366
    invoke-virtual {v0, v4, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v15

    cmp-long v3, v15, v9

    if-lez v3, :cond_ab

    .line 367
    invoke-virtual {v0, v4, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    .line 366
    invoke-virtual {v13, v4, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 368
    :cond_ab
    if-gtz v14, :cond_b2

    if-lez v8, :cond_b2

    invoke-virtual {v13, v6, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 369
    :cond_b2
    invoke-virtual {v5, v12, v13}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;
    :try_end_b5
    .catchall {:try_start_98 .. :try_end_b5} :catchall_b6

    .line 371
    goto :goto_b7

    .line 370
    :catchall_b6
    move-exception v0

    .line 373
    :goto_b7
    invoke-static {v5}, Lde/telekom/epub/ui/manga/AniListStore;->writeQueue(Lorg/json/JSONArray;)Z

    .line 374
    return-void

    .line 377
    :cond_bb
    :try_start_bb
    invoke-virtual {v5, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_be
    .catchall {:try_start_bb .. :try_end_be} :catchall_bf

    .line 379
    goto :goto_c0

    .line 378
    :catchall_bf
    move-exception v0

    .line 380
    :goto_c0
    invoke-static {v5}, Lde/telekom/epub/ui/manga/AniListStore;->writeQueue(Lorg/json/JSONArray;)Z

    .line 381
    return-void
.end method

.method private static fetchMetadataAsync(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;ZLde/telekom/epub/ui/manga/AniListSync$Callback;)V
    .registers 14

    .line 90
    const/4 v0, 0x0

    if-eqz p1, :cond_56

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_56

    if-eqz p2, :cond_56

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_16

    goto :goto_56

    .line 94
    :cond_16
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "meta:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 95
    sget-object v1, Lde/telekom/epub/ui/manga/AniListSync;->IN_FLIGHT:Ljava/util/HashSet;

    monitor-enter v1

    .line 96
    :try_start_30
    invoke-virtual {v1, v7}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3d

    .line 97
    if-eqz p4, :cond_3b

    invoke-interface {p4, v0}, Lde/telekom/epub/ui/manga/AniListSync$Callback;->onDone(Z)V

    .line 98
    :cond_3b
    monitor-exit v1

    return-void

    .line 100
    :cond_3d
    invoke-virtual {v1, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 101
    monitor-exit v1
    :try_end_41
    .catchall {:try_start_30 .. :try_end_41} :catchall_53

    .line 102
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 103
    new-instance p2, Lde/telekom/epub/ui/manga/AniListSync$2;

    move-object v2, p2

    move-object v3, p0

    move-object v4, p1

    move v6, p3

    move-object v8, p4

    invoke-direct/range {v2 .. v8}, Lde/telekom/epub/ui/manga/AniListSync$2;-><init>(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;ZLjava/lang/String;Lde/telekom/epub/ui/manga/AniListSync$Callback;)V

    invoke-static {p2}, Lde/telekom/epub/ui/manga/AniListSync;->run(Ljava/lang/Runnable;)V

    .line 125
    return-void

    .line 101
    :catchall_53
    move-exception p0

    :try_start_54
    monitor-exit v1
    :try_end_55
    .catchall {:try_start_54 .. :try_end_55} :catchall_53

    throw p0

    .line 91
    :cond_56
    :goto_56
    if-eqz p4, :cond_5b

    invoke-interface {p4, v0}, Lde/telekom/epub/ui/manga/AniListSync$Callback;->onDone(Z)V

    .line 92
    :cond_5b
    return-void
.end method

.method private static fetchMetadataBlocking(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Z)Z
    .registers 7

    .line 129
    const-string p0, "TOLINO_ANILIST"

    const/4 v0, 0x0

    if-eqz p1, :cond_96

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_d

    goto/16 :goto_96

    .line 130
    :cond_d
    nop

    .line 131
    invoke-static {p1}, Lde/telekom/epub/ui/manga/AniListStore;->readMetadata(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v1

    .line 132
    const/4 v2, 0x1

    if-eqz v1, :cond_17

    if-eqz p3, :cond_67

    .line 135
    :cond_17
    :try_start_17
    invoke-static {p2}, Lde/telekom/epub/ui/manga/AniListClient;->searchMeta(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_1b
    .catch Lde/telekom/epub/ui/manga/AniListClient$AniListException; {:try_start_17 .. :try_end_1b} :catch_70

    .line 139
    nop

    .line 140
    if-nez v1, :cond_35

    .line 141
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "no AniList match for "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    return v0

    .line 144
    :cond_35
    invoke-static {p1, v1}, Lde/telekom/epub/ui/manga/AniListStore;->writeMetadata(Ljava/io/File;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    .line 145
    if-nez v1, :cond_3c

    return v0

    .line 146
    :cond_3c
    nop

    .line 147
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p3, :cond_47

    const-string p3, "metadata refreshed for "

    goto :goto_49

    :cond_47
    const-string p3, "metadata saved for "

    :goto_49
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " id="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 148
    invoke-static {v1}, Lde/telekom/epub/ui/manga/AniListStore;->mediaId(Lorg/json/JSONObject;)I

    move-result v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 147
    invoke-static {p0, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 150
    :cond_67
    invoke-static {p1, p2, v1}, Lde/telekom/epub/ui/manga/AniListSync;->saveAutoAniListCover(Ljava/io/File;Ljava/lang/String;Lorg/json/JSONObject;)Z

    move-result p0

    if-eqz p0, :cond_6e

    goto :goto_6f

    :cond_6e
    move v2, v0

    .line 151
    :goto_6f
    return v2

    .line 136
    :catch_70
    move-exception p1

    .line 137
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "metadata query failed for "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ": "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    return v0

    .line 129
    :cond_96
    :goto_96
    return v0
.end method

.method static fetchMetadataIfMissingAsync(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V
    .registers 4

    .line 73
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lde/telekom/epub/ui/manga/AniListSync;->fetchMetadataIfMissingAsync(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Lde/telekom/epub/ui/manga/AniListSync$Callback;)V

    .line 74
    return-void
.end method

.method static fetchMetadataIfMissingAsync(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Lde/telekom/epub/ui/manga/AniListSync$Callback;)V
    .registers 5

    .line 78
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, p3}, Lde/telekom/epub/ui/manga/AniListSync;->fetchMetadataAsync(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;ZLde/telekom/epub/ui/manga/AniListSync$Callback;)V

    .line 79
    return-void
.end method

.method static flushQueueAsync(Landroid/content/Context;)V
    .registers 2

    .line 431
    if-nez p0, :cond_3

    return-void

    .line 432
    :cond_3
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListSync;->isWifiConnected(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    .line 433
    :cond_a
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 434
    new-instance v0, Lde/telekom/epub/ui/manga/AniListSync$4;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/manga/AniListSync$4;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListSync;->run(Ljava/lang/Runnable;)V

    .line 440
    return-void
.end method

.method private static flushQueueBlocking(Landroid/content/Context;)V
    .registers 15

    .line 443
    sget-object v0, Lde/telekom/epub/ui/manga/AniListSync;->FLUSH_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 444
    :try_start_3
    sget-boolean v1, Lde/telekom/epub/ui/manga/AniListSync;->flushing:Z

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    .line 445
    :cond_9
    const/4 v1, 0x1

    sput-boolean v1, Lde/telekom/epub/ui/manga/AniListSync;->flushing:Z

    .line 446
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_307

    .line 448
    const/4 v2, 0x0

    :try_start_e
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->init(Landroid/content/Context;)V

    .line 449
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->readQueue()Lorg/json/JSONArray;

    move-result-object p0

    .line 450
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3
    :try_end_19
    .catchall {:try_start_e .. :try_end_19} :catchall_2d8

    if-nez v3, :cond_23

    .line 586
    monitor-enter v0

    .line 587
    :try_start_1c
    sput-boolean v2, Lde/telekom/epub/ui/manga/AniListSync;->flushing:Z

    .line 588
    monitor-exit v0

    .line 450
    return-void

    .line 588
    :catchall_20
    move-exception p0

    monitor-exit v0
    :try_end_22
    .catchall {:try_start_1c .. :try_end_22} :catchall_20

    throw p0

    .line 451
    :cond_23
    :try_start_23
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->readToken()Ljava/lang/String;

    move-result-object v3

    .line 452
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_3c

    .line 453
    const-string p0, "TOLINO_ANILIST"

    const-string v1, "progress queue waiting for AniList token"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_34
    .catchall {:try_start_23 .. :try_end_34} :catchall_2d8

    .line 586
    monitor-enter v0

    .line 587
    :try_start_35
    sput-boolean v2, Lde/telekom/epub/ui/manga/AniListSync;->flushing:Z

    .line 588
    monitor-exit v0

    .line 454
    return-void

    .line 588
    :catchall_39
    move-exception p0

    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_35 .. :try_end_3b} :catchall_39

    throw p0

    .line 456
    :cond_3c
    const/4 v0, 0x0

    .line 457
    :goto_3d
    :try_start_3d
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v0, v4, :cond_2ce

    .line 458
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 459
    if-nez v4, :cond_51

    .line 460
    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/AniListSync;->removeAt(Lorg/json/JSONArray;I)Lorg/json/JSONArray;

    move-result-object p0

    .line 461
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->writeQueue(Lorg/json/JSONArray;)Z

    .line 462
    goto :goto_3d

    .line 464
    :cond_51
    const-string v5, "mediaId"

    invoke-virtual {v4, v5, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 465
    const-string v6, "progress"

    invoke-virtual {v4, v6, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    invoke-static {v2, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 466
    if-gtz v6, :cond_6b

    .line 467
    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/AniListSync;->removeAt(Lorg/json/JSONArray;I)Lorg/json/JSONArray;

    move-result-object p0

    .line 468
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->writeQueue(Lorg/json/JSONArray;)Z

    .line 469
    goto :goto_3d

    .line 471
    :cond_6b
    nop

    .line 472
    const-string v7, "series"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_77

    const-string v7, ""

    goto :goto_7f

    :cond_77
    const-string v7, "series"

    const-string v8, ""

    invoke-virtual {v4, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 473
    :goto_7f
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    const/4 v9, 0x0

    if-lez v8, :cond_8c

    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_8d

    :cond_8c
    move-object v8, v9

    .line 474
    :goto_8d
    const-string v7, "title"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_98

    const-string v7, ""

    goto :goto_a0

    :cond_98
    const-string v7, "title"

    const-string v10, ""

    invoke-virtual {v4, v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 475
    :goto_a0
    if-eqz v8, :cond_a6

    invoke-static {v8}, Lde/telekom/epub/ui/manga/AniListStore;->readMetadata(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v9

    .line 476
    :cond_a6
    if-eqz v9, :cond_b8

    .line 477
    if-gtz v5, :cond_ae

    invoke-static {v9}, Lde/telekom/epub/ui/manga/AniListStore;->mediaId(Lorg/json/JSONObject;)I

    move-result v5

    .line 478
    :cond_ae
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_b8

    invoke-static {v9}, Lde/telekom/epub/ui/manga/AniListStore;->displayTitle(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v7

    .line 480
    :cond_b8
    const/4 v10, 0x3

    const/4 v11, 0x2

    if-gtz v5, :cond_16c

    .line 481
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v5
    :try_end_c0
    .catchall {:try_start_3d .. :try_end_c0} :catchall_2d8

    if-nez v5, :cond_c6

    .line 482
    add-int/lit8 v0, v0, 0x1

    .line 483
    goto/16 :goto_3d

    .line 487
    :cond_c6
    :try_start_c6
    invoke-static {v7}, Lde/telekom/epub/ui/manga/AniListClient;->searchMeta(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5
    :try_end_ca
    .catch Lde/telekom/epub/ui/manga/AniListClient$AniListException; {:try_start_c6 .. :try_end_ca} :catch_118
    .catchall {:try_start_c6 .. :try_end_ca} :catchall_2d8

    .line 497
    nop

    .line 498
    if-nez v5, :cond_ee

    .line 499
    :try_start_cd
    const-string v4, "TOLINO_ANILIST"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "dropping queue entry, no AniList match for "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 500
    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/AniListSync;->removeAt(Lorg/json/JSONArray;I)Lorg/json/JSONArray;

    move-result-object p0

    .line 501
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->writeQueue(Lorg/json/JSONArray;)Z

    .line 502
    goto/16 :goto_3d

    .line 504
    :cond_ee
    const-string v12, "id"

    invoke-virtual {v5, v12, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    .line 505
    if-gtz v12, :cond_ff

    .line 506
    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/AniListSync;->removeAt(Lorg/json/JSONArray;I)Lorg/json/JSONArray;

    move-result-object p0

    .line 507
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->writeQueue(Lorg/json/JSONArray;)Z

    .line 508
    goto/16 :goto_3d

    .line 510
    :cond_ff
    if-eqz v8, :cond_10f

    invoke-virtual {v8}, Ljava/io/File;->isDirectory()Z

    move-result v13

    if-eqz v13, :cond_10f

    .line 511
    invoke-static {v8, v5}, Lde/telekom/epub/ui/manga/AniListStore;->writeMetadata(Ljava/io/File;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v5

    .line 512
    invoke-static {v8, v7, v5}, Lde/telekom/epub/ui/manga/AniListSync;->saveAutoAniListCover(Ljava/io/File;Ljava/lang/String;Lorg/json/JSONObject;)Z
    :try_end_10e
    .catchall {:try_start_cd .. :try_end_10e} :catchall_2d8

    move-object v9, v5

    .line 515
    :cond_10f
    :try_start_10f
    const-string v5, "mediaId"

    invoke-virtual {v4, v5, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_114
    .catchall {:try_start_10f .. :try_end_114} :catchall_115

    .line 517
    goto :goto_116

    .line 516
    :catchall_115
    move-exception v5

    .line 519
    :goto_116
    move v5, v12

    goto :goto_16c

    .line 488
    :catch_118
    move-exception p0

    .line 489
    :try_start_119
    iget v0, p0, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->kind:I

    if-eq v0, v1, :cond_14e

    iget v0, p0, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->kind:I

    if-eq v0, v10, :cond_14e

    iget v0, p0, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->kind:I

    if-ne v0, v11, :cond_126

    goto :goto_14e

    .line 495
    :cond_126
    const-string v0, "TOLINO_ANILIST"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "queue metadata error for "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ": "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 496
    goto/16 :goto_2ce

    .line 492
    :cond_14e
    :goto_14e
    const-string v0, "TOLINO_ANILIST"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "queue paused: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 493
    goto/16 :goto_2ce

    .line 519
    :cond_16c
    :goto_16c
    invoke-static {v9, v6}, Lde/telekom/epub/ui/manga/AniListSync;->statusFor(Lorg/json/JSONObject;I)Ljava/lang/String;

    move-result-object v12
    :try_end_170
    .catchall {:try_start_119 .. :try_end_170} :catchall_2d8

    .line 521
    :try_start_170
    const-string v13, "status"

    invoke-virtual {v4, v13, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 522
    const-string v13, "mediaId"

    invoke-virtual {v4, v13, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_17a
    .catchall {:try_start_170 .. :try_end_17a} :catchall_17b

    .line 524
    goto :goto_17c

    .line 523
    :catchall_17b
    move-exception v4

    .line 525
    :goto_17c
    if-eqz v9, :cond_18f

    :try_start_17e
    const-string v4, "syncedProgress"

    invoke-virtual {v9, v4, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-lt v4, v6, :cond_18f

    .line 526
    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/AniListSync;->removeAt(Lorg/json/JSONArray;I)Lorg/json/JSONArray;

    move-result-object p0

    .line 527
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->writeQueue(Lorg/json/JSONArray;)Z
    :try_end_18d
    .catchall {:try_start_17e .. :try_end_18d} :catchall_2d8

    .line 528
    goto/16 :goto_3d

    .line 530
    :cond_18f
    nop

    .line 532
    :try_start_190
    invoke-static {v3, v5}, Lde/telekom/epub/ui/manga/AniListClient;->mediaListProgress(Ljava/lang/String;I)I

    move-result v4
    :try_end_194
    .catch Lde/telekom/epub/ui/manga/AniListClient$AniListException; {:try_start_190 .. :try_end_194} :catch_195
    .catchall {:try_start_190 .. :try_end_194} :catchall_2d8

    .line 547
    goto :goto_1da

    .line 533
    :catch_195
    move-exception v4

    .line 534
    :try_start_196
    iget v9, v4, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->kind:I

    if-ne v9, v11, :cond_1a9

    .line 535
    const-string v0, "TOLINO_ANILIST"

    const-string v1, "AniList token rejected; clearing token for reconnect"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 536
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->clearToken()Z

    .line 537
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->writeQueue(Lorg/json/JSONArray;)Z

    .line 538
    goto/16 :goto_2ce

    .line 540
    :cond_1a9
    iget v9, v4, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->kind:I

    if-eq v9, v1, :cond_2ae

    iget v9, v4, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->kind:I

    if-ne v9, v10, :cond_1b3

    goto/16 :goto_2ae

    .line 546
    :cond_1b3
    const-string v9, "TOLINO_ANILIST"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "progress check error for "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v13, ": "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v4}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v9, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v4, -0x1

    .line 548
    :goto_1da
    if-lt v4, v6, :cond_20e

    .line 549
    if-eqz v8, :cond_1e3

    if-lez v4, :cond_1e3

    .line 550
    invoke-static {v8, v5, v4}, Lde/telekom/epub/ui/manga/AniListStore;->updateSyncedProgress(Ljava/io/File;II)V

    .line 552
    :cond_1e3
    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/AniListSync;->removeAt(Lorg/json/JSONArray;I)Lorg/json/JSONArray;

    move-result-object p0

    .line 553
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->writeQueue(Lorg/json/JSONArray;)Z

    .line 554
    const-string v5, "TOLINO_ANILIST"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "progress skipped; AniList is already at "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " for "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20c
    .catchall {:try_start_196 .. :try_end_20c} :catchall_2d8

    .line 556
    goto/16 :goto_3d

    .line 559
    :cond_20e
    :try_start_20e
    invoke-static {v3, v5, v6, v12}, Lde/telekom/epub/ui/manga/AniListClient;->saveProgress(Ljava/lang/String;IILjava/lang/String;)Z

    move-result v4

    .line 560
    if-eqz v4, :cond_259

    .line 561
    if-eqz v8, :cond_219

    .line 562
    invoke-static {v8, v5, v6}, Lde/telekom/epub/ui/manga/AniListStore;->updateSyncedProgress(Ljava/io/File;II)V

    .line 564
    :cond_219
    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/AniListSync;->removeAt(Lorg/json/JSONArray;I)Lorg/json/JSONArray;

    move-result-object p0

    .line 565
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->writeQueue(Lorg/json/JSONArray;)Z

    .line 566
    const-string v4, "TOLINO_ANILIST"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "progress synced "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " mediaId="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, " progress="

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " status="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 581
    nop

    .line 582
    goto/16 :goto_3d

    .line 569
    :cond_259
    const-string v0, "TOLINO_ANILIST"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "progress sync returned no entry for "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 570
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->writeQueue(Lorg/json/JSONArray;)Z
    :try_end_274
    .catch Lde/telekom/epub/ui/manga/AniListClient$AniListException; {:try_start_20e .. :try_end_274} :catch_275
    .catchall {:try_start_20e .. :try_end_274} :catchall_2d8

    .line 571
    goto :goto_2ce

    .line 573
    :catch_275
    move-exception v0

    .line 574
    :try_start_276
    iget v1, v0, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->kind:I

    if-ne v1, v11, :cond_284

    .line 575
    const-string v1, "TOLINO_ANILIST"

    const-string v3, "AniList token rejected; clearing token for reconnect"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 576
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->clearToken()Z

    .line 578
    :cond_284
    const-string v1, "TOLINO_ANILIST"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "progress sync paused ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "): "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 579
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->writeQueue(Lorg/json/JSONArray;)Z

    .line 580
    goto :goto_2ce

    .line 542
    :cond_2ae
    :goto_2ae
    const-string v0, "TOLINO_ANILIST"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "progress check paused: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v4}, Lde/telekom/epub/ui/manga/AniListClient$AniListException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 543
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->writeQueue(Lorg/json/JSONArray;)Z
    :try_end_2cd
    .catchall {:try_start_276 .. :try_end_2cd} :catchall_2d8

    .line 544
    nop

    .line 586
    :cond_2ce
    :goto_2ce
    sget-object p0, Lde/telekom/epub/ui/manga/AniListSync;->FLUSH_LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 587
    :try_start_2d1
    sput-boolean v2, Lde/telekom/epub/ui/manga/AniListSync;->flushing:Z

    .line 588
    monitor-exit p0

    goto :goto_2f7

    :catchall_2d5
    move-exception v0

    monitor-exit p0
    :try_end_2d7
    .catchall {:try_start_2d1 .. :try_end_2d7} :catchall_2d5

    throw v0

    .line 583
    :catchall_2d8
    move-exception p0

    .line 584
    :try_start_2d9
    const-string v0, "TOLINO_ANILIST"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "queue flush failed: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2f1
    .catchall {:try_start_2d9 .. :try_end_2f1} :catchall_2fc

    .line 586
    sget-object p0, Lde/telekom/epub/ui/manga/AniListSync;->FLUSH_LOCK:Ljava/lang/Object;

    monitor-enter p0

    .line 587
    :try_start_2f4
    sput-boolean v2, Lde/telekom/epub/ui/manga/AniListSync;->flushing:Z

    .line 588
    monitor-exit p0

    .line 589
    :goto_2f7
    nop

    .line 590
    return-void

    .line 588
    :catchall_2f9
    move-exception v0

    monitor-exit p0
    :try_end_2fb
    .catchall {:try_start_2f4 .. :try_end_2fb} :catchall_2f9

    throw v0

    .line 586
    :catchall_2fc
    move-exception p0

    sget-object v1, Lde/telekom/epub/ui/manga/AniListSync;->FLUSH_LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 587
    :try_start_300
    sput-boolean v2, Lde/telekom/epub/ui/manga/AniListSync;->flushing:Z

    .line 588
    monitor-exit v1
    :try_end_303
    .catchall {:try_start_300 .. :try_end_303} :catchall_304

    .line 589
    throw p0

    .line 588
    :catchall_304
    move-exception p0

    :try_start_305
    monitor-exit v1
    :try_end_306
    .catchall {:try_start_305 .. :try_end_306} :catchall_304

    throw p0

    .line 446
    :catchall_307
    move-exception p0

    :try_start_308
    monitor-exit v0
    :try_end_309
    .catchall {:try_start_308 .. :try_end_309} :catchall_307

    goto :goto_30b

    :goto_30a
    throw p0

    :goto_30b
    goto :goto_30a
.end method

.method static isWifiConnected(Landroid/content/Context;)Z
    .registers 3

    .line 57
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 59
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "wifi"

    .line 60
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiManager;

    .line 61
    if-eqz p0, :cond_28

    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v1

    if-nez v1, :cond_19

    goto :goto_28

    .line 62
    :cond_19
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object p0

    .line 63
    if-eqz p0, :cond_27

    invoke-virtual {p0}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result p0
    :try_end_23
    .catchall {:try_start_4 .. :try_end_23} :catchall_29

    const/4 v1, -0x1

    if-eq p0, v1, :cond_27

    const/4 v0, 0x1

    :cond_27
    return v0

    .line 61
    :cond_28
    :goto_28
    return v0

    .line 64
    :catchall_29
    move-exception p0

    .line 65
    return v0
.end method

.method static onChapterCompleted(Landroid/content/Context;Ljava/io/File;)V
    .registers 10

    .line 393
    if-eqz p0, :cond_d8

    if-nez p1, :cond_6

    goto/16 :goto_d8

    .line 394
    :cond_6
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 395
    if-eqz v0, :cond_26

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_26

    .line 396
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_26

    .line 397
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/ui/manga/MangaStore;->ROOT:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    const/4 v1, 0x1

    goto :goto_27

    :cond_26
    const/4 v1, 0x0

    .line 398
    :goto_27
    const-string v2, "TOLINO_ANILIST"

    if-nez v1, :cond_46

    .line 399
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "progress sync skipped for loose file "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 400
    return-void

    .line 403
    :cond_46
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaStore;->readLibraryInfo(Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    move-result-object v1

    .line 404
    if-eqz v1, :cond_63

    iget-object v3, v1, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->title:Ljava/lang/String;

    if-eqz v3, :cond_63

    iget-object v3, v1, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->title:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_63

    .line 405
    iget-object v1, v1, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->title:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    goto :goto_67

    .line 407
    :cond_63
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    .line 409
    :goto_67
    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/AniListSync;->chapterProgressFor(Ljava/io/File;Ljava/io/File;)I

    move-result p1

    .line 410
    if-gtz p1, :cond_6e

    return-void

    .line 411
    :cond_6e
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListStore;->readMetadata(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v3

    .line 412
    invoke-static {v3}, Lde/telekom/epub/ui/manga/AniListStore;->mediaId(Lorg/json/JSONObject;)I

    move-result v4

    .line 413
    invoke-static {v3, p1}, Lde/telekom/epub/ui/manga/AniListSync;->statusFor(Lorg/json/JSONObject;I)Ljava/lang/String;

    move-result-object v3

    .line 414
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 416
    :try_start_7f
    const-string v6, "mediaId"

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 417
    const-string v6, "progress"

    invoke-virtual {v5, v6, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 418
    const-string v6, "status"

    invoke-virtual {v5, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 419
    const-string v3, "timestamp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v5, v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 420
    const-string v3, "series"

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 421
    const-string v0, "title"

    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_a5
    .catchall {:try_start_7f .. :try_end_a5} :catchall_a6

    .line 423
    goto :goto_a7

    .line 422
    :catchall_a6
    move-exception v0

    .line 424
    :goto_a7
    invoke-static {v5}, Lde/telekom/epub/ui/manga/AniListSync;->enqueue(Lorg/json/JSONObject;)V

    .line 425
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "queued progress "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ch="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " mediaId="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 426
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListSync;->flushQueueAsync(Landroid/content/Context;)V

    .line 427
    return-void

    .line 393
    :cond_d8
    :goto_d8
    return-void
.end method

.method static parseFirstNumber(Ljava/lang/String;)D
    .registers 11

    .line 255
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    if-nez p0, :cond_5

    return-wide v0

    .line 256
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    .line 257
    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 258
    :goto_b
    if-ge v4, v2, :cond_51

    .line 259
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 260
    const/16 v6, 0x30

    if-lt v5, v6, :cond_4e

    const/16 v7, 0x39

    if-gt v5, v7, :cond_4e

    .line 261
    nop

    .line 262
    move v5, v4

    .line 263
    :goto_1b
    if-ge v5, v2, :cond_43

    .line 264
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v8

    .line 265
    if-lt v8, v6, :cond_28

    if-gt v8, v7, :cond_28

    .line 266
    add-int/lit8 v5, v5, 0x1

    goto :goto_42

    .line 267
    :cond_28
    const/16 v9, 0x2e

    if-ne v8, v9, :cond_43

    if-nez v3, :cond_43

    add-int/lit8 v3, v5, 0x1

    if-ge v3, v2, :cond_43

    .line 268
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-lt v8, v6, :cond_43

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-gt v8, v7, :cond_43

    .line 269
    nop

    .line 270
    const/4 v5, 0x1

    move v5, v3

    const/4 v3, 0x1

    .line 274
    :goto_42
    goto :goto_1b

    .line 276
    :cond_43
    :try_start_43
    invoke-virtual {p0, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0
    :try_end_4b
    .catchall {:try_start_43 .. :try_end_4b} :catchall_4c

    return-wide v0

    .line 277
    :catchall_4c
    move-exception p0

    .line 278
    return-wide v0

    .line 281
    :cond_4e
    add-int/lit8 v4, v4, 0x1

    .line 282
    goto :goto_b

    .line 283
    :cond_51
    return-wide v0
.end method

.method static refreshMetadataAsync(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Lde/telekom/epub/ui/manga/AniListSync$Callback;)V
    .registers 5

    .line 84
    const/4 v0, 0x1

    invoke-static {p0, p1, p2, v0, p3}, Lde/telekom/epub/ui/manga/AniListSync;->fetchMetadataAsync(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;ZLde/telekom/epub/ui/manga/AniListSync$Callback;)V

    .line 85
    return-void
.end method

.method static rememberChapterNumber(Ljava/io/File;D)V
    .registers 8

    .line 288
    if-eqz p0, :cond_78

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_78

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    cmpg-double v2, p1, v0

    if-gez v2, :cond_f

    goto :goto_78

    .line 289
    :cond_f
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 290
    if-eqz v0, :cond_77

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_1c

    goto :goto_77

    .line 291
    :cond_1c
    invoke-static {p1, p2}, Ljava/lang/Math;->floor(D)D

    move-result-wide p1

    double-to-int p1, p1

    const/4 p2, 0x1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 293
    :try_start_26
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListStore;->chapterNumsFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p2

    .line 294
    nop

    .line 295
    if-eqz p2, :cond_4a

    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_4a

    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_4a

    .line 296
    invoke-static {p2}, Lde/telekom/epub/ui/manga/AniListStore;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0
    :try_end_41
    .catchall {:try_start_26 .. :try_end_41} :catchall_5d

    .line 297
    if-eqz v0, :cond_4a

    .line 299
    :try_start_43
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_48
    .catchall {:try_start_43 .. :try_end_48} :catchall_49

    .line 301
    goto :goto_4b

    .line 300
    :catchall_49
    move-exception v0

    .line 304
    :cond_4a
    const/4 v1, 0x0

    :goto_4b
    if-nez v1, :cond_52

    :try_start_4d
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 305
    :cond_52
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 306
    invoke-static {p2, v1}, Lde/telekom/epub/ui/manga/AniListStore;->writeJson(Ljava/io/File;Ljava/lang/Object;)Z
    :try_end_5c
    .catchall {:try_start_4d .. :try_end_5c} :catchall_5d

    .line 309
    goto :goto_76

    .line 307
    :catchall_5d
    move-exception p0

    .line 308
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "remember chapter number failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_ANILIST"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 310
    :goto_76
    return-void

    .line 290
    :cond_77
    :goto_77
    return-void

    .line 288
    :cond_78
    :goto_78
    return-void
.end method

.method private static removeAt(Lorg/json/JSONArray;I)Lorg/json/JSONArray;
    .registers 5

    .line 593
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 594
    const/4 v1, 0x0

    :goto_6
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_19

    .line 595
    if-ne v1, p1, :cond_f

    goto :goto_16

    .line 596
    :cond_f
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 594
    :goto_16
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 598
    :cond_19
    return-object v0
.end method

.method private static run(Ljava/lang/Runnable;)V
    .registers 3

    .line 50
    :try_start_0
    sget-object v0, Lde/telekom/epub/ui/manga/AniListSync;->WORKER:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 53
    goto :goto_1f

    .line 51
    :catchall_6
    move-exception p0

    .line 52
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "async failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "TOLINO_ANILIST"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    :goto_1f
    return-void
.end method

.method private static sameKey(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 4

    .line 319
    const-string v0, "series"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_c

    move-object v0, v2

    goto :goto_10

    :cond_c
    invoke-virtual {p0, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 320
    :goto_10
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_17

    return-object v0

    .line 321
    :cond_17
    const-string v0, "title"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_20

    goto :goto_24

    :cond_20
    invoke-virtual {p0, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 322
    :goto_24
    invoke-static {v2}, Lde/telekom/epub/ui/manga/AniListStore;->normTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static saveAutoAniListCover(Ljava/io/File;Ljava/lang/String;Lorg/json/JSONObject;)Z
    .registers 11

    .line 159
    const/4 v0, 0x0

    if-eqz p0, :cond_5e

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_5e

    if-nez p2, :cond_c

    goto :goto_5e

    .line 160
    :cond_c
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->coverSource(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_17

    return v0

    .line 161
    :cond_17
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->coverJpgFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    .line 162
    new-instance v2, Ljava/io/File;

    const-string v3, ".cover.png"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 163
    const/4 v3, 0x1

    const-wide/16 v4, 0x0

    if-eqz v1, :cond_37

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_37

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v6

    cmp-long v1, v6, v4

    if-lez v1, :cond_37

    const/4 v1, 0x1

    goto :goto_38

    :cond_37
    const/4 v1, 0x0

    .line 164
    :goto_38
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_47

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v6

    cmp-long v2, v6, v4

    if-lez v2, :cond_47

    goto :goto_48

    :cond_47
    const/4 v3, 0x0

    .line 165
    :goto_48
    if-nez v1, :cond_5d

    if-eqz v3, :cond_4d

    goto :goto_5d

    .line 166
    :cond_4d
    invoke-static {p2}, Lde/telekom/epub/ui/manga/AniListStore;->coverUrl(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p2

    .line 167
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_58

    return v0

    .line 168
    :cond_58
    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaStore;->saveAniListCover(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 165
    :cond_5d
    :goto_5d
    return v0

    .line 159
    :cond_5e
    :goto_5e
    return v0
.end method

.method private static statusFor(Lorg/json/JSONObject;I)Ljava/lang/String;
    .registers 2

    .line 313
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->chapters(Lorg/json/JSONObject;)I

    move-result p0

    .line 314
    if-lez p0, :cond_b

    if-lt p1, p0, :cond_b

    const-string p0, "COMPLETED"

    return-object p0

    .line 315
    :cond_b
    const-string p0, "CURRENT"

    return-object p0
.end method
