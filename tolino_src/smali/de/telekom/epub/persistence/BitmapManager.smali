.class public Lde/telekom/epub/persistence/BitmapManager;
.super Ljava/lang/Object;
.source "BitmapManager.java"


# static fields
.field private static final BITMAP_MANAGER_MONITOR:Ljava/lang/Object;

.field private static final INSTANCE:Lde/telekom/epub/persistence/BitmapManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 27
    new-instance v0, Lde/telekom/epub/persistence/BitmapManager;

    invoke-direct {v0}, Lde/telekom/epub/persistence/BitmapManager;-><init>()V

    sput-object v0, Lde/telekom/epub/persistence/BitmapManager;->INSTANCE:Lde/telekom/epub/persistence/BitmapManager;

    .line 28
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lde/telekom/epub/persistence/BitmapManager;->BITMAP_MANAGER_MONITOR:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static computeSampleSize(Landroid/graphics/BitmapFactory$Options;II)I
    .locals 4

    .line 43
    iget v0, p0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 44
    iget p0, p0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    const/4 v1, 0x1

    if-gt v0, p2, :cond_1

    if-le p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    goto :goto_2

    .line 47
    :cond_1
    :goto_0
    div-int/lit8 v0, v0, 0x2

    .line 48
    div-int/lit8 p0, p0, 0x2

    const/4 v2, 0x1

    .line 51
    :goto_1
    div-int v3, v0, v2

    if-le v3, p2, :cond_2

    div-int v3, p0, v2

    if-le v3, p1, :cond_2

    mul-int/lit8 v2, v2, 0x2

    goto :goto_1

    :cond_2
    :goto_2
    new-array p0, v1, [Ljava/lang/Object;

    const/4 p1, 0x0

    .line 56
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, p0, p1

    const-string p1, "BITMAP/COVER/RECO loading in samplesize %d"

    invoke-static {p1, p0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return v2
.end method

.method public static createSizeParameterEnhancedUrl(Ljava/lang/String;I)Ljava/lang/String;
    .locals 0

    .line 105
    invoke-static {p1}, Lde/telekom/epub/business/types/PublishingType;->fromInt(I)Lde/telekom/epub/business/types/PublishingType;

    move-result-object p1

    invoke-static {p0, p1}, Lde/telekom/epub/persistence/BitmapManager;->createSizeParameterEnhancedUrl(Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static createSizeParameterEnhancedUrl(Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_8

    const-string v0, "http"

    .line 80
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "?size="

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 81
    sget-object v0, Lde/telekom/epub/business/types/PublishingType;->NEWSPAPER:Lde/telekom/epub/business/types/PublishingType;

    if-ne p1, v0, :cond_0

    .line 82
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "?size=WS-P04"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 83
    :cond_0
    sget-object v0, Lde/telekom/epub/business/types/PublishingType;->MAGAZINE:Lde/telekom/epub/business/types/PublishingType;

    if-ne p1, v0, :cond_1

    .line 84
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "?size=WS-M04"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 85
    :cond_1
    sget-object v0, Lde/telekom/epub/business/types/PublishingType;->BOOK:Lde/telekom/epub/business/types/PublishingType;

    if-eq p1, v0, :cond_4

    sget-object v0, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    if-ne p1, v0, :cond_2

    goto :goto_0

    .line 87
    :cond_2
    sget-object v0, Lde/telekom/epub/business/types/PublishingType;->EDATA:Lde/telekom/epub/business/types/PublishingType;

    if-ne p1, v0, :cond_3

    goto :goto_1

    .line 91
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "unexpected value for publishing-type "

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 86
    :cond_4
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "?size=WS-B04"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 93
    :cond_5
    sget-object v0, Lde/telekom/epub/business/types/PublishingType;->BOOK:Lde/telekom/epub/business/types/PublishingType;

    if-ne p1, v0, :cond_6

    goto :goto_1

    .line 95
    :cond_6
    sget-object v0, Lde/telekom/epub/business/types/PublishingType;->EDATA:Lde/telekom/epub/business/types/PublishingType;

    if-ne p1, v0, :cond_7

    goto :goto_1

    :cond_7
    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p0, p1, v0

    const-string v0, "could not create image url for %s"

    .line 99
    invoke-static {v0, p1}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_1
    return-object p0

    .line 75
    :cond_8
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "null parameter: bitmapUrl is not allowed to be passed with a null value"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static drawWaterMark(Landroid/graphics/Canvas;Ljava/lang/String;II)V
    .locals 2

    .line 327
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const/high16 v1, -0x1000000

    .line 328
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x40a00000    # 5.0f

    .line 329
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 330
    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/4 v1, 0x1

    .line 331
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 332
    invoke-static {}, Lde/telekom/epub/ui/utils/FontManager;->getFontFiraNormal()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    int-to-float p2, p2

    int-to-float p3, p3

    .line 333
    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public static generateUriFromUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 110
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    .line 113
    :try_start_0
    sget-object v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->BITMAP:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    .line 114
    invoke-static {v0}, Lde/telekom/epub/utils/SDCardChecker;->getRecommendedStorageDirectoryPath(Lde/telekom/epub/utils/SDCardChecker$StorageType;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "Error occurred while storing bitmap."

    .line 116
    invoke-static {v0, v2, v1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 117
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_BITMAP:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 119
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getBitmapFromPersistentCache(Ljava/lang/String;IILandroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;
    .locals 4

    .line 196
    sget-object v0, Lde/telekom/epub/persistence/BitmapManager;->BITMAP_MANAGER_MONITOR:Ljava/lang/Object;

    monitor-enter v0

    .line 199
    :try_start_0
    invoke-direct {p0, p1, p2, p3, p4}, Lde/telekom/epub/persistence/BitmapManager;->tryReadBitmapFromFile(Ljava/lang/String;IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_1

    :catchall_1
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_2
    const-string v2, "Not enough memory for decoding file into a bitmap, trying once more after a gc..."

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    .line 201
    invoke-static {v1, v2, v3}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 203
    invoke-direct {p0, p1, p2, p3, p4}, Lde/telekom/epub/persistence/BitmapManager;->tryReadBitmapFromFile(Ljava/lang/String;IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    monitor-exit v0

    return-object p1

    .line 206
    :goto_0
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    if-eqz p5, :cond_0

    const/4 p1, 0x0

    .line 211
    monitor-exit v0

    return-object p1

    .line 208
    :cond_0
    throw p1

    .line 212
    :goto_1
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method private getBitmapFromPersistentCache(Ljava/lang/String;Z)Landroid/graphics/Bitmap;
    .locals 4

    .line 171
    sget-object v0, Lde/telekom/epub/persistence/BitmapManager;->BITMAP_MANAGER_MONITOR:Ljava/lang/Object;

    monitor-enter v0

    .line 174
    :try_start_0
    invoke-direct {p0, p1}, Lde/telekom/epub/persistence/BitmapManager;->tryReadBitmapFromFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_1

    :catchall_1
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception v1

    :try_start_2
    const-string v2, "Not enough memory for decoding file into a bitmap, trying once more after a gc..."

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    .line 176
    invoke-static {v1, v2, v3}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 178
    invoke-direct {p0, p1}, Lde/telekom/epub/persistence/BitmapManager;->tryReadBitmapFromFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    monitor-exit v0

    return-object p1

    .line 181
    :goto_0
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 186
    monitor-exit v0

    return-object p1

    .line 183
    :cond_0
    throw p1

    .line 187
    :goto_1
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method public static getInstance()Lde/telekom/epub/persistence/BitmapManager;
    .locals 1

    .line 34
    sget-object v0, Lde/telekom/epub/persistence/BitmapManager;->INSTANCE:Lde/telekom/epub/persistence/BitmapManager;

    return-object v0
.end method

.method private isInPersistentMemory(Ljava/lang/String;)Z
    .locals 2

    .line 227
    sget-object v0, Lde/telekom/epub/persistence/BitmapManager;->BITMAP_MANAGER_MONITOR:Ljava/lang/Object;

    monitor-enter v0

    .line 228
    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 230
    :try_start_1
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1
    :try_end_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit v0

    return p1

    :catch_0
    move-exception p1

    .line 232
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    .line 233
    monitor-exit v0

    return p1

    :catchall_0
    move-exception p1

    .line 235
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method private removeBitmapfFromPersistentCache(Ljava/lang/String;)V
    .locals 1

    .line 270
    sget-object v0, Lde/telekom/epub/persistence/BitmapManager;->BITMAP_MANAGER_MONITOR:Ljava/lang/Object;

    monitor-enter v0

    .line 271
    :try_start_0
    invoke-static {p1}, Lde/telekom/epub/utils/Utils;->deleteFile(Ljava/lang/String;)Z

    .line 272
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private tryReadBitmapFromFile(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3

    .line 289
    sget-object v0, Lde/telekom/epub/persistence/BitmapManager;->BITMAP_MANAGER_MONITOR:Ljava/lang/Object;

    monitor-enter v0

    .line 290
    :try_start_0
    invoke-direct {p0, p1}, Lde/telekom/epub/persistence/BitmapManager;->isInPersistentMemory(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 291
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    return-object v2

    .line 295
    :cond_0
    :try_start_1
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 297
    :try_start_2
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    .line 299
    :goto_0
    monitor-exit v0

    return-object v2

    :catchall_1
    move-exception p1

    .line 300
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1
.end method

.method private tryReadBitmapFromFile(Ljava/lang/String;IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    .locals 6

    .line 305
    sget-object v0, Lde/telekom/epub/persistence/BitmapManager;->BITMAP_MANAGER_MONITOR:Ljava/lang/Object;

    monitor-enter v0

    .line 306
    :try_start_0
    invoke-direct {p0, p1}, Lde/telekom/epub/persistence/BitmapManager;->isInPersistentMemory(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 307
    monitor-exit v0

    return-object v2

    .line 309
    :cond_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v3, 0x1

    .line 310
    iput v3, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 311
    iput-boolean v3, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 312
    invoke-static {p1, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 314
    iget-boolean v4, v1, Landroid/graphics/BitmapFactory$Options;->mCancel:Z

    if-nez v4, :cond_2

    iget v4, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    const/4 v5, -0x1

    if-eq v4, v5, :cond_2

    iget v4, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-ne v4, v5, :cond_1

    goto :goto_0

    .line 317
    :cond_1
    invoke-static {v1, p2, p3}, Lde/telekom/epub/persistence/BitmapManager;->computeSampleSize(Landroid/graphics/BitmapFactory$Options;II)I

    move-result p2

    iput p2, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    const/4 p2, 0x0

    .line 318
    iput-boolean p2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 319
    iput-boolean v3, v1, Landroid/graphics/BitmapFactory$Options;->inDither:Z

    .line 320
    iput-object p4, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 322
    invoke-static {p1, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    monitor-exit v0

    return-object p1

    .line 315
    :cond_2
    :goto_0
    monitor-exit v0

    return-object v2

    :catchall_0
    move-exception p1

    .line 323
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method


# virtual methods
.method public clearLocalCache()V
    .locals 2

    .line 126
    sget-object v0, Lde/telekom/epub/persistence/BitmapManager;->BITMAP_MANAGER_MONITOR:Ljava/lang/Object;

    monitor-enter v0

    .line 127
    :try_start_0
    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_BITMAP:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 128
    invoke-static {v1}, Lde/telekom/epub/utils/Utils;->deleteFolderEntries(Ljava/lang/String;)Z

    .line 129
    invoke-static {}, Lde/telekom/epub/utils/SDCardChecker;->isExternalMemoryAvailable()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 130
    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_BITMAP_EXT:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 131
    invoke-static {v1}, Lde/telekom/epub/utils/Utils;->deleteFolderEntries(Ljava/lang/String;)Z

    .line 133
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getBitmap(Ljava/lang/String;IILandroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;
    .locals 7

    .line 156
    sget-object v0, Lde/telekom/epub/persistence/BitmapManager;->BITMAP_MANAGER_MONITOR:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p1, :cond_0

    .line 160
    :try_start_0
    invoke-static {p1}, Lde/telekom/epub/persistence/BitmapManager;->generateUriFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v1, p0

    move v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    .line 161
    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/persistence/BitmapManager;->getBitmapFromPersistentCache(Ljava/lang/String;IILandroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_0

    .line 158
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Parameter url is not allowed to be null."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 162
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public getBitmap(Ljava/lang/String;Z)Landroid/graphics/Bitmap;
    .locals 1

    .line 145
    sget-object v0, Lde/telekom/epub/persistence/BitmapManager;->BITMAP_MANAGER_MONITOR:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p1, :cond_0

    .line 149
    :try_start_0
    invoke-static {p1}, Lde/telekom/epub/persistence/BitmapManager;->generateUriFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 150
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/persistence/BitmapManager;->getBitmapFromPersistentCache(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_0

    .line 147
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Parameter url is not allowed to be null."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 151
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public hasBitmap(Ljava/lang/String;)Z
    .locals 1

    .line 219
    sget-object v0, Lde/telekom/epub/persistence/BitmapManager;->BITMAP_MANAGER_MONITOR:Ljava/lang/Object;

    monitor-enter v0

    .line 220
    :try_start_0
    invoke-static {p1}, Lde/telekom/epub/persistence/BitmapManager;->generateUriFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 221
    invoke-direct {p0, p1}, Lde/telekom/epub/persistence/BitmapManager;->isInPersistentMemory(Ljava/lang/String;)Z

    move-result p1

    monitor-exit v0

    return p1

    :catchall_0
    move-exception p1

    .line 222
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public readBitmapFromFile(Ljava/lang/String;IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    .locals 6

    .line 239
    sget-object v0, Lde/telekom/epub/persistence/BitmapManager;->BITMAP_MANAGER_MONITOR:Ljava/lang/Object;

    monitor-enter v0

    .line 240
    :try_start_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x1

    .line 241
    iput v2, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 242
    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 243
    invoke-static {p1, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 245
    iget-boolean v3, v1, Landroid/graphics/BitmapFactory$Options;->mCancel:Z

    const/4 v4, 0x0

    if-nez v3, :cond_1

    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    const/4 v5, -0x1

    if-eq v3, v5, :cond_1

    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-ne v3, v5, :cond_0

    goto :goto_1

    .line 248
    :cond_0
    invoke-static {v1, p2, p3}, Lde/telekom/epub/persistence/BitmapManager;->computeSampleSize(Landroid/graphics/BitmapFactory$Options;II)I

    move-result p2

    iput p2, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    const/4 p2, 0x0

    .line 249
    iput-boolean p2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 250
    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inDither:Z

    .line 251
    iput-object p4, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 255
    :try_start_1
    invoke-static {p1, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p3

    :try_start_3
    const-string p4, "Not enough memory for decoding file into a bitmap, trying once more after a gc..."

    new-array p2, p2, [Ljava/lang/Object;

    .line 257
    invoke-static {p3, p4, p2}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 259
    invoke-static {p1, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    monitor-exit v0

    return-object p1

    .line 262
    :goto_0
    invoke-static {p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    .line 264
    monitor-exit v0

    return-object v4

    .line 246
    :cond_1
    :goto_1
    monitor-exit v0

    return-object v4

    :catchall_1
    move-exception p1

    .line 265
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p1
.end method

.method public removeEntry(Ljava/lang/String;)V
    .locals 1

    .line 281
    sget-object v0, Lde/telekom/epub/persistence/BitmapManager;->BITMAP_MANAGER_MONITOR:Ljava/lang/Object;

    monitor-enter v0

    .line 282
    :try_start_0
    invoke-static {p1}, Lde/telekom/epub/persistence/BitmapManager;->generateUriFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 283
    invoke-direct {p0, p1}, Lde/telekom/epub/persistence/BitmapManager;->removeBitmapfFromPersistentCache(Ljava/lang/String;)V

    .line 284
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
