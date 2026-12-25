.class final Lde/telekom/epub/ui/manga/AniListStore;
.super Ljava/lang/Object;
.source "AniListStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/manga/AniListStore$TokenInfo;
    }
.end annotation


# static fields
.field static final CACHE_DIR:Ljava/io/File;

.field static final CONFIG_FILE:Ljava/io/File;

.field static final COVERS_DIR:Ljava/io/File;

.field static final DISCOVER_FILE:Ljava/io/File;

.field private static final DISCOVER_TTL_MS:J = 0x9a7ec800L

.field private static final MAX_COVER_CACHE_BYTES:J = 0x1400000L

.field static final QUEUE_FILE:Ljava/io/File;

.field private static final SESSION_FILE:Ljava/lang/String; = "anilist_session.json"

.field private static final TAG:Ljava/lang/String; = "TOLINO_ANILIST"

.field private static final TOKEN_PLACEHOLDER:Ljava/lang/String; = "PASTE_ANILIST_TOKEN_HERE"

.field private static appContext:Landroid/content/Context;

.field private static configChecked:Z

.field private static discoverCache:Lorg/json/JSONObject;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 20
    new-instance v0, Ljava/io/File;

    sget-object v1, Lde/telekom/epub/ui/manga/MangaStore;->ROOT:Ljava/io/File;

    const-string v2, "anilist_config.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/ui/manga/AniListStore;->CONFIG_FILE:Ljava/io/File;

    .line 21
    new-instance v0, Ljava/io/File;

    sget-object v1, Lde/telekom/epub/ui/manga/MangaStore;->ROOT:Ljava/io/File;

    const-string v2, "sync_queue.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/ui/manga/AniListStore;->QUEUE_FILE:Ljava/io/File;

    .line 22
    new-instance v0, Ljava/io/File;

    sget-object v1, Lde/telekom/epub/ui/manga/MangaStore;->ROOT:Ljava/io/File;

    const-string v2, ".anilist_cache"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/ui/manga/AniListStore;->CACHE_DIR:Ljava/io/File;

    .line 23
    new-instance v1, Ljava/io/File;

    const-string v2, "discover.json"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v1, Lde/telekom/epub/ui/manga/AniListStore;->DISCOVER_FILE:Ljava/io/File;

    .line 24
    new-instance v1, Ljava/io/File;

    const-string v2, "covers"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v1, Lde/telekom/epub/ui/manga/AniListStore;->COVERS_DIR:Ljava/io/File;

    .line 32
    const/4 v0, 0x0

    sput-boolean v0, Lde/telekom/epub/ui/manga/AniListStore;->configChecked:Z

    .line 33
    const/4 v0, 0x0

    sput-object v0, Lde/telekom/epub/ui/manga/AniListStore;->discoverCache:Lorg/json/JSONObject;

    .line 34
    sput-object v0, Lde/telekom/epub/ui/manga/AniListStore;->appContext:Landroid/content/Context;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    return-void
.end method

.method static averageScore(Lorg/json/JSONObject;)I
    .registers 4

    .line 385
    const/4 v0, -0x1

    if-eqz p0, :cond_11

    const-string v1, "averageScore"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_c

    goto :goto_11

    .line 386
    :cond_c
    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 385
    :cond_11
    :goto_11
    return v0
.end method

.method static chapterNumsFile(Ljava/io/File;)Ljava/io/File;
    .registers 3

    .line 265
    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_c

    :cond_4
    new-instance v0, Ljava/io/File;

    const-string v1, ".chapter_nums.json"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object p0, v0

    :goto_c
    return-object p0
.end method

.method static chapters(Lorg/json/JSONObject;)I
    .registers 4

    .line 398
    const/4 v0, -0x1

    if-eqz p0, :cond_11

    const-string v1, "chapters"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_c

    goto :goto_11

    .line 399
    :cond_c
    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 398
    :cond_11
    :goto_11
    return v0
.end method

.method private static cleanStoredToken(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 130
    const-string v0, ""

    if-nez p0, :cond_6

    move-object p0, v0

    goto :goto_a

    :cond_6
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 131
    :goto_a
    const/4 v2, 0x1

    const/4 v3, 0x0

    const-string v4, "Bearer "

    const/4 v5, 0x0

    const/4 v6, 0x7

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v1

    if-eqz v1, :cond_20

    .line 132
    const/4 v1, 0x7

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 134
    :cond_20
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_3e

    const-string v1, "PASTE_ANILIST_TOKEN_HERE"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3e

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 135
    invoke-virtual {p0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "PASTE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3d

    goto :goto_3e

    .line 138
    :cond_3d
    return-object p0

    .line 136
    :cond_3e
    :goto_3e
    return-object v0
.end method

.method private static clearExternalToken()Z
    .registers 5

    .line 168
    const-string v0, "_note"

    const-string v1, "client_id"

    const-string v2, ""

    :try_start_6
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->readConfigJson()Lorg/json/JSONObject;

    move-result-object v3

    .line 169
    if-nez v3, :cond_11

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 170
    :cond_11
    const-string v4, "token"

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 171
    const-string v4, "viewer"

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 172
    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_24

    invoke-virtual {v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 173
    :cond_24
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2f

    .line 174
    const-string v1, "Use Connect AniList in Manga settings. The AniList app Redirect URL must be https://anilist.co/api/v2/oauth/pin."

    invoke-virtual {v3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 177
    :cond_2f
    sget-object v0, Lde/telekom/epub/ui/manga/AniListStore;->CONFIG_FILE:Ljava/io/File;

    invoke-static {v0, v3}, Lde/telekom/epub/ui/manga/AniListStore;->writeJson(Ljava/io/File;Ljava/lang/Object;)Z

    move-result v0
    :try_end_35
    .catchall {:try_start_6 .. :try_end_35} :catchall_36

    return v0

    .line 178
    :catchall_36
    move-exception v0

    .line 179
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "clear external AniList token failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_ANILIST"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    const/4 v0, 0x0

    return v0
.end method

.method static declared-synchronized clearToken()Z
    .registers 4

    const-class v0, Lde/telekom/epub/ui/manga/AniListStore;

    monitor-enter v0

    .line 247
    nop

    .line 248
    :try_start_4
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->sessionFile()Ljava/io/File;

    move-result-object v1

    .line 249
    const/4 v2, 0x0

    if-eqz v1, :cond_19

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_19

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v1

    if-nez v1, :cond_19

    const/4 v1, 0x0

    goto :goto_1a

    .line 250
    :cond_19
    const/4 v1, 0x1

    :goto_1a
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->clearExternalToken()Z

    move-result v3
    :try_end_1e
    .catchall {:try_start_4 .. :try_end_1e} :catchall_24

    if-nez v3, :cond_21

    goto :goto_22

    :cond_21
    move v2, v1

    .line 251
    :goto_22
    monitor-exit v0

    return v2

    .line 246
    :catchall_24
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static copy(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 3

    .line 512
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    return-object v0

    .line 513
    :catchall_a
    move-exception v0

    .line 514
    return-object p0
.end method

.method static coverCacheFile(Lorg/json/JSONObject;)Ljava/io/File;
    .registers 7

    .line 537
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 538
    :cond_4
    sget-object v1, Lde/telekom/epub/ui/manga/AniListStore;->COVERS_DIR:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_f

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 539
    :cond_f
    const-string v2, "id"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    .line 540
    const-string v3, ".jpg"

    if-lez v2, :cond_37

    new-instance p0, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "a"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p0

    .line 541
    :cond_37
    const-string v2, "cover"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v4

    const-string v5, ""

    if-eqz v4, :cond_42

    goto :goto_46

    :cond_42
    invoke-virtual {p0, v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 542
    :goto_46
    if-eqz v5, :cond_70

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_4f

    goto :goto_70

    .line 543
    :cond_4f
    new-instance p0, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "u"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v5}, Lde/telekom/epub/ui/manga/AniListStore;->sha1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p0

    .line 542
    :cond_70
    :goto_70
    return-object v0
.end method

.method static coverJpgFile(Ljava/io/File;)Ljava/io/File;
    .registers 3

    .line 261
    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_c

    :cond_4
    new-instance v0, Ljava/io/File;

    const-string v1, "cover.jpg"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object p0, v0

    :goto_c
    return-object p0
.end method

.method static coverUrl(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 4

    .line 377
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 378
    :cond_5
    const-string v1, "coverImage"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 379
    if-nez p0, :cond_e

    return-object v0

    .line 380
    :cond_e
    const-string v1, "large"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_18

    move-object p0, v0

    goto :goto_1c

    :cond_18
    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 381
    :goto_1c
    if-nez p0, :cond_1f

    goto :goto_23

    :cond_1f
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_23
    return-object v0
.end method

.method static discoverMediaId(Lorg/json/JSONObject;)I
    .registers 3

    .line 482
    const/4 v0, 0x0

    if-nez p0, :cond_4

    goto :goto_a

    :cond_4
    const-string v1, "id"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    :goto_a
    return v0
.end method

.method static displayTitle(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 4

    .line 354
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 355
    :cond_5
    const-string v1, "title"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 356
    if-nez p0, :cond_e

    return-object v0

    .line 357
    :cond_e
    const-string v1, "english"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_18

    move-object v1, v0

    goto :goto_1c

    :cond_18
    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 358
    :goto_1c
    if-nez v1, :cond_1f

    move-object v1, v0

    .line 359
    :cond_1f
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 360
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_3f

    .line 361
    const-string v1, "romaji"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_33

    move-object p0, v0

    goto :goto_37

    :cond_33
    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 362
    :goto_37
    if-nez p0, :cond_3a

    goto :goto_3b

    :cond_3a
    move-object v0, p0

    .line 363
    :goto_3b
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 365
    :cond_3f
    return-object v1
.end method

.method static declared-synchronized ensureConfigIfNeeded()V
    .registers 5

    const-class v0, Lde/telekom/epub/ui/manga/AniListStore;

    monitor-enter v0

    .line 40
    :try_start_3
    sget-boolean v1, Lde/telekom/epub/ui/manga/AniListStore;->configChecked:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_6a

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    .line 41
    :cond_9
    const/4 v1, 0x1

    :try_start_a
    sput-boolean v1, Lde/telekom/epub/ui/manga/AniListStore;->configChecked:Z
    :try_end_c
    .catchall {:try_start_a .. :try_end_c} :catchall_6a

    .line 43
    :try_start_c
    sget-object v1, Lde/telekom/epub/ui/manga/MangaStore;->ROOT:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_19

    sget-object v1, Lde/telekom/epub/ui/manga/MangaStore;->ROOT:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 44
    :cond_19
    sget-object v1, Lde/telekom/epub/ui/manga/AniListStore;->CONFIG_FILE:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_4f

    if-eqz v2, :cond_23

    monitor-exit v0

    return-void

    .line 45
    :cond_23
    :try_start_23
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 46
    const-string v3, "client_id"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 47
    const-string v3, "token"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 48
    const-string v3, "viewer"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 49
    const-string v3, "_note"

    const-string v4, "Use Connect AniList in Manga settings. The AniList app Redirect URL must be https://anilist.co/api/v2/oauth/pin. For USB import, put a token in token once and tap CHECK AGAIN; it moves to private app storage."

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 52
    invoke-static {v1, v2}, Lde/telekom/epub/ui/manga/AniListStore;->writeJson(Ljava/io/File;Ljava/lang/Object;)Z

    .line 53
    const-string v1, "TOLINO_ANILIST"

    const-string v2, "created AniList config placeholder"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4e
    .catchall {:try_start_23 .. :try_end_4e} :catchall_4f

    .line 56
    goto :goto_68

    .line 54
    :catchall_4f
    move-exception v1

    .line 55
    :try_start_50
    const-string v2, "TOLINO_ANILIST"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "could not create AniList config: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_68
    .catchall {:try_start_50 .. :try_end_68} :catchall_6a

    .line 57
    :goto_68
    monitor-exit v0

    return-void

    .line 39
    :catchall_6a
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static declared-synchronized getDiscover(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 4

    const-class v0, Lde/telekom/epub/ui/manga/AniListStore;

    monitor-enter v0

    .line 443
    :try_start_3
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->normTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 444
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_21

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0

    return-object v2

    .line 445
    :cond_10
    :try_start_10
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->loadDiscoverCache()Lorg/json/JSONObject;

    move-result-object v1

    .line 446
    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 447
    if-nez p0, :cond_1b

    goto :goto_1f

    :cond_1b
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->copy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v2
    :try_end_1f
    .catchall {:try_start_10 .. :try_end_1f} :catchall_21

    :goto_1f
    monitor-exit v0

    return-object v2

    .line 442
    :catchall_21
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static init(Landroid/content/Context;)V
    .registers 3

    .line 61
    if-nez p0, :cond_3

    return-void

    .line 62
    :cond_3
    const-class v0, Lde/telekom/epub/ui/manga/AniListStore;

    monitor-enter v0

    .line 63
    :try_start_6
    sget-object v1, Lde/telekom/epub/ui/manga/AniListStore;->appContext:Landroid/content/Context;

    if-eqz v1, :cond_c

    monitor-exit v0
    :try_end_b
    .catchall {:try_start_6 .. :try_end_b} :catchall_1c

    return-void

    .line 65
    :cond_c
    :try_start_c
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sput-object v1, Lde/telekom/epub/ui/manga/AniListStore;->appContext:Landroid/content/Context;
    :try_end_12
    .catchall {:try_start_c .. :try_end_12} :catchall_13

    .line 67
    goto :goto_14

    .line 66
    :catchall_13
    move-exception v1

    .line 68
    :goto_14
    :try_start_14
    sget-object v1, Lde/telekom/epub/ui/manga/AniListStore;->appContext:Landroid/content/Context;

    if-nez v1, :cond_1a

    sput-object p0, Lde/telekom/epub/ui/manga/AniListStore;->appContext:Landroid/content/Context;

    .line 69
    :cond_1a
    monitor-exit v0

    .line 70
    return-void

    .line 69
    :catchall_1c
    move-exception p0

    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_14 .. :try_end_1e} :catchall_1c

    throw p0
.end method

.method private static loadDiscoverCache()Lorg/json/JSONObject;
    .registers 6

    .line 486
    sget-object v0, Lde/telekom/epub/ui/manga/AniListStore;->discoverCache:Lorg/json/JSONObject;

    if-eqz v0, :cond_5

    return-object v0

    .line 488
    :cond_5
    :try_start_5
    sget-object v0, Lde/telekom/epub/ui/manga/AniListStore;->DISCOVER_FILE:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_2e

    .line 489
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListStore;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 490
    if-eqz v0, :cond_2e

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2e

    .line 491
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    sput-object v1, Lde/telekom/epub/ui/manga/AniListStore;->discoverCache:Lorg/json/JSONObject;
    :try_end_2e
    .catchall {:try_start_5 .. :try_end_2e} :catchall_2f

    .line 496
    :cond_2e
    goto :goto_48

    .line 494
    :catchall_2f
    move-exception v0

    .line 495
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "discover cache read failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_ANILIST"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 497
    :goto_48
    sget-object v0, Lde/telekom/epub/ui/manga/AniListStore;->discoverCache:Lorg/json/JSONObject;

    if-nez v0, :cond_53

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/manga/AniListStore;->discoverCache:Lorg/json/JSONObject;

    .line 498
    :cond_53
    sget-object v0, Lde/telekom/epub/ui/manga/AniListStore;->discoverCache:Lorg/json/JSONObject;

    return-object v0
.end method

.method static mediaId(Lorg/json/JSONObject;)I
    .registers 3

    .line 350
    const/4 v0, 0x0

    if-nez p0, :cond_4

    goto :goto_a

    :cond_4
    const-string v1, "id"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    :goto_a
    return v0
.end method

.method static metadataFile(Ljava/io/File;)Ljava/io/File;
    .registers 3

    .line 257
    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_c

    :cond_4
    new-instance v0, Ljava/io/File;

    const-string v1, "metadata.json"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object p0, v0

    :goto_c
    return-object p0
.end method

.method static needsFetch(Ljava/lang/String;)Z
    .registers 6

    .line 451
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->getDiscover(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 452
    const/4 v0, 0x1

    if-nez p0, :cond_8

    return v0

    .line 453
    :cond_8
    const-string v1, "fetchedAt"

    const-wide/16 v2, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    .line 454
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v1

    const-wide v1, 0x9a7ec800L

    cmp-long p0, v3, v1

    if-lez p0, :cond_1f

    goto :goto_20

    :cond_1f
    const/4 v0, 0x0

    :goto_20
    return v0
.end method

.method static normTitle(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 519
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 520
    :cond_5
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 521
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 522
    nop

    .line 523
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_18
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_49

    .line 524
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 525
    const/16 v5, 0x61

    if-lt v4, v5, :cond_2a

    const/16 v5, 0x7a

    if-le v4, v5, :cond_32

    :cond_2a
    const/16 v5, 0x30

    if-lt v4, v5, :cond_45

    const/16 v5, 0x39

    if-gt v4, v5, :cond_45

    .line 526
    :cond_32
    if-eqz v3, :cond_3f

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_3f

    const/16 v3, 0x20

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 527
    :cond_3f
    nop

    .line 528
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    goto :goto_46

    .line 530
    :cond_45
    const/4 v3, 0x1

    .line 523
    :goto_46
    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    .line 533
    :cond_49
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static preserveCorruptQueue()V
    .registers 5

    .line 419
    const-string v0, "TOLINO_ANILIST"

    :try_start_2
    sget-object v1, Lde/telekom/epub/ui/manga/AniListStore;->QUEUE_FILE:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_b

    return-void

    .line 420
    :cond_b
    new-instance v2, Ljava/io/File;

    sget-object v3, Lde/telekom/epub/ui/manga/MangaStore;->ROOT:Ljava/io/File;

    const-string v4, "sync_queue.corrupt.json"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 421
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_1d

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 422
    :cond_1d
    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_3d

    .line 423
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "moved corrupt sync queue to "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3d
    .catchall {:try_start_2 .. :try_end_3d} :catchall_3e

    .line 427
    :cond_3d
    goto :goto_55

    .line 425
    :catchall_3e
    move-exception v1

    .line 426
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "could not preserve corrupt sync queue: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 428
    :goto_55
    return-void
.end method

.method static pruneDiscoverCache()V
    .registers 9

    .line 555
    :try_start_0
    sget-object v0, Lde/telekom/epub/ui/manga/AniListStore;->COVERS_DIR:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_9

    return-void

    .line 556
    :cond_9
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 557
    if-eqz v0, :cond_61

    array-length v1, v0

    if-nez v1, :cond_13

    goto :goto_61

    .line 558
    :cond_13
    nop

    .line 559
    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    :goto_18
    array-length v5, v0

    if-ge v4, v5, :cond_2f

    .line 560
    aget-object v5, v0, v4

    if-eqz v5, :cond_2c

    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_2c

    aget-object v5, v0, v4

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v5

    add-long/2addr v2, v5

    .line 559
    :cond_2c
    add-int/lit8 v4, v4, 0x1

    goto :goto_18

    .line 562
    :cond_2f
    const-wide/32 v4, 0x1400000

    cmp-long v6, v2, v4

    if-gtz v6, :cond_37

    return-void

    .line 563
    :cond_37
    new-instance v6, Lde/telekom/epub/ui/manga/AniListStore$1;

    invoke-direct {v6}, Lde/telekom/epub/ui/manga/AniListStore$1;-><init>()V

    invoke-static {v0, v6}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 569
    nop

    :goto_40
    array-length v6, v0

    if-ge v1, v6, :cond_60

    cmp-long v6, v2, v4

    if-lez v6, :cond_60

    .line 570
    aget-object v6, v0, v1

    .line 571
    if-eqz v6, :cond_5d

    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v7

    if-nez v7, :cond_52

    goto :goto_5d

    .line 572
    :cond_52
    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v7

    .line 573
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    move-result v6
    :try_end_5a
    .catchall {:try_start_0 .. :try_end_5a} :catchall_62

    if-eqz v6, :cond_5d

    sub-long/2addr v2, v7

    .line 569
    :cond_5d
    :goto_5d
    add-int/lit8 v1, v1, 0x1

    goto :goto_40

    .line 577
    :cond_60
    goto :goto_7b

    .line 557
    :cond_61
    :goto_61
    return-void

    .line 575
    :catchall_62
    move-exception v0

    .line 576
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cover cache prune failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_ANILIST"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 578
    :goto_7b
    return-void
.end method

.method static declared-synchronized putDiscover(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 7

    const-class v0, Lde/telekom/epub/ui/manga/AniListStore;

    monitor-enter v0

    .line 458
    :try_start_3
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->normTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 459
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_66

    if-nez v1, :cond_10

    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    .line 460
    :cond_10
    :try_start_10
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V
    :try_end_15
    .catchall {:try_start_10 .. :try_end_15} :catchall_66

    .line 462
    :try_start_15
    const-string v2, "id"

    const/4 v3, 0x0

    if-nez p1, :cond_1b

    :goto_1a
    goto :goto_22

    :cond_1b
    const-string v4, "id"

    invoke-virtual {p1, v4, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    goto :goto_1a

    :goto_22
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 463
    invoke-static {p1}, Lde/telekom/epub/ui/manga/AniListStore;->averageScore(Lorg/json/JSONObject;)I

    move-result v2

    .line 464
    const-string v3, "averageScore"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 465
    const-string v2, "year"

    invoke-static {p1}, Lde/telekom/epub/ui/manga/AniListStore;->year(Lorg/json/JSONObject;)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 466
    const-string v2, "cover"

    invoke-static {p1}, Lde/telekom/epub/ui/manga/AniListStore;->coverUrl(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 467
    invoke-static {p1}, Lde/telekom/epub/ui/manga/AniListStore;->displayTitle(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    .line 468
    const-string v2, "title"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 469
    const-string p1, "fetchedAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, p1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_52
    .catchall {:try_start_15 .. :try_end_52} :catchall_53

    .line 471
    goto :goto_54

    .line 470
    :catchall_53
    move-exception p1

    .line 472
    :goto_54
    :try_start_54
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->loadDiscoverCache()Lorg/json/JSONObject;

    move-result-object p1
    :try_end_58
    .catchall {:try_start_54 .. :try_end_58} :catchall_66

    .line 474
    :try_start_58
    invoke-virtual {p1, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5b
    .catchall {:try_start_58 .. :try_end_5b} :catchall_5c

    .line 476
    goto :goto_5d

    .line 475
    :catchall_5c
    move-exception p0

    .line 477
    :goto_5d
    :try_start_5d
    invoke-static {p1}, Lde/telekom/epub/ui/manga/AniListStore;->saveDiscoverCache(Lorg/json/JSONObject;)V

    .line 478
    invoke-static {v1}, Lde/telekom/epub/ui/manga/AniListStore;->copy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_64
    .catchall {:try_start_5d .. :try_end_64} :catchall_66

    monitor-exit v0

    return-object p0

    .line 457
    :catchall_66
    move-exception p0

    monitor-exit v0

    goto :goto_6a

    :goto_69
    throw p0

    :goto_6a
    goto :goto_69
.end method

.method static readClientId()Ljava/lang/String;
    .registers 3

    .line 199
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->readConfigJson()Lorg/json/JSONObject;

    move-result-object v0

    .line 200
    const-string v1, ""

    if-nez v0, :cond_9

    return-object v1

    .line 201
    :cond_9
    const-string v2, "client_id"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 202
    if-nez v0, :cond_12

    goto :goto_16

    :cond_12
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    :goto_16
    return-object v1
.end method

.method private static readConfigJson()Lorg/json/JSONObject;
    .registers 7

    .line 186
    const/4 v0, 0x0

    :try_start_1
    sget-object v1, Lde/telekom/epub/ui/manga/AniListStore;->CONFIG_FILE:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_39

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-gtz v6, :cond_14

    goto :goto_39

    .line 187
    :cond_14
    invoke-static {v1}, Lde/telekom/epub/ui/manga/AniListStore;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 188
    if-eqz v1, :cond_38

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_25

    goto :goto_38

    .line 189
    :cond_25
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 190
    const-string v2, "{"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_32

    return-object v0

    .line 191
    :cond_32
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_37
    .catchall {:try_start_1 .. :try_end_37} :catchall_3a

    return-object v2

    .line 188
    :cond_38
    :goto_38
    return-object v0

    .line 186
    :cond_39
    :goto_39
    return-object v0

    .line 192
    :catchall_3a
    move-exception v1

    .line 193
    return-object v0
.end method

.method private static readExternalTokenRaw()Ljava/lang/String;
    .registers 4

    .line 143
    const-string v0, ""

    :try_start_2
    sget-object v1, Lde/telekom/epub/ui/manga/AniListStore;->CONFIG_FILE:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_b

    return-object v0

    .line 144
    :cond_b
    invoke-static {v1}, Lde/telekom/epub/ui/manga/AniListStore;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 145
    if-eqz v1, :cond_2f

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2
    :try_end_19
    .catchall {:try_start_2 .. :try_end_19} :catchall_30

    if-nez v2, :cond_1c

    goto :goto_2f

    .line 148
    :cond_1c
    :try_start_1c
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 149
    const-string v3, "token"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_28

    .line 152
    goto :goto_2a

    .line 150
    :catchall_28
    move-exception v2

    .line 151
    nop

    .line 153
    :goto_2a
    :try_start_2a
    invoke-static {v1}, Lde/telekom/epub/ui/manga/AniListStore;->cleanStoredToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_2e
    .catchall {:try_start_2a .. :try_end_2e} :catchall_30

    return-object v0

    .line 145
    :cond_2f
    :goto_2f
    return-object v0

    .line 154
    :catchall_30
    move-exception v1

    .line 155
    return-object v0
.end method

.method private static readExternalViewerRaw()Ljava/lang/String;
    .registers 3

    .line 160
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->readConfigJson()Lorg/json/JSONObject;

    move-result-object v0

    .line 161
    const-string v1, ""

    if-nez v0, :cond_9

    return-object v1

    .line 162
    :cond_9
    const-string v2, "viewer"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 163
    if-nez v0, :cond_12

    goto :goto_16

    :cond_12
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    :goto_16
    return-object v1
.end method

.method static readMetadata(Ljava/io/File;)Lorg/json/JSONObject;
    .registers 7

    .line 269
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 271
    :cond_4
    :try_start_4
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->metadataFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 272
    if-eqz p0, :cond_33

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-gtz v5, :cond_1b

    goto :goto_33

    .line 273
    :cond_1b
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    .line 274
    if-eqz p0, :cond_32

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_2c

    goto :goto_32

    .line 275
    :cond_2c
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_31
    .catchall {:try_start_4 .. :try_end_31} :catchall_34

    return-object v1

    .line 274
    :cond_32
    :goto_32
    return-object v0

    .line 272
    :cond_33
    :goto_33
    return-object v0

    .line 276
    :catchall_34
    move-exception p0

    .line 277
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "read metadata failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "TOLINO_ANILIST"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    return-object v0
.end method

.method static declared-synchronized readQueue()Lorg/json/JSONArray;
    .registers 7

    const-class v0, Lde/telekom/epub/ui/manga/AniListStore;

    monitor-enter v0

    .line 406
    :try_start_3
    sget-object v1, Lde/telekom/epub/ui/manga/AniListStore;->QUEUE_FILE:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_35

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-gtz v6, :cond_16

    goto :goto_35

    .line 407
    :cond_16
    invoke-static {v1}, Lde/telekom/epub/ui/manga/AniListStore;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 408
    if-eqz v1, :cond_2e

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_27

    goto :goto_2e

    .line 409
    :cond_27
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_3c

    monitor-exit v0

    return-object v2

    .line 408
    :cond_2e
    :goto_2e
    :try_start_2e
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V
    :try_end_33
    .catchall {:try_start_2e .. :try_end_33} :catchall_3c

    monitor-exit v0

    return-object v1

    .line 406
    :cond_35
    :goto_35
    :try_start_35
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V
    :try_end_3a
    .catchall {:try_start_35 .. :try_end_3a} :catchall_3c

    monitor-exit v0

    return-object v1

    .line 410
    :catchall_3c
    move-exception v1

    .line 411
    :try_start_3d
    const-string v2, "TOLINO_ANILIST"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "read queue failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 412
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->preserveCorruptQueue()V

    .line 413
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V
    :try_end_5d
    .catchall {:try_start_3d .. :try_end_5d} :catchall_5f

    monitor-exit v0

    return-object v1

    .line 405
    :catchall_5f
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static readSession()Lde/telekom/epub/ui/manga/AniListStore$TokenInfo;
    .registers 7

    .line 93
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->sessionFile()Ljava/io/File;

    move-result-object v0

    .line 94
    const-string v1, ""

    if-eqz v0, :cond_6e

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_6e

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-gtz v6, :cond_19

    goto :goto_6e

    .line 96
    :cond_19
    :try_start_19
    invoke-static {v0}, Lde/telekom/epub/ui/manga/AniListStore;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 97
    if-eqz v0, :cond_49

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_2a

    goto :goto_49

    .line 98
    :cond_2a
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 99
    new-instance v0, Lde/telekom/epub/ui/manga/AniListStore$TokenInfo;

    const-string v3, "token"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lde/telekom/epub/ui/manga/AniListStore;->cleanStoredToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "viewer"

    .line 100
    invoke-virtual {v2, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v3, v2}, Lde/telekom/epub/ui/manga/AniListStore$TokenInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    return-object v0

    .line 97
    :cond_49
    :goto_49
    new-instance v0, Lde/telekom/epub/ui/manga/AniListStore$TokenInfo;

    invoke-direct {v0, v1, v1}, Lde/telekom/epub/ui/manga/AniListStore$TokenInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4e
    .catchall {:try_start_19 .. :try_end_4e} :catchall_4f

    return-object v0

    .line 101
    :catchall_4f
    move-exception v0

    .line 102
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "read AniList session failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "TOLINO_ANILIST"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    new-instance v0, Lde/telekom/epub/ui/manga/AniListStore$TokenInfo;

    invoke-direct {v0, v1, v1}, Lde/telekom/epub/ui/manga/AniListStore$TokenInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 94
    :cond_6e
    :goto_6e
    new-instance v0, Lde/telekom/epub/ui/manga/AniListStore$TokenInfo;

    invoke-direct {v0, v1, v1}, Lde/telekom/epub/ui/manga/AniListStore$TokenInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method static readText(Ljava/io/File;)Ljava/lang/String;
    .registers 6

    .line 583
    const/4 v0, 0x0

    if-eqz p0, :cond_4a

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_4a

    .line 584
    :cond_a
    nop

    .line 586
    :try_start_b
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_10
    .catchall {:try_start_b .. :try_end_10} :catchall_3f

    .line 587
    :try_start_10
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 588
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 590
    :cond_19
    invoke-virtual {v1, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_2b

    .line 591
    const/4 v4, 0x0

    invoke-virtual {p0, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 592
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    const/high16 v4, 0x100000

    if-le v3, v4, :cond_19

    .line 594
    :cond_2b
    new-instance v2, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    const-string v3, "UTF-8"

    invoke-direct {v2, p0, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_36
    .catchall {:try_start_10 .. :try_end_36} :catchall_3d

    .line 598
    nop

    .line 599
    :try_start_37
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_3a
    .catchall {:try_start_37 .. :try_end_3a} :catchall_3b

    .line 601
    goto :goto_3c

    .line 600
    :catchall_3b
    move-exception p0

    .line 594
    :goto_3c
    return-object v2

    .line 595
    :catchall_3d
    move-exception p0

    goto :goto_41

    :catchall_3f
    move-exception p0

    move-object v1, v0

    .line 596
    :goto_41
    nop

    .line 598
    if-eqz v1, :cond_49

    .line 599
    :try_start_44
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_48

    .line 601
    goto :goto_49

    .line 600
    :catchall_48
    move-exception p0

    .line 596
    :cond_49
    :goto_49
    return-object v0

    .line 583
    :cond_4a
    :goto_4a
    return-object v0
.end method

.method static declared-synchronized readToken()Ljava/lang/String;
    .registers 4

    const-class v0, Lde/telekom/epub/ui/manga/AniListStore;

    monitor-enter v0

    .line 211
    :try_start_3
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->readSession()Lde/telekom/epub/ui/manga/AniListStore$TokenInfo;

    move-result-object v1

    .line 212
    iget-object v2, v1, Lde/telekom/epub/ui/manga/AniListStore$TokenInfo;->token:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_13

    iget-object v1, v1, Lde/telekom/epub/ui/manga/AniListStore$TokenInfo;->token:Ljava/lang/String;
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_45

    monitor-exit v0

    return-object v1

    .line 213
    :cond_13
    :try_start_13
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->readExternalTokenRaw()Ljava/lang/String;

    move-result-object v1

    .line 214
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_21

    const-string v1, ""
    :try_end_1f
    .catchall {:try_start_13 .. :try_end_1f} :catchall_45

    monitor-exit v0

    return-object v1

    .line 215
    :cond_21
    :try_start_21
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->readExternalViewerRaw()Ljava/lang/String;

    move-result-object v2

    .line 216
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->sessionFile()Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_3c

    invoke-static {v1, v2}, Lde/telekom/epub/ui/manga/AniListStore;->writeSession(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3c

    .line 217
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->clearExternalToken()Z

    .line 218
    const-string v2, "TOLINO_ANILIST"

    const-string v3, "moved AniList token to private storage"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_43

    .line 220
    :cond_3c
    const-string v2, "TOLINO_ANILIST"

    const-string v3, "could not move AniList token to private storage yet"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_43
    .catchall {:try_start_21 .. :try_end_43} :catchall_45

    .line 222
    :goto_43
    monitor-exit v0

    return-object v1

    .line 210
    :catchall_45
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static declared-synchronized readViewerName()Ljava/lang/String;
    .registers 3

    const-class v0, Lde/telekom/epub/ui/manga/AniListStore;

    monitor-enter v0

    .line 227
    :try_start_3
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->readSession()Lde/telekom/epub/ui/manga/AniListStore$TokenInfo;

    move-result-object v1

    .line 228
    iget-object v2, v1, Lde/telekom/epub/ui/manga/AniListStore$TokenInfo;->token:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-gtz v2, :cond_1e

    iget-object v2, v1, Lde/telekom/epub/ui/manga/AniListStore$TokenInfo;->viewer:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_18

    goto :goto_1e

    .line 229
    :cond_18
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->readExternalViewerRaw()Ljava/lang/String;

    move-result-object v1
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_22

    monitor-exit v0

    return-object v1

    .line 228
    :cond_1e
    :goto_1e
    :try_start_1e
    iget-object v1, v1, Lde/telekom/epub/ui/manga/AniListStore$TokenInfo;->viewer:Ljava/lang/String;
    :try_end_20
    .catchall {:try_start_1e .. :try_end_20} :catchall_22

    monitor-exit v0

    return-object v1

    .line 226
    :catchall_22
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method static romajiTitle(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 4

    .line 369
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 370
    :cond_5
    const-string v1, "title"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 371
    if-nez p0, :cond_e

    return-object v0

    .line 372
    :cond_e
    const-string v1, "romaji"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_18

    move-object p0, v0

    goto :goto_1c

    :cond_18
    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 373
    :goto_1c
    if-nez p0, :cond_1f

    goto :goto_23

    :cond_1f
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_23
    return-object v0
.end method

.method private static saveDiscoverCache(Lorg/json/JSONObject;)V
    .registers 3

    .line 503
    :try_start_0
    sget-object v0, Lde/telekom/epub/ui/manga/AniListStore;->CACHE_DIR:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_b

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 504
    :cond_b
    sget-object v0, Lde/telekom/epub/ui/manga/AniListStore;->DISCOVER_FILE:Ljava/io/File;

    invoke-static {v0, p0}, Lde/telekom/epub/ui/manga/AniListStore;->writeJson(Ljava/io/File;Ljava/lang/Object;)Z
    :try_end_10
    .catchall {:try_start_0 .. :try_end_10} :catchall_11

    .line 507
    goto :goto_2a

    .line 505
    :catchall_11
    move-exception p0

    .line 506
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "discover cache write failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "TOLINO_ANILIST"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 508
    :goto_2a
    return-void
.end method

.method static declared-synchronized saveToken(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    const-class v0, Lde/telekom/epub/ui/manga/AniListStore;

    monitor-enter v0

    .line 234
    :try_start_3
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->cleanStoredToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 235
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_2e

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0

    return v2

    .line 236
    :cond_10
    if-nez p1, :cond_15

    :try_start_12
    const-string p1, ""

    goto :goto_19

    :cond_15
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 237
    :goto_19
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/AniListStore;->writeSession(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_28

    .line 238
    const-string p0, "TOLINO_ANILIST"

    const-string p1, "save AniList token failed: private storage unavailable"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_26
    .catchall {:try_start_12 .. :try_end_26} :catchall_2e

    .line 239
    monitor-exit v0

    return v2

    .line 241
    :cond_28
    :try_start_28
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->clearExternalToken()Z
    :try_end_2b
    .catchall {:try_start_28 .. :try_end_2b} :catchall_2e

    .line 242
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 233
    :catchall_2e
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static sessionFile()Ljava/io/File;
    .registers 4

    .line 73
    sget-object v0, Lde/telekom/epub/ui/manga/AniListStore;->appContext:Landroid/content/Context;

    .line 74
    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 76
    :cond_6
    :try_start_6
    new-instance v2, Ljava/io/File;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v3, "anilist_session.json"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_11
    .catchall {:try_start_6 .. :try_end_11} :catchall_12

    return-object v2

    .line 77
    :catchall_12
    move-exception v0

    .line 78
    return-object v1
.end method

.method private static sha1(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 655
    :try_start_0
    const-string v0, "SHA-1"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 656
    const-string v1, "UTF-8"

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    .line 657
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 658
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_17
    array-length v4, v0

    if-ge v3, v4, :cond_33

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v5, "%02x"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    aget-byte v7, v0, v3

    invoke-static {v7}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v7

    aput-object v7, v6, v2

    invoke-static {v4, v5, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 659
    :cond_33
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_37
    .catchall {:try_start_0 .. :try_end_37} :catchall_38

    return-object p0

    .line 660
    :catchall_38
    move-exception v0

    .line 661
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static sourceCoverCacheFile(Ljava/lang/String;)Ljava/io/File;
    .registers 5

    .line 547
    if-eqz p0, :cond_3f

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_d

    goto :goto_3f

    .line 548
    :cond_d
    sget-object v0, Lde/telekom/epub/ui/manga/AniListStore;->COVERS_DIR:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_18

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 549
    :cond_18
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "u"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->sha1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, ".jpg"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v0, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1

    .line 547
    :cond_3f
    :goto_3f
    const/4 p0, 0x0

    return-object p0
.end method

.method static updateSyncedProgress(Ljava/io/File;II)V
    .registers 7

    .line 335
    const-string v0, "syncedProgress"

    if-eqz p0, :cond_49

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_b

    goto :goto_49

    .line 337
    :cond_b
    :try_start_b
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->readMetadata(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v1

    .line 338
    if-nez v1, :cond_12

    return-void

    .line 339
    :cond_12
    const/4 v2, 0x0

    if-lez p1, :cond_1e

    const-string v3, "id"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    if-eq v3, p1, :cond_1e

    return-void

    .line 340
    :cond_1e
    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    if-le p2, p1, :cond_2e

    .line 341
    invoke-virtual {v1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 342
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->metadataFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/AniListStore;->writeJson(Ljava/io/File;Ljava/lang/Object;)Z
    :try_end_2e
    .catchall {:try_start_b .. :try_end_2e} :catchall_2f

    .line 346
    :cond_2e
    goto :goto_48

    .line 344
    :catchall_2f
    move-exception p0

    .line 345
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "update syncedProgress failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_ANILIST"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 347
    :goto_48
    return-void

    .line 335
    :cond_49
    :goto_49
    return-void
.end method

.method static writeBytes(Ljava/io/File;[B)Z
    .registers 8

    .line 616
    const/4 v0, 0x0

    if-eqz p0, :cond_c6

    if-nez p1, :cond_7

    goto/16 :goto_c6

    .line 617
    :cond_7
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 618
    if-eqz v1, :cond_20

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_20

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-nez v2, :cond_20

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_20

    .line 619
    return v0

    .line 621
    :cond_20
    new-instance v2, Ljava/io/File;

    const-string v3, "."

    if-nez v1, :cond_2b

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :cond_2b
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".tmp"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 622
    nop

    .line 624
    const/4 v1, 0x0

    :try_start_4b
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_50
    .catchall {:try_start_4b .. :try_end_50} :catchall_83

    .line 625
    :try_start_50
    invoke-virtual {v3, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 626
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V
    :try_end_56
    .catchall {:try_start_50 .. :try_end_56} :catchall_80

    .line 636
    nop

    .line 637
    :try_start_57
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_5a
    .catchall {:try_start_57 .. :try_end_5a} :catchall_5b

    .line 639
    :goto_5a
    goto :goto_5d

    .line 638
    :catchall_5b
    move-exception p1

    goto :goto_5a

    .line 641
    :goto_5d
    invoke-virtual {v2, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    const/4 v1, 0x1

    if-eqz p1, :cond_65

    return v1

    .line 642
    :cond_65
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_75

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p1

    if-nez p1, :cond_75

    .line 643
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 644
    return v0

    .line 646
    :cond_75
    invoke-virtual {v2, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-nez p0, :cond_7f

    .line 647
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 648
    return v0

    .line 650
    :cond_7f
    return v1

    .line 627
    :catchall_80
    move-exception p1

    move-object v1, v3

    goto :goto_84

    :catchall_83
    move-exception p1

    .line 628
    :goto_84
    :try_start_84
    const-string v3, "TOLINO_ANILIST"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "write file failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, " "

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_aa
    .catchall {:try_start_84 .. :try_end_aa} :catchall_bd

    .line 629
    if-eqz v1, :cond_b1

    .line 630
    :try_start_ac
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_af
    .catchall {:try_start_ac .. :try_end_af} :catchall_b0

    .line 632
    goto :goto_b1

    .line 631
    :catchall_b0
    move-exception p0

    .line 633
    :cond_b1
    :goto_b1
    :try_start_b1
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_b4
    .catchall {:try_start_b1 .. :try_end_b4} :catchall_bd

    .line 634
    nop

    .line 636
    if-eqz v1, :cond_bc

    .line 637
    :try_start_b7
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_ba
    .catchall {:try_start_b7 .. :try_end_ba} :catchall_bb

    .line 639
    goto :goto_bc

    .line 638
    :catchall_bb
    move-exception p0

    .line 634
    :cond_bc
    :goto_bc
    return v0

    .line 636
    :catchall_bd
    move-exception p0

    if-eqz v1, :cond_c5

    .line 637
    :try_start_c0
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_c3
    .catchall {:try_start_c0 .. :try_end_c3} :catchall_c4

    .line 639
    goto :goto_c5

    .line 638
    :catchall_c4
    move-exception p1

    .line 640
    :cond_c5
    :goto_c5
    throw p0

    .line 616
    :cond_c6
    :goto_c6
    return v0
.end method

.method static writeJson(Ljava/io/File;Ljava/lang/Object;)Z
    .registers 4

    .line 606
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 608
    :cond_4
    :try_start_4
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "UTF-8"

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/AniListStore;->writeBytes(Ljava/io/File;[B)Z

    move-result p0
    :try_end_12
    .catchall {:try_start_4 .. :try_end_12} :catchall_13

    return p0

    .line 609
    :catchall_13
    move-exception p0

    .line 610
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "write json failed: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_ANILIST"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 611
    return v0
.end method

.method static writeMetadata(Ljava/io/File;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 18

    .line 284
    move-object/from16 v0, p1

    const-string v1, "day"

    const-string v2, "month"

    const-string v3, "year"

    const-string v4, "id"

    const-string v5, "title"

    const-string v6, "coverImage"

    const-string v7, "startDate"

    const-string v8, "chapters"

    const-string v9, "averageScore"

    const/4 v10, 0x0

    if-eqz p0, :cond_123

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->isDirectory()Z

    move-result v11

    if-eqz v11, :cond_123

    if-nez v0, :cond_21

    goto/16 :goto_123

    .line 286
    :cond_21
    :try_start_21
    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/manga/AniListStore;->readMetadata(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v11

    .line 287
    const/4 v12, 0x0

    invoke-virtual {v0, v4, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13
    :try_end_2a
    .catchall {:try_start_21 .. :try_end_2a} :catchall_109

    .line 288
    nop

    .line 289
    const-string v14, "syncedProgress"

    if-eqz v11, :cond_3a

    :try_start_2f
    invoke-virtual {v11, v4, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v15

    if-ne v15, v13, :cond_3a

    .line 290
    invoke-virtual {v11, v14, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v11

    goto :goto_3b

    .line 292
    :cond_3a
    const/4 v11, 0x0

    :goto_3b
    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    .line 293
    invoke-virtual {v15, v4, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 294
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_56

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_56

    .line 295
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v15, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 297
    :cond_56
    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6a

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_6a

    .line 298
    invoke-virtual {v0, v9, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v15, v9, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_6f

    .line 300
    :cond_6a
    sget-object v4, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {v15, v9, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 302
    :goto_6f
    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_83

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_83

    .line 303
    invoke-virtual {v0, v8, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v15, v8, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_88

    .line 305
    :cond_83
    sget-object v4, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {v15, v8, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 307
    :goto_88
    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_d3

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_d3

    .line 308
    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 309
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 310
    if-eqz v4, :cond_cf

    .line 311
    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_a8

    sget-object v8, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    goto :goto_ac

    :cond_a8
    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    :goto_ac
    invoke-virtual {v5, v3, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 312
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b8

    sget-object v3, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    goto :goto_bc

    :cond_b8
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    :goto_bc
    invoke-virtual {v5, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 313
    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_c8

    sget-object v2, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    goto :goto_cc

    :cond_c8
    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    :goto_cc
    invoke-virtual {v5, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 315
    :cond_cf
    invoke-virtual {v15, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 316
    goto :goto_d8

    .line 317
    :cond_d3
    sget-object v1, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {v15, v7, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 319
    :goto_d8
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_ec

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_ec

    .line 320
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v15, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_f1

    .line 322
    :cond_ec
    sget-object v0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {v15, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 324
    :goto_f1
    const-string v0, "fetchedAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v15, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 325
    invoke-virtual {v15, v14, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 326
    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/manga/AniListStore;->metadataFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0, v15}, Lde/telekom/epub/ui/manga/AniListStore;->writeJson(Ljava/io/File;Ljava/lang/Object;)Z

    move-result v0
    :try_end_105
    .catchall {:try_start_2f .. :try_end_105} :catchall_109

    if-nez v0, :cond_108

    return-object v10

    .line 327
    :cond_108
    return-object v15

    .line 328
    :catchall_109
    move-exception v0

    .line 329
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "write metadata failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_ANILIST"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 330
    return-object v10

    .line 284
    :cond_123
    :goto_123
    return-object v10
.end method

.method static declared-synchronized writeQueue(Lorg/json/JSONArray;)Z
    .registers 5

    const-class v0, Lde/telekom/epub/ui/manga/AniListStore;

    monitor-enter v0

    .line 432
    if-nez p0, :cond_a

    :try_start_5
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    .line 433
    :cond_a
    sget-object v1, Lde/telekom/epub/ui/manga/AniListStore;->QUEUE_FILE:Ljava/io/File;

    invoke-static {v1, p0}, Lde/telekom/epub/ui/manga/AniListStore;->writeJson(Ljava/io/File;Ljava/lang/Object;)Z

    move-result p0
    :try_end_10
    .catchall {:try_start_5 .. :try_end_10} :catchall_12

    monitor-exit v0

    return p0

    .line 434
    :catchall_12
    move-exception p0

    .line 435
    :try_start_13
    const-string v1, "TOLINO_ANILIST"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "write queue failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2b
    .catchall {:try_start_13 .. :try_end_2b} :catchall_2e

    .line 436
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 431
    :catchall_2e
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static writeSession(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 108
    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->sessionFile()Ljava/io/File;

    move-result-object v0

    .line 109
    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 111
    :cond_8
    :try_start_8
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 112
    const-string v3, "token"

    invoke-virtual {v2, v3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 113
    const-string p0, "viewer"

    if-nez p1, :cond_19

    const-string p1, ""

    goto :goto_1d

    :cond_19
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_1d
    invoke-virtual {v2, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 114
    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/AniListStore;->writeJson(Ljava/io/File;Ljava/lang/Object;)Z

    move-result p0
    :try_end_24
    .catchall {:try_start_8 .. :try_end_24} :catchall_37

    if-nez p0, :cond_27

    return v1

    .line 116
    :cond_27
    const/4 p0, 0x1

    :try_start_28
    invoke-virtual {v0, v1, v1}, Ljava/io/File;->setReadable(ZZ)Z

    .line 117
    invoke-virtual {v0, p0, p0}, Ljava/io/File;->setReadable(ZZ)Z

    .line 118
    invoke-virtual {v0, v1, v1}, Ljava/io/File;->setWritable(ZZ)Z

    .line 119
    invoke-virtual {v0, p0, p0}, Ljava/io/File;->setWritable(ZZ)Z
    :try_end_34
    .catchall {:try_start_28 .. :try_end_34} :catchall_35

    .line 121
    goto :goto_36

    .line 120
    :catchall_35
    move-exception p1

    .line 122
    :goto_36
    return p0

    .line 123
    :catchall_37
    move-exception p0

    .line 124
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "write AniList session failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_ANILIST"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    return v1
.end method

.method static year(Lorg/json/JSONObject;)I
    .registers 4

    .line 390
    const/4 v0, -0x1

    if-nez p0, :cond_4

    return v0

    .line 391
    :cond_4
    const-string v1, "startDate"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 392
    if-eqz p0, :cond_1a

    const-string v1, "year"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_15

    goto :goto_1a

    .line 393
    :cond_15
    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 392
    :cond_1a
    :goto_1a
    return v0
.end method
