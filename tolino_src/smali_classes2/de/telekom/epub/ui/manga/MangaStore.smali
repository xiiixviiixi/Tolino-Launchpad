.class final Lde/telekom/epub/ui/manga/MangaStore;
.super Ljava/lang/Object;
.source "MangaStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/manga/MangaStore$Series;,
        Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;,
        Lde/telekom/epub/ui/manga/MangaStore$Volume;
    }
.end annotation


# static fields
.field static final ANILIST_COVER_FILE:Ljava/lang/String; = "cover.jpg"

.field private static final COVER_CACHE:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final COVER_CACHE_BYTES:I = 0x400000

.field static final COVER_FILE:Ljava/lang/String; = ".cover.png"

.field private static final COVER_ORIG_MARKER:Ljava/lang/String; = ".coverorig"

.field private static final COVER_REMOVED_MARKER:Ljava/lang/String; = ".coverremoved"

.field static final COVER_SOURCE_ANILIST:Ljava/lang/String; = "anilist"

.field private static final COVER_SOURCE_FILE:Ljava/lang/String; = ".coversource"

.field static final COVER_SOURCE_MAIN:Ljava/lang/String; = "source"

.field static final COVER_SOURCE_REMOVED:Ljava/lang/String; = "removed"

.field private static final COVER_URL_FILE:Ljava/lang/String; = ".coverurl"

.field private static final EXTS:[Ljava/lang/String;

.field private static final IMG_EXTS:[Ljava/lang/String;

.field private static final LIBRARY_META_FILE:Ljava/lang/String; = ".raku.json"

.field private static final MAX_COVER_BYTES:I = 0x1000000

.field private static final POOL:Ljava/util/concurrent/ExecutorService;

.field private static final PREFS:Ljava/lang/String; = "tolino_manga"

.field private static final RAKU_DB:Ljava/lang/String; = "/storage/sdcard1/koreader/rakuyomi/database.db"

.field static final ROOT:Ljava/io/File;

.field static final STATUS_FINISHED:I = 0x2

.field static final STATUS_READING:I = 0x1

.field static final STATUS_UNREAD:I = 0x0

.field static final TAG:Ljava/lang/String; = "TOLINO_MANGA"


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 42
    new-instance v0, Ljava/io/File;

    const-string v1, "/storage/sdcard1/manga"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/ui/manga/MangaStore;->ROOT:Ljava/io/File;

    .line 44
    const-string v0, ".epub"

    const-string v1, ".pdf"

    const-string v2, ".cbz"

    const-string v3, ".cbr"

    const-string v4, ".zip"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/manga/MangaStore;->EXTS:[Ljava/lang/String;

    .line 45
    const-string v1, ".jpg"

    const-string v2, ".jpeg"

    const-string v3, ".png"

    const-string v4, ".webp"

    const-string v5, ".gif"

    const-string v6, ".bmp"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/manga/MangaStore;->IMG_EXTS:[Ljava/lang/String;

    .line 46
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/manga/MangaStore;->POOL:Ljava/util/concurrent/ExecutorService;

    .line 48
    new-instance v0, Lde/telekom/epub/ui/manga/MangaStore$1;

    const/high16 v1, 0x400000

    invoke-direct {v0, v1}, Lde/telekom/epub/ui/manga/MangaStore$1;-><init>(I)V

    sput-object v0, Lde/telekom/epub/ui/manga/MangaStore;->COVER_CACHE:Landroid/util/LruCache;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static buildSeries(Landroid/content/Context;Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaStore$Series;
    .registers 18

    .line 409
    invoke-static/range {p0 .. p0}, Lde/telekom/epub/ui/manga/MangaStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 410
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

    .line 411
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    const/4 v4, 0x0

    if-eqz v2, :cond_33

    invoke-static/range {p1 .. p1}, Lde/telekom/epub/ui/manga/MangaStore;->readLibraryInfo(Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    move-result-object v2

    if-eqz v2, :cond_33

    const/4 v2, 0x1

    goto :goto_34

    :cond_33
    const/4 v2, 0x0

    :goto_34
    iput-boolean v2, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->library:Z

    .line 412
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 413
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->isDirectory()Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_69

    .line 414
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v5

    .line 415
    if-nez v5, :cond_49

    return-object v6

    .line 416
    :cond_49
    array-length v7, v5

    const/4 v8, 0x0

    :goto_4b
    if-ge v8, v7, :cond_75

    aget-object v9, v5, v8

    .line 417
    if-eqz v9, :cond_66

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "."

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_66

    invoke-static {v9}, Lde/telekom/epub/ui/manga/MangaStore;->isSupported(Ljava/io/File;)Z

    move-result v10

    if-eqz v10, :cond_66

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 416
    :cond_66
    add-int/lit8 v8, v8, 0x1

    goto :goto_4b

    .line 419
    :cond_69
    invoke-static/range {p1 .. p1}, Lde/telekom/epub/ui/manga/MangaStore;->isSupported(Ljava/io/File;)Z

    move-result v5

    if-eqz v5, :cond_75

    .line 420
    move-object/from16 v5, p1

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_76

    .line 419
    :cond_75
    nop

    .line 422
    :goto_76
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_88

    .line 423
    iget-boolean v0, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->library:Z

    if-nez v0, :cond_81

    return-object v6

    .line 424
    :cond_81
    const-string v0, "ONLINE"

    iput-object v0, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->format:Ljava/lang/String;

    .line 425
    iput v4, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->status:I

    .line 426
    return-object v1

    .line 428
    :cond_88
    new-instance v5, Lde/telekom/epub/ui/manga/MangaStore$4;

    invoke-direct {v5}, Lde/telekom/epub/ui/manga/MangaStore$4;-><init>()V

    invoke-static {v2, v5}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 435
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "last:"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v7, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 436
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "opened:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-wide/16 v8, 0x0

    invoke-interface {v0, v7, v8, v9}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v7

    iput-wide v7, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->lastOpened:J

    .line 437
    nop

    .line 438
    nop

    .line 439
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    :goto_cb
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-ge v7, v10, :cond_27c

    .line 440
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/io/File;

    .line 441
    new-instance v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lde/telekom/epub/ui/manga/MangaStore;->stripExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lde/telekom/epub/ui/manga/MangaStore;->formatOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v11, v10, v12, v13}, Lde/telekom/epub/ui/manga/MangaStore$Volume;-><init>(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    .line 442
    if-nez v7, :cond_f2

    iget-object v12, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->format:Ljava/lang/String;

    iput-object v12, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->format:Ljava/lang/String;

    .line 443
    :cond_f2
    invoke-virtual {v10}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v12

    .line 444
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "page:"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v0, v13, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v13

    iput v13, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    .line 445
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "total:"

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v0, v13, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v13

    .line 446
    nop

    .line 449
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "pagesig:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 450
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 p1, v7

    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "|"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v10}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 451
    if-lez v13, :cond_16a

    const/4 v6, 0x0

    invoke-interface {v0, v3, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_16b

    const/4 v7, 0x1

    goto :goto_16c

    :cond_16a
    const/4 v6, 0x0

    :cond_16b
    const/4 v7, 0x0

    .line 452
    :goto_16c
    if-nez v7, :cond_219

    .line 453
    const-string v7, "CBZ"

    iget-object v6, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->format:Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_18c

    const-string v6, "EPUB"

    iget-object v7, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->format:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_18c

    const-string v6, "PDF"

    iget-object v7, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->format:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_195

    .line 454
    :cond_18c
    iget-object v6, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->format:Ljava/lang/String;

    invoke-static {v10, v6}, Lde/telekom/epub/ui/manga/MangaStore;->countPages(Ljava/io/File;Ljava/lang/String;)I

    move-result v6

    .line 455
    if-lez v6, :cond_195

    goto :goto_196

    .line 457
    :cond_195
    move v6, v13

    :goto_196
    if-gtz v6, :cond_1bd

    .line 458
    iget-object v6, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->format:Ljava/lang/String;

    invoke-static {v10, v6}, Lde/telekom/epub/ui/manga/MangaStore;->countPages(Ljava/io/File;Ljava/lang/String;)I

    move-result v6

    .line 459
    if-lez v6, :cond_20b

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v7, v10, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_20b

    .line 460
    :cond_1bd
    if-eq v6, v13, :cond_20b

    .line 462
    if-le v13, v6, :cond_1d2

    iget v7, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    if-lez v7, :cond_1d2

    .line 463
    iget v7, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    sub-int/2addr v13, v6

    sub-int/2addr v7, v13

    iput v7, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    .line 464
    iget v7, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    if-gez v7, :cond_1d2

    const/4 v7, 0x0

    iput v7, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    .line 466
    :cond_1d2
    iget v7, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    if-le v7, v6, :cond_1d8

    iput v6, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    .line 467
    :cond_1d8
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v7, v10, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    iget v13, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    invoke-interface {v7, v10, v13}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 469
    :cond_20b
    :goto_20b
    move v13, v6

    if-lez v13, :cond_219

    .line 470
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 473
    :cond_219
    iput v13, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    .line 474
    iget v3, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-lez v3, :cond_229

    iget v3, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    iget v4, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-le v3, v4, :cond_229

    iget v3, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    iput v3, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    .line 475
    :cond_229
    iget v3, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    if-lez v3, :cond_22e

    const/4 v8, 0x1

    .line 476
    :cond_22e
    iget v3, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-lez v3, :cond_23a

    iget v3, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    iget v4, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-lt v3, v4, :cond_23a

    const/4 v7, 0x1

    goto :goto_23b

    :cond_23a
    const/4 v7, 0x0

    .line 477
    :goto_23b
    if-nez v7, :cond_23e

    const/4 v9, 0x0

    .line 478
    :cond_23e
    iget v3, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->totalPages:I

    iget v4, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    add-int/2addr v3, v4

    iput v3, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->totalPages:I

    .line 479
    iget v3, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-lez v3, :cond_257

    .line 480
    iget v3, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->readPages:I

    iget v4, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    iget v6, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    add-int/2addr v3, v4

    iput v3, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->readPages:I

    goto :goto_262

    .line 481
    :cond_257
    iget v3, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    if-lez v3, :cond_262

    .line 482
    iget v3, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->readPages:I

    iget v4, v11, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    add-int/2addr v3, v4

    iput v3, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->readPages:I

    .line 484
    :cond_262
    :goto_262
    if-eqz v5, :cond_26f

    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26f

    move/from16 v4, p1

    iput v4, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->lastVolumeIndex:I

    goto :goto_271

    :cond_26f
    move/from16 v4, p1

    .line 485
    :goto_271
    iget-object v3, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 439
    add-int/lit8 v7, v4, 0x1

    const/4 v4, 0x0

    const/4 v6, 0x0

    goto/16 :goto_cb

    .line 487
    :cond_27c
    if-nez v8, :cond_282

    .line 488
    const/4 v0, 0x0

    iput v0, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->status:I

    goto :goto_28b

    .line 489
    :cond_282
    if-eqz v9, :cond_288

    .line 490
    const/4 v0, 0x2

    iput v0, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->status:I

    goto :goto_28b

    .line 492
    :cond_288
    const/4 v0, 0x1

    iput v0, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->status:I

    .line 494
    :goto_28b
    return-object v1
.end method

.method private static chapterExtension(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 151
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 152
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 153
    const-string v1, ".cbz"

    if-ltz v0, :cond_31

    .line 154
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 155
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_30

    const-string v0, ".epub"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_30

    const-string v0, ".zip"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_30

    const-string v0, ".pdf"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 156
    :cond_30
    return-object p0

    .line 159
    :cond_31
    return-object v1
.end method

.method static chapterTarget(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .registers 5

    .line 164
    const-string v0, "Manga"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/MangaStore;->safeMangaName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 165
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Chapter"

    invoke-static {p1, v1}, Lde/telekom/epub/ui/manga/MangaStore;->safeMangaName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p2}, Lde/telekom/epub/ui/manga/MangaStore;->chapterExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 166
    new-instance p2, Ljava/io/File;

    new-instance v0, Ljava/io/File;

    sget-object v1, Lde/telekom/epub/ui/manga/MangaStore;->ROOT:Ljava/io/File;

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p2, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p2
.end method

.method private static copyDatabaseForLookup(Landroid/content/Context;Ljava/io/File;)Z
    .registers 10

    .line 1245
    nop

    .line 1246
    nop

    .line 1248
    const/4 p0, 0x0

    const/4 v0, 0x0

    :try_start_4
    new-instance v1, Ljava/io/File;

    const-string v2, "/storage/sdcard1/koreader/rakuyomi/database.db"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1249
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_14

    .line 1267
    nop

    .line 1268
    nop

    .line 1249
    return p0

    .line 1250
    :cond_14
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    long-to-int v3, v2

    const-wide/16 v4, 0x0

    invoke-static {v1, v4, v5, v3}, Lde/telekom/epub/ui/manga/MangaStore;->readFully(Ljava/io/File;JI)[B

    move-result-object v1

    .line 1251
    if-eqz v1, :cond_7e

    array-length v2, v1

    if-nez v2, :cond_25

    goto :goto_7e

    .line 1252
    :cond_25
    const/4 v2, 0x0

    :goto_26
    add-int/lit8 v3, v2, 0x6

    array-length v4, v1

    const/4 v5, 0x1

    if-gt v3, v4, :cond_68

    .line 1253
    aget-byte v3, v1, v2

    const/16 v4, 0x53

    if-ne v3, v4, :cond_66

    add-int/lit8 v3, v2, 0x1

    aget-byte v3, v1, v3

    const/16 v4, 0x54

    if-ne v3, v4, :cond_66

    add-int/lit8 v3, v2, 0x2

    aget-byte v3, v1, v3

    const/16 v6, 0x52

    if-ne v3, v6, :cond_66

    add-int/lit8 v3, v2, 0x3

    aget-byte v3, v1, v3

    const/16 v6, 0x49

    if-ne v3, v6, :cond_66

    add-int/lit8 v3, v2, 0x4

    aget-byte v3, v1, v3

    const/16 v6, 0x43

    if-ne v3, v6, :cond_66

    add-int/lit8 v3, v2, 0x5

    aget-byte v6, v1, v3

    if-ne v6, v4, :cond_66

    .line 1255
    const/4 v4, 0x0

    :goto_59
    const/4 v6, 0x6

    if-ge v4, v6, :cond_65

    add-int v6, v2, v4

    const/16 v7, 0x20

    aput-byte v7, v1, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_59

    .line 1256
    :cond_65
    move v2, v3

    .line 1252
    :cond_66
    add-int/2addr v2, v5

    goto :goto_26

    .line 1259
    :cond_68
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_6d
    .catchall {:try_start_4 .. :try_end_6d} :catchall_81

    .line 1260
    :try_start_6d
    invoke-virtual {v2, v1}, Ljava/io/FileOutputStream;->write([B)V

    .line 1261
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V
    :try_end_73
    .catchall {:try_start_6d .. :try_end_73} :catchall_7b

    .line 1262
    nop

    .line 1267
    nop

    .line 1268
    :try_start_75
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_78
    .catchall {:try_start_75 .. :try_end_78} :catchall_79

    goto :goto_7a

    :catchall_79
    move-exception p0

    .line 1262
    :goto_7a
    return v5

    .line 1263
    :catchall_7b
    move-exception p1

    move-object v0, v2

    goto :goto_82

    .line 1267
    :cond_7e
    :goto_7e
    nop

    .line 1268
    nop

    .line 1251
    return p0

    .line 1263
    :catchall_81
    move-exception p1

    .line 1264
    :goto_82
    :try_start_82
    const-string v1, "TOLINO_MANGA"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "database copy failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9a
    .catchall {:try_start_82 .. :try_end_9a} :catchall_a4

    .line 1265
    nop

    .line 1267
    nop

    .line 1268
    if-eqz v0, :cond_a3

    :try_start_9e
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_a1
    .catchall {:try_start_9e .. :try_end_a1} :catchall_a2

    goto :goto_a3

    :catchall_a2
    move-exception p1

    .line 1265
    :cond_a3
    :goto_a3
    return p0

    .line 1267
    :catchall_a4
    move-exception p0

    .line 1268
    if-eqz v0, :cond_ac

    :try_start_a7
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_aa
    .catchall {:try_start_a7 .. :try_end_aa} :catchall_ab

    goto :goto_ac

    :catchall_ab
    move-exception p1

    .line 1269
    :cond_ac
    :goto_ac
    goto :goto_ae

    :goto_ad
    throw p0

    :goto_ae
    goto :goto_ad
.end method

.method private static countArchivePages(Ljava/io/File;)I
    .registers 3

    .line 633
    nop

    .line 635
    const/4 v0, 0x0

    :try_start_2
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaPages;->open(Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaPages$Archive;

    move-result-object p0
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_15

    .line 636
    if-nez p0, :cond_9

    goto :goto_d

    :cond_9
    :try_start_9
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->pageCount()I

    move-result v0
    :try_end_d
    .catchall {:try_start_9 .. :try_end_d} :catchall_13

    .line 640
    :goto_d
    if-eqz p0, :cond_12

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 636
    :cond_12
    return v0

    .line 637
    :catchall_13
    move-exception v1

    goto :goto_17

    :catchall_15
    move-exception p0

    const/4 p0, 0x0

    .line 638
    :goto_17
    nop

    .line 640
    if-eqz p0, :cond_1d

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 638
    :cond_1d
    return v0
.end method

.method static countPages(Ljava/io/File;Ljava/lang/String;)I
    .registers 3

    .line 624
    const/4 p1, 0x0

    if-eqz p0, :cond_11

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_a

    goto :goto_11

    .line 626
    :cond_a
    :try_start_a
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->countArchivePages(Ljava/io/File;)I

    move-result p0
    :try_end_e
    .catchall {:try_start_a .. :try_end_e} :catchall_f

    return p0

    .line 627
    :catchall_f
    move-exception p0

    .line 628
    return p1

    .line 624
    :cond_11
    :goto_11
    return p1
.end method

.method private static countPdfPages(Ljava/io/File;)I
    .registers 10

    .line 645
    nop

    .line 647
    const/4 v0, 0x0

    :try_start_2
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    .line 648
    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-gtz v5, :cond_d

    return v0

    .line 649
    :cond_d
    nop

    .line 650
    const/high16 v5, 0x200000

    int-to-long v5, v5

    cmp-long v7, v1, v5

    if-gtz v7, :cond_1b

    .line 651
    long-to-int v2, v1

    invoke-static {p0, v3, v4, v2}, Lde/telekom/epub/ui/manga/MangaStore;->readFully(Ljava/io/File;JI)[B

    move-result-object p0

    goto :goto_36

    .line 653
    :cond_1b
    const/high16 v5, 0x100000

    invoke-static {p0, v3, v4, v5}, Lde/telekom/epub/ui/manga/MangaStore;->readFully(Ljava/io/File;JI)[B

    move-result-object v3

    .line 654
    int-to-long v6, v5

    sub-long/2addr v1, v6

    invoke-static {p0, v1, v2, v5}, Lde/telekom/epub/ui/manga/MangaStore;->readFully(Ljava/io/File;JI)[B

    move-result-object p0

    .line 655
    array-length v1, v3

    array-length v2, p0

    add-int/2addr v1, v2

    new-array v1, v1, [B

    .line 656
    array-length v2, v3

    invoke-static {v3, v0, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 657
    array-length v2, v3

    array-length v3, p0

    invoke-static {p0, v0, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_35
    .catchall {:try_start_2 .. :try_end_35} :catchall_bc

    move-object p0, v1

    .line 661
    :goto_36
    nop

    .line 662
    if-nez p0, :cond_3a

    return v0

    .line 663
    :cond_3a
    nop

    .line 664
    nop

    .line 665
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_3f
    add-int/lit8 v4, v1, 0x5

    array-length v5, p0

    if-ge v4, v5, :cond_b8

    .line 666
    aget-byte v5, p0, v1

    const/16 v6, 0x2f

    if-eq v5, v6, :cond_4c

    goto/16 :goto_b5

    .line 667
    :cond_4c
    const-string v5, "/Count"

    invoke-static {p0, v1, v5}, Lde/telekom/epub/ui/manga/MangaStore;->matches([BILjava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_87

    .line 668
    add-int/lit8 v4, v1, 0x6

    .line 669
    :goto_56
    array-length v5, p0

    if-ge v4, v5, :cond_64

    aget-byte v5, p0, v4

    invoke-static {v5}, Lde/telekom/epub/ui/manga/MangaStore;->isWs(B)Z

    move-result v5

    if-eqz v5, :cond_64

    add-int/lit8 v4, v4, 0x1

    goto :goto_56

    .line 670
    :cond_64
    nop

    .line 671
    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 672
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

    .line 673
    mul-int/lit8 v6, v6, 0xa

    add-int/lit8 v7, v7, -0x30

    add-int/2addr v6, v7

    .line 674
    add-int/lit8 v4, v4, 0x1

    .line 675
    add-int/lit8 v5, v5, 0x1

    goto :goto_67

    .line 677
    :cond_81
    if-lez v5, :cond_86

    if-le v6, v2, :cond_86

    move v2, v6

    .line 678
    :cond_86
    goto :goto_b5

    :cond_87
    const-string v5, "/Type"

    invoke-static {p0, v1, v5}, Lde/telekom/epub/ui/manga/MangaStore;->matches([BILjava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_86

    .line 679
    nop

    .line 680
    :goto_90
    array-length v5, p0

    if-ge v4, v5, :cond_9e

    aget-byte v5, p0, v4

    invoke-static {v5}, Lde/telekom/epub/ui/manga/MangaStore;->isWs(B)Z

    move-result v5

    if-eqz v5, :cond_9e

    add-int/lit8 v4, v4, 0x1

    goto :goto_90

    .line 681
    :cond_9e
    const-string v5, "/Page"

    invoke-static {p0, v4, v5}, Lde/telekom/epub/ui/manga/MangaStore;->matches([BILjava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b5

    add-int/lit8 v4, v4, 0x5

    array-length v5, p0

    if-ge v4, v5, :cond_b3

    aget-byte v4, p0, v4

    .line 682
    invoke-static {v4}, Lde/telekom/epub/ui/manga/MangaStore;->isNameChar(B)Z

    move-result v4

    if-nez v4, :cond_b5

    .line 683
    :cond_b3
    add-int/lit8 v3, v3, 0x1

    .line 665
    :cond_b5
    :goto_b5
    add-int/lit8 v1, v1, 0x1

    goto :goto_3f

    .line 687
    :cond_b8
    if-lez v2, :cond_bb

    return v2

    .line 688
    :cond_bb
    return v3

    .line 659
    :catchall_bc
    move-exception p0

    .line 660
    return v0
.end method

.method private static coverCacheGet(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 2

    .line 792
    sget-object v0, Lde/telekom/epub/ui/manga/MangaStore;->COVER_CACHE:Landroid/util/LruCache;

    monitor-enter v0

    .line 793
    :try_start_3
    invoke-virtual {v0, p0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Bitmap;

    monitor-exit v0

    return-object p0

    .line 794
    :catchall_b
    move-exception p0

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p0
.end method

.method private static coverCachePut(Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .registers 3

    .line 798
    sget-object v0, Lde/telekom/epub/ui/manga/MangaStore;->COVER_CACHE:Landroid/util/LruCache;

    monitor-enter v0

    .line 799
    :try_start_3
    invoke-virtual {v0, p0, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 800
    monitor-exit v0

    .line 801
    return-void

    .line 800
    :catchall_8
    move-exception p0

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_8

    throw p0
.end method

.method static coverFile(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Ljava/io/File;
    .registers 8

    .line 759
    const/4 v0, 0x0

    if-eqz p0, :cond_11c

    if-nez p1, :cond_7

    goto/16 :goto_11c

    .line 760
    :cond_7
    iget-boolean v1, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->folder:Z

    if-nez v1, :cond_14

    iget-object v1, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_14

    return-object v0

    .line 761
    :cond_14
    iget-object v1, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1d

    goto :goto_26

    :cond_1d
    iget-object v0, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    .line 762
    :goto_26
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "|v6|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "|"

    if-eqz v0, :cond_62

    iget-object v3, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    if-nez v3, :cond_40

    goto :goto_62

    .line 763
    :cond_40
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_64

    :cond_62
    :goto_62
    const-string v0, "n"

    :goto_64
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 764
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaStore;->seriesCoverFile(Lde/telekom/epub/ui/manga/MangaStore$Series;)Ljava/io/File;

    move-result-object v1

    .line 765
    if-eqz v1, :cond_ac

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_ac

    .line 766
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "|c"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_eb

    .line 768
    :cond_ac
    iget-boolean v1, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->folder:Z

    if-eqz v1, :cond_bc

    new-instance v1, Ljava/io/File;

    iget-object p1, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaStore;->coverSource(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    goto :goto_be

    :cond_bc
    const-string p1, ""

    .line 769
    :goto_be
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_e1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "|r"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_e3

    :cond_e1
    const-string p1, "|n"

    :goto_e3
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 771
    :goto_eb
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "manga_covers"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 772
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_ff

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 773
    :cond_ff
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

    .line 759
    :cond_11c
    :goto_11c
    return-object v0
.end method

.method static coverSource(Ljava/io/File;)Ljava/lang/String;
    .registers 9

    .line 1323
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 1325
    :cond_5
    :try_start_5
    new-instance v1, Ljava/io/File;

    const-string v2, ".coversource"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1326
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_3f

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_3f

    .line 1327
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v6, 0x40

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v3, v2

    invoke-static {v1, v4, v5, v3}, Lde/telekom/epub/ui/manga/MangaStore;->readFully(Ljava/io/File;JI)[B

    move-result-object v1

    .line 1328
    if-eqz v1, :cond_3f

    .line 1329
    new-instance v2, Ljava/lang/String;

    const-string v3, "UTF-8"

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 1330
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_3f

    return-object v1

    .line 1333
    :cond_3f
    new-instance v1, Ljava/io/File;

    const-string v2, ".coverremoved"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_4f

    const-string p0, "removed"

    return-object p0

    .line 1334
    :cond_4f
    new-instance v1, Ljava/io/File;

    const-string v2, ".coverorig"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_5f

    const-string p0, "source"
    :try_end_5e
    .catchall {:try_start_5 .. :try_end_5e} :catchall_60

    return-object p0

    .line 1336
    :cond_5f
    goto :goto_61

    .line 1335
    :catchall_60
    move-exception p0

    .line 1337
    :goto_61
    return-object v0
.end method

.method static coverUrlForSeries(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Ljava/lang/String;
    .registers 6

    .line 1307
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 1308
    :cond_4
    iget-boolean v1, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->folder:Z

    if-eqz v1, :cond_f

    new-instance v0, Ljava/io/File;

    iget-object v1, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1309
    :cond_f
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaStore;->readCoverUrlFromDir(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 1310
    if-nez v1, :cond_33

    if-eqz v0, :cond_33

    .line 1311
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaStore;->readLibraryInfo(Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    move-result-object v2

    .line 1312
    if-eqz v2, :cond_33

    iget-object v3, v2, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->coverUrl:Ljava/lang/String;

    if-eqz v3, :cond_33

    iget-object v3, v2, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->coverUrl:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_33

    .line 1313
    iget-object v1, v2, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->coverUrl:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 1316
    :cond_33
    if-nez v1, :cond_3b

    iget-object p1, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->lookupCoverUrlFromDb(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1317
    :cond_3b
    if-eqz v1, :cond_48

    if-eqz v0, :cond_48

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-eqz p0, :cond_48

    invoke-static {v0, v1}, Lde/telekom/epub/ui/manga/MangaStore;->rememberCoverUrlInDir(Ljava/io/File;Ljava/lang/String;)V

    .line 1318
    :cond_48
    return-object v1
.end method

.method static decodeCover(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Landroid/graphics/Bitmap;
    .registers 6

    .line 777
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->coverFile(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Ljava/io/File;

    move-result-object p0

    .line 778
    const/4 p1, 0x0

    if-eqz p0, :cond_56

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_56

    .line 779
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 780
    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaStore;->coverCacheGet(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 781
    if-eqz v1, :cond_46

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_46

    return-object v1

    .line 783
    :cond_46
    :try_start_46
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 784
    if-eqz p0, :cond_53

    invoke-static {v0, p0}, Lde/telekom/epub/ui/manga/MangaStore;->coverCachePut(Ljava/lang/String;Landroid/graphics/Bitmap;)V
    :try_end_53
    .catchall {:try_start_46 .. :try_end_53} :catchall_54

    .line 785
    :cond_53
    return-object p0

    .line 786
    :catchall_54
    move-exception p0

    .line 787
    return-object p1

    .line 778
    :cond_56
    :goto_56
    return-object p1
.end method

.method private static decodeFirstPage(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)Landroid/graphics/Bitmap;
    .registers 13

    .line 1724
    nop

    .line 1726
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 1727
    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 1728
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_e
    .catchall {:try_start_2 .. :try_end_e} :catchall_7f

    .line 1729
    :try_start_e
    invoke-static {v3, v0, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_11
    .catchall {:try_start_e .. :try_end_11} :catchall_7d

    .line 1730
    :try_start_11
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_15

    goto :goto_16

    :catchall_15
    move-exception v3

    .line 1731
    :goto_16
    nop

    .line 1732
    :try_start_17
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 1733
    iget v1, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 1734
    if-lez v3, :cond_7b

    if-gtz v1, :cond_20

    goto :goto_7b

    .line 1735
    :cond_20
    nop

    .line 1736
    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1737
    :goto_25
    div-int v3, v1, v2

    const/16 v4, 0x2d0

    if-le v3, v4, :cond_2e

    mul-int/lit8 v2, v2, 0x2

    goto :goto_25

    .line 1738
    :cond_2e
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 1739
    iput v2, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 1740
    sget-object v2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object v2, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 1741
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_3d
    .catchall {:try_start_17 .. :try_end_3d} :catchall_7f

    .line 1742
    :try_start_3d
    invoke-static {v3, v0, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 1743
    if-eqz p0, :cond_72

    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaPages;->isKccRotated(Ljava/lang/String;)Z

    move-result p1
    :try_end_4b
    .catchall {:try_start_3d .. :try_end_4b} :catchall_7d

    if-eqz p1, :cond_72

    .line 1745
    :try_start_4d
    new-instance v9, Landroid/graphics/Matrix;

    invoke-direct {v9}, Landroid/graphics/Matrix;-><init>()V

    .line 1746
    const/high16 p1, 0x42b40000    # 90.0f

    invoke-virtual {v9, p1}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 1747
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

    .line 1748
    if-eqz p1, :cond_6f

    if-eq p1, p0, :cond_6f

    .line 1749
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_6e
    .catchall {:try_start_4d .. :try_end_6e} :catchall_70

    .line 1750
    move-object p0, p1

    .line 1752
    :cond_6f
    :goto_6f
    goto :goto_72

    :catchall_70
    move-exception p1

    goto :goto_6f

    .line 1754
    :cond_72
    :goto_72
    nop

    .line 1758
    if-eqz v3, :cond_7a

    :try_start_75
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_78
    .catchall {:try_start_75 .. :try_end_78} :catchall_79

    goto :goto_7a

    :catchall_79
    move-exception p1

    .line 1754
    :cond_7a
    :goto_7a
    return-object p0

    .line 1758
    :cond_7b
    :goto_7b
    nop

    .line 1734
    return-object v0

    .line 1755
    :catchall_7d
    move-exception p0

    goto :goto_81

    :catchall_7f
    move-exception p0

    move-object v3, v0

    .line 1756
    :goto_81
    nop

    .line 1758
    if-eqz v3, :cond_89

    :try_start_84
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_87
    .catchall {:try_start_84 .. :try_end_87} :catchall_88

    goto :goto_89

    :catchall_88
    move-exception p0

    .line 1756
    :cond_89
    :goto_89
    return-object v0
.end method

.method private static decodeHighResCover(Ljava/io/File;II)Landroid/graphics/Bitmap;
    .registers 10

    .line 864
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    .line 865
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 866
    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 867
    invoke-static {p0, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 868
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 869
    iget v1, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 870
    if-lez v3, :cond_7a

    if-gtz v1, :cond_19

    goto :goto_7a

    .line 871
    :cond_19
    nop

    .line 872
    nop

    .line 873
    if-gt v3, p1, :cond_23

    if-le v1, p2, :cond_20

    goto :goto_23

    :cond_20
    move p1, v1

    move p2, v3

    goto :goto_41

    .line 874
    :cond_23
    :goto_23
    int-to-float p1, p1

    int-to-float v4, v3

    div-float/2addr p1, v4

    int-to-float p2, p2

    int-to-float v5, v1

    div-float/2addr p2, v5

    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 875
    mul-float v4, v4, p1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 876
    mul-float v5, v5, p1

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 878
    :goto_41
    const/4 v4, 0x1

    .line 879
    :goto_42
    mul-int/lit8 v5, v4, 0x2

    div-int v6, v3, v5

    if-lt v6, p2, :cond_4e

    div-int v6, v1, v5

    if-lt v6, p1, :cond_4e

    move v4, v5

    goto :goto_42

    .line 880
    :cond_4e
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 881
    iput v4, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 882
    sget-object v3, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object v3, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 883
    invoke-static {p0, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 884
    if-nez p0, :cond_60

    return-object v0

    .line 885
    :cond_60
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-ne v1, p2, :cond_6d

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-ne v1, p1, :cond_6d

    return-object p0

    .line 886
    :cond_6d
    invoke-static {p0, p2, p1, v2}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 887
    if-eqz p1, :cond_79

    if-eq p1, p0, :cond_79

    .line 888
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_78
    .catchall {:try_start_1 .. :try_end_78} :catchall_7b

    .line 889
    return-object p1

    .line 891
    :cond_79
    return-object p0

    .line 870
    :cond_7a
    :goto_7a
    return-object v0

    .line 892
    :catchall_7b
    move-exception p0

    .line 893
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "sleep cover decode failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_MANGA"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 894
    return-object v0
.end method

.method private static decodeSampledFile(Ljava/io/File;I)Landroid/graphics/Bitmap;
    .registers 6

    .line 805
    const/4 v0, 0x0

    if-eqz p0, :cond_3f

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_3f

    .line 806
    :cond_a
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    .line 807
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 808
    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 809
    invoke-static {p0, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 810
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 811
    iget v1, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 812
    if-lez v3, :cond_3e

    if-gtz v1, :cond_22

    goto :goto_3e

    .line 813
    :cond_22
    nop

    .line 814
    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 815
    :goto_27
    div-int v1, v0, v2

    if-le v1, p1, :cond_2e

    mul-int/lit8 v2, v2, 0x2

    goto :goto_27

    .line 816
    :cond_2e
    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 817
    iput v2, p1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 818
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v0, p1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 819
    invoke-static {p0, p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 812
    :cond_3e
    :goto_3e
    return-object v0

    .line 805
    :cond_3f
    :goto_3f
    return-object v0
.end method

.method private static deleteLinkedOnline(Landroid/content/Context;Ljava/io/File;)V
    .registers 4

    .line 295
    if-eqz p0, :cond_5c

    if-nez p1, :cond_5

    goto :goto_5c

    .line 297
    :cond_5
    :try_start_5
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 298
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "raku:file:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 299
    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 300
    if-nez v0, :cond_28

    return-void

    .line 301
    :cond_28
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 302
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_36

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 303
    :cond_36
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_41
    .catchall {:try_start_5 .. :try_end_41} :catchall_42

    .line 306
    goto :goto_5b

    .line 304
    :catchall_42
    move-exception p0

    .line 305
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "delete linked online failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_MANGA"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    :goto_5b
    return-void

    .line 295
    :cond_5c
    :goto_5c
    return-void
.end method

.method private static deleteProgress(Landroid/content/Context;Ljava/io/File;)V
    .registers 4

    .line 1605
    if-eqz p0, :cond_4a

    if-nez p1, :cond_5

    goto :goto_4a

    .line 1607
    :cond_5
    :try_start_5
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "page:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1608
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "total:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1609
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 1610
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_46
    .catchall {:try_start_5 .. :try_end_46} :catchall_47

    goto :goto_48

    .line 1611
    :catchall_47
    move-exception p0

    :goto_48
    nop

    .line 1612
    return-void

    .line 1605
    :cond_4a
    :goto_4a
    return-void
.end method

.method private static deleteRecursive(Ljava/io/File;)V
    .registers 4

    .line 1689
    if-eqz p0, :cond_25

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_25

    .line 1690
    :cond_9
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 1691
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 1692
    if-eqz v0, :cond_21

    .line 1693
    const/4 v1, 0x0

    :goto_16
    array-length v2, v0

    if-ge v1, v2, :cond_21

    aget-object v2, v0, v1

    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaStore;->deleteRecursive(Ljava/io/File;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    .line 1696
    :cond_21
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 1697
    return-void

    .line 1689
    :cond_25
    :goto_25
    return-void
.end method

.method static deleteSeries(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Z
    .registers 10

    .line 565
    const-string v0, "TOLINO_MANGA"

    const/4 v1, 0x0

    if-eqz p0, :cond_159

    if-eqz p1, :cond_159

    iget-object v2, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    if-nez v2, :cond_d

    goto/16 :goto_159

    .line 566
    :cond_d
    new-instance v2, Ljava/io/File;

    iget-object v3, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 567
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_1b

    return v1

    .line 568
    :cond_1b
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->coverFile(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Ljava/io/File;

    move-result-object v3

    .line 570
    const/4 v4, 0x1

    :try_start_20
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v5
    :try_end_24
    .catchall {:try_start_20 .. :try_end_24} :catchall_13c

    const-string v6, "last:"

    if-eqz v5, :cond_ad

    :try_start_28
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaStore;->isLibrarySeries(Lde/telekom/epub/ui/manga/MangaStore$Series;)Z

    move-result v5

    if-eqz v5, :cond_ad

    .line 571
    const/4 v3, 0x0

    :goto_2f
    iget-object v5, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v3, v5, :cond_5d

    .line 572
    iget-object v5, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    .line 573
    iget-object v7, v5, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-static {p0, v7}, Lde/telekom/epub/ui/manga/MangaStore;->deleteProgress(Landroid/content/Context;Ljava/io/File;)V

    .line 574
    iget-object v7, v5, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-static {p0, v7}, Lde/telekom/epub/ui/manga/MangaStore;->deleteLinkedOnline(Landroid/content/Context;Ljava/io/File;)V

    .line 575
    iget-object v7, v5, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    if-eqz v7, :cond_5a

    iget-object v7, v5, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_5a

    iget-object v5, v5, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 571
    :cond_5a
    add-int/lit8 v3, v3, 0x1

    goto :goto_2f

    .line 577
    :cond_5d
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 578
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "deleted downloaded chapters for "

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object p1, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " left="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 579
    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaStore;->downloadedChapterCount(Ljava/io/File;)I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 578
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 580
    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaStore;->downloadedChapterCount(Ljava/io/File;)I

    move-result p0

    if-nez p0, :cond_ac

    const/4 v1, 0x1

    :cond_ac
    return v1

    .line 582
    :cond_ad
    const/4 v5, 0x0

    :goto_ae
    iget-object v7, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v5, v7, :cond_d3

    .line 583
    iget-object v7, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    iget-object v7, v7, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-static {p0, v7}, Lde/telekom/epub/ui/manga/MangaStore;->deleteProgress(Landroid/content/Context;Ljava/io/File;)V

    .line 584
    iget-object v7, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    iget-object v7, v7, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-static {p0, v7}, Lde/telekom/epub/ui/manga/MangaStore;->deleteLinkedOnline(Landroid/content/Context;Ljava/io/File;)V

    .line 582
    add-int/lit8 v5, v5, 0x1

    goto :goto_ae

    .line 586
    :cond_d3
    if-eqz v3, :cond_de

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_de

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 587
    :cond_de
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 588
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-eqz p0, :cond_10a

    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaStore;->deleteRecursive(Ljava/io/File;)V

    goto :goto_10d

    .line 589
    :cond_10a
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 590
    :goto_10d
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "delete series "

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object p1, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " ok="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_12b

    const/4 v1, 0x1

    :cond_12b
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 591
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p0
    :try_end_13a
    .catchall {:try_start_28 .. :try_end_13a} :catchall_13c

    xor-int/2addr p0, v4

    return p0

    .line 592
    :catchall_13c
    move-exception p0

    .line 593
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "delete series failed: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 594
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p0

    xor-int/2addr p0, v4

    return p0

    .line 565
    :cond_159
    :goto_159
    return v1
.end method

.method static deleteVolume(Landroid/content/Context;Ljava/io/File;)Z
    .registers 8

    .line 545
    const/4 v0, 0x0

    if-eqz p0, :cond_66

    if-eqz p1, :cond_66

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_c

    goto :goto_66

    .line 547
    :cond_c
    :try_start_c
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 548
    const/4 v2, 0x1

    if-eqz v1, :cond_2d

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_2d

    .line 549
    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_2d

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    sget-object v4, Lde/telekom/epub/ui/manga/MangaStore;->ROOT:Ljava/io/File;

    invoke-virtual {v3, v4}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2d

    const/4 v3, 0x1

    goto :goto_2e

    :cond_2d
    const/4 v3, 0x0

    .line 550
    :goto_2e
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaStore;->seriesIdFor(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    .line 551
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result v5

    if-nez v5, :cond_39

    return v0

    .line 552
    :cond_39
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->deleteProgress(Landroid/content/Context;Ljava/io/File;)V

    .line 553
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->deleteLinkedOnline(Landroid/content/Context;Ljava/io/File;)V

    .line 554
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v4, p1}, Lde/telekom/epub/ui/manga/MangaStore;->removeLastIf(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 555
    if-eqz v3, :cond_4b

    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/MangaStore;->removeEmptySeries(Landroid/content/Context;Ljava/io/File;)V
    :try_end_4b
    .catchall {:try_start_c .. :try_end_4b} :catchall_4c

    .line 556
    :cond_4b
    return v2

    .line 557
    :catchall_4c
    move-exception p0

    .line 558
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "delete volume failed: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_MANGA"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 559
    return v0

    .line 545
    :cond_66
    :goto_66
    return v0
.end method

.method static downloadOriginalCover(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;Ljava/lang/String;)Z
    .registers 6

    .line 1393
    const/4 v0, 0x0

    if-eqz p0, :cond_5e

    if-nez p1, :cond_6

    goto :goto_5e

    .line 1394
    :cond_6
    nop

    .line 1395
    if-eqz p2, :cond_13

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_17

    :cond_13
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->coverUrlForSeries(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Ljava/lang/String;

    move-result-object p2

    .line 1396
    :cond_17
    if-eqz p2, :cond_5d

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_24

    goto :goto_5d

    .line 1397
    :cond_24
    iget-boolean v1, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->folder:Z

    if-eqz v1, :cond_30

    new-instance v1, Ljava/io/File;

    iget-object v2, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_31

    :cond_30
    const/4 v1, 0x0

    .line 1398
    :goto_31
    if-eqz v1, :cond_5c

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_3a

    goto :goto_5c

    .line 1399
    :cond_3a
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lde/telekom/epub/ui/manga/MangaStore;->rememberCoverUrlInDir(Ljava/io/File;Ljava/lang/String;)V

    .line 1400
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->coverFile(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Ljava/io/File;

    move-result-object p0

    .line 1401
    if-eqz p0, :cond_50

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_50

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 1402
    :cond_50
    iget-object p0, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {v1, p0, p1, p2}, Lde/telekom/epub/ui/manga/MangaStore;->saveCoverToDir(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0

    .line 1398
    :cond_5c
    :goto_5c
    return v0

    .line 1396
    :cond_5d
    :goto_5d
    return v0

    .line 1393
    :cond_5e
    :goto_5e
    return v0
.end method

.method static downloadedChapterCount(Ljava/io/File;)I
    .registers 8

    .line 1149
    const/4 v0, 0x0

    if-eqz p0, :cond_35

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_35

    .line 1151
    :cond_a
    :try_start_a
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 1152
    if-nez p0, :cond_11

    return v0

    .line 1153
    :cond_11
    nop

    .line 1154
    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_15
    if-ge v2, v1, :cond_32

    aget-object v4, p0, v2

    .line 1155
    if-eqz v4, :cond_2f

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "."

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2f

    invoke-static {v4}, Lde/telekom/epub/ui/manga/MangaStore;->isSupported(Ljava/io/File;)Z

    move-result v4
    :try_end_2b
    .catchall {:try_start_a .. :try_end_2b} :catchall_33

    if-eqz v4, :cond_2f

    add-int/lit8 v3, v3, 0x1

    .line 1154
    :cond_2f
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    .line 1157
    :cond_32
    return v3

    .line 1158
    :catchall_33
    move-exception p0

    .line 1159
    return v0

    .line 1149
    :cond_35
    :goto_35
    return v0
.end method

.method static declared-synchronized ensureCover(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Z
    .registers 21

    move-object/from16 v1, p1

    const-class v2, Lde/telekom/epub/ui/manga/MangaStore;

    monitor-enter v2

    .line 900
    const/4 v3, 0x0

    if-eqz p0, :cond_28b

    if-nez v1, :cond_c

    goto/16 :goto_28b

    .line 901
    :cond_c
    :try_start_c
    iget-object v0, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/16 v4, 0x3c0

    const/16 v5, 0x1e0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eqz v0, :cond_d4

    .line 902
    iget-boolean v0, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->folder:Z
    :try_end_1e
    .catchall {:try_start_c .. :try_end_1e} :catchall_288

    if-nez v0, :cond_22

    monitor-exit v2

    return v3

    .line 903
    :cond_22
    :try_start_22
    invoke-static/range {p0 .. p1}, Lde/telekom/epub/ui/manga/MangaStore;->coverFile(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Ljava/io/File;

    move-result-object v0

    .line 904
    if-eqz v0, :cond_38

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v10

    if-eqz v10, :cond_38

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v10
    :try_end_32
    .catchall {:try_start_22 .. :try_end_32} :catchall_288

    cmp-long v12, v10, v6

    if-lez v12, :cond_38

    monitor-exit v2

    return v9

    .line 905
    :cond_38
    :try_start_38
    invoke-static/range {p1 .. p1}, Lde/telekom/epub/ui/manga/MangaStore;->seriesCoverFile(Lde/telekom/epub/ui/manga/MangaStore$Series;)Ljava/io/File;

    move-result-object v1
    :try_end_3c
    .catchall {:try_start_38 .. :try_end_3c} :catchall_288

    .line 906
    if-nez v1, :cond_40

    monitor-exit v2

    return v3

    .line 907
    :cond_40
    nop

    .line 908
    nop

    .line 910
    :try_start_42
    invoke-static {v1, v4}, Lde/telekom/epub/ui/manga/MangaStore;->decodeSampledFile(Ljava/io/File;I)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_46
    .catchall {:try_start_42 .. :try_end_46} :catchall_8a

    .line 911
    if-eqz v1, :cond_73

    .line 912
    :try_start_48
    invoke-static {v1, v5}, Lde/telekom/epub/ui/manga/MangaStore;->toGrayscale(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 913
    if-eqz v8, :cond_73

    invoke-static {v0, v8}, Lde/telekom/epub/ui/manga/MangaStore;->writeCoverPng(Ljava/io/File;Landroid/graphics/Bitmap;)Z

    move-result v0
    :try_end_52
    .catchall {:try_start_48 .. :try_end_52} :catchall_6c

    if-eqz v0, :cond_73

    .line 918
    if-eqz v1, :cond_5f

    :try_start_56
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_5f

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 919
    :cond_5f
    if-eqz v8, :cond_6a

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_6a

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_6a
    .catchall {:try_start_56 .. :try_end_6a} :catchall_288

    .line 913
    :cond_6a
    monitor-exit v2

    return v9

    .line 915
    :catchall_6c
    move-exception v0

    move-object/from16 v18, v8

    move-object v8, v1

    move-object/from16 v1, v18

    goto :goto_8c

    .line 918
    :cond_73
    if-eqz v1, :cond_7e

    :try_start_75
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_7e

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 919
    :cond_7e
    if-eqz v8, :cond_ba

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_ba

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_89
    .catchall {:try_start_75 .. :try_end_89} :catchall_288

    goto :goto_ba

    .line 915
    :catchall_8a
    move-exception v0

    move-object v1, v8

    .line 916
    :goto_8c
    :try_start_8c
    const-string v4, "TOLINO_MANGA"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "local cover decode failed: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a4
    .catchall {:try_start_8c .. :try_end_a4} :catchall_bc

    .line 918
    if-eqz v8, :cond_af

    :try_start_a6
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_af

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->recycle()V

    .line 919
    :cond_af
    if-eqz v1, :cond_ba

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_ba

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_ba
    .catchall {:try_start_a6 .. :try_end_ba} :catchall_288

    .line 921
    :cond_ba
    :goto_ba
    monitor-exit v2

    return v3

    .line 918
    :catchall_bc
    move-exception v0

    if-eqz v8, :cond_c8

    :try_start_bf
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_c8

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->recycle()V

    .line 919
    :cond_c8
    if-eqz v1, :cond_d3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_d3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 920
    :cond_d3
    throw v0

    .line 923
    :cond_d4
    invoke-static/range {p0 .. p1}, Lde/telekom/epub/ui/manga/MangaStore;->coverFile(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Ljava/io/File;

    move-result-object v10
    :try_end_d8
    .catchall {:try_start_bf .. :try_end_d8} :catchall_288

    .line 924
    if-nez v10, :cond_dc

    monitor-exit v2

    return v3

    .line 925
    :cond_dc
    :try_start_dc
    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_ec

    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v11
    :try_end_e6
    .catchall {:try_start_dc .. :try_end_e6} :catchall_288

    cmp-long v0, v11, v6

    if-lez v0, :cond_ec

    monitor-exit v2

    return v9

    .line 926
    :cond_ec
    :try_start_ec
    invoke-static/range {p1 .. p1}, Lde/telekom/epub/ui/manga/MangaStore;->seriesCoverFile(Lde/telekom/epub/ui/manga/MangaStore$Series;)Ljava/io/File;

    move-result-object v0

    .line 927
    if-eqz v0, :cond_190

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v11

    if-eqz v11, :cond_190

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v11
    :try_end_fc
    .catchall {:try_start_ec .. :try_end_fc} :catchall_288

    cmp-long v13, v11, v6

    if-lez v13, :cond_190

    .line 928
    nop

    .line 929
    nop

    .line 931
    :try_start_102
    invoke-static {v0, v4}, Lde/telekom/epub/ui/manga/MangaStore;->decodeSampledFile(Ljava/io/File;I)Landroid/graphics/Bitmap;

    move-result-object v4
    :try_end_106
    .catchall {:try_start_102 .. :try_end_106} :catchall_149

    .line 932
    if-eqz v4, :cond_131

    .line 933
    :try_start_108
    invoke-static {v4, v5}, Lde/telekom/epub/ui/manga/MangaStore;->toGrayscale(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v11
    :try_end_10c
    .catchall {:try_start_108 .. :try_end_10c} :catchall_12e

    .line 934
    if-eqz v11, :cond_132

    :try_start_10e
    invoke-static {v10, v11}, Lde/telekom/epub/ui/manga/MangaStore;->writeCoverPng(Ljava/io/File;Landroid/graphics/Bitmap;)Z

    move-result v0
    :try_end_112
    .catchall {:try_start_10e .. :try_end_112} :catchall_12c

    if-eqz v0, :cond_132

    .line 939
    if-eqz v4, :cond_11f

    :try_start_116
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_11f

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 940
    :cond_11f
    if-eqz v11, :cond_12a

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_12a

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_12a
    .catchall {:try_start_116 .. :try_end_12a} :catchall_288

    .line 934
    :cond_12a
    monitor-exit v2

    return v9

    .line 936
    :catchall_12c
    move-exception v0

    goto :goto_14c

    :catchall_12e
    move-exception v0

    move-object v11, v8

    goto :goto_14c

    .line 932
    :cond_131
    move-object v11, v8

    .line 939
    :cond_132
    if-eqz v4, :cond_13d

    :try_start_134
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_13d

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 940
    :cond_13d
    if-eqz v11, :cond_190

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_190

    :goto_145
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_148
    .catchall {:try_start_134 .. :try_end_148} :catchall_288

    goto :goto_190

    .line 936
    :catchall_149
    move-exception v0

    move-object v4, v8

    move-object v11, v4

    .line 937
    :goto_14c
    :try_start_14c
    const-string v12, "TOLINO_MANGA"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "local cover decode failed: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_164
    .catchall {:try_start_14c .. :try_end_164} :catchall_178

    .line 939
    if-eqz v4, :cond_16f

    :try_start_166
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_16f

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 940
    :cond_16f
    if-eqz v11, :cond_190

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_190

    goto :goto_145

    .line 939
    :catchall_178
    move-exception v0

    if-eqz v4, :cond_184

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_184

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 940
    :cond_184
    if-eqz v11, :cond_18f

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_18f

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V

    .line 941
    :cond_18f
    throw v0

    .line 943
    :cond_190
    :goto_190
    iget-object v0, v1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    .line 944
    const-string v1, "PDF"

    iget-object v4, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->format:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1aa

    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-static {v0, v10}, Lde/telekom/epub/ui/manga/MangaStore;->ensurePdfCover(Ljava/io/File;Ljava/io/File;)Z

    move-result v0
    :try_end_1a8
    .catchall {:try_start_166 .. :try_end_1a8} :catchall_288

    monitor-exit v2

    return v0

    .line 945
    :cond_1aa
    :try_start_1aa
    const-string v1, "CBZ"

    iget-object v4, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->format:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1c0

    const-string v1, "EPUB"

    iget-object v4, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->format:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_1bc
    .catchall {:try_start_1aa .. :try_end_1bc} :catchall_288

    if-nez v1, :cond_1c0

    monitor-exit v2

    return v3

    .line 946
    :cond_1c0
    nop

    .line 948
    :try_start_1c1
    iget-object v0, v0, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaPages;->open(Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaPages$Archive;

    move-result-object v8
    :try_end_1c7
    .catchall {:try_start_1c1 .. :try_end_1c7} :catchall_263

    .line 949
    if-nez v8, :cond_1d0

    .line 976
    if-eqz v8, :cond_1ce

    :try_start_1cb
    invoke-virtual {v8}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V
    :try_end_1ce
    .catchall {:try_start_1cb .. :try_end_1ce} :catchall_288

    .line 949
    :cond_1ce
    monitor-exit v2

    return v3

    .line 950
    :cond_1d0
    :try_start_1d0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 951
    iget-object v0, v8, Lde/telekom/epub/ui/manga/MangaPages$Archive;->coverEntry:Ljava/lang/String;

    if-eqz v0, :cond_1de

    iget-object v0, v8, Lde/telekom/epub/ui/manga/MangaPages$Archive;->coverEntry:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 952
    :cond_1de
    iget-object v0, v8, Lde/telekom/epub/ui/manga/MangaPages$Archive;->entries:[Ljava/lang/String;

    array-length v4, v0

    const/4 v11, 0x0

    :goto_1e2
    if-ge v11, v4, :cond_1f2

    aget-object v12, v0, v11

    .line 953
    invoke-virtual {v1, v12}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_1ef

    invoke-virtual {v1, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 952
    :cond_1ef
    add-int/lit8 v11, v11, 0x1

    goto :goto_1e2

    .line 955
    :cond_1f2
    iget-object v4, v8, Lde/telekom/epub/ui/manga/MangaPages$Archive;->zip:Ljava/util/zip/ZipFile;

    .line 956
    nop

    .line 957
    const/4 v0, 0x0

    const/4 v11, 0x0

    :goto_1f7
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v12

    if-ge v11, v12, :cond_25d

    const/4 v12, 0x5

    if-ge v0, v12, :cond_25d

    .line 958
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v4, v12}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v12

    .line 959
    if-nez v12, :cond_20d

    goto :goto_252

    .line 960
    :cond_20d
    invoke-virtual {v12}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v13

    cmp-long v15, v13, v6

    if-lez v15, :cond_220

    invoke-virtual {v12}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v13

    const-wide/16 v15, 0x400

    cmp-long v17, v13, v15

    if-gez v17, :cond_220

    goto :goto_252

    .line 961
    :cond_220
    add-int/lit8 v13, v0, 0x1

    .line 962
    invoke-static {v4, v12}, Lde/telekom/epub/ui/manga/MangaStore;->decodeFirstPage(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 963
    if-nez v0, :cond_229

    goto :goto_251

    .line 964
    :cond_229
    invoke-static {v0, v5}, Lde/telekom/epub/ui/manga/MangaStore;->toGrayscale(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v12

    .line 965
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v14

    if-nez v14, :cond_236

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_236
    .catchall {:try_start_1d0 .. :try_end_236} :catchall_263

    .line 966
    :cond_236
    if-nez v12, :cond_239

    goto :goto_251

    .line 968
    :cond_239
    :try_start_239
    invoke-static {v10, v12}, Lde/telekom/epub/ui/manga/MangaStore;->writeCoverPng(Ljava/io/File;Landroid/graphics/Bitmap;)Z

    move-result v0
    :try_end_23d
    .catchall {:try_start_239 .. :try_end_23d} :catchall_255

    if-eqz v0, :cond_24b

    .line 970
    :try_start_23f
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_242
    .catchall {:try_start_23f .. :try_end_242} :catchall_243

    goto :goto_244

    :catchall_243
    move-exception v0

    .line 976
    :goto_244
    if-eqz v8, :cond_249

    :try_start_246
    invoke-virtual {v8}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V
    :try_end_249
    .catchall {:try_start_246 .. :try_end_249} :catchall_288

    .line 968
    :cond_249
    monitor-exit v2

    return v9

    .line 970
    :cond_24b
    :try_start_24b
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_24e
    .catchall {:try_start_24b .. :try_end_24e} :catchall_24f

    goto :goto_251

    :catchall_24f
    move-exception v0

    .line 971
    nop

    .line 957
    :goto_251
    move v0, v13

    :goto_252
    add-int/lit8 v11, v11, 0x1

    goto :goto_1f7

    .line 970
    :catchall_255
    move-exception v0

    move-object v1, v0

    :try_start_257
    invoke-virtual {v12}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_25a
    .catchall {:try_start_257 .. :try_end_25a} :catchall_25b

    goto :goto_25c

    :catchall_25b
    move-exception v0

    .line 971
    :goto_25c
    :try_start_25c
    throw v1
    :try_end_25d
    .catchall {:try_start_25c .. :try_end_25d} :catchall_263

    .line 976
    :cond_25d
    if-eqz v8, :cond_27f

    :goto_25f
    :try_start_25f
    invoke-virtual {v8}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V
    :try_end_262
    .catchall {:try_start_25f .. :try_end_262} :catchall_288

    goto :goto_27f

    .line 973
    :catchall_263
    move-exception v0

    .line 974
    :try_start_264
    const-string v1, "TOLINO_MANGA"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cover extract failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_27c
    .catchall {:try_start_264 .. :try_end_27c} :catchall_281

    .line 976
    if-eqz v8, :cond_27f

    goto :goto_25f

    .line 978
    :cond_27f
    :goto_27f
    monitor-exit v2

    return v3

    .line 976
    :catchall_281
    move-exception v0

    if-eqz v8, :cond_287

    :try_start_284
    invoke-virtual {v8}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 977
    :cond_287
    throw v0
    :try_end_288
    .catchall {:try_start_284 .. :try_end_288} :catchall_288

    .line 899
    :catchall_288
    move-exception v0

    monitor-exit v2

    throw v0

    .line 900
    :cond_28b
    :goto_28b
    monitor-exit v2

    return v3
.end method

.method private static ensurePdfCover(Ljava/io/File;Ljava/io/File;)Z
    .registers 9

    .line 1700
    nop

    .line 1701
    nop

    .line 1702
    nop

    .line 1703
    nop

    .line 1705
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_6
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaPages;->open(Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaPages$Archive;

    move-result-object p0
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_7e

    .line 1706
    if-nez p0, :cond_15

    .line 1716
    nop

    .line 1717
    if-eqz p0, :cond_12

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 1718
    :cond_12
    nop

    .line 1719
    nop

    .line 1706
    return v0

    .line 1707
    :cond_15
    const/16 v2, 0x1e0

    :try_start_17
    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaPages;->loadCover(Lde/telekom/epub/ui/manga/MangaPages$Archive;I)Landroid/graphics/Bitmap;

    move-result-object v3
    :try_end_1b
    .catchall {:try_start_17 .. :try_end_1b} :catchall_79

    .line 1708
    if-nez v3, :cond_30

    .line 1716
    nop

    .line 1717
    if-eqz p0, :cond_23

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 1718
    :cond_23
    if-eqz v3, :cond_2e

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_2e

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 1719
    :cond_2e
    nop

    .line 1708
    return v0

    .line 1709
    :cond_30
    :try_start_30
    invoke-static {v3, v2}, Lde/telekom/epub/ui/manga/MangaStore;->toGrayscale(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_34
    .catchall {:try_start_30 .. :try_end_34} :catchall_74

    .line 1710
    if-nez v1, :cond_53

    .line 1716
    nop

    .line 1717
    if-eqz p0, :cond_3c

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 1718
    :cond_3c
    if-eqz v3, :cond_47

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_47

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 1719
    :cond_47
    if-eqz v1, :cond_52

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_52

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1710
    :cond_52
    return v0

    .line 1711
    :cond_53
    :try_start_53
    invoke-static {p1, v1}, Lde/telekom/epub/ui/manga/MangaStore;->writeCoverPng(Ljava/io/File;Landroid/graphics/Bitmap;)Z

    move-result p1
    :try_end_57
    .catchall {:try_start_53 .. :try_end_57} :catchall_74

    .line 1716
    nop

    .line 1717
    if-eqz p0, :cond_5d

    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 1718
    :cond_5d
    if-eqz v3, :cond_68

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_68

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 1719
    :cond_68
    if-eqz v1, :cond_73

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_73

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1711
    :cond_73
    return p1

    .line 1712
    :catchall_74
    move-exception p1

    move-object v6, v1

    move-object v1, p0

    move-object p0, v6

    goto :goto_81

    :catchall_79
    move-exception p1

    move-object v3, v1

    move-object v1, p0

    move-object p0, v3

    goto :goto_81

    :catchall_7e
    move-exception p1

    move-object p0, v1

    move-object v3, p0

    .line 1713
    :goto_81
    :try_start_81
    const-string v2, "TOLINO_MANGA"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "pdf cover extract failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_99
    .catchall {:try_start_81 .. :try_end_99} :catchall_b7

    .line 1714
    nop

    .line 1716
    nop

    .line 1717
    if-eqz v1, :cond_a0

    invoke-virtual {v1}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 1718
    :cond_a0
    if-eqz v3, :cond_ab

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_ab

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 1719
    :cond_ab
    if-eqz p0, :cond_b6

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_b6

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1714
    :cond_b6
    return v0

    .line 1716
    :catchall_b7
    move-exception p1

    .line 1717
    if-eqz v1, :cond_bd

    invoke-virtual {v1}, Lde/telekom/epub/ui/manga/MangaPages$Archive;->close()V

    .line 1718
    :cond_bd
    if-eqz v3, :cond_c8

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_c8

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 1719
    :cond_c8
    if-eqz p0, :cond_d3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_d3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1720
    :cond_d3
    throw p1
.end method

.method static ensureRoot()Z
    .registers 3

    .line 113
    :try_start_0
    sget-object v0, Lde/telekom/epub/ui/manga/MangaStore;->ROOT:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_b

    .line 114
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 116
    :cond_b
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-static {}, Lde/telekom/epub/ui/manga/AniListStore;->ensureConfigIfNeeded()V

    .line 117
    :cond_14
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_19

    return v0

    .line 118
    :catchall_19
    move-exception v0

    .line 119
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

    .line 120
    const/4 v0, 0x0

    return v0
.end method

.method static fetchCoverBytes(Ljava/lang/String;)[B
    .registers 11

    .line 1489
    const-string v0, "TOLINO_MANGA"

    .line 1491
    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 1492
    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    .line 1493
    instance-of v3, v2, Ljava/net/HttpURLConnection;

    if-nez v3, :cond_12

    .line 1535
    nop

    .line 1493
    return-object v1

    .line 1494
    :cond_12
    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_e3

    .line 1495
    :try_start_14
    instance-of v3, v2, Ljavax/net/ssl/HttpsURLConnection;
    :try_end_16
    .catchall {:try_start_14 .. :try_end_16} :catchall_e1

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_36

    .line 1497
    :try_start_1a
    const-string v3, "de.telekom.epub.ui.news.Tls12SocketFactory"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 1498
    const-string v6, "apply"

    new-array v7, v4, [Ljava/lang/Class;

    const-class v8, Ljavax/net/ssl/HttpsURLConnection;

    aput-object v8, v7, v5

    invoke-virtual {v3, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v6, v4, [Ljava/lang/Object;

    aput-object v2, v6, v5

    invoke-virtual {v3, v1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_33
    .catchall {:try_start_1a .. :try_end_33} :catchall_34

    goto :goto_35

    .line 1499
    :catchall_34
    move-exception v3

    :goto_35
    nop

    .line 1501
    :cond_36
    const/16 v3, 0x2ee0

    :try_start_38
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1502
    const/16 v3, 0x7530

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1503
    invoke-virtual {v2, v4}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 1504
    const-string v3, "User-Agent"

    const-string v4, "Mozilla/5.0 (Linux; Android 4.4.2) TolinoLaunchpadManga/1.0"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1506
    const-string v3, "Accept"

    const-string v4, "image/*,*/*"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1507
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    .line 1508
    const/16 v4, 0xc8

    if-lt v3, v4, :cond_b8

    const/16 v4, 0x12c

    if-lt v3, v4, :cond_5e

    goto :goto_b8

    .line 1512
    :cond_5e
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3
    :try_end_62
    .catchall {:try_start_38 .. :try_end_62} :catchall_e1

    .line 1514
    :try_start_62
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1515
    const/16 v6, 0x2000

    new-array v6, v6, [B

    .line 1517
    nop

    .line 1518
    const/4 v7, 0x0

    .line 1519
    :goto_6d
    invoke-virtual {v3, v6}, Ljava/io/InputStream;->read([B)I

    move-result v8

    if-lez v8, :cond_a0

    .line 1520
    add-int/2addr v7, v8

    .line 1521
    const/high16 v9, 0x1000000

    if-le v7, v9, :cond_9c

    .line 1522
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cover too large: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8e
    .catchall {:try_start_62 .. :try_end_8e} :catchall_b1

    .line 1523
    nop

    .line 1529
    :try_start_8f
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_92
    .catchall {:try_start_8f .. :try_end_92} :catchall_93

    goto :goto_94

    :catchall_93
    move-exception p0

    .line 1535
    :goto_94
    if-eqz v2, :cond_9b

    :try_start_96
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_99
    .catchall {:try_start_96 .. :try_end_99} :catchall_9a

    goto :goto_9b

    :catchall_9a
    move-exception p0

    .line 1523
    :cond_9b
    :goto_9b
    return-object v1

    .line 1525
    :cond_9c
    :try_start_9c
    invoke-virtual {v4, v6, v5, v8}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_6d

    .line 1527
    :cond_a0
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_a4
    .catchall {:try_start_9c .. :try_end_a4} :catchall_b1

    .line 1529
    :try_start_a4
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_a7
    .catchall {:try_start_a4 .. :try_end_a7} :catchall_a8

    goto :goto_a9

    :catchall_a8
    move-exception v0

    .line 1535
    :goto_a9
    if-eqz v2, :cond_b0

    :try_start_ab
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_ae
    .catchall {:try_start_ab .. :try_end_ae} :catchall_af

    goto :goto_b0

    :catchall_af
    move-exception v0

    .line 1527
    :cond_b0
    :goto_b0
    return-object p0

    .line 1529
    :catchall_b1
    move-exception p0

    :try_start_b2
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_b5
    .catchall {:try_start_b2 .. :try_end_b5} :catchall_b6

    goto :goto_b7

    :catchall_b6
    move-exception v3

    .line 1530
    :goto_b7
    :try_start_b7
    throw p0

    .line 1509
    :cond_b8
    :goto_b8
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cover HTTP "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d8
    .catchall {:try_start_b7 .. :try_end_d8} :catchall_e1

    .line 1510
    nop

    .line 1535
    if-eqz v2, :cond_e0

    :try_start_db
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_de
    .catchall {:try_start_db .. :try_end_de} :catchall_df

    goto :goto_e0

    :catchall_df
    move-exception p0

    .line 1510
    :cond_e0
    :goto_e0
    return-object v1

    .line 1531
    :catchall_e1
    move-exception p0

    goto :goto_e5

    :catchall_e3
    move-exception p0

    move-object v2, v1

    .line 1532
    :goto_e5
    :try_start_e5
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cover fetch failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_fb
    .catchall {:try_start_e5 .. :try_end_fb} :catchall_104

    .line 1533
    nop

    .line 1535
    if-eqz v2, :cond_103

    :try_start_fe
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_101
    .catchall {:try_start_fe .. :try_end_101} :catchall_102

    goto :goto_103

    :catchall_102
    move-exception p0

    .line 1533
    :cond_103
    :goto_103
    return-object v1

    .line 1535
    :catchall_104
    move-exception p0

    if-eqz v2, :cond_10c

    :try_start_107
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_10a
    .catchall {:try_start_107 .. :try_end_10a} :catchall_10b

    goto :goto_10c

    :catchall_10b
    move-exception v0

    .line 1536
    :cond_10c
    :goto_10c
    goto :goto_10e

    :goto_10d
    throw p0

    :goto_10e
    goto :goto_10d
.end method

.method static findChapter(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .registers 10

    .line 217
    const-string v0, "Manga"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/MangaStore;->safeMangaName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 218
    const-string v0, "Chapter"

    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/MangaStore;->safeMangaName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 219
    new-instance v0, Ljava/io/File;

    sget-object v1, Lde/telekom/epub/ui/manga/MangaStore;->ROOT:Ljava/io/File;

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 220
    const-string p0, ".zip"

    const-string v1, ".pdf"

    const-string v2, ".cbz"

    const-string v3, ".epub"

    filled-new-array {v2, v3, p0, v1}, [Ljava/lang/String;

    move-result-object p0

    .line 221
    const/4 v1, 0x0

    :goto_20
    const/4 v2, 0x4

    if-ge v1, v2, :cond_4f

    .line 222
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v4, p0, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 223
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_4c

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-lez v7, :cond_4c

    return-object v2

    .line 221
    :cond_4c
    add-int/lit8 v1, v1, 0x1

    goto :goto_20

    .line 225
    :cond_4f
    const/4 p0, 0x0

    return-object p0
.end method

.method static findLibraryDir(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .registers 9

    .line 1112
    const/4 p0, 0x0

    if-eqz p1, :cond_56

    if-nez p2, :cond_6

    goto :goto_56

    .line 1114
    :cond_6
    :try_start_6
    invoke-static {}, Lde/telekom/epub/ui/manga/MangaStore;->ensureRoot()Z

    .line 1115
    sget-object v0, Lde/telekom/epub/ui/manga/MangaStore;->ROOT:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 1116
    if-nez v0, :cond_12

    return-object p0

    .line 1117
    :cond_12
    array-length v1, v0

    const/4 v2, 0x0

    :goto_14
    if-ge v2, v1, :cond_3b

    aget-object v3, v0, v2

    .line 1118
    if-eqz v3, :cond_38

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_21

    goto :goto_38

    .line 1119
    :cond_21
    invoke-static {v3}, Lde/telekom/epub/ui/manga/MangaStore;->readLibraryInfo(Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    move-result-object v4

    .line 1120
    if-eqz v4, :cond_38

    iget-object v5, v4, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->sourceId:Ljava/lang/String;

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_38

    iget-object v4, v4, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->mangaId:Ljava/lang/String;

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_35
    .catchall {:try_start_6 .. :try_end_35} :catchall_3c

    if-eqz v4, :cond_38

    .line 1121
    return-object v3

    .line 1117
    :cond_38
    :goto_38
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 1126
    :cond_3b
    goto :goto_55

    .line 1124
    :catchall_3c
    move-exception p1

    .line 1125
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "find library dir failed: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TOLINO_MANGA"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1127
    :goto_55
    return-object p0

    .line 1112
    :cond_56
    :goto_56
    return-object p0
.end method

.method private static formatOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 337
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 338
    const-string v0, ".pdf"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    const-string p0, "PDF"

    return-object p0

    .line 339
    :cond_f
    const-string v0, ".epub"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const-string p0, "EPUB"

    return-object p0

    .line 340
    :cond_1a
    const-string p0, "CBZ"

    return-object p0
.end method

.method static handleAutoDelete(Landroid/content/Context;Ljava/io/File;)V
    .registers 12

    .line 1541
    const-string v0, "TOLINO_MANGA"

    if-eqz p0, :cond_13a

    if-nez p1, :cond_8

    goto/16 :goto_13a

    .line 1542
    :cond_8
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaSettings;->autoDelete(Landroid/content/Context;)I

    move-result v1

    .line 1543
    if-nez v1, :cond_f

    return-void

    .line 1545
    :cond_f
    :try_start_f
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    .line 1546
    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_31

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_31

    .line 1547
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    if-eqz v5, :cond_31

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    sget-object v6, Lde/telekom/epub/ui/manga/MangaStore;->ROOT:Ljava/io/File;

    invoke-virtual {v5, v6}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_31

    const/4 v5, 0x1

    goto :goto_32

    :cond_31
    const/4 v5, 0x0

    .line 1548
    :goto_32
    if-nez v5, :cond_49

    .line 1549
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    .line 1550
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->deleteProgress(Landroid/content/Context;Ljava/io/File;)V

    .line 1551
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 1552
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->deleteLinkedOnline(Landroid/content/Context;Ljava/io/File;)V

    .line 1553
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v1, p1}, Lde/telekom/epub/ui/manga/MangaStore;->removeLastIf(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 1554
    return-void

    .line 1556
    :cond_49
    if-ne v1, v4, :cond_7d

    .line 1557
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->deleteProgress(Landroid/content/Context;Ljava/io/File;)V

    .line 1558
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 1559
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->deleteLinkedOnline(Landroid/content/Context;Ljava/io/File;)V

    .line 1560
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v1, v3}, Lde/telekom/epub/ui/manga/MangaStore;->removeLastIf(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 1561
    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaStore;->removeEmptySeries(Landroid/content/Context;Ljava/io/File;)V

    .line 1562
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "auto delete episode "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1563
    return-void

    .line 1565
    :cond_7d
    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaStore;->buildSeries(Landroid/content/Context;Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaStore$Series;

    move-result-object p1

    .line 1566
    if-eqz p1, :cond_121

    iget-object v5, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_8d

    goto/16 :goto_121

    .line 1567
    :cond_8d
    const/4 v5, 0x2

    if-ne v1, v5, :cond_f5

    .line 1568
    nop

    .line 1569
    nop

    .line 1570
    const/4 v1, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    :goto_95
    iget-object v7, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v1, v7, :cond_d9

    .line 1571
    iget-object v7, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    .line 1572
    iget v8, v7, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-lez v8, :cond_b1

    iget v8, v7, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    iget v9, v7, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-lt v8, v9, :cond_b1

    const/4 v8, 0x1

    goto :goto_b2

    :cond_b1
    const/4 v8, 0x0

    .line 1573
    :goto_b2
    if-nez v8, :cond_b7

    .line 1574
    nop

    .line 1575
    const/4 v6, 0x0

    goto :goto_d6

    .line 1577
    :cond_b7
    iget-object v8, v7, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-static {p0, v8}, Lde/telekom/epub/ui/manga/MangaStore;->deleteProgress(Landroid/content/Context;Ljava/io/File;)V

    .line 1578
    iget-object v8, v7, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    move-result v8

    if-eqz v8, :cond_d6

    .line 1579
    add-int/lit8 v5, v5, 0x1

    .line 1580
    iget-object v8, v7, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-static {p0, v8}, Lde/telekom/epub/ui/manga/MangaStore;->deleteLinkedOnline(Landroid/content/Context;Ljava/io/File;)V

    .line 1581
    iget-object v8, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    iget-object v7, v7, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-static {p0, v8, v7}, Lde/telekom/epub/ui/manga/MangaStore;->removeLastIf(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 1570
    :cond_d6
    :goto_d6
    add-int/lit8 v1, v1, 0x1

    goto :goto_95

    .line 1584
    :cond_d9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "auto delete chapter files="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1585
    if-eqz v6, :cond_f4

    invoke-static {p0, p1, v2}, Lde/telekom/epub/ui/manga/MangaStore;->removeSeriesFolderAndCache(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;Ljava/io/File;)V

    .line 1586
    :cond_f4
    return-void

    .line 1588
    :cond_f5
    const/4 v5, 0x3

    if-ne v1, v5, :cond_120

    .line 1589
    nop

    .line 1590
    const/4 v1, 0x0

    :goto_fa
    iget-object v5, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v1, v5, :cond_11a

    .line 1591
    iget-object v5, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    .line 1592
    iget v6, v5, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-lez v6, :cond_118

    iget v6, v5, Lde/telekom/epub/ui/manga/MangaStore$Volume;->page:I

    iget v5, v5, Lde/telekom/epub/ui/manga/MangaStore$Volume;->totalPages:I

    if-ge v6, v5, :cond_115

    goto :goto_118

    .line 1590
    :cond_115
    add-int/lit8 v1, v1, 0x1

    goto :goto_fa

    .line 1593
    :cond_118
    :goto_118
    nop

    .line 1594
    goto :goto_11b

    .line 1590
    :cond_11a
    const/4 v3, 0x1

    .line 1597
    :goto_11b
    if-eqz v3, :cond_120

    invoke-static {p0, p1, v2}, Lde/telekom/epub/ui/manga/MangaStore;->removeSeriesFolderAndCache(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;Ljava/io/File;)V
    :try_end_120
    .catchall {:try_start_f .. :try_end_120} :catchall_122

    .line 1601
    :cond_120
    goto :goto_139

    .line 1566
    :cond_121
    :goto_121
    return-void

    .line 1599
    :catchall_122
    move-exception p0

    .line 1600
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "auto delete failed: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1602
    :goto_139
    return-void

    .line 1541
    :cond_13a
    :goto_13a
    return-void
.end method

.method static hasDownloadedChapters(Ljava/io/File;)Z
    .registers 1

    .line 1164
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->downloadedChapterCount(Ljava/io/File;)I

    move-result p0

    if-lez p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method

.method static importChapter(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .registers 11

    .line 230
    const/4 v0, 0x0

    if-eqz p0, :cond_f9

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_f9

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-gtz v5, :cond_15

    goto/16 :goto_f9

    .line 231
    :cond_15
    invoke-static {}, Lde/telekom/epub/ui/manga/MangaStore;->ensureRoot()Z

    move-result v1

    if-nez v1, :cond_1c

    return-object v0

    .line 232
    :cond_1c
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, p2, v1}, Lde/telekom/epub/ui/manga/MangaStore;->chapterTarget(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 233
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p2

    .line 234
    if-nez p2, :cond_2b

    return-object v0

    .line 235
    :cond_2b
    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_3e

    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_3e

    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_3e

    return-object v0

    .line 237
    :cond_3e
    :try_start_3e
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_51

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v5

    cmp-long v7, v1, v5

    if-nez v7, :cond_51

    return-object p1

    .line 238
    :cond_51
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "."

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ".tmp"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p2, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_73
    .catchall {:try_start_3e .. :try_end_73} :catchall_df

    .line 239
    nop

    .line 240
    nop

    .line 242
    :try_start_75
    new-instance p2, Ljava/io/FileInputStream;

    invoke-direct {p2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_7a
    .catchall {:try_start_75 .. :try_end_7a} :catchall_c9

    .line 243
    :try_start_7a
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_7f
    .catchall {:try_start_7a .. :try_end_7f} :catchall_c6

    .line 244
    const v2, 0x8000

    :try_start_82
    new-array v2, v2, [B

    .line 246
    :goto_84
    invoke-virtual {p2, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_8f

    .line 247
    const/4 v6, 0x0

    invoke-virtual {p0, v2, v6, v5}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_84

    .line 249
    :cond_8f
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->flush()V
    :try_end_92
    .catchall {:try_start_82 .. :try_end_92} :catchall_c4

    .line 252
    :try_start_92
    invoke-virtual {p2}, Ljava/io/FileInputStream;->close()V
    :try_end_95
    .catchall {:try_start_92 .. :try_end_95} :catchall_96

    .line 254
    goto :goto_97

    .line 253
    :catchall_96
    move-exception p2

    .line 256
    :goto_97
    :try_start_97
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_9a
    .catchall {:try_start_97 .. :try_end_9a} :catchall_9b

    .line 258
    goto :goto_9d

    .line 257
    :catchall_9b
    move-exception p0

    .line 259
    nop

    .line 260
    :goto_9d
    :try_start_9d
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v5

    cmp-long p0, v5, v3

    if-gtz p0, :cond_a9

    .line 261
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 262
    return-object v0

    .line 264
    :cond_a9
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_b9

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p0

    if-nez p0, :cond_b9

    .line 265
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 266
    return-object v0

    .line 268
    :cond_b9
    invoke-virtual {v1, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-nez p0, :cond_c3

    .line 269
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_c2
    .catchall {:try_start_9d .. :try_end_c2} :catchall_df

    .line 270
    return-object v0

    .line 272
    :cond_c3
    return-object p1

    .line 251
    :catchall_c4
    move-exception p1

    goto :goto_cc

    :catchall_c6
    move-exception p1

    move-object p0, v0

    goto :goto_cc

    :catchall_c9
    move-exception p1

    move-object p0, v0

    move-object p2, p0

    .line 252
    :goto_cc
    if-eqz p2, :cond_d4

    :try_start_ce
    invoke-virtual {p2}, Ljava/io/FileInputStream;->close()V
    :try_end_d1
    .catchall {:try_start_ce .. :try_end_d1} :catchall_d2

    goto :goto_d4

    .line 253
    :catchall_d2
    move-exception p2

    goto :goto_d5

    .line 254
    :cond_d4
    :goto_d4
    nop

    .line 256
    :goto_d5
    if-eqz p0, :cond_dd

    :try_start_d7
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_da
    .catchall {:try_start_d7 .. :try_end_da} :catchall_db

    goto :goto_dd

    .line 257
    :catchall_db
    move-exception p0

    goto :goto_de

    .line 258
    :cond_dd
    :goto_dd
    nop

    .line 259
    :goto_de
    :try_start_de
    throw p1
    :try_end_df
    .catchall {:try_start_de .. :try_end_df} :catchall_df

    .line 273
    :catchall_df
    move-exception p0

    .line 274
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "import chapter failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_MANGA"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    return-object v0

    .line 230
    :cond_f9
    :goto_f9
    return-object v0
.end method

.method private static isImageEntry(Ljava/lang/String;)Z
    .registers 7

    .line 344
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 345
    :cond_4
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 346
    const-string v1, "__macosx/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_41

    const-string v1, "/__macosx/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_19

    goto :goto_41

    .line 347
    :cond_19
    const/16 v1, 0x2f

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 348
    const-string v3, "."

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2e

    return v0

    .line 349
    :cond_2e
    sget-object v1, Lde/telekom/epub/ui/manga/MangaStore;->IMG_EXTS:[Ljava/lang/String;

    array-length v3, v1

    const/4 v4, 0x0

    :goto_32
    if-ge v4, v3, :cond_40

    aget-object v5, v1, v4

    .line 350
    invoke-virtual {p0, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3d

    return v2

    .line 349
    :cond_3d
    add-int/lit8 v4, v4, 0x1

    goto :goto_32

    .line 352
    :cond_40
    return v0

    .line 346
    :cond_41
    :goto_41
    return v0
.end method

.method private static isLibraryDir(Ljava/io/File;)Z
    .registers 1

    .line 1107
    if-eqz p0, :cond_a

    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->readLibraryInfo(Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    move-result-object p0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method static isLibrarySeries(Lde/telekom/epub/ui/manga/MangaStore$Series;)Z
    .registers 2

    .line 1103
    if-eqz p0, :cond_15

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->folder:Z

    if-eqz v0, :cond_15

    new-instance v0, Ljava/io/File;

    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaStore;->readLibraryInfo(Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    move-result-object p0

    if-eqz p0, :cond_15

    const/4 p0, 0x1

    goto :goto_16

    :cond_15
    const/4 p0, 0x0

    :goto_16
    return p0
.end method

.method private static isNameChar(B)Z
    .registers 2

    .line 704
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

.method private static isReaderChapter(Ljava/io/File;)Z
    .registers 2

    .line 175
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->isSupported(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 176
    :cond_8
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ".cbr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static isSupported(Ljava/io/File;)Z
    .registers 6

    .line 326
    const/4 v0, 0x0

    if-eqz p0, :cond_2f

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_2f

    .line 327
    :cond_a
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    .line 328
    const-string v1, "."

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_17

    return v0

    .line 329
    :cond_17
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 330
    sget-object v1, Lde/telekom/epub/ui/manga/MangaStore;->EXTS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_1f
    if-ge v3, v2, :cond_2e

    aget-object v4, v1, v3

    .line 331
    invoke-virtual {p0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2b

    const/4 p0, 0x1

    return p0

    .line 330
    :cond_2b
    add-int/lit8 v3, v3, 0x1

    goto :goto_1f

    .line 333
    :cond_2e
    return v0

    .line 326
    :cond_2f
    :goto_2f
    return v0
.end method

.method private static isWs(B)Z
    .registers 2

    .line 700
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

.method static libraryInfoForSeries(Lde/telekom/epub/ui/manga/MangaStore$Series;)Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;
    .registers 2

    .line 1098
    if-eqz p0, :cond_13

    iget-boolean v0, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->folder:Z

    if-nez v0, :cond_7

    goto :goto_13

    .line 1099
    :cond_7
    new-instance v0, Ljava/io/File;

    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaStore;->readLibraryInfo(Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    move-result-object p0

    return-object p0

    .line 1098
    :cond_13
    :goto_13
    const/4 p0, 0x0

    return-object p0
.end method

.method static linkOnlineChapter(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V
    .registers 5

    .line 282
    if-eqz p0, :cond_4c

    if-eqz p1, :cond_4c

    if-nez p2, :cond_7

    goto :goto_4c

    .line 284
    :cond_7
    :try_start_7
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "raku:file:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 285
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 286
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    .line 285
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 287
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_31
    .catchall {:try_start_7 .. :try_end_31} :catchall_32

    .line 290
    goto :goto_4b

    .line 288
    :catchall_32
    move-exception p0

    .line 289
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "link online chapter failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_MANGA"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 291
    :goto_4b
    return-void

    .line 282
    :cond_4c
    :goto_4c
    return-void
.end method

.method static loadSeries(Landroid/content/Context;Ljava/lang/String;)Lde/telekom/epub/ui/manga/MangaStore$Series;
    .registers 4

    .line 398
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 399
    :cond_4
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 400
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_10

    return-object v0

    .line 401
    :cond_10
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_2a

    .line 402
    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/MangaStore;->buildSeries(Landroid/content/Context;Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaStore$Series;

    move-result-object p0

    .line 403
    if-eqz p0, :cond_29

    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_28

    iget-boolean p1, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->library:Z

    if-eqz p1, :cond_29

    :cond_28
    move-object v0, p0

    :cond_29
    return-object v0

    .line 405
    :cond_2a
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaStore;->isSupported(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_34

    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/MangaStore;->buildSeries(Landroid/content/Context;Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaStore$Series;

    move-result-object v0

    :cond_34
    return-object v0
.end method

.method private static lookupCoverUrlFromDb(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 1273
    const/4 v0, 0x0

    if-eqz p0, :cond_109

    if-eqz p1, :cond_109

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_11

    goto/16 :goto_109

    .line 1274
    :cond_11
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "raku_cover_lookup.db"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1275
    nop

    .line 1276
    nop

    .line 1278
    :try_start_1e
    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/MangaStore;->copyDatabaseForLookup(Landroid/content/Context;Ljava/io/File;)Z

    move-result p0
    :try_end_22
    .catchall {:try_start_1e .. :try_end_22} :catchall_c4

    if-nez p0, :cond_2c

    .line 1298
    nop

    .line 1299
    nop

    .line 1300
    :try_start_26
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_29
    .catchall {:try_start_26 .. :try_end_29} :catchall_2a

    goto :goto_2b

    :catchall_2a
    move-exception p0

    .line 1278
    :goto_2b
    return-object v0

    .line 1279
    :cond_2c
    :try_start_2c
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x1

    invoke-static {p0, v0, v2}, Landroid/database/sqlite/SQLiteDatabase;->openDatabase(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0
    :try_end_35
    .catchall {:try_start_2c .. :try_end_35} :catchall_c4

    .line 1281
    :try_start_35
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1282
    const-string v2, "SELECT cover_url FROM manga_informations WHERE lower(title) = lower(?) AND cover_url IS NOT NULL AND cover_url != \'\' LIMIT 1"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_43
    .catchall {:try_start_35 .. :try_end_43} :catchall_c1

    .line 1284
    :try_start_43
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_72

    .line 1285
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 1286
    if-eqz v3, :cond_72

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_72

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1
    :try_end_5e
    .catchall {:try_start_43 .. :try_end_5e} :catchall_bf

    .line 1298
    if-eqz v2, :cond_65

    :try_start_60
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_63
    .catchall {:try_start_60 .. :try_end_63} :catchall_64

    goto :goto_65

    :catchall_64
    move-exception v0

    .line 1299
    :cond_65
    :goto_65
    if-eqz p0, :cond_6c

    :try_start_67
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_6a
    .catchall {:try_start_67 .. :try_end_6a} :catchall_6b

    goto :goto_6c

    :catchall_6b
    move-exception p0

    .line 1300
    :cond_6c
    :goto_6c
    :try_start_6c
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_6f
    .catchall {:try_start_6c .. :try_end_6f} :catchall_70

    goto :goto_71

    :catchall_70
    move-exception p0

    .line 1286
    :goto_71
    return-object p1

    .line 1288
    :cond_72
    :try_start_72
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 1289
    const-string v3, "SELECT cover_url FROM manga_details WHERE lower(title) = lower(?) AND cover_url IS NOT NULL AND cover_url != \'\' LIMIT 1"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v3, p1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 1291
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_ad

    .line 1292
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 1293
    if-eqz p1, :cond_ad

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_ad

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1
    :try_end_99
    .catchall {:try_start_72 .. :try_end_99} :catchall_bf

    .line 1298
    if-eqz v2, :cond_a0

    :try_start_9b
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_9e
    .catchall {:try_start_9b .. :try_end_9e} :catchall_9f

    goto :goto_a0

    :catchall_9f
    move-exception v0

    .line 1299
    :cond_a0
    :goto_a0
    if-eqz p0, :cond_a7

    :try_start_a2
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_a5
    .catchall {:try_start_a2 .. :try_end_a5} :catchall_a6

    goto :goto_a7

    :catchall_a6
    move-exception p0

    .line 1300
    :cond_a7
    :goto_a7
    :try_start_a7
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_aa
    .catchall {:try_start_a7 .. :try_end_aa} :catchall_ab

    goto :goto_ac

    :catchall_ab
    move-exception p0

    .line 1293
    :goto_ac
    return-object p1

    .line 1298
    :cond_ad
    if-eqz v2, :cond_b4

    :try_start_af
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_b2
    .catchall {:try_start_af .. :try_end_b2} :catchall_b3

    goto :goto_b4

    :catchall_b3
    move-exception p1

    .line 1299
    :cond_b4
    :goto_b4
    if-eqz p0, :cond_bb

    :try_start_b6
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_b9
    .catchall {:try_start_b6 .. :try_end_b9} :catchall_ba

    goto :goto_bb

    :catchall_ba
    move-exception p0

    .line 1300
    :cond_bb
    :goto_bb
    :try_start_bb
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_be
    .catchall {:try_start_bb .. :try_end_be} :catchall_f1

    goto :goto_f3

    .line 1295
    :catchall_bf
    move-exception p1

    goto :goto_c7

    :catchall_c1
    move-exception p1

    move-object v2, v0

    goto :goto_c7

    :catchall_c4
    move-exception p1

    move-object p0, v0

    move-object v2, p0

    .line 1296
    :goto_c7
    :try_start_c7
    const-string v3, "TOLINO_MANGA"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cover url lookup failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_df
    .catchall {:try_start_c7 .. :try_end_df} :catchall_f4

    .line 1298
    if-eqz v2, :cond_e6

    :try_start_e1
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_e4
    .catchall {:try_start_e1 .. :try_end_e4} :catchall_e5

    goto :goto_e6

    :catchall_e5
    move-exception p1

    .line 1299
    :cond_e6
    :goto_e6
    if-eqz p0, :cond_ed

    :try_start_e8
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_eb
    .catchall {:try_start_e8 .. :try_end_eb} :catchall_ec

    goto :goto_ed

    :catchall_ec
    move-exception p0

    .line 1300
    :cond_ed
    :goto_ed
    :try_start_ed
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_f0
    .catchall {:try_start_ed .. :try_end_f0} :catchall_f1

    goto :goto_f3

    :catchall_f1
    move-exception p0

    .line 1301
    nop

    .line 1302
    :goto_f3
    return-object v0

    .line 1298
    :catchall_f4
    move-exception p1

    if-eqz v2, :cond_fc

    :try_start_f7
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_fa
    .catchall {:try_start_f7 .. :try_end_fa} :catchall_fb

    goto :goto_fc

    :catchall_fb
    move-exception v0

    .line 1299
    :cond_fc
    :goto_fc
    if-eqz p0, :cond_103

    :try_start_fe
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_101
    .catchall {:try_start_fe .. :try_end_101} :catchall_102

    goto :goto_103

    :catchall_102
    move-exception p0

    .line 1300
    :cond_103
    :goto_103
    :try_start_103
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_106
    .catchall {:try_start_103 .. :try_end_106} :catchall_107

    goto :goto_108

    :catchall_107
    move-exception p0

    .line 1301
    :goto_108
    throw p1

    .line 1273
    :cond_109
    :goto_109
    return-object v0
.end method

.method private static lower(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 322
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

    .line 498
    const-string v0, "total:"

    const-string v1, "page:"

    if-eqz p0, :cond_e8

    if-nez p1, :cond_a

    goto/16 :goto_e8

    .line 500
    :cond_a
    :try_start_a
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 501
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    .line 502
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

    .line 503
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

    .line 504
    if-gtz v4, :cond_69

    .line 505
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lde/telekom/epub/ui/manga/MangaStore;->formatOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v4}, Lde/telekom/epub/ui/manga/MangaStore;->countPages(Ljava/io/File;Ljava/lang/String;)I

    move-result v4

    .line 506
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

    .line 508
    :cond_69
    if-lez p2, :cond_6c

    goto :goto_71

    :cond_6c
    if-lez v3, :cond_70

    move p2, v3

    goto :goto_71

    :cond_70
    const/4 p2, 0x1

    .line 509
    :goto_71
    if-lez v4, :cond_76

    if-le p2, v4, :cond_76

    goto :goto_77

    .line 510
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

    .line 511
    invoke-interface {p0, p2, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "last:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 512
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaStore;->seriesIdFor(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p2, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "opened:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 513
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaStore;->seriesIdFor(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-interface {p0, p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 514
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_cd
    .catchall {:try_start_a .. :try_end_cd} :catchall_ce

    .line 517
    goto :goto_e7

    .line 515
    :catchall_ce
    move-exception p0

    .line 516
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

    .line 518
    :goto_e7
    return-void

    .line 498
    :cond_e8
    :goto_e8
    return-void
.end method

.method private static matches([BILjava/lang/String;)Z
    .registers 7

    .line 692
    const/4 v0, 0x0

    if-ltz p1, :cond_24

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v1, p1

    array-length v2, p0

    if-le v1, v2, :cond_c

    goto :goto_24

    .line 693
    :cond_c
    const/4 v1, 0x0

    :goto_d
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_22

    .line 694
    add-int v2, p1, v1

    aget-byte v2, p0, v2

    invoke-virtual {p2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    int-to-byte v3, v3

    if-eq v2, v3, :cond_1f

    return v0

    .line 693
    :cond_1f
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 696
    :cond_22
    const/4 p0, 0x1

    return p0

    .line 692
    :cond_24
    :goto_24
    return v0
.end method

.method static naturalCompare(Ljava/lang/String;Ljava/lang/String;)I
    .registers 9

    .line 1827
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1828
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaStore;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1829
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1830
    :goto_a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_92

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_92

    .line 1831
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 1832
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 1833
    const/16 v4, 0x30

    if-lt v2, v4, :cond_88

    const/16 v5, 0x39

    if-gt v2, v5, :cond_88

    if-lt v3, v4, :cond_88

    if-gt v3, v5, :cond_88

    .line 1834
    move v2, v0

    .line 1835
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

    .line 1836
    :cond_40
    move v3, v1

    .line 1837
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

    .line 1838
    :cond_56
    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v4, "^0+(?!$)"

    const-string v5, ""

    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1839
    invoke-virtual {p1, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1840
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

    .line 1841
    :cond_7e
    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    .line 1842
    if-eqz v0, :cond_85

    return v0

    .line 1843
    :cond_85
    move v0, v2

    move v1, v3

    goto :goto_90

    .line 1844
    :cond_88
    if-eq v2, v3, :cond_8c

    sub-int/2addr v2, v3

    return v2

    .line 1845
    :cond_8c
    add-int/lit8 v0, v0, 0x1

    .line 1846
    add-int/lit8 v1, v1, 0x1

    .line 1848
    :goto_90
    goto/16 :goto_a

    .line 1849
    :cond_92
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    sub-int/2addr p0, p1

    return p0
.end method

.method static nextChapterFile(Ljava/io/File;)Ljava/io/File;
    .registers 5

    .line 204
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 205
    :cond_4
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->seriesChapterFiles(Ljava/io/File;)Ljava/util/ArrayList;

    move-result-object v1

    .line 206
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    .line 207
    const/4 v2, 0x0

    :goto_d
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_36

    .line 208
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_33

    .line 209
    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-ge v2, p0, :cond_32

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/io/File;

    :cond_32
    return-object v0

    .line 207
    :cond_33
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 212
    :cond_36
    return-object v0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 318
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "tolino_manga"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static readCoverUrlFromDir(Ljava/io/File;)Ljava/lang/String;
    .registers 9

    .line 1229
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 1231
    :cond_4
    :try_start_4
    new-instance v1, Ljava/io/File;

    const-string v2, ".coverurl"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1232
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_41

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    if-gtz p0, :cond_1c

    goto :goto_41

    .line 1233
    :cond_1c
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v6, 0x1000

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int p0, v2

    invoke-static {v1, v4, v5, p0}, Lde/telekom/epub/ui/manga/MangaStore;->readFully(Ljava/io/File;JI)[B

    move-result-object p0

    .line 1234
    if-nez p0, :cond_2e

    return-object v0

    .line 1235
    :cond_2e
    new-instance v1, Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-direct {v1, p0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1236
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1
    :try_end_3d
    .catchall {:try_start_4 .. :try_end_3d} :catchall_42

    if-lez v1, :cond_40

    move-object v0, p0

    :cond_40
    return-object v0

    .line 1232
    :cond_41
    :goto_41
    return-object v0

    .line 1237
    :catchall_42
    move-exception p0

    .line 1238
    return-object v0
.end method

.method private static readFully(Ljava/io/File;JI)[B
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 708
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 710
    const-wide/16 v1, 0x0

    move-wide v3, v1

    .line 711
    :goto_8
    cmp-long p0, v3, p1

    if-gez p0, :cond_19

    .line 712
    sub-long v5, p1, v3

    :try_start_e
    invoke-virtual {v0, v5, v6}, Ljava/io/FileInputStream;->skip(J)J

    move-result-wide v5

    .line 713
    cmp-long p0, v5, v1

    if-gtz p0, :cond_17

    goto :goto_19

    .line 714
    :cond_17
    add-long/2addr v3, v5

    .line 715
    goto :goto_8

    .line 716
    :cond_19
    :goto_19
    new-array p0, p3, [B

    .line 717
    const/4 p1, 0x0

    const/4 p2, 0x0

    .line 718
    :goto_1d
    if-ge p2, p3, :cond_2a

    .line 719
    sub-int v1, p3, p2

    invoke-virtual {v0, p0, p2, v1}, Ljava/io/FileInputStream;->read([BII)I

    move-result v1
    :try_end_25
    .catchall {:try_start_e .. :try_end_25} :catchall_3e

    .line 720
    if-gez v1, :cond_28

    goto :goto_2a

    .line 721
    :cond_28
    add-int/2addr p2, v1

    .line 722
    goto :goto_1d

    .line 723
    :cond_2a
    :goto_2a
    if-ne p2, p3, :cond_32

    .line 728
    :try_start_2c
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_30

    goto :goto_31

    :catchall_30
    move-exception p1

    .line 723
    :goto_31
    return-object p0

    .line 724
    :cond_32
    :try_start_32
    new-array p3, p2, [B

    .line 725
    invoke-static {p0, p1, p3, p1, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_37
    .catchall {:try_start_32 .. :try_end_37} :catchall_3e

    .line 726
    nop

    .line 728
    :try_start_38
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_3b
    .catchall {:try_start_38 .. :try_end_3b} :catchall_3c

    goto :goto_3d

    :catchall_3c
    move-exception p0

    .line 726
    :goto_3d
    return-object p3

    .line 728
    :catchall_3e
    move-exception p0

    :try_start_3f
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_42
    .catchall {:try_start_3f .. :try_end_42} :catchall_43

    goto :goto_44

    :catchall_43
    move-exception p1

    .line 729
    :goto_44
    goto :goto_46

    :goto_45
    throw p0

    :goto_46
    goto :goto_45
.end method

.method static readLibraryInfo(Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;
    .registers 10

    .line 1045
    const-string v0, ""

    const/4 v1, 0x0

    if-eqz p0, :cond_86

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_d

    goto/16 :goto_86

    .line 1047
    :cond_d
    :try_start_d
    new-instance v2, Ljava/io/File;

    const-string v3, ".raku.json"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1048
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_83

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long p0, v3, v5

    if-gtz p0, :cond_25

    goto :goto_83

    .line 1049
    :cond_25
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v7, 0x2000

    invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int p0, v3

    invoke-static {v2, v5, v6, p0}, Lde/telekom/epub/ui/manga/MangaStore;->readFully(Ljava/io/File;JI)[B

    move-result-object p0

    .line 1050
    if-eqz p0, :cond_82

    array-length v2, p0

    if-nez v2, :cond_3a

    goto :goto_82

    .line 1051
    :cond_3a
    new-instance v2, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    const-string v4, "UTF-8"

    invoke-direct {v3, p0, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1052
    const-string p0, "source_id"

    invoke-virtual {v2, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1053
    const-string v3, "manga_id"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 1054
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_81

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_67

    goto :goto_81

    .line 1055
    :cond_67
    const-string v4, "title"

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 1056
    const-string v5, "cover_url"

    invoke-virtual {v2, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1057
    new-instance v2, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    invoke-direct {v2, p0, v3, v4, v0}, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_80
    .catchall {:try_start_d .. :try_end_80} :catchall_84

    return-object v2

    .line 1054
    :cond_81
    :goto_81
    return-object v1

    .line 1050
    :cond_82
    :goto_82
    return-object v1

    .line 1048
    :cond_83
    :goto_83
    return-object v1

    .line 1058
    :catchall_84
    move-exception p0

    .line 1059
    return-object v1

    .line 1045
    :cond_86
    :goto_86
    return-object v1
.end method

.method static rememberCoverUrl(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 1192
    if-eqz p0, :cond_38

    if-nez p1, :cond_5

    goto :goto_38

    .line 1193
    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1194
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_10

    return-void

    .line 1196
    :cond_10
    :try_start_10
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->seriesDirForTitle(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 1197
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->rememberCoverUrlInDir(Ljava/io/File;Ljava/lang/String;)V
    :try_end_1d
    .catchall {:try_start_10 .. :try_end_1d} :catchall_1e

    .line 1200
    :cond_1d
    goto :goto_37

    .line 1198
    :catchall_1e
    move-exception p0

    .line 1199
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "remember cover url failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_MANGA"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1201
    :goto_37
    return-void

    .line 1192
    :cond_38
    :goto_38
    return-void
.end method

.method private static rememberCoverUrlInDir(Ljava/io/File;Ljava/lang/String;)V
    .registers 11

    .line 1204
    if-eqz p0, :cond_a0

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_a0

    if-nez p1, :cond_c

    goto/16 :goto_a0

    .line 1206
    :cond_c
    :try_start_c
    new-instance v0, Ljava/io/File;

    const-string v1, ".coverurl"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1207
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1
    :try_end_17
    .catchall {:try_start_c .. :try_end_17} :catchall_86

    const-string v2, "UTF-8"

    if-eqz v1, :cond_49

    :try_start_1b
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-lez v1, :cond_49

    .line 1208
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v7, 0x1000

    invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int v1, v3

    invoke-static {v0, v5, v6, v1}, Lde/telekom/epub/ui/manga/MangaStore;->readFully(Ljava/io/File;JI)[B

    move-result-object v1

    .line 1209
    if-nez v1, :cond_39

    const-string v1, ""

    goto :goto_42

    :cond_39
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 1210
    :goto_42
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_49

    return-void

    .line 1212
    :cond_49
    new-instance v1, Ljava/io/File;

    const-string v3, "..coverurl.tmp"

    invoke-direct {v1, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_50
    .catchall {:try_start_1b .. :try_end_50} :catchall_86

    .line 1213
    nop

    .line 1215
    const/4 p0, 0x0

    :try_start_52
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_57
    .catchall {:try_start_52 .. :try_end_57} :catchall_7b

    .line 1216
    :try_start_57
    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 1217
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V
    :try_end_61
    .catchall {:try_start_57 .. :try_end_61} :catchall_79

    .line 1219
    :try_start_61
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_64
    .catchall {:try_start_61 .. :try_end_64} :catchall_65

    goto :goto_66

    :catchall_65
    move-exception p0

    .line 1221
    :goto_66
    :try_start_66
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_6f

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 1222
    :cond_6f
    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-nez p0, :cond_78

    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_78
    .catchall {:try_start_66 .. :try_end_78} :catchall_86

    .line 1225
    :cond_78
    goto :goto_9f

    .line 1219
    :catchall_79
    move-exception p0

    goto :goto_7e

    :catchall_7b
    move-exception p1

    move-object v3, p0

    move-object p0, p1

    :goto_7e
    if-eqz v3, :cond_85

    :try_start_80
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_83
    .catchall {:try_start_80 .. :try_end_83} :catchall_84

    goto :goto_85

    :catchall_84
    move-exception p1

    .line 1220
    :cond_85
    :goto_85
    :try_start_85
    throw p0
    :try_end_86
    .catchall {:try_start_85 .. :try_end_86} :catchall_86

    .line 1223
    :catchall_86
    move-exception p0

    .line 1224
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "remember cover url failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_MANGA"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1226
    :goto_9f
    return-void

    .line 1204
    :cond_a0
    :goto_a0
    return-void
.end method

.method private static removeEmptySeries(Landroid/content/Context;Ljava/io/File;)V
    .registers 8

    .line 1626
    if-eqz p0, :cond_b0

    if-eqz p1, :cond_b0

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_c

    goto/16 :goto_b0

    .line 1628
    :cond_c
    :try_start_c
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 1629
    nop

    .line 1630
    const/4 v1, 0x0

    if-eqz v0, :cond_34

    .line 1631
    const/4 v2, 0x0

    :goto_15
    array-length v3, v0

    if-ge v2, v3, :cond_34

    .line 1632
    aget-object v3, v0, v2

    .line 1633
    if-eqz v3, :cond_31

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_31

    invoke-static {v3}, Lde/telekom/epub/ui/manga/MangaStore;->isSupported(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_31

    .line 1634
    nop

    .line 1635
    const/4 v2, 0x1

    goto :goto_35

    .line 1631
    :cond_31
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    .line 1639
    :cond_34
    const/4 v2, 0x0

    :goto_35
    if-eqz v2, :cond_38

    return-void

    .line 1640
    :cond_38
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaStore;->isLibraryDir(Ljava/io/File;)Z

    move-result v2
    :try_end_3c
    .catchall {:try_start_c .. :try_end_3c} :catchall_ad

    const-string v3, "last:"

    if-eqz v2, :cond_65

    .line 1641
    :try_start_40
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1642
    return-void

    .line 1644
    :cond_65
    new-instance v2, Ljava/io/File;

    const-string v4, ".cover.png"

    invoke-direct {v2, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1645
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_75

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 1646
    :cond_75
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1647
    if-eqz v0, :cond_a9

    .line 1648
    nop

    :goto_9c
    array-length p0, v0

    if-ge v1, p0, :cond_a9

    .line 1649
    aget-object p0, v0, v1

    if-eqz p0, :cond_a6

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 1648
    :cond_a6
    add-int/lit8 v1, v1, 0x1

    goto :goto_9c

    .line 1652
    :cond_a9
    invoke-virtual {p1}, Ljava/io/File;->delete()Z
    :try_end_ac
    .catchall {:try_start_40 .. :try_end_ac} :catchall_ad

    goto :goto_ae

    .line 1653
    :catchall_ad
    move-exception p0

    :goto_ae
    nop

    .line 1654
    return-void

    .line 1626
    :cond_b0
    :goto_b0
    return-void
.end method

.method private static removeLastIf(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 1615
    if-eqz p0, :cond_38

    if-eqz p1, :cond_38

    if-nez p2, :cond_7

    goto :goto_38

    .line 1617
    :cond_7
    :try_start_7
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 1618
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "last:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1619
    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_36

    .line 1620
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_34
    .catchall {:try_start_7 .. :try_end_34} :catchall_35

    goto :goto_36

    .line 1622
    :catchall_35
    move-exception p0

    :cond_36
    :goto_36
    nop

    .line 1623
    return-void

    .line 1615
    :cond_38
    :goto_38
    return-void
.end method

.method static removeLibraryEntry(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Z
    .registers 5

    .line 1169
    const/4 v0, 0x0

    if-eqz p1, :cond_2e

    iget-boolean v1, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->folder:Z

    if-nez v1, :cond_8

    goto :goto_2e

    .line 1170
    :cond_8
    new-instance v1, Ljava/io/File;

    iget-object v2, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1171
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_16

    return v0

    .line 1172
    :cond_16
    iget-object v2, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    if-eqz v2, :cond_22

    iget-object p1, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_28

    :cond_22
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaStore;->hasDownloadedChapters(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_29

    :cond_28
    return v0

    .line 1173
    :cond_29
    invoke-static {p0, v1}, Lde/telekom/epub/ui/manga/MangaStore;->removeLibraryEntryByDir(Landroid/content/Context;Ljava/io/File;)Z

    move-result p0

    return p0

    .line 1169
    :cond_2e
    :goto_2e
    return v0
.end method

.method static removeLibraryEntryByDir(Landroid/content/Context;Ljava/io/File;)Z
    .registers 6

    .line 1177
    const/4 v0, 0x0

    if-eqz p1, :cond_77

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_77

    .line 1178
    :cond_a
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaStore;->hasDownloadedChapters(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_11

    return v0

    .line 1180
    :cond_11
    const-string v1, "TOLINO_MANGA"

    if-eqz p0, :cond_3b

    :try_start_15
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "last:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1181
    :cond_3b
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaStore;->deleteRecursive(Ljava/io/File;)V

    .line 1182
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removed library entry "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1183
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p0
    :try_end_5c
    .catchall {:try_start_15 .. :try_end_5c} :catchall_5f

    xor-int/lit8 p0, p0, 0x1

    return p0

    .line 1184
    :catchall_5f
    move-exception p0

    .line 1185
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "remove library entry failed: "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1186
    return v0

    .line 1177
    :cond_77
    :goto_77
    return v0
.end method

.method static removeOriginalCover(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Z
    .registers 7

    .line 1407
    const-string v0, "TOLINO_MANGA"

    const/4 v1, 0x0

    if-eqz p0, :cond_95

    if-nez p1, :cond_9

    goto/16 :goto_95

    .line 1408
    :cond_9
    nop

    .line 1410
    :try_start_a
    iget-boolean v2, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->folder:Z

    if-eqz v2, :cond_16

    new-instance v2, Ljava/io/File;

    iget-object v3, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_17

    :cond_16
    const/4 v2, 0x0

    .line 1411
    :goto_17
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->coverFile(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Ljava/io/File;

    move-result-object p0

    .line 1412
    const/4 v3, 0x1

    if-eqz p0, :cond_2b

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_2b

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    if-eqz p0, :cond_2b

    const/4 v1, 0x1

    .line 1413
    :cond_2b
    if-eqz v2, :cond_5a

    .line 1414
    new-instance p0, Ljava/io/File;

    const-string v4, ".cover.png"

    invoke-direct {p0, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1415
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_41

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    if-eqz p0, :cond_41

    const/4 v1, 0x1

    .line 1416
    :cond_41
    new-instance p0, Ljava/io/File;

    const-string v4, "cover.jpg"

    invoke-direct {p0, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1417
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_55

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    if-eqz p0, :cond_55

    const/4 v1, 0x1

    .line 1418
    :cond_55
    const-string p0, "removed"

    invoke-static {v2, p0}, Lde/telekom/epub/ui/manga/MangaStore;->setCoverSource(Ljava/io/File;Ljava/lang/String;)V

    .line 1420
    :cond_5a
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "remove cover art "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object p1, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->title:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " removed="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7c
    .catchall {:try_start_a .. :try_end_7c} :catchall_7d

    .line 1423
    goto :goto_94

    .line 1421
    :catchall_7d
    move-exception p0

    .line 1422
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "remove cover art failed: "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1424
    :goto_94
    return v1

    .line 1407
    :cond_95
    :goto_95
    return v1
.end method

.method private static removeSeriesFolderAndCache(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;Ljava/io/File;)V
    .registers 8

    .line 1658
    const-string v0, "last:"

    const/4 v1, 0x0

    const-string v2, "TOLINO_MANGA"

    if-eqz p2, :cond_84

    :try_start_7
    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_84

    invoke-static {p2}, Lde/telekom/epub/ui/manga/MangaStore;->isLibraryDir(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_84

    .line 1659
    if-eqz p1, :cond_66

    .line 1660
    nop

    :goto_16
    iget-object v3, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_44

    .line 1661
    iget-object v3, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    .line 1662
    iget-object v4, v3, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-static {p0, v4}, Lde/telekom/epub/ui/manga/MangaStore;->deleteProgress(Landroid/content/Context;Ljava/io/File;)V

    .line 1663
    iget-object v4, v3, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-static {p0, v4}, Lde/telekom/epub/ui/manga/MangaStore;->deleteLinkedOnline(Landroid/content/Context;Ljava/io/File;)V

    .line 1664
    iget-object v4, v3, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    if-eqz v4, :cond_41

    iget-object v4, v3, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_41

    iget-object v3, v3, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 1660
    :cond_41
    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    .line 1666
    :cond_44
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p1, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1668
    :cond_66
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "auto delete chapters kept library entry "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1669
    return-void

    .line 1683
    :catchall_81
    move-exception p0

    goto/16 :goto_f8

    .line 1671
    :cond_84
    if-eqz p1, :cond_d5

    .line 1672
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->coverFile(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Ljava/io/File;

    move-result-object v3

    .line 1673
    if-eqz v3, :cond_95

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_95

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 1674
    :cond_95
    nop

    :goto_96
    iget-object v3, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_b3

    .line 1675
    iget-object v3, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/manga/MangaStore$Volume;

    .line 1676
    iget-object v4, v3, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-static {p0, v4}, Lde/telekom/epub/ui/manga/MangaStore;->deleteProgress(Landroid/content/Context;Ljava/io/File;)V

    .line 1677
    iget-object v3, v3, Lde/telekom/epub/ui/manga/MangaStore$Volume;->file:Ljava/io/File;

    invoke-static {p0, v3}, Lde/telekom/epub/ui/manga/MangaStore;->deleteLinkedOnline(Landroid/content/Context;Ljava/io/File;)V

    .line 1674
    add-int/lit8 v1, v1, 0x1

    goto :goto_96

    .line 1679
    :cond_b3
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p1, p1, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1681
    :cond_d5
    invoke-static {p2}, Lde/telekom/epub/ui/manga/MangaStore;->deleteRecursive(Ljava/io/File;)V

    .line 1682
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "auto delete whole manga "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-nez p2, :cond_e8

    const-string p1, ""

    goto :goto_ec

    :cond_e8
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    :goto_ec
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_f7
    .catchall {:try_start_7 .. :try_end_f7} :catchall_81

    .line 1685
    goto :goto_10e

    .line 1684
    :goto_f8
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "auto delete folder failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1686
    :goto_10e
    return-void
.end method

.method static runAsync(Ljava/lang/Runnable;)V
    .registers 3

    .line 311
    :try_start_0
    sget-object v0, Lde/telekom/epub/ui/manga/MangaStore;->POOL:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 314
    goto :goto_1f

    .line 312
    :catchall_6
    move-exception p0

    .line 313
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

    .line 315
    :goto_1f
    return-void
.end method

.method static safeChapterName(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 171
    const-string v0, "Chapter"

    invoke-static {p0, v0}, Lde/telekom/epub/ui/manga/MangaStore;->safeMangaName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static safeMangaName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 125
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 126
    :goto_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 127
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_10
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_53

    .line 128
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 129
    const/16 v4, 0x20

    if-lt v3, v4, :cond_4b

    const/16 v4, 0x7f

    if-eq v3, v4, :cond_4b

    const/16 v4, 0x2f

    if-eq v3, v4, :cond_4b

    const/16 v4, 0x5c

    if-eq v3, v4, :cond_4b

    const/16 v4, 0x3a

    if-eq v3, v4, :cond_4b

    const/16 v4, 0x2a

    if-eq v3, v4, :cond_4b

    const/16 v4, 0x3f

    if-eq v3, v4, :cond_4b

    const/16 v4, 0x22

    if-eq v3, v4, :cond_4b

    const/16 v4, 0x3c

    if-eq v3, v4, :cond_4b

    const/16 v4, 0x3e

    if-eq v3, v4, :cond_4b

    const/16 v4, 0x7c

    if-ne v3, v4, :cond_47

    goto :goto_4b

    .line 133
    :cond_47
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_50

    .line 131
    :cond_4b
    :goto_4b
    const/16 v3, 0x5f

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 127
    :goto_50
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 136
    :cond_53
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 137
    :goto_57
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const-string v2, " "

    const-string v3, "."

    const/4 v4, 0x1

    if-lez v0, :cond_73

    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6e

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_73

    .line 138
    :cond_6e
    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_57

    .line 140
    :cond_73
    :goto_73
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_8f

    invoke-virtual {p0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_85

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8f

    .line 141
    :cond_85
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v4

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_73

    .line 143
    :cond_8f
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v5, 0x50

    if-le v0, v5, :cond_9b

    invoke-virtual {p0, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 144
    :cond_9b
    :goto_9b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_b7

    invoke-virtual {p0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_ad

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b7

    .line 145
    :cond_ad
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v4

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_9b

    .line 147
    :cond_b7
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_be

    move-object p1, p0

    :cond_be
    return-object p1
.end method

.method static declared-synchronized saveAniListCover(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8

    const-class v0, Lde/telekom/epub/ui/manga/MangaStore;

    monitor-enter v0

    .line 1360
    const/4 v1, 0x0

    if-eqz p0, :cond_eb

    :try_start_6
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_eb

    if-nez p2, :cond_10

    goto/16 :goto_eb

    .line 1361
    :cond_10
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 1362
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2
    :try_end_18
    .catchall {:try_start_6 .. :try_end_18} :catchall_e8

    if-nez v2, :cond_1c

    monitor-exit v0

    return v1

    .line 1364
    :cond_1c
    :try_start_1c
    invoke-static {p2}, Lde/telekom/epub/ui/manga/MangaStore;->fetchCoverBytes(Ljava/lang/String;)[B

    move-result-object v2

    .line 1365
    if-eqz v2, :cond_9f

    array-length v3, v2

    if-nez v3, :cond_27

    goto/16 :goto_9f

    .line 1369
    :cond_27
    new-instance p2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 1370
    const/4 v3, 0x1

    iput-boolean v3, p2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 1371
    array-length v4, v2

    invoke-static {v2, v1, v4, p2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 1372
    iget v4, p2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v4, :cond_7a

    iget p2, p2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-gtz p2, :cond_3c

    goto :goto_7a

    .line 1377
    :cond_3c
    new-instance p2, Ljava/io/File;

    const-string v4, "cover.jpg"

    invoke-direct {p2, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p2, v2}, Lde/telekom/epub/ui/manga/AniListStore;->writeBytes(Ljava/io/File;[B)Z

    move-result p2
    :try_end_47
    .catchall {:try_start_1c .. :try_end_47} :catchall_c3

    if-nez p2, :cond_4b

    .line 1378
    monitor-exit v0

    return v1

    .line 1380
    :cond_4b
    :try_start_4b
    new-instance p2, Ljava/io/File;

    const-string v2, ".cover.png"

    invoke-direct {p2, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1381
    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_5b

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    .line 1382
    :cond_5b
    const-string p2, "anilist"

    invoke-static {p0, p2}, Lde/telekom/epub/ui/manga/MangaStore;->setCoverSource(Ljava/io/File;Ljava/lang/String;)V

    .line 1383
    const-string p0, "TOLINO_MANGA"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AniList cover saved for "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_78
    .catchall {:try_start_4b .. :try_end_78} :catchall_c3

    .line 1384
    monitor-exit v0

    return v3

    .line 1373
    :cond_7a
    :goto_7a
    :try_start_7a
    const-string p0, "TOLINO_MANGA"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AniList cover decode failed for "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, " bytes="

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    array-length v2, v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9d
    .catchall {:try_start_7a .. :try_end_9d} :catchall_c3

    .line 1375
    monitor-exit v0

    return v1

    .line 1366
    :cond_9f
    :goto_9f
    :try_start_9f
    const-string p0, "TOLINO_MANGA"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AniList cover download failed for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " url="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c1
    .catchall {:try_start_9f .. :try_end_c1} :catchall_c3

    .line 1367
    monitor-exit v0

    return v1

    .line 1385
    :catchall_c3
    move-exception p0

    .line 1386
    :try_start_c4
    const-string p2, "TOLINO_MANGA"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AniList cover save failed for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ": "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_e6
    .catchall {:try_start_c4 .. :try_end_e6} :catchall_e8

    .line 1387
    monitor-exit v0

    return v1

    .line 1359
    :catchall_e8
    move-exception p0

    monitor-exit v0

    throw p0

    .line 1360
    :cond_eb
    :goto_eb
    monitor-exit v0

    return v1
.end method

.method private static declared-synchronized saveCoverToDir(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Z)Z
    .registers 13

    const-class v0, Lde/telekom/epub/ui/manga/MangaStore;

    monitor-enter v0

    .line 1429
    const/4 v1, 0x0

    if-eqz p0, :cond_1fb

    :try_start_6
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v2
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_1f8

    if-nez v2, :cond_e

    goto/16 :goto_1fb

    .line 1430
    :cond_e
    nop

    .line 1431
    nop

    .line 1433
    const/4 v2, 0x0

    :try_start_11
    new-instance v3, Ljava/io/File;

    const-string v4, ".cover.png"

    invoke-direct {v3, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1434
    if-nez p3, :cond_24

    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->sourceRemoved(Ljava/io/File;)Z

    move-result v4
    :try_end_1e
    .catchall {:try_start_11 .. :try_end_1e} :catchall_1a3

    if-eqz v4, :cond_24

    .line 1483
    nop

    .line 1484
    nop

    .line 1434
    monitor-exit v0

    return v1

    .line 1435
    :cond_24
    const/4 v4, 0x1

    if-nez p3, :cond_47

    :try_start_27
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result p3

    if-eqz p3, :cond_47

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long p3, v5, v7

    if-lez p3, :cond_47

    const-string p3, "source"

    .line 1436
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->coverSource(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3
    :try_end_41
    .catchall {:try_start_27 .. :try_end_41} :catchall_1a3

    if-eqz p3, :cond_47

    .line 1483
    nop

    .line 1484
    nop

    .line 1436
    monitor-exit v0

    return v4

    .line 1437
    :cond_47
    :try_start_47
    invoke-static {p2}, Lde/telekom/epub/ui/manga/MangaStore;->fetchCoverBytes(Ljava/lang/String;)[B

    move-result-object p3

    .line 1438
    if-eqz p3, :cond_17c

    array-length v5, p3

    if-nez v5, :cond_52

    goto/16 :goto_17c

    .line 1442
    :cond_52
    new-instance p2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 1443
    iput-boolean v4, p2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 1444
    array-length v5, p3

    invoke-static {p3, v1, v5, p2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 1445
    iget v5, p2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 1446
    iget p2, p2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 1447
    if-lez v5, :cond_14e

    if-gtz p2, :cond_67

    goto/16 :goto_14e

    .line 1452
    :cond_67
    nop

    .line 1453
    invoke-static {v5, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    const/4 v5, 0x1

    .line 1454
    :goto_6d
    div-int v6, p2, v5

    const/16 v7, 0x3c0

    if-le v6, v7, :cond_76

    mul-int/lit8 v5, v5, 0x2

    goto :goto_6d

    .line 1455
    :cond_76
    new-instance p2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 1456
    iput v5, p2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 1457
    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v5, p2, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 1458
    array-length v5, p3

    invoke-static {p3, v1, v5, p2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v5
    :try_end_86
    .catchall {:try_start_47 .. :try_end_86} :catchall_1a3

    .line 1459
    if-nez v5, :cond_95

    .line 1460
    :try_start_88
    iput v4, p2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 1461
    array-length v4, p3

    invoke-static {p3, v1, v4, p2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v5

    goto :goto_95

    .line 1479
    :catchall_90
    move-exception p0

    move-object p2, v2

    move-object v2, v5

    goto/16 :goto_1a5

    .line 1463
    :cond_95
    :goto_95
    if-nez v5, :cond_c9

    .line 1464
    const-string p0, "TOLINO_MANGA"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cover decode failed for "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, " bytes="

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    array-length p3, p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ba
    .catchall {:try_start_88 .. :try_end_ba} :catchall_90

    .line 1465
    nop

    .line 1483
    if-eqz v5, :cond_c6

    :try_start_bd
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_c6

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_c6
    .catchall {:try_start_bd .. :try_end_c6} :catchall_1f8

    .line 1484
    :cond_c6
    nop

    .line 1465
    monitor-exit v0

    return v1

    .line 1467
    :cond_c9
    const/16 p2, 0x1e0

    :try_start_cb
    invoke-static {v5, p2}, Lde/telekom/epub/ui/manga/MangaStore;->toGrayscale(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_cf
    .catchall {:try_start_cb .. :try_end_cf} :catchall_90

    .line 1468
    if-nez v2, :cond_e9

    .line 1483
    if-eqz v5, :cond_dc

    :try_start_d3
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_dc

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    .line 1484
    :cond_dc
    if-eqz v2, :cond_e7

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_e7

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_e7
    .catchall {:try_start_d3 .. :try_end_e7} :catchall_1f8

    .line 1468
    :cond_e7
    monitor-exit v0

    return v1

    .line 1469
    :cond_e9
    :try_start_e9
    invoke-static {v3, v2}, Lde/telekom/epub/ui/manga/MangaStore;->writeCoverPng(Ljava/io/File;Landroid/graphics/Bitmap;)Z

    move-result p2

    .line 1470
    if-eqz p2, :cond_11d

    .line 1471
    new-instance p3, Ljava/io/File;

    const-string v3, "cover.jpg"

    invoke-direct {p3, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1472
    invoke-virtual {p3}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_ff

    invoke-virtual {p3}, Ljava/io/File;->delete()Z

    .line 1473
    :cond_ff
    const-string p3, "source"

    invoke-static {p0, p3}, Lde/telekom/epub/ui/manga/MangaStore;->setCoverSource(Ljava/io/File;Ljava/lang/String;)V

    .line 1474
    const-string p0, "TOLINO_MANGA"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "saved main source cover image for "

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1475
    goto :goto_135

    .line 1476
    :cond_11d
    const-string p0, "TOLINO_MANGA"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "main source cover image write failed for "

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_135
    .catchall {:try_start_e9 .. :try_end_135} :catchall_90

    .line 1478
    :goto_135
    nop

    .line 1483
    if-eqz v5, :cond_141

    :try_start_138
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_141

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    .line 1484
    :cond_141
    if-eqz v2, :cond_14c

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_14c

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_14c
    .catchall {:try_start_138 .. :try_end_14c} :catchall_1f8

    .line 1478
    :cond_14c
    monitor-exit v0

    return p2

    .line 1448
    :cond_14e
    :goto_14e
    :try_start_14e
    const-string p0, "TOLINO_MANGA"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cover decode failed for "

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, " (not an image, bytes="

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    array-length p3, p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ")"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_177
    .catchall {:try_start_14e .. :try_end_177} :catchall_1a3

    .line 1450
    nop

    .line 1483
    nop

    .line 1484
    nop

    .line 1450
    monitor-exit v0

    return v1

    .line 1439
    :cond_17c
    :goto_17c
    :try_start_17c
    const-string p0, "TOLINO_MANGA"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cover download failed for "

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v3, " url="

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_19e
    .catchall {:try_start_17c .. :try_end_19e} :catchall_1a3

    .line 1440
    nop

    .line 1483
    nop

    .line 1484
    nop

    .line 1440
    monitor-exit v0

    return v1

    .line 1479
    :catchall_1a3
    move-exception p0

    move-object p2, v2

    .line 1480
    :goto_1a5
    :try_start_1a5
    const-string p3, "TOLINO_MANGA"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "main source cover image save failed for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, ": "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1c7
    .catchall {:try_start_1a5 .. :try_end_1c7} :catchall_1e0

    .line 1481
    nop

    .line 1483
    if-eqz v2, :cond_1d3

    :try_start_1ca
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_1d3

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 1484
    :cond_1d3
    if-eqz p2, :cond_1de

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p0

    if-nez p0, :cond_1de

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_1de
    .catchall {:try_start_1ca .. :try_end_1de} :catchall_1f8

    .line 1481
    :cond_1de
    monitor-exit v0

    return v1

    .line 1483
    :catchall_1e0
    move-exception p0

    if-eqz v2, :cond_1ec

    :try_start_1e3
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_1ec

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 1484
    :cond_1ec
    if-eqz p2, :cond_1f7

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_1f7

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    .line 1485
    :cond_1f7
    throw p0
    :try_end_1f8
    .catchall {:try_start_1e3 .. :try_end_1f8} :catchall_1f8

    .line 1428
    :catchall_1f8
    move-exception p0

    monitor-exit v0

    throw p0

    .line 1429
    :cond_1fb
    :goto_1fb
    monitor-exit v0

    return v1
.end method

.method static saveLibraryEntry(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 1133
    const/4 p0, 0x0

    if-eqz p2, :cond_6b

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_6b

    if-eqz p3, :cond_6b

    .line 1134
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1a

    goto :goto_6b

    .line 1135
    :cond_1a
    if-nez p1, :cond_1f

    const-string p1, ""

    goto :goto_23

    :cond_1f
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1136
    :goto_23
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2b

    const-string p1, "Manga"

    .line 1137
    :cond_2b
    invoke-static {}, Lde/telekom/epub/ui/manga/MangaStore;->ensureRoot()Z

    move-result v0

    if-nez v0, :cond_32

    return p0

    .line 1138
    :cond_32
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaStore;->seriesDirForTitle(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 1139
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_49

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_49

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_49

    return p0

    .line 1140
    :cond_49
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p1, p0, p2, p4}, Lde/telekom/epub/ui/manga/MangaStore;->writeLibraryMeta(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    .line 1141
    if-eqz p0, :cond_6a

    if-eqz p4, :cond_6a

    invoke-virtual {p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_6a

    .line 1142
    invoke-virtual {p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->rememberCoverUrlInDir(Ljava/io/File;Ljava/lang/String;)V

    .line 1144
    :cond_6a
    return p0

    .line 1134
    :cond_6b
    :goto_6b
    return p0
.end method

.method static savePage(Landroid/content/Context;Ljava/io/File;I)V
    .registers 6

    .line 600
    if-eqz p0, :cond_83

    if-eqz p1, :cond_83

    if-gtz p2, :cond_8

    goto/16 :goto_83

    .line 602
    :cond_8
    :try_start_8
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 603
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

    .line 604
    invoke-interface {p0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "last:"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 605
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaStore;->seriesIdFor(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "opened:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 606
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaStore;->seriesIdFor(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-interface {p0, p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 607
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_68
    .catchall {:try_start_8 .. :try_end_68} :catchall_69

    .line 610
    goto :goto_82

    .line 608
    :catchall_69
    move-exception p0

    .line 609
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

    .line 611
    :goto_82
    return-void

    .line 600
    :cond_83
    :goto_83
    return-void
.end method

.method static savedPage(Landroid/content/Context;Ljava/io/File;)I
    .registers 5

    .line 614
    const/4 v0, 0x0

    if-eqz p0, :cond_28

    if-nez p1, :cond_6

    goto :goto_28

    .line 616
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

    .line 617
    :catchall_26
    move-exception p0

    .line 618
    return v0

    .line 614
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

    .line 370
    invoke-static {}, Lde/telekom/epub/ui/manga/MangaStore;->ensureRoot()Z

    .line 371
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 373
    :try_start_8
    sget-object v1, Lde/telekom/epub/ui/manga/MangaStore;->ROOT:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 374
    if-nez v1, :cond_11

    return-object v0

    .line 375
    :cond_11
    array-length v2, v1

    const/4 v3, 0x0

    :goto_13
    if-ge v3, v2, :cond_56

    aget-object v4, v1, v3

    .line 376
    if-eqz v4, :cond_53

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "."

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_26

    goto :goto_53

    .line 377
    :cond_26
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_42

    .line 378
    invoke-static {p0, v4}, Lde/telekom/epub/ui/manga/MangaStore;->buildSeries(Landroid/content/Context;Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaStore$Series;

    move-result-object v4

    .line 379
    if-eqz v4, :cond_52

    iget-object v5, v4, Lde/telekom/epub/ui/manga/MangaStore$Series;->volumes:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3e

    iget-boolean v5, v4, Lde/telekom/epub/ui/manga/MangaStore$Series;->library:Z

    if-eqz v5, :cond_52

    :cond_3e
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_52

    .line 380
    :cond_42
    invoke-static {v4}, Lde/telekom/epub/ui/manga/MangaStore;->isSupported(Ljava/io/File;)Z

    move-result v5

    if-eqz v5, :cond_52

    .line 381
    invoke-static {p0, v4}, Lde/telekom/epub/ui/manga/MangaStore;->buildSeries(Landroid/content/Context;Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaStore$Series;

    move-result-object v4

    .line 382
    if-eqz v4, :cond_53

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_51
    .catchall {:try_start_8 .. :try_end_51} :catchall_57

    goto :goto_53

    .line 380
    :cond_52
    :goto_52
    nop

    .line 375
    :cond_53
    :goto_53
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    .line 387
    :cond_56
    goto :goto_70

    .line 385
    :catchall_57
    move-exception p0

    .line 386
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

    .line 388
    :goto_70
    new-instance p0, Lde/telekom/epub/ui/manga/MangaStore$3;

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaStore$3;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 394
    return-object v0
.end method

.method static seriesChapterFiles(Ljava/io/File;)Ljava/util/ArrayList;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 181
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 182
    if-nez p0, :cond_8

    return-object v0

    .line 183
    :cond_8
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    .line 184
    if-eqz p0, :cond_55

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_15

    goto :goto_55

    .line 185
    :cond_15
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 186
    if-eqz v1, :cond_54

    sget-object v2, Lde/telekom/epub/ui/manga/MangaStore;->ROOT:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_24

    goto :goto_54

    .line 187
    :cond_24
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 188
    if-nez p0, :cond_2b

    return-object v0

    .line 189
    :cond_2b
    const/4 v1, 0x0

    :goto_2c
    array-length v2, p0

    if-ge v1, v2, :cond_4b

    .line 190
    aget-object v2, p0, v1

    .line 191
    if-eqz v2, :cond_48

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_48

    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaStore;->isReaderChapter(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_48

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 189
    :cond_48
    add-int/lit8 v1, v1, 0x1

    goto :goto_2c

    .line 193
    :cond_4b
    new-instance p0, Lde/telekom/epub/ui/manga/MangaStore$2;

    invoke-direct {p0}, Lde/telekom/epub/ui/manga/MangaStore$2;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 199
    return-object v0

    .line 186
    :cond_54
    :goto_54
    return-object v0

    .line 184
    :cond_55
    :goto_55
    return-object v0
.end method

.method static seriesCoverFile(Lde/telekom/epub/ui/manga/MangaStore$Series;)Ljava/io/File;
    .registers 8

    .line 747
    const/4 v0, 0x0

    if-eqz p0, :cond_50

    iget-boolean v1, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->folder:Z

    if-eqz v1, :cond_50

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    if-nez v1, :cond_c

    goto :goto_50

    .line 748
    :cond_c
    new-instance v1, Ljava/io/File;

    iget-object p0, p0, Lde/telekom/epub/ui/manga/MangaStore$Series;->id:Ljava/lang/String;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 749
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_1a

    return-object v0

    .line 750
    :cond_1a
    invoke-static {v1}, Lde/telekom/epub/ui/manga/MangaStore;->sourceRemoved(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_21

    return-object v0

    .line 751
    :cond_21
    new-instance p0, Ljava/io/File;

    const-string v2, ".cover.png"

    invoke-direct {p0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 752
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v2

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_39

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v5

    cmp-long v2, v5, v3

    if-lez v2, :cond_39

    return-object p0

    .line 753
    :cond_39
    new-instance p0, Ljava/io/File;

    const-string v2, "cover.jpg"

    invoke-direct {p0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 754
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_4f

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    cmp-long v5, v1, v3

    if-lez v5, :cond_4f

    return-object p0

    .line 755
    :cond_4f
    return-object v0

    .line 747
    :cond_50
    :goto_50
    return-object v0
.end method

.method static seriesDirForTitle(Ljava/lang/String;)Ljava/io/File;
    .registers 4

    .line 1022
    new-instance v0, Ljava/io/File;

    sget-object v1, Lde/telekom/epub/ui/manga/MangaStore;->ROOT:Ljava/io/File;

    const-string v2, "Manga"

    invoke-static {p0, v2}, Lde/telekom/epub/ui/manga/MangaStore;->safeMangaName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static seriesIdFor(Ljava/io/File;)Ljava/lang/String;
    .registers 4

    .line 361
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 362
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    .line 363
    if-eqz p0, :cond_1b

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/ui/manga/MangaStore;->ROOT:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 364
    return-object v0

    .line 366
    :cond_1b
    if-eqz p0, :cond_21

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    :cond_21
    return-object v0
.end method

.method private static setCoverSource(Ljava/io/File;Ljava/lang/String;)V
    .registers 4

    .line 1345
    if-eqz p0, :cond_58

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_58

    .line 1347
    :cond_9
    :try_start_9
    new-instance v0, Ljava/io/File;

    const-string v1, ".coversource"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1348
    if-nez p1, :cond_14

    const-string p1, ""

    :cond_14
    const-string v1, "UTF-8"

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 1347
    invoke-static {v0, p1}, Lde/telekom/epub/ui/manga/AniListStore;->writeBytes(Ljava/io/File;[B)Z

    .line 1349
    new-instance p1, Ljava/io/File;

    const-string v0, ".coverremoved"

    invoke-direct {p1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1350
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 1351
    :cond_2d
    new-instance p1, Ljava/io/File;

    const-string v0, ".coverorig"

    invoke-direct {p1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1352
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_3d

    invoke-virtual {p1}, Ljava/io/File;->delete()Z
    :try_end_3d
    .catchall {:try_start_9 .. :try_end_3d} :catchall_3e

    .line 1355
    :cond_3d
    goto :goto_57

    .line 1353
    :catchall_3e
    move-exception p0

    .line 1354
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "cover source marker failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_MANGA"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1356
    :goto_57
    return-void

    .line 1345
    :cond_58
    :goto_58
    return-void
.end method

.method static setVolumeRead(Landroid/content/Context;Ljava/io/File;IZ)V
    .registers 9

    .line 522
    if-eqz p0, :cond_a1

    if-nez p1, :cond_6

    goto/16 :goto_a1

    .line 524
    :cond_6
    nop

    .line 525
    if-gtz p2, :cond_18

    :try_start_9
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lde/telekom/epub/ui/manga/MangaStore;->formatOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/ui/manga/MangaStore;->countPages(Ljava/io/File;Ljava/lang/String;)I

    move-result p2

    goto :goto_18

    .line 538
    :catchall_16
    move-exception p0

    goto :goto_88

    .line 526
    :cond_18
    :goto_18
    if-gtz p2, :cond_1b

    const/4 p2, 0x1

    .line 527
    :cond_1b
    if-eqz p3, :cond_1f

    move v0, p2

    goto :goto_20

    :cond_1f
    const/4 v0, 0x0

    .line 528
    :goto_20
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 529
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    .line 530
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "page:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "total:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 531
    if-nez p3, :cond_84

    .line 532
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "last:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaStore;->seriesIdFor(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 533
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 p2, 0x0

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_84

    .line 534
    invoke-interface {v1, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 537
    :cond_84
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_87
    .catchall {:try_start_9 .. :try_end_87} :catchall_16

    .line 540
    goto :goto_a0

    .line 539
    :goto_88
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "set volume read failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_MANGA"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 541
    :goto_a0
    return-void

    .line 522
    :cond_a1
    :goto_a1
    return-void
.end method

.method private static sha1(Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 736
    :try_start_0
    const-string v0, "SHA-1"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 737
    const-string v1, "UTF-8"

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    .line 738
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 739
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

    .line 740
    :cond_33
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_37
    .catchall {:try_start_0 .. :try_end_37} :catchall_38

    return-object p0

    .line 741
    :catchall_38
    move-exception v0

    .line 742
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static sleepCoverBitmap(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/Bitmap;
    .registers 12

    .line 827
    const/4 v0, 0x0

    if-eqz p0, :cond_b7

    if-nez p1, :cond_7

    goto/16 :goto_b7

    .line 828
    :cond_7
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 829
    nop

    .line 831
    :try_start_d
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    const/4 v3, 0x1

    const-wide/16 v4, 0x0

    if-eqz v2, :cond_44

    .line 832
    new-instance v2, Lde/telekom/epub/ui/manga/MangaStore$Series;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, p1, v1, v3}, Lde/telekom/epub/ui/manga/MangaStore$Series;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 833
    invoke-static {v2}, Lde/telekom/epub/ui/manga/MangaStore;->seriesCoverFile(Lde/telekom/epub/ui/manga/MangaStore$Series;)Ljava/io/File;

    move-result-object v1

    .line 834
    if-nez v1, :cond_43

    .line 835
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->loadSeries(Landroid/content/Context;Ljava/lang/String;)Lde/telekom/epub/ui/manga/MangaStore$Series;

    move-result-object p1

    .line 836
    if-eqz p1, :cond_43

    .line 837
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->ensureCover(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Z

    .line 838
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->coverFile(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Ljava/io/File;

    move-result-object p0

    .line 839
    if-eqz p0, :cond_43

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_43

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v6

    cmp-long p1, v6, v4

    if-lez p1, :cond_43

    move-object v1, p0

    .line 842
    :cond_43
    goto :goto_7e

    :cond_44
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_7d

    .line 843
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->loadSeries(Landroid/content/Context;Ljava/lang/String;)Lde/telekom/epub/ui/manga/MangaStore$Series;

    move-result-object p1

    .line 844
    if-eqz p1, :cond_7d

    .line 845
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->coverFile(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Ljava/io/File;

    move-result-object v1

    .line 846
    if-eqz v1, :cond_64

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_64

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v6

    cmp-long v2, v6, v4

    if-nez v2, :cond_6c

    .line 847
    :cond_64
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->ensureCover(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Z

    .line 848
    invoke-static {p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->coverFile(Landroid/content/Context;Lde/telekom/epub/ui/manga/MangaStore$Series;)Ljava/io/File;

    move-result-object p0

    move-object v1, p0

    .line 850
    :cond_6c
    if-eqz v1, :cond_7d

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_7d

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide p0

    cmp-long v2, p0, v4

    if-lez v2, :cond_7d

    goto :goto_7e

    .line 853
    :cond_7d
    move-object v1, v0

    :goto_7e
    if-eqz v1, :cond_9c

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_9c

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide p0

    cmp-long v2, p0, v4

    if-nez v2, :cond_8f

    goto :goto_9c

    .line 854
    :cond_8f
    invoke-static {v3, p2}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {v3, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v1, p0, p1}, Lde/telekom/epub/ui/manga/MangaStore;->decodeHighResCover(Ljava/io/File;II)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_9b
    .catchall {:try_start_d .. :try_end_9b} :catchall_9d

    return-object p0

    .line 853
    :cond_9c
    :goto_9c
    return-object v0

    .line 855
    :catchall_9d
    move-exception p0

    .line 856
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "sleep cover load failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_MANGA"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 857
    return-object v0

    .line 827
    :cond_b7
    :goto_b7
    return-object v0
.end method

.method private static sourceRemoved(Ljava/io/File;)Z
    .registers 2

    .line 1341
    const-string v0, "removed"

    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->coverSource(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static stripExt(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 356
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 357
    if-lez v0, :cond_d

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_d
    return-object p0
.end method

.method private static toGrayscale(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .registers 21

    .line 1763
    move-object/from16 v8, p0

    move/from16 v0, p1

    const/4 v9, 0x0

    if-nez v8, :cond_8

    return-object v9

    .line 1764
    :cond_8
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    .line 1765
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    .line 1766
    if-lez v1, :cond_107

    if-gtz v2, :cond_16

    goto/16 :goto_107

    .line 1769
    :cond_16
    nop

    .line 1770
    nop

    .line 1771
    nop

    .line 1772
    int-to-double v3, v1

    const-wide/high16 v5, 0x3ff8000000000000L    # 1.5

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    .line 1773
    int-to-long v5, v2

    const/4 v10, 0x0

    cmp-long v7, v5, v3

    if-lez v7, :cond_30

    .line 1774
    long-to-int v4, v3

    move v5, v4

    const/4 v3, 0x0

    move v4, v1

    goto :goto_4e

    .line 1776
    :cond_30
    int-to-double v3, v2

    const-wide v5, 0x3fe5555555555555L    # 0.6666666666666666

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    long-to-int v4, v3

    .line 1777
    if-lez v4, :cond_4b

    if-le v1, v4, :cond_4b

    .line 1778
    nop

    .line 1779
    sub-int v3, v1, v4

    div-int/lit8 v3, v3, 0x2

    move v5, v2

    goto :goto_4e

    .line 1782
    :cond_4b
    move v4, v1

    move v5, v2

    const/4 v3, 0x0

    :goto_4e
    nop

    .line 1783
    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 1784
    if-le v6, v0, :cond_59

    int-to-float v0, v0

    int-to-float v6, v6

    div-float/2addr v0, v6

    goto :goto_5b

    :cond_59
    const/high16 v0, 0x3f800000    # 1.0f

    .line 1785
    :goto_5b
    int-to-float v6, v4

    mul-float v7, v6, v0

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/4 v11, 0x1

    invoke-static {v11, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 1786
    int-to-float v12, v5

    mul-float v0, v0, v12

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v11, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1788
    nop

    .line 1790
    if-ne v4, v1, :cond_7d

    if-ne v5, v2, :cond_7d

    if-ne v7, v1, :cond_7d

    if-ne v0, v2, :cond_7d

    .line 1791
    move-object v0, v8

    goto :goto_94

    .line 1793
    :cond_7d
    :try_start_7d
    new-instance v11, Landroid/graphics/Matrix;

    invoke-direct {v11}, Landroid/graphics/Matrix;-><init>()V

    .line 1794
    int-to-float v1, v7

    div-float/2addr v1, v6

    int-to-float v0, v0

    div-float/2addr v0, v12

    invoke-virtual {v11, v1, v0}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 1795
    const/4 v0, 0x0

    const/4 v7, 0x1

    move-object/from16 v1, p0

    move v2, v3

    move v3, v0

    move-object v6, v11

    invoke-static/range {v1 .. v7}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_94
    .catchall {:try_start_7d .. :try_end_94} :catchall_95

    .line 1799
    :goto_94
    goto :goto_97

    .line 1797
    :catchall_95
    move-exception v0

    .line 1798
    move-object v0, v9

    .line 1800
    :goto_97
    if-nez v0, :cond_9a

    return-object v9

    .line 1801
    :cond_9a
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    .line 1802
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    .line 1803
    if-lez v1, :cond_fb

    if-gtz v2, :cond_a7

    goto :goto_fb

    .line 1807
    :cond_a7
    mul-int v3, v1, v2

    new-array v4, v3, [I

    .line 1808
    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object v11, v0

    move-object v12, v4

    move v14, v1

    move/from16 v17, v1

    move/from16 v18, v2

    invoke-virtual/range {v11 .. v18}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 1809
    if-eq v0, v8, :cond_c4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v5

    if-nez v5, :cond_c4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1810
    :cond_c4
    const/4 v0, 0x0

    :goto_c5
    if-ge v0, v3, :cond_f4

    .line 1811
    aget v5, v4, v0

    .line 1812
    shr-int/lit8 v6, v5, 0x10

    const/16 v7, 0xff

    and-int/2addr v6, v7

    .line 1813
    shr-int/lit8 v8, v5, 0x8

    and-int/2addr v8, v7

    .line 1814
    and-int/2addr v5, v7

    .line 1815
    mul-int/lit8 v6, v6, 0x4d

    mul-int/lit16 v8, v8, 0x96

    add-int/2addr v6, v8

    mul-int/lit8 v5, v5, 0x1d

    add-int/2addr v6, v5

    shr-int/lit8 v5, v6, 0x8

    .line 1817
    add-int/lit8 v5, v5, -0x80

    mul-int/lit8 v5, v5, 0x76

    div-int/lit8 v5, v5, 0x64

    add-int/lit16 v5, v5, 0x80

    .line 1818
    if-gez v5, :cond_e7

    const/4 v5, 0x0

    .line 1819
    :cond_e7
    if-le v5, v7, :cond_ea

    goto :goto_eb

    :cond_ea
    move v7, v5

    .line 1820
    :goto_eb
    invoke-static {v7, v7, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    aput v5, v4, v0

    .line 1810
    add-int/lit8 v0, v0, 0x1

    goto :goto_c5

    .line 1822
    :cond_f4
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v1, v2, v0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    .line 1804
    :cond_fb
    :goto_fb
    if-eq v0, v8, :cond_106

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_106

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1805
    :cond_106
    return-object v9

    .line 1766
    :cond_107
    :goto_107
    return-object v9
.end method

.method private static writeCoverPng(Ljava/io/File;Landroid/graphics/Bitmap;)Z
    .registers 8

    .line 982
    const/4 v0, 0x0

    if-eqz p0, :cond_8e

    if-nez p1, :cond_7

    goto/16 :goto_8e

    .line 983
    :cond_7
    nop

    .line 984
    nop

    .line 986
    const/4 v1, 0x0

    :try_start_a
    const-string v2, "cover"

    const-string v3, ".tmp"

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    invoke-static {v2, v3, v4}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v2
    :try_end_16
    .catchall {:try_start_a .. :try_end_16} :catchall_5d

    .line 987
    :try_start_16
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1b
    .catchall {:try_start_16 .. :try_end_1b} :catchall_59

    .line 988
    :try_start_1b
    sget-object v4, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v5, 0x64

    invoke-virtual {p1, v4, v5, v3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 989
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V

    .line 990
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_28
    .catchall {:try_start_1b .. :try_end_28} :catchall_57

    .line 991
    nop

    .line 992
    :try_start_29
    invoke-virtual {v2, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_44

    .line 993
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_38

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 994
    :cond_38
    invoke-virtual {v2, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_44

    .line 995
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 996
    nop

    .line 1005
    nop

    .line 996
    return v0

    .line 999
    :cond_44
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_55

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide p0
    :try_end_4e
    .catchall {:try_start_29 .. :try_end_4e} :catchall_59

    const-wide/16 v1, 0x0

    cmp-long v3, p0, v1

    if-lez v3, :cond_55

    const/4 v0, 0x1

    .line 1005
    :cond_55
    nop

    .line 999
    return v0

    .line 1000
    :catchall_57
    move-exception p0

    goto :goto_5b

    :catchall_59
    move-exception p0

    move-object v3, v1

    :goto_5b
    move-object v1, v2

    goto :goto_5f

    :catchall_5d
    move-exception p0

    move-object v3, v1

    .line 1001
    :goto_5f
    :try_start_5f
    const-string p1, "TOLINO_MANGA"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cover write failed: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1002
    if-eqz v1, :cond_7c

    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_7c
    .catchall {:try_start_5f .. :try_end_7c} :catchall_85

    .line 1003
    :cond_7c
    nop

    .line 1005
    if-eqz v3, :cond_84

    :try_start_7f
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_82
    .catchall {:try_start_7f .. :try_end_82} :catchall_83

    goto :goto_84

    :catchall_83
    move-exception p0

    .line 1003
    :cond_84
    :goto_84
    return v0

    .line 1005
    :catchall_85
    move-exception p0

    if-eqz v3, :cond_8d

    :try_start_88
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_8b
    .catchall {:try_start_88 .. :try_end_8b} :catchall_8c

    goto :goto_8d

    :catchall_8c
    move-exception p1

    .line 1006
    :cond_8d
    :goto_8d
    throw p0

    .line 982
    :cond_8e
    :goto_8e
    return v0
.end method

.method private static writeLibraryMeta(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 9

    .line 1065
    const/4 v0, 0x0

    if-eqz p0, :cond_ad

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_ad

    if-eqz p2, :cond_ad

    if-nez p3, :cond_f

    goto/16 :goto_ad

    .line 1067
    :cond_f
    :try_start_f
    invoke-static {p0}, Lde/telekom/epub/ui/manga/MangaStore;->readLibraryInfo(Ljava/io/File;)Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;

    move-result-object v1
    :try_end_13
    .catchall {:try_start_f .. :try_end_13} :catchall_93

    .line 1068
    const-string v2, ""

    if-nez p4, :cond_19

    move-object p4, v2

    goto :goto_1d

    :cond_19
    :try_start_19
    invoke-virtual {p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p4

    .line 1069
    :goto_1d
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2b

    if-eqz v1, :cond_2b

    iget-object v3, v1, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->coverUrl:Ljava/lang/String;

    if-eqz v3, :cond_2b

    iget-object p4, v1, Lde/telekom/epub/ui/manga/MangaStore$LibraryInfo;->coverUrl:Ljava/lang/String;

    .line 1070
    :cond_2b
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 1071
    const-string v3, "source_id"

    invoke-virtual {v1, v3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1072
    const-string p2, "manga_id"

    invoke-virtual {v1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1073
    const-string p2, "title"

    if-nez p1, :cond_3f

    move-object p1, v2

    :cond_3f
    invoke-virtual {v1, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1074
    const-string p1, "cover_url"

    invoke-virtual {v1, p1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1075
    new-instance p1, Ljava/io/File;

    const-string p2, ".raku.json"

    invoke-direct {p1, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1076
    new-instance p2, Ljava/io/File;

    const-string p3, "..raku.json.tmp"

    invoke-direct {p2, p0, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_55
    .catchall {:try_start_19 .. :try_end_55} :catchall_93

    .line 1077
    nop

    .line 1079
    const/4 p0, 0x0

    :try_start_57
    new-instance p3, Ljava/io/FileOutputStream;

    invoke-direct {p3, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5c
    .catchall {:try_start_57 .. :try_end_5c} :catchall_88

    .line 1080
    :try_start_5c
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p4, "UTF-8"

    invoke-virtual {p0, p4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 1081
    invoke-virtual {p3}, Ljava/io/FileOutputStream;->flush()V
    :try_end_6c
    .catchall {:try_start_5c .. :try_end_6c} :catchall_86

    .line 1083
    :try_start_6c
    invoke-virtual {p3}, Ljava/io/FileOutputStream;->close()V
    :try_end_6f
    .catchall {:try_start_6c .. :try_end_6f} :catchall_70

    goto :goto_71

    :catchall_70
    move-exception p0

    .line 1085
    :goto_71
    :try_start_71
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_7a

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 1086
    :cond_7a
    invoke-virtual {p2, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-nez p0, :cond_84

    .line 1087
    invoke-virtual {p2}, Ljava/io/File;->delete()Z
    :try_end_83
    .catchall {:try_start_71 .. :try_end_83} :catchall_93

    .line 1088
    return v0

    .line 1090
    :cond_84
    const/4 p0, 0x1

    return p0

    .line 1083
    :catchall_86
    move-exception p0

    goto :goto_8b

    :catchall_88
    move-exception p1

    move-object p3, p0

    move-object p0, p1

    :goto_8b
    if-eqz p3, :cond_92

    :try_start_8d
    invoke-virtual {p3}, Ljava/io/FileOutputStream;->close()V
    :try_end_90
    .catchall {:try_start_8d .. :try_end_90} :catchall_91

    goto :goto_92

    :catchall_91
    move-exception p1

    .line 1084
    :cond_92
    :goto_92
    :try_start_92
    throw p0
    :try_end_93
    .catchall {:try_start_92 .. :try_end_93} :catchall_93

    .line 1091
    :catchall_93
    move-exception p0

    .line 1092
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "write library meta failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "TOLINO_MANGA"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1093
    return v0

    .line 1065
    :cond_ad
    :goto_ad
    return v0
.end method
