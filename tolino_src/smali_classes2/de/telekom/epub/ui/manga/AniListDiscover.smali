.class final Lde/telekom/epub/ui/manga/AniListDiscover;
.super Ljava/lang/Object;
.source "AniListDiscover.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/manga/AniListDiscover$SuggestCallback;,
        Lde/telekom/epub/ui/manga/AniListDiscover$EnrichCallback;,
        Lde/telekom/epub/ui/manga/AniListDiscover$OneCallback;,
        Lde/telekom/epub/ui/manga/AniListDiscover$CoverCallback;
    }
.end annotation


# static fields
.field private static final IMAGE_POOL:Ljava/util/concurrent/ExecutorService;

.field private static final QUERY_POOL:Ljava/util/concurrent/ExecutorService;

.field private static final SUGGEST_CACHE:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "TOLINO_ANILIST"


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 38
    new-instance v0, Lde/telekom/epub/ui/manga/AniListDiscover$1;

    invoke-direct {v0}, Lde/telekom/epub/ui/manga/AniListDiscover$1;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/manga/AniListDiscover;->QUERY_POOL:Ljava/util/concurrent/ExecutorService;

    .line 48
    new-instance v0, Lde/telekom/epub/ui/manga/AniListDiscover$2;

    invoke-direct {v0}, Lde/telekom/epub/ui/manga/AniListDiscover$2;-><init>()V

    const/4 v1, 0x2

    invoke-static {v1, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/manga/AniListDiscover;->IMAGE_POOL:Ljava/util/concurrent/ExecutorService;

    .line 58
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/manga/AniListDiscover;->SUGGEST_CACHE:Ljava/util/HashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    return-void
.end method

.method static synthetic access$000()Ljava/util/HashMap;
    .registers 1

    .line 19
    sget-object v0, Lde/telekom/epub/ui/manga/AniListDiscover;->SUGGEST_CACHE:Ljava/util/HashMap;

    return-object v0
.end method

.method static synthetic access$100(Ljava/io/File;Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .registers 3

    .line 19
    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/manga/AniListDiscover;->decodeCached(Ljava/io/File;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private static decodeCached(Ljava/io/File;Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .registers 9

    .line 218
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 219
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_21

    .line 220
    :cond_14
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaStore;->fetchCoverBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 221
    if-eqz p1, :cond_26

    array-length v1, p1

    if-nez v1, :cond_1e

    goto :goto_26

    .line 222
    :cond_1e
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/AniListStore;->writeBytes(Ljava/io/File;[B)Z

    .line 224
    :cond_21
    invoke-static {p0, p2}, Lde/telekom/epub/ui/manga/AniListDiscover;->decodeFile(Ljava/io/File;I)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_25
    .catchall {:try_start_4 .. :try_end_25} :catchall_27

    return-object p0

    .line 221
    :cond_26
    :goto_26
    return-object v0

    .line 225
    :catchall_27
    move-exception p0

    .line 226
    return-object v0
.end method

.method private static decodeFile(Ljava/io/File;I)Landroid/graphics/Bitmap;
    .registers 8

    .line 231
    const/4 v0, 0x0

    if-eqz p0, :cond_4b

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_4b

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_14

    goto :goto_4b

    .line 233
    :cond_14
    :try_start_14
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    .line 234
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 235
    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 236
    invoke-static {p0, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 237
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 238
    iget v1, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 239
    if-lez v3, :cond_48

    if-gtz v1, :cond_2c

    goto :goto_48

    .line 240
    :cond_2c
    nop

    .line 241
    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 242
    :goto_31
    div-int v3, v1, v2

    if-le v3, p1, :cond_38

    mul-int/lit8 v2, v2, 0x2

    goto :goto_31

    .line 243
    :cond_38
    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 244
    iput v2, p1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 245
    sget-object v1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object v1, p1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 246
    invoke-static {p0, p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_47
    .catchall {:try_start_14 .. :try_end_47} :catchall_49

    return-object p0

    .line 239
    :cond_48
    :goto_48
    return-object v0

    .line 247
    :catchall_49
    move-exception p0

    .line 248
    return-object v0

    .line 231
    :cond_4b
    :goto_4b
    return-object v0
.end method

.method static enrichAsync(Ljava/util/List;Lde/telekom/epub/ui/manga/AniListDiscover$EnrichCallback;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lde/telekom/epub/ui/manga/AniListDiscover$EnrichCallback;",
            ")V"
        }
    .end annotation

    .line 116
    if-eqz p0, :cond_60

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_60

    .line 117
    :cond_9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 118
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 119
    const/4 v2, 0x0

    :goto_14
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_4e

    .line 120
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 121
    if-nez v3, :cond_23

    goto :goto_4b

    .line 122
    :cond_23
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 123
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_2e

    goto :goto_4b

    .line 124
    :cond_2e
    invoke-static {v3}, Lde/telekom/epub/ui/manga/AniListStore;->normTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 125
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_4b

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3f

    goto :goto_4b

    .line 126
    :cond_3f
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 127
    invoke-static {v3}, Lde/telekom/epub/ui/manga/AniListStore;->needsFetch(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4b

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 119
    :cond_4b
    :goto_4b
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 129
    :cond_4e
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_55

    return-void

    .line 130
    :cond_55
    sget-object p0, Lde/telekom/epub/ui/manga/AniListDiscover;->QUERY_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lde/telekom/epub/ui/manga/AniListDiscover$5;

    invoke-direct {v1, v0, p1}, Lde/telekom/epub/ui/manga/AniListDiscover$5;-><init>(Ljava/util/ArrayList;Lde/telekom/epub/ui/manga/AniListDiscover$EnrichCallback;)V

    invoke-interface {p0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 165
    return-void

    .line 116
    :cond_60
    :goto_60
    return-void
.end method

.method static fetchOneAsync(Ljava/lang/String;Lde/telekom/epub/ui/manga/AniListDiscover$OneCallback;)V
    .registers 4

    .line 168
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 169
    :goto_9
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_16

    .line 170
    if-eqz p1, :cond_15

    const/4 p0, 0x0

    invoke-interface {p1, p0}, Lde/telekom/epub/ui/manga/AniListDiscover$OneCallback;->onResult(Lorg/json/JSONObject;)V

    .line 171
    :cond_15
    return-void

    .line 173
    :cond_16
    sget-object v0, Lde/telekom/epub/ui/manga/AniListDiscover;->QUERY_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lde/telekom/epub/ui/manga/AniListDiscover$6;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/manga/AniListDiscover$6;-><init>(Ljava/lang/String;Lde/telekom/epub/ui/manga/AniListDiscover$OneCallback;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 189
    return-void
.end method

.method static getCached(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 1

    .line 65
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->getDiscover(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static loadCoverAsync(Ljava/lang/String;Ljava/lang/String;ILde/telekom/epub/ui/manga/AniListDiscover$CoverCallback;)V
    .registers 6

    .line 194
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->getDiscover(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 195
    sget-object v0, Lde/telekom/epub/ui/manga/AniListDiscover;->IMAGE_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lde/telekom/epub/ui/manga/AniListDiscover$7;

    invoke-direct {v1, p0, p2, p1, p3}, Lde/telekom/epub/ui/manga/AniListDiscover$7;-><init>(Lorg/json/JSONObject;ILjava/lang/String;Lde/telekom/epub/ui/manga/AniListDiscover$CoverCallback;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 214
    return-void
.end method

.method static needsFetch(Ljava/lang/String;)Z
    .registers 1

    .line 69
    invoke-static {p0}, Lde/telekom/epub/ui/manga/AniListStore;->needsFetch(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static suggestAsync(Ljava/lang/String;Lde/telekom/epub/ui/manga/AniListDiscover$SuggestCallback;)V
    .registers 5

    .line 73
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 74
    :goto_9
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_20

    .line 75
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 76
    sget-object v0, Lde/telekom/epub/ui/manga/AniListDiscover;->QUERY_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lde/telekom/epub/ui/manga/AniListDiscover$3;

    invoke-direct {v1, p1, p0}, Lde/telekom/epub/ui/manga/AniListDiscover$3;-><init>(Lde/telekom/epub/ui/manga/AniListDiscover$SuggestCallback;Ljava/util/ArrayList;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 82
    return-void

    .line 84
    :cond_20
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 85
    sget-object v1, Lde/telekom/epub/ui/manga/AniListDiscover;->QUERY_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lde/telekom/epub/ui/manga/AniListDiscover$4;

    invoke-direct {v2, v0, p0, p1}, Lde/telekom/epub/ui/manga/AniListDiscover$4;-><init>(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/ui/manga/AniListDiscover$SuggestCallback;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 112
    return-void
.end method
