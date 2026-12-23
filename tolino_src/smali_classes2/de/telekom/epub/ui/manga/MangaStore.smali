.class final Lde/telekom/epub/ui/manga/MangaStore;
.super Ljava/lang/Object;
.source "MangaStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/manga/MangaStore$Series;,
        Lde/telekom/epub/ui/manga/MangaStore$Volume;
    }
.end annotation


# static fields
.field private static final EXTS:[Ljava/lang/String;

.field private static final IMG_EXTS:[Ljava/lang/String;

.field private static final POOL:Ljava/util/concurrent/ExecutorService;

.field private static final PREFS:Ljava/lang/String; = "tolino_manga"

.field static final ROOT:Ljava/io/File;

.field static final STATUS_FINISHED:I = 0x2

.field static final STATUS_READING:I = 0x1

.field static final STATUS_UNREAD:I = 0x0

.field static final TAG:Ljava/lang/String; = "TOLINO_MANGA"


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 32
    new-instance v0, Ljava/io/File;

    const-string v1, "/storage/sdcard1/manga"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/ui/manga/MangaStore;->ROOT:Ljava/io/File;

    .line 34
    const-string v0, ".epub"

    const-string v1, ".pdf"

    const-string v2, ".cbz"

    const-string v3, ".cbr"

    const-string v4, ".zip"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/manga/MangaStore;->EXTS:[Ljava/lang/String;

    .line 35
    const-string v1, ".jpg"

    const-string v2, ".jpeg"

    const-string v3, ".png"

    const-string v4, ".webp"

    const-string v5, ".gif"

    const-string v6, ".bmp"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/manga/MangaStore;->IMG_EXTS:[Ljava/lang/String;

    .line 36
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/manga/MangaStore;->POOL:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildSeries(Landroid/content/Context;Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaStore$Series;
    .registers 18

    .line 204
    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/manga/MangaStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 205
    new-instance v1, Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_15

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    goto :goto_1d

    :cond_15
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lde/telekom/epub/ui/manga/MangaStore;->stripExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_1d
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->isDirectory()Z

    move-result v4

    invoke-direct {v1, v2, v3, v4}, Lde/telekom/epub/ui/manga/MangaStore$Series;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 206
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 207
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->isDirectory()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v3, :cond_58

    .line 208
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    .line 209
    if-nez v3, :cond_38

    return-object v4

    .line 210
    :cond_38
    array-length v6, v3

    const/4 v7, 0x0

    :goto_3a
    if-ge v7, v6, :cond_64

    aget-object v8, v3, v7

    .line 211
    if-eqz v8, :cond_55

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    const-string v10, "."

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_55

    invoke-static {v8}, Lde/telekom/epub/ui/manga/MangaStore;->isSupported(Ljava/io/File;)Z

    move-result v9

    if-eqz v9, :cond_55

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 210
    :cond_55
    add-int/lit8 v7, v7, 0x1

    goto :goto_3a

    .line 213
    :cond_58
    invoke-static/range {p1 .. p1}, Lde/telekom/epub/ui/manga/MangaStore;->isSupported(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_64

    .line 214
    move-object/from16 v3, p1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_65

    .line 213
    :cond_64
    nop

    .line 216
    :goto_65
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_6c

    return-object v4

    .line 217
    :cond_6c
    new-instance v3, Lde/telekom/epub/ui/manga/MangaStore$2;

    invoke-direct {v3}, Lde/telekom/epub/ui/manga/MangaStore$2;-><init>()V

    invoke-static {v2, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 224
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "last:"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v6, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 225
    nop

    .line 226
    nop

    .line 227
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    :goto_92
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-ge v6, v9, :cond_1e6

    .line 228
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/io/File;

    .line 229
    new-instance v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lde/telekom/epub/ui/manga/MangaStore;->stripExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lde/telekom/epub/ui/manga/MangaStore;->formatOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v10, v9, v11, v12}, Lde/telekom/epub/ui/manga/MangaStore$Volume;-><init>(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    .line 230
    if-nez v6, :cond_b9

    iget-object v11, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->format:Ljava/lang/String;

    iput-object v11, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->format:Ljava/lang/String;

    .line 231
    :cond_b9
    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    .line 232
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "page:"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v0, v12, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v12

    iput v12, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    .line 233
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "total:"

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v0, v12, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v12

    .line 234
    nop

    .line 235
    const-string v15, "CBZ"

    iget-object v4, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->format:Ljava/lang/String;

    invoke-virtual {v15, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10c

    const-string v4, "EPUB"

    iget-object v15, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->format:Ljava/lang/String;

    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10c

    const-string v4, "PDF"

    iget-object v15, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->format:Ljava/lang/String;

    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_115

    .line 236
    :cond_10c
    iget-object v4, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->format:Ljava/lang/String;

    invoke-static {v9, v4}, Lde/telekom/epub/ui/manga/MangaStore;->countPages(Ljava/io/File;Ljava/lang/String;)I

    move-result v4

    .line 237
    if-lez v4, :cond_115

    goto :goto_116

    .line 239
    :cond_115
    move v4, v12

    :goto_116
    if-gtz v4, :cond_13d

    .line 240
    iget-object v4, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->format:Ljava/lang/String;

    invoke-static {v9, v4}, Lde/telekom/epub/ui/manga/MangaStore;->countPages(Ljava/io/File;Ljava/lang/String;)I

    move-result v4

    .line 241
    if-lez v4, :cond_18a

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v9, v12, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_18a

    .line 242
    :cond_13d
    if-eq v4, v12, :cond_18a

    .line 244
    if-le v12, v4, :cond_151

    iget v9, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    if-lez v9, :cond_151

    .line 245
    iget v9, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    sub-int/2addr v12, v4

    sub-int/2addr v9, v12

    iput v9, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    .line 246
    iget v9, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    if-gez v9, :cond_151

    iput v5, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    .line 248
    :cond_151
    iget v9, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    if-le v9, v4, :cond_157

    iput v4, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    .line 249
    :cond_157
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v9, v12, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    iget v13, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    invoke-interface {v9, v12, v13}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 251
    :cond_18a
    :goto_18a
    iput v4, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    .line 252
    iget v4, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-lez v4, :cond_19a

    iget v4, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    iget v9, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-le v4, v9, :cond_19a

    iget v4, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    iput v4, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    .line 253
    :cond_19a
    iget v4, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    if-lez v4, :cond_19f

    const/4 v7, 0x1

    .line 254
    :cond_19f
    iget v4, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-lez v4, :cond_1ab

    iget v4, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    iget v9, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-lt v4, v9, :cond_1ab

    const/4 v4, 0x1

    goto :goto_1ac

    :cond_1ab
    const/4 v4, 0x0

    .line 255
    :goto_1ac
    if-nez v4, :cond_1af

    const/4 v8, 0x0

    .line 256
    :cond_1af
    iget v4, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->totalPages:I

    iget v9, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    add-int/2addr v4, v9

    iput v4, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->totalPages:I

    .line 257
    iget v4, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-lez v4, :cond_1c8

    .line 258
    iget v4, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->readPages:I

    iget v9, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    iget v12, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    invoke-static {v9, v12}, Ljava/lang/Math;->min(II)I

    move-result v9

    add-int/2addr v4, v9

    iput v4, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->readPages:I

    goto :goto_1d3

    .line 259
    :cond_1c8
    iget v4, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    if-lez v4, :cond_1d3

    .line 260
    iget v4, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->readPages:I

    iget v9, v10, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    add-int/2addr v4, v9

    iput v4, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->readPages:I

    .line 262
    :cond_1d3
    :goto_1d3
    if-eqz v3, :cond_1dd

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1dd

    iput v6, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->lastVolumeIndex:I

    .line 263
    :cond_1dd
    iget-object v4, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 227
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_92

    .line 265
    :cond_1e6
    if-nez v7, :cond_1eb

    .line 266
    iput v5, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->status:I

    goto :goto_1f4

    .line 267
    :cond_1eb
    if-eqz v8, :cond_1f1

    .line 268
    const/4 v0, 0x2

    iput v0, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->status:I

    goto :goto_1f4

    .line 270
    :cond_1f1
    const/4 v0, 0x1

    iput v0, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->status:I

    .line 272
    :goto_1f4
    return-object v1
.end method

.method private static countArchivePages(Ljava/io/File;)I
    .registers 3

    .line 331
    nop

    .line 333
    const/4 v0, 0x0

    :try_start_2
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaPages;->open(Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaPages$Archive;

    move-result-object p0
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_15

    .line 334
    if-nez p0, :cond_9

    goto :goto_d

    :cond_9
    :try_start_9
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->pageCount()I

    move-result v0
    :try_end_d
    .catchall {:try_start_9 .. :try_end_d} :catchall_13

    .line 338
    :goto_d
    if-eqz p0, :cond_12

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 334
    :cond_12
    return v0

    .line 335
    :catchall_13
    move-exception v1

    goto :goto_17

    :catchall_15
    move-exception p0

    const/4 p0, 0x0

    .line 336
    :goto_17
    nop

    .line 338
    if-eqz p0, :cond_1d

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 336
    :cond_1d
    return v0
.end method

.method static countPages(Ljava/io/File;Ljava/lang/String;)I
    .registers 3

    .line 322
    const/4 p1, 0x0

    if-eqz p0, :cond_11

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_a

    goto :goto_11

    .line 324
    :cond_a
    :try_start_a
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->countArchivePages(Ljava/io/File;)I

    move-result p0
    :try_end_e
    .catchall {:try_start_a .. :try_end_e} :catchall_f

    return p0

    .line 325
    :catchall_f
    move-exception p0

    .line 326
    return p1

    .line 322
    :cond_11
    :goto_11
    return p1
.end method

.method private static countPdfPages(Ljava/io/File;)I
    .registers 10

    .line 343
    nop

    .line 345
    const/4 v0, 0x0

    :try_start_2
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    .line 346
    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-gtz v5, :cond_d

    return v0

    .line 347
    :cond_d
    nop

    .line 348
    const/high16 v5, 0x200000

    int-to-long v5, v5

    cmp-long v7, v1, v5

    if-gtz v7, :cond_1b

    .line 349
    long-to-int v2, v1

    invoke-static {p0, v3, v4, v2}, Lde/telekom/epub/ui/manga/MangaStore;->readFully(Ljava/io/File;JI)[B

    move-result-object p0

    goto :goto_36

    .line 351
    :cond_1b
    const/high16 v5, 0x100000

    invoke-static {p0, v3, v4, v5}, Lde/telekom/epub/ui/manga/MangaStore;->readFully(Ljava/io/File;JI)[B

    move-result-object v3

    .line 352
    int-to-long v6, v5

    sub-long/2addr v1, v6

    invoke-static {p0, v1, v2, v5}, Lde/telekom/epub/ui/manga/MangaStore;->readFully(Ljava/io/File;JI)[B

    move-result-object p0

    .line 353
    array-length v1, v3

    array-length v2, p0

    add-int/2addr v1, v2

    new-array v1, v1, [B

    .line 354
    array-length v2, v3

    invoke-static {v3, v0, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 355
    array-length v2, v3

    array-length v3, p0

    invoke-static {p0, v0, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_35
    .catchall {:try_start_2 .. :try_end_35} :catchall_bc

    move-object p0, v1

    .line 359
    :goto_36
    nop

    .line 360
    if-nez p0, :cond_3a

    return v0

    .line 361
    :cond_3a
    nop

    .line 362
    nop

    .line 363
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_3f
    add-int/lit8 v4, v1, 0x5

    array-length v5, p0

    if-ge v4, v5, :cond_b8

    .line 364
    aget-byte v5, p0, v1

    const/16 v6, 0x2f

    if-eq v5, v6, :cond_4c

    goto/16 :goto_b5

    .line 365
    :cond_4c
    const-string v5, "/Count"

    invoke-static {p0, v1, v5}, Lde/telekom/epub/ui/manga/MangaStore;->matches([BILjava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_87

    .line 366
    add-int/lit8 v4, v1, 0x6

    .line 367
    :goto_56
    array-length v5, p0

    if-ge v4, v5, :cond_64

    aget-byte v5, p0, v4

    invoke-static {v5}, Lde/telekom/epub/ui/manga/MangaStore;->isWs(B)Z

    move-result v5

    if-eqz v5, :cond_64

    add-int/lit8 v4, v4, 0x1

    goto :goto_56

    .line 368
    :cond_64
    nop

    .line 369
    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 370
    :goto_67
    array-length v7, p0

    if-ge v4, v7, :cond_81

    aget-byte v7, p0, v4

    const/16 v8, 0x30

    if-lt v7, v8, :cond_81

    const/16 v8, 0x39

    if-gt v7, v8, :cond_81

    const/4 v8, 0x7

    if-ge v5, v8, :cond_81

    .line 371
    mul-int/lit8 v6, v6, 0xa

    add-int/lit8 v7, v7, -0x30

    add-int/2addr v6, v7

    .line 372
    add-int/lit8 v4, v4, 0x1

    .line 373
    add-int/lit8 v5, v5, 0x1

    goto :goto_67

    .line 375
    :cond_81
    if-lez v5, :cond_86

    if-le v6, v2, :cond_86

    move v2, v6

    .line 376
    :cond_86
    goto :goto_b5

    :cond_87
    const-string v5, "/Type"

    invoke-static {p0, v1, v5}, Lde/telekom/epub/ui/manga/MangaStore;->matches([BILjava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_86

    .line 377
    nop

    .line 378
    :goto_90
    array-length v5, p0

    if-ge v4, v5, :cond_9e

    aget-byte v5, p0, v4

    invoke-static {v5}, Lde/telekom/epub/ui/manga/MangaStore;->isWs(B)Z

    move-result v5

    if-eqz v5, :cond_9e

    add-int/lit8 v4, v4, 0x1

    goto :goto_90

    .line 379
    :cond_9e
    const-string v5, "/Page"

    invoke-static {p0, v4, v5}, Lde/telekom/epub/ui/manga/MangaStore;->matches([BILjava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b5

    add-int/lit8 v4, v4, 0x5

    array-length v5, p0

    if-ge v4, v5, :cond_b3

    aget-byte v4, p0, v4

    .line 380
    invoke-static {v4}, Lde/telekom/epub/ui/manga/MangaStore;->isNameChar(B)Z

    move-result v4

    if-nez v4, :cond_b5

    .line 381
    :cond_b3
    add-int/lit8 v3, v3, 0x1

    .line 363
    :cond_b5
    :goto_b5
    add-int/lit8 v1, v1, 0x1

    goto :goto_3f

    .line 385
    :cond_b8
    if-lez v2, :cond_bb

    return v2

    .line 386
    :cond_bb
    return v3

    .line 357
    :catchall_bc
    move-exception p0

    .line 358
    return v0
.end method

.method static coverFile(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Ljava/io/File;
    .registers 6

    .line 445
    if-eqz p0, :cond_7a

    if-eqz p1, :cond_7a

    iget-object v0, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_7a

    .line 446
    :cond_d
    iget-object v0, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    .line 447
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "|"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v2, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "|v2"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 448
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "manga_covers"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 449
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_5d

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 450
    :cond_5d
    new-instance p0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaStore;->sha1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ".png"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p0

    .line 445
    :cond_7a
    :goto_7a
    const/4 p0, 0x0

    return-object p0
.end method

.method static decodeCover(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Landroid/graphics/Bitmap;
    .registers 3

    .line 454
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->coverFile(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Ljava/io/File;

    move-result-object p0

    .line 455
    const/4 p1, 0x0

    if-eqz p0, :cond_19

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_19

    .line 457
    :cond_e
    :try_start_e
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_16
    .catchall {:try_start_e .. :try_end_16} :catchall_17

    return-object p0

    .line 458
    :catchall_17
    move-exception p0

    .line 459
    return-object p1

    .line 455
    :cond_19
    :goto_19
    return-object p1
.end method

.method private static decodeFirstPage(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)Landroid/graphics/Bitmap;
    .registers 13

    .line 549
    nop

    .line 551
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 552
    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 553
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_e
    .catchall {:try_start_2 .. :try_end_e} :catchall_7f

    .line 554
    :try_start_e
    invoke-static {v3, v0, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_11
    .catchall {:try_start_e .. :try_end_11} :catchall_7d

    .line 555
    :try_start_11
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_15

    goto :goto_16

    :catchall_15
    move-exception v3

    .line 556
    :goto_16
    nop

    .line 557
    :try_start_17
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 558
    iget v1, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 559
    if-lez v3, :cond_7b

    if-gtz v1, :cond_20

    goto :goto_7b

    .line 560
    :cond_20
    nop

    .line 561
    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 562
    :goto_25
    div-int v3, v1, v2

    const/16 v4, 0x2d0

    if-le v3, v4, :cond_2e

    mul-int/lit8 v2, v2, 0x2

    goto :goto_25

    .line 563
    :cond_2e
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 564
    iput v2, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 565
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v2, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 566
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_3d
    .catchall {:try_start_17 .. :try_end_3d} :catchall_7f

    .line 567
    :try_start_3d
    invoke-static {v3, v0, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 568
    if-eqz p0, :cond_72

    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaPages;->isKccRotated(Ljava/lang/String;)Z

    move-result p1
    :try_end_4b
    .catchall {:try_start_3d .. :try_end_4b} :catchall_7d

    if-eqz p1, :cond_72

    .line 570
    :try_start_4d
    new-instance v9, Landroid/graphics/Matrix;

    invoke-direct {v9}, Landroid/graphics/Matrix;-><init>()V

    .line 571
    const/high16 p1, 0x42b40000    # 90.0f

    invoke-virtual {v9, p1}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 572
    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    const/4 v10, 0x1

    move-object v4, p0

    invoke-static/range {v4 .. v10}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 573
    if-eqz p1, :cond_6f

    if-eq p1, p0, :cond_6f

    .line 574
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_6e
    .catchall {:try_start_4d .. :try_end_6e} :catchall_70

    .line 575
    move-object p0, p1

    .line 577
    :cond_6f
    :goto_6f
    goto :goto_72

    :catchall_70
    move-exception p1

    goto :goto_6f

    .line 579
    :cond_72
    :goto_72
    nop

    .line 583
    if-eqz v3, :cond_7a

    :try_start_75
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_78
    .catchall {:try_start_75 .. :try_end_78} :catchall_79

    goto :goto_7a

    :catchall_79
    move-exception p1

    .line 579
    :cond_7a
    :goto_7a
    return-object p0

    .line 583
    :cond_7b
    :goto_7b
    nop

    .line 559
    return-object v0

    .line 580
    :catchall_7d
    move-exception p0

    goto :goto_81

    :catchall_7f
    move-exception p0

    move-object v3, v0

    .line 581
    :goto_81
    nop

    .line 583
    if-eqz v3, :cond_89

    :try_start_84
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_87
    .catchall {:try_start_84 .. :try_end_87} :catchall_88

    goto :goto_89

    :catchall_88
    move-exception p0

    .line 581
    :cond_89
    :goto_89
    return-object v0
.end method

.method static ensureCover(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Z
    .registers 19

    .line 465
    move-object/from16 v0, p1

    const/4 v1, 0x0

    if-eqz p0, :cond_162

    if-eqz v0, :cond_162

    iget-object v2, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_11

    goto/16 :goto_162

    .line 466
    :cond_11
    invoke-static/range {p0 .. p1}, Lde/telekom/epub/ui/manga/MangaStore;->coverFile(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Ljava/io/File;

    move-result-object v2

    .line 467
    if-nez v2, :cond_18

    return v1

    .line 468
    :cond_18
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    const-wide/16 v4, 0x0

    const/4 v6, 0x1

    if-eqz v3, :cond_2a

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v7

    cmp-long v3, v7, v4

    if-lez v3, :cond_2a

    return v6

    .line 469
    :cond_2a
    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    .line 470
    const-string v3, "PDF"

    iget-object v7, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->format:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_43

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-static {v0, v2}, Lde/telekom/epub/ui/manga/MangaStore;->ensurePdfCover(Ljava/io/File;Ljava/io/File;)Z

    move-result v0

    return v0

    .line 471
    :cond_43
    const-string v3, "CBZ"

    iget-object v7, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->format:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_58

    const-string v3, "EPUB"

    iget-object v7, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->format:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_58

    return v1

    .line 472
    :cond_58
    nop

    .line 474
    const/4 v3, 0x0

    :try_start_5a
    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaPages;->open(Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaPages$Archive;

    move-result-object v7
    :try_end_60
    .catchall {:try_start_5a .. :try_end_60} :catchall_13c

    .line 475
    if-nez v7, :cond_68

    .line 510
    if-eqz v7, :cond_67

    invoke-virtual {v7}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 475
    :cond_67
    return v1

    .line 476
    :cond_68
    :try_start_68
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 477
    iget-object v8, v7, Lde/telekom/epub/ui/manga/MangaPages$Archive;->coverEntry:Ljava/lang/String;

    if-eqz v8, :cond_76

    iget-object v8, v7, Lde/telekom/epub/ui/manga/MangaPages$Archive;->coverEntry:Ljava/lang/String;

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 478
    :cond_76
    iget-object v8, v7, Lde/telekom/epub/ui/manga/MangaPages$Archive;->entries:[Ljava/lang/String;

    array-length v9, v8

    const/4 v10, 0x0

    :goto_7a
    if-ge v10, v9, :cond_8a

    aget-object v11, v8, v10

    .line 479
    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_87

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 478
    :cond_87
    add-int/lit8 v10, v10, 0x1

    goto :goto_7a

    .line 481
    :cond_8a
    iget-object v8, v7, Lde/telekom/epub/ui/manga/MangaPages$Archive;->zip:Ljava/util/zip/ZipFile;

    .line 482
    nop

    .line 483
    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_8f
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-ge v9, v11, :cond_133

    const/4 v11, 0x5

    if-ge v10, v11, :cond_133

    .line 484
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v8, v11}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v11

    .line 485
    if-nez v11, :cond_a5

    goto :goto_c9

    .line 486
    :cond_a5
    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v12

    cmp-long v14, v12, v4

    if-lez v14, :cond_b8

    invoke-virtual {v11}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v12

    const-wide/16 v14, 0x400

    cmp-long v16, v12, v14

    if-gez v16, :cond_b8

    goto :goto_c9

    .line 487
    :cond_b8
    add-int/lit8 v10, v10, 0x1

    .line 488
    invoke-static {v8, v11}, Lde/telekom/epub/ui/manga/MangaStore;->decodeFirstPage(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)Landroid/graphics/Bitmap;

    move-result-object v11

    .line 489
    if-nez v11, :cond_c1

    goto :goto_c9

    .line 490
    :cond_c1
    const/16 v12, 0x1e0

    invoke-static {v11, v12}, Lde/telekom/epub/ui/manga/MangaStore;->toGrayscale(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v11

    .line 491
    if-nez v11, :cond_cc

    .line 483
    :goto_c9
    add-int/lit8 v9, v9, 0x1

    goto :goto_8f

    .line 492
    :cond_cc
    new-instance v0, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ".tmp"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_e8
    .catchall {:try_start_68 .. :try_end_e8} :catchall_139

    .line 493
    nop

    .line 495
    :try_start_e9
    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_ee
    .catchall {:try_start_e9 .. :try_end_ee} :catchall_124

    .line 496
    :try_start_ee
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v9, 0x64

    invoke-virtual {v11, v3, v9, v8}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 497
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->flush()V

    .line 498
    invoke-virtual {v0, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_101

    .line 499
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 501
    :cond_101
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_110

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2
    :try_end_10b
    .catchall {:try_start_ee .. :try_end_10b} :catchall_120

    cmp-long v0, v2, v4

    if-lez v0, :cond_110

    const/4 v1, 0x1

    .line 503
    :cond_110
    :try_start_110
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V
    :try_end_113
    .catchall {:try_start_110 .. :try_end_113} :catchall_114

    goto :goto_115

    :catchall_114
    move-exception v0

    .line 504
    :goto_115
    :try_start_115
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_118
    .catchall {:try_start_115 .. :try_end_118} :catchall_119

    goto :goto_11a

    :catchall_119
    move-exception v0

    .line 510
    :goto_11a
    if-eqz v7, :cond_11f

    invoke-virtual {v7}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 501
    :cond_11f
    return v1

    .line 503
    :catchall_120
    move-exception v0

    move-object v2, v0

    move-object v3, v8

    goto :goto_126

    :catchall_124
    move-exception v0

    move-object v2, v0

    :goto_126
    if-eqz v3, :cond_12d

    :try_start_128
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_12b
    .catchall {:try_start_128 .. :try_end_12b} :catchall_12c

    goto :goto_12d

    :catchall_12c
    move-exception v0

    .line 504
    :cond_12d
    :goto_12d
    :try_start_12d
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_130
    .catchall {:try_start_12d .. :try_end_130} :catchall_131

    goto :goto_132

    :catchall_131
    move-exception v0

    .line 505
    :goto_132
    :try_start_132
    throw v2
    :try_end_133
    .catchall {:try_start_132 .. :try_end_133} :catchall_139

    .line 510
    :cond_133
    if-eqz v7, :cond_15a

    invoke-virtual {v7}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    goto :goto_15a

    .line 507
    :catchall_139
    move-exception v0

    move-object v3, v7

    goto :goto_13d

    :catchall_13c
    move-exception v0

    .line 508
    :goto_13d
    :try_start_13d
    const-string v2, "TOLINO_MANGA"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cover extract failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_155
    .catchall {:try_start_13d .. :try_end_155} :catchall_15b

    .line 510
    if-eqz v3, :cond_15a

    invoke-virtual {v3}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 512
    :cond_15a
    :goto_15a
    return v1

    .line 510
    :catchall_15b
    move-exception v0

    if-eqz v3, :cond_161

    invoke-virtual {v3}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 511
    :cond_161
    throw v0

    .line 465
    :cond_162
    :goto_162
    return v1
.end method

.method private static ensurePdfCover(Ljava/io/File;Ljava/io/File;)Z
    .registers 10

    .line 516
    nop

    .line 517
    nop

    .line 518
    nop

    .line 519
    nop

    .line 521
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_6
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaPages;->open(Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaPages$Archive;

    move-result-object p0
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_ca

    .line 522
    if-nez p0, :cond_15

    .line 541
    nop

    .line 542
    if-eqz p0, :cond_12

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 543
    :cond_12
    nop

    .line 544
    nop

    .line 522
    return v0

    .line 523
    :cond_15
    const/16 v2, 0x1e0

    :try_start_17
    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaPages;->loadCover(Lde/telekom/epub/ui/manga/MangaPages$Archive;I)Landroid/graphics/Bitmap;

    move-result-object v3
    :try_end_1b
    .catchall {:try_start_17 .. :try_end_1b} :catchall_c4

    .line 524
    if-nez v3, :cond_30

    .line 541
    nop

    .line 542
    if-eqz p0, :cond_23

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 543
    :cond_23
    if-eqz v3, :cond_2e

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_2e

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 544
    :cond_2e
    nop

    .line 524
    return v0

    .line 525
    :cond_30
    :try_start_30
    invoke-static {v3, v2}, Lde/telekom/epub/ui/manga/MangaStore;->toGrayscale(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_34
    .catchall {:try_start_30 .. :try_end_34} :catchall_c0

    .line 526
    if-nez v2, :cond_53

    .line 541
    nop

    .line 542
    if-eqz p0, :cond_3c

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 543
    :cond_3c
    if-eqz v3, :cond_47

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_47

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 544
    :cond_47
    if-eqz v2, :cond_52

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_52

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 526
    :cond_52
    return v0

    .line 527
    :cond_53
    :try_start_53
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".tmp"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 528
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_74
    .catchall {:try_start_53 .. :try_end_74} :catchall_bd

    .line 529
    :try_start_74
    sget-object v6, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v7, 0x64

    invoke-virtual {v2, v6, v7, v5}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 530
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->flush()V
    :try_end_7e
    .catchall {:try_start_74 .. :try_end_7e} :catchall_bb

    .line 531
    :try_start_7e
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_81
    .catchall {:try_start_7e .. :try_end_81} :catchall_82

    goto :goto_83

    :catchall_82
    move-exception v5

    .line 532
    :goto_83
    nop

    .line 533
    :try_start_84
    invoke-virtual {v4, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v5

    if-nez v5, :cond_8d

    .line 534
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 536
    :cond_8d
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_9e

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v4
    :try_end_97
    .catchall {:try_start_84 .. :try_end_97} :catchall_bd

    const-wide/16 v6, 0x0

    cmp-long p1, v4, v6

    if-lez p1, :cond_9e

    const/4 v0, 0x1

    .line 541
    :cond_9e
    nop

    .line 542
    if-eqz p0, :cond_a4

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 543
    :cond_a4
    if-eqz v3, :cond_af

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_af

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 544
    :cond_af
    if-eqz v2, :cond_ba

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_ba

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 536
    :cond_ba
    return v0

    .line 537
    :catchall_bb
    move-exception p1

    goto :goto_c8

    :catchall_bd
    move-exception p1

    move-object v5, v1

    goto :goto_c8

    :catchall_c0
    move-exception p1

    move-object v2, v1

    move-object v5, v2

    goto :goto_c8

    :catchall_c4
    move-exception p1

    move-object v2, v1

    move-object v3, v2

    move-object v5, v3

    :goto_c8
    move-object v1, p0

    goto :goto_ce

    :catchall_ca
    move-exception p1

    move-object v2, v1

    move-object v3, v2

    move-object v5, v3

    .line 538
    :goto_ce
    :try_start_ce
    const-string p0, "TOLINO_MANGA"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "pdf cover extract failed: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_e6
    .catchall {:try_start_ce .. :try_end_e6} :catchall_10a

    .line 539
    nop

    .line 541
    if-eqz v5, :cond_ee

    :try_start_e9
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_ec
    .catchall {:try_start_e9 .. :try_end_ec} :catchall_ed

    goto :goto_ee

    :catchall_ed
    move-exception p0

    .line 542
    :cond_ee
    :goto_ee
    if-eqz v1, :cond_f3

    invoke-virtual {v1}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 543
    :cond_f3
    if-eqz v3, :cond_fe

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_fe

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 544
    :cond_fe
    if-eqz v2, :cond_109

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_109

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 539
    :cond_109
    return v0

    .line 541
    :catchall_10a
    move-exception p0

    if-eqz v5, :cond_112

    :try_start_10d
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_110
    .catchall {:try_start_10d .. :try_end_110} :catchall_111

    goto :goto_112

    :catchall_111
    move-exception p1

    .line 542
    :cond_112
    :goto_112
    if-eqz v1, :cond_117

    invoke-virtual {v1}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 543
    :cond_117
    if-eqz v3, :cond_122

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_122

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 544
    :cond_122
    if-eqz v2, :cond_12d

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_12d

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 545
    :cond_12d
    throw p0
.end method

.method static ensureRoot()Z
    .registers 3

    .line 94
    :try_start_0
    sget-object v0, Lde/telekom/epub/ui/manga/MangaStore;->ROOT:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_b

    .line 95
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 97
    :cond_b
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    return v0

    .line 98
    :catchall_10
    move-exception v0

    .line 99
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mkdir failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TOLINO_MANGA"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    const/4 v0, 0x0

    return v0
.end method

.method private static formatOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 132
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 133
    const-string v0, ".pdf"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    const-string p0, "PDF"

    return-object p0

    .line 134
    :cond_f
    const-string v0, ".epub"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const-string p0, "EPUB"

    return-object p0

    .line 135
    :cond_1a
    const-string p0, "CBZ"

    return-object p0
.end method

.method private static isImageEntry(Ljava/lang/String;)Z
    .registers 7

    .line 139
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 140
    :cond_4
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 141
    const-string v1, "__macosx/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_41

    const-string v1, "/__macosx/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_19

    goto :goto_41

    .line 142
    :cond_19
    const/16 v1, 0x2f

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 143
    const-string v3, "."

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2e

    return v0

    .line 144
    :cond_2e
    sget-object v1, Lde/telekom/epub/ui/manga/MangaStore;->IMG_EXTS:[Ljava/lang/String;

    array-length v3, v1

    const/4 v4, 0x0

    :goto_32
    if-ge v4, v3, :cond_40

    aget-object v5, v1, v4

    .line 145
    invoke-virtual {p0, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3d

    return v2

    .line 144
    :cond_3d
    add-int/lit8 v4, v4, 0x1

    goto :goto_32

    .line 147
    :cond_40
    return v0

    .line 141
    :cond_41
    :goto_41
    return v0
.end method

.method private static isNameChar(B)Z
    .registers 2

    .line 402
    const/16 v0, 0x61

    if-lt p0, v0, :cond_8

    const/16 v0, 0x7a

    if-le p0, v0, :cond_1c

    :cond_8
    const/16 v0, 0x41

    if-lt p0, v0, :cond_10

    const/16 v0, 0x5a

    if-le p0, v0, :cond_1c

    :cond_10
    const/16 v0, 0x30

    if-lt p0, v0, :cond_18

    const/16 v0, 0x39

    if-le p0, v0, :cond_1c

    :cond_18
    const/16 v0, 0x5f

    if-ne p0, v0, :cond_1e

    :cond_1c
    const/4 p0, 0x1

    goto :goto_1f

    :cond_1e
    const/4 p0, 0x0

    :goto_1f
    return p0
.end method

.method static isSupported(Ljava/io/File;)Z
    .registers 6

    .line 121
    const/4 v0, 0x0

    if-eqz p0, :cond_2f

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_2f

    .line 122
    :cond_a
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    .line 123
    const-string v1, "."

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_17

    return v0

    .line 124
    :cond_17
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 125
    sget-object v1, Lde/telekom/epub/ui/manga/MangaStore;->EXTS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_1f
    if-ge v3, v2, :cond_2e

    aget-object v4, v1, v3

    .line 126
    invoke-virtual {p0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2b

    const/4 p0, 0x1

    return p0

    .line 125
    :cond_2b
    add-int/lit8 v3, v3, 0x1

    goto :goto_1f

    .line 128
    :cond_2e
    return v0

    .line 121
    :cond_2f
    :goto_2f
    return v0
.end method

.method private static isWs(B)Z
    .registers 2

    .line 398
    const/16 v0, 0x20

    if-eq p0, v0, :cond_13

    const/16 v0, 0xa

    if-eq p0, v0, :cond_13

    const/16 v0, 0xd

    if-eq p0, v0, :cond_13

    const/16 v0, 0x9

    if-ne p0, v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 p0, 0x1

    :goto_14
    return p0
.end method

.method static loadSeries(Landroid/content/Context;Ljava/lang/String;)Lde/telekom/epub/ui/manga/MangaStore$Series;
    .registers 4

    .line 193
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 194
    :cond_4
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 195
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_10

    return-object v0

    .line 196
    :cond_10
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_26

    .line 197
    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/MangaStore;->buildSeries(Landroid/content/Context;Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaStore$Series;

    move-result-object p0

    .line 198
    if-eqz p0, :cond_25

    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_25

    move-object v0, p0

    :cond_25
    return-object v0

    .line 200
    :cond_26
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaStore;->isSupported(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_30

    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/MangaStore;->buildSeries(Landroid/content/Context;Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaStore$Series;

    move-result-object v0

    :cond_30
    return-object v0
.end method

.method private static lower(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 117
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_b

    :cond_5
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    :goto_b
    return-object p0
.end method

.method static markOpened(Landroid/content/Context;Ljava/io/File;I)V
    .registers 10

    .line 276
    const-string v0, "total:"

    const-string v1, "page:"

    if-eqz p0, :cond_c9

    if-nez p1, :cond_a

    goto/16 :goto_c9

    .line 278
    :cond_a
    :try_start_a
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 279
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    .line 280
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-interface {p0, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 281
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p0, v5, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 282
    if-gtz v4, :cond_69

    .line 283
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lde/telekom/epub/ui/manga/MangaStore;->formatOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v4}, Lde/telekom/epub/ui/manga/MangaStore;->countPages(Ljava/io/File;Ljava/lang/String;)I

    move-result v4

    .line 284
    if-lez v4, :cond_69

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 286
    :cond_69
    if-lez p2, :cond_6c

    goto :goto_71

    :cond_6c
    if-lez v3, :cond_70

    move p2, v3

    goto :goto_71

    :cond_70
    const/4 p2, 0x1

    .line 287
    :goto_71
    if-lez v4, :cond_76

    if-le p2, v4, :cond_76

    goto :goto_77

    .line 288
    :cond_76
    move v4, p2

    :goto_77
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 289
    invoke-interface {p0, p2, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "last:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 290
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaStore;->seriesIdFor(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 291
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_ae
    .catchall {:try_start_a .. :try_end_ae} :catchall_af

    .line 294
    goto :goto_c8

    .line 292
    :catchall_af
    move-exception p0

    .line 293
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "save progress failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_MANGA"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 295
    :goto_c8
    return-void

    .line 276
    :cond_c9
    :goto_c9
    return-void
.end method

.method private static matches([BILjava/lang/String;)Z
    .registers 7

    .line 390
    const/4 v0, 0x0

    if-ltz p1, :cond_24

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v1, p1

    array-length v2, p0

    if-le v1, v2, :cond_c

    goto :goto_24

    .line 391
    :cond_c
    const/4 v1, 0x0

    :goto_d
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 392
    add-int v2, p1, v1

    aget-byte v2, p0, v2

    invoke-virtual {p2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    int-to-byte v3, v3

    if-eq v2, v3, :cond_1f

    return v0

    .line 391
    :cond_1f
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 394
    :cond_22
    const/4 p0, 0x1

    return p0

    .line 390
    :cond_24
    :goto_24
    return v0
.end method

.method static naturalCompare(Ljava/lang/String;Ljava/lang/String;)I
    .registers 9

    .line 620
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 621
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaStore;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 622
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 623
    :goto_a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_92

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_92

    .line 624
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 625
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 626
    const/16 v4, 0x30

    if-lt v2, v4, :cond_88

    const/16 v5, 0x39

    if-gt v2, v5, :cond_88

    if-lt v3, v4, :cond_88

    if-gt v3, v5, :cond_88

    .line 627
    move v2, v0

    .line 628
    :goto_2b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_40

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-lt v3, v4, :cond_40

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-gt v3, v5, :cond_40

    add-int/lit8 v2, v2, 0x1

    goto :goto_2b

    .line 629
    :cond_40
    move v3, v1

    .line 630
    :goto_41
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v3, v6, :cond_56

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-lt v6, v4, :cond_56

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-gt v6, v5, :cond_56

    add-int/lit8 v3, v3, 0x1

    goto :goto_41

    .line 631
    :cond_56
    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v4, "^0+(?!$)"

    const-string v5, ""

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 632
    invoke-virtual {p1, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 633
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    if-eq v4, v5, :cond_7e

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p1

    sub-int/2addr p0, p1

    return p0

    .line 634
    :cond_7e
    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    .line 635
    if-eqz v0, :cond_85

    return v0

    .line 636
    :cond_85
    move v0, v2

    move v1, v3

    goto :goto_90

    .line 637
    :cond_88
    if-eq v2, v3, :cond_8c

    sub-int/2addr v2, v3

    return v2

    .line 638
    :cond_8c
    add-int/lit8 v0, v0, 0x1

    .line 639
    add-int/lit8 v1, v1, 0x1

    .line 641
    :goto_90
    goto/16 :goto_a

    .line 642
    :cond_92
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    sub-int/2addr p0, p1

    return p0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 113
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "tolino_manga"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static readFully(Ljava/io/File;JI)[B
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 406
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 408
    const-wide/16 v1, 0x0

    move-wide v3, v1

    .line 409
    :goto_8
    cmp-long p0, v3, p1

    if-gez p0, :cond_19

    .line 410
    sub-long v5, p1, v3

    :try_start_e
    invoke-virtual {v0, v5, v6}, Ljava/io/FileInputStream;->skip(J)J

    move-result-wide v5

    .line 411
    cmp-long p0, v5, v1

    if-gtz p0, :cond_17

    goto :goto_19

    .line 412
    :cond_17
    add-long/2addr v3, v5

    .line 413
    goto :goto_8

    .line 414
    :cond_19
    :goto_19
    new-array p0, p3, [B

    .line 415
    const/4 p1, 0x0

    const/4 p2, 0x0

    .line 416
    :goto_1d
    if-ge p2, p3, :cond_2a

    .line 417
    sub-int v1, p3, p2

    invoke-virtual {v0, p0, p2, v1}, Ljava/io/FileInputStream;->read([BII)I

    move-result v1
    :try_end_25
    .catchall {:try_start_e .. :try_end_25} :catchall_3e

    .line 418
    if-gez v1, :cond_28

    goto :goto_2a

    .line 419
    :cond_28
    add-int/2addr p2, v1

    .line 420
    goto :goto_1d

    .line 421
    :cond_2a
    :goto_2a
    if-ne p2, p3, :cond_32

    .line 426
    :try_start_2c
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_30

    goto :goto_31

    :catchall_30
    move-exception p1

    .line 421
    :goto_31
    return-object p0

    .line 422
    :cond_32
    :try_start_32
    new-array p3, p2, [B

    .line 423
    invoke-static {p0, p1, p3, p1, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_37
    .catchall {:try_start_32 .. :try_end_37} :catchall_3e

    .line 424
    nop

    .line 426
    :try_start_38
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_3b
    .catchall {:try_start_38 .. :try_end_3b} :catchall_3c

    goto :goto_3d

    :catchall_3c
    move-exception p0

    .line 424
    :goto_3d
    return-object p3

    .line 426
    :catchall_3e
    move-exception p0

    :try_start_3f
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_42
    .catchall {:try_start_3f .. :try_end_42} :catchall_43

    goto :goto_44

    :catchall_43
    move-exception p1

    .line 427
    :goto_44
    goto :goto_46

    :goto_45
    throw p0

    :goto_46
    goto :goto_45
.end method

.method static runAsync(Ljava/lang/Runnable;)V
    .registers 3

    .line 106
    :try_start_0
    sget-object v0, Lde/telekom/epub/ui/manga/MangaStore;->POOL:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 109
    goto :goto_1f

    .line 107
    :catchall_6
    move-exception p0

    .line 108
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "async failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "TOLINO_MANGA"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    :goto_1f
    return-void
.end method

.method static savePage(Landroid/content/Context;Ljava/io/File;I)V
    .registers 6

    .line 299
    if-eqz p0, :cond_63

    if-eqz p1, :cond_63

    if-gtz p2, :cond_7

    goto :goto_63

    .line 301
    :cond_7
    :try_start_7
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 302
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "page:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 303
    invoke-interface {p0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "last:"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 304
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaStore;->seriesIdFor(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 305
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_48
    .catchall {:try_start_7 .. :try_end_48} :catchall_49

    .line 308
    goto :goto_62

    .line 306
    :catchall_49
    move-exception p0

    .line 307
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "save page failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_MANGA"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    :goto_62
    return-void

    .line 299
    :cond_63
    :goto_63
    return-void
.end method

.method static savedPage(Landroid/content/Context;Ljava/io/File;)I
    .registers 5

    .line 312
    const/4 v0, 0x0

    if-eqz p0, :cond_28

    if-nez p1, :cond_6

    goto :goto_28

    .line 314
    :cond_6
    :try_start_6
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "page:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_25
    .catchall {:try_start_6 .. :try_end_25} :catchall_26

    return p0

    .line 315
    :catchall_26
    move-exception p0

    .line 316
    return v0

    .line 312
    :cond_28
    :goto_28
    return v0
.end method

.method static scan(Landroid/content/Context;)Ljava/util/ArrayList;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList<",
            "Lde/telekom/epub/ui/manga/MangaStore$Series;",
            ">;"
        }
    .end annotation

    .line 165
    invoke-static {}, Lde/telekom/epub/ui/manga/MangaStore;->ensureRoot()Z

    .line 166
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 168
    :try_start_8
    sget-object v1, Lde/telekom/epub/ui/manga/MangaStore;->ROOT:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 169
    if-nez v1, :cond_11

    return-object v0

    .line 170
    :cond_11
    array-length v2, v1

    const/4 v3, 0x0

    :goto_13
    if-ge v3, v2, :cond_52

    aget-object v4, v1, v3

    .line 171
    if-eqz v4, :cond_4f

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "."

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_26

    goto :goto_4f

    .line 172
    :cond_26
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_3e

    .line 173
    invoke-static {p0, v4}, Lde/telekom/epub/ui/manga/MangaStore;->buildSeries(Landroid/content/Context;Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaStore$Series;

    move-result-object v4

    .line 174
    if-eqz v4, :cond_4e

    iget-object v5, v4, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_4e

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4e

    .line 175
    :cond_3e
    invoke-static {v4}, Lde/telekom/epub/ui/manga/MangaStore;->isSupported(Ljava/io/File;)Z

    move-result v5

    if-eqz v5, :cond_4e

    .line 176
    invoke-static {p0, v4}, Lde/telekom/epub/ui/manga/MangaStore;->buildSeries(Landroid/content/Context;Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaStore$Series;

    move-result-object v4

    .line 177
    if-eqz v4, :cond_4f

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_4d
    .catchall {:try_start_8 .. :try_end_4d} :catchall_53

    goto :goto_4f

    .line 175
    :cond_4e
    :goto_4e
    nop

    .line 170
    :cond_4f
    :goto_4f
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    .line 182
    :cond_52
    goto :goto_6c

    .line 180
    :catchall_53
    move-exception p0

    .line 181
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "scan failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "TOLINO_MANGA"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    :goto_6c
    new-instance p0, Lde/telekom/epub/ui/manga/MangaStore$1;

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaStore$1;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 189
    return-object v0
.end method

.method private static seriesIdFor(Ljava/io/File;)Ljava/lang/String;
    .registers 4

    .line 156
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 157
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    .line 158
    if-eqz p0, :cond_1b

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/ui/manga/MangaStore;->ROOT:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 159
    return-object v0

    .line 161
    :cond_1b
    if-eqz p0, :cond_21

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    :cond_21
    return-object v0
.end method

.method private static sha1(Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 434
    :try_start_0
    const-string v0, "SHA-1"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 435
    const-string v1, "UTF-8"

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    .line 436
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 437
    array-length v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_18
    if-ge v4, v2, :cond_33

    aget-byte v5, v0, v4

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v7, "%02x"

    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/Object;

    invoke-static {v5}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v5

    aput-object v5, v8, v3

    invoke-static {v6, v7, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_18

    .line 438
    :cond_33
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_37
    .catchall {:try_start_0 .. :try_end_37} :catchall_38

    return-object p0

    .line 439
    :catchall_38
    move-exception v0

    .line 440
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static stripExt(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 151
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 152
    if-lez v0, :cond_d

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_d
    return-object p0
.end method

.method private static toGrayscale(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .registers 14

    .line 588
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 589
    :cond_4
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    .line 590
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    .line 591
    if-lez v1, :cond_8e

    if-gtz v2, :cond_12

    goto/16 :goto_8e

    .line 592
    :cond_12
    nop

    .line 593
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 594
    if-le v3, p1, :cond_1d

    int-to-float p1, p1

    int-to-float v3, v3

    div-float/2addr p1, v3

    goto :goto_1f

    :cond_1d
    const/high16 p1, 0x3f800000    # 1.0f

    .line 595
    :goto_1f
    int-to-float v1, v1

    mul-float v1, v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/4 v3, 0x1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 596
    int-to-float v2, v2

    mul-float v2, v2, p1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 597
    invoke-static {p0, v1, p1, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 598
    if-nez v4, :cond_3d

    return-object v0

    .line 599
    :cond_3d
    mul-int p0, v1, p1

    new-array v0, p0, [I

    .line 600
    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v5, v0

    move v7, v1

    move v10, v1

    move v11, p1

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 601
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_4d
    if-ge v3, p0, :cond_7c

    .line 602
    aget v4, v0, v3

    .line 603
    shr-int/lit8 v5, v4, 0x10

    const/16 v6, 0xff

    and-int/2addr v5, v6

    .line 604
    shr-int/lit8 v7, v4, 0x8

    and-int/2addr v7, v6

    .line 605
    and-int/2addr v4, v6

    .line 606
    mul-int/lit8 v5, v5, 0x4d

    mul-int/lit16 v7, v7, 0x96

    add-int/2addr v5, v7

    mul-int/lit8 v4, v4, 0x1d

    add-int/2addr v5, v4

    shr-int/lit8 v4, v5, 0x8

    .line 608
    add-int/lit8 v4, v4, -0x80

    mul-int/lit8 v4, v4, 0x76

    div-int/lit8 v4, v4, 0x64

    add-int/lit16 v4, v4, 0x80

    .line 609
    if-gez v4, :cond_6f

    const/4 v4, 0x0

    .line 610
    :cond_6f
    if-le v4, v6, :cond_72

    goto :goto_73

    :cond_72
    move v6, v4

    .line 611
    :goto_73
    invoke-static {v6, v6, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    aput v4, v0, v3

    .line 601
    add-int/lit8 v3, v3, 0x1

    goto :goto_4d

    .line 613
    :cond_7c
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, p1, p0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 614
    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v4, p0

    move-object v5, v0

    move v7, v1

    move v10, v1

    move v11, p1

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 615
    return-object p0

    .line 591
    :cond_8e
    :goto_8e
    return-object v0
.end method
