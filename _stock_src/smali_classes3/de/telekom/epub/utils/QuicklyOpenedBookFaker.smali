.class public Lde/telekom/epub/utils/QuicklyOpenedBookFaker;
.super Ljava/lang/Object;
.source "QuicklyOpenedBookFaker.java"


# static fields
.field private static instance:Lde/telekom/epub/utils/QuicklyOpenedBookFaker;


# instance fields
.field private wasActivated:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 24
    iput-boolean v0, p0, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->wasActivated:Z

    return-void
.end method

.method public static createBookIdentifier(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;
    .locals 3

    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 155
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableIdSanitized()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "[^a-zA-Z_0-9]"

    .line 156
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getImageOfDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/application/Globals$ReaderEngines;)Landroid/graphics/Bitmap;
    .locals 7

    .line 73
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_SCREENSHOTS:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 75
    invoke-static {p1}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->createBookIdentifier(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;

    move-result-object v0

    .line 76
    invoke-static {v0}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->getPageScreenShotFolderLocation(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 77
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lde/telekom/epub/application/Globals$ReaderEngines;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 80
    :try_start_0
    new-instance v5, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v5}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 81
    sget-object v6, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object v6, v5, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 82
    iput v1, v5, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 83
    invoke-static {p2}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v5

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p2, v1, v4

    .line 86
    invoke-virtual {v5}, Ljava/lang/OutOfMemoryError;->getMessage()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v3

    const-string v5, "unable to decode screenshot: %s, %s"

    invoke-static {v5, v1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    move-object v1, v2

    :goto_0
    if-nez v1, :cond_0

    new-array p2, v3, [Ljava/lang/Object;

    aput-object v0, p2, v4

    const-string v3, "deleting folder: %s"

    .line 91
    invoke-static {v3, p2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 92
    invoke-static {v0}, Lde/telekom/epub/utils/Utils;->deleteDir(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    new-array v0, v3, [Ljava/lang/Object;

    aput-object p2, v0, v4

    const-string p2, "screenshot loaded: %s"

    .line 94
    invoke-static {p2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_1
    if-nez v1, :cond_2

    .line 98
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isDefaultCover()Z

    move-result p2

    if-nez p2, :cond_2

    .line 99
    new-instance p2, Lde/telekom/epub/provider/CoverImageProvider;

    invoke-direct {p2}, Lde/telekom/epub/provider/CoverImageProvider;-><init>()V

    .line 100
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getScaledcoverUrl()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 102
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFrontcoverUrl()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v2

    .line 107
    :cond_1
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object p1

    invoke-static {v0, p1}, Lde/telekom/epub/persistence/BitmapManager;->createSizeParameterEnhancedUrl(Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;)Ljava/lang/String;

    move-result-object p1

    .line 108
    invoke-virtual {p2, p1}, Lde/telekom/epub/provider/CoverImageProvider;->getFromBitmapManager(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 111
    :cond_2
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/rotation/SensorOrientationManager;->getLastUsedSystemScreenOrientation()I

    move-result p1

    invoke-static {v1, p1}, Lde/telekom/epub/utils/ScreenHelper;->makeBitmapFramebufferFriendly(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public static getInstance()Lde/telekom/epub/utils/QuicklyOpenedBookFaker;
    .locals 1

    .line 32
    sget-object v0, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->instance:Lde/telekom/epub/utils/QuicklyOpenedBookFaker;

    if-nez v0, :cond_0

    .line 33
    new-instance v0, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;

    invoke-direct {v0}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;-><init>()V

    sput-object v0, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->instance:Lde/telekom/epub/utils/QuicklyOpenedBookFaker;

    .line 35
    :cond_0
    sget-object v0, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->instance:Lde/telekom/epub/utils/QuicklyOpenedBookFaker;

    return-object v0
.end method

.method private static getPageScreenShotFolderLocation(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 165
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_SCREENSHOTS:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private isActivated()Z
    .locals 1

    .line 64
    iget-boolean v0, p0, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->wasActivated:Z

    return v0
.end method

.method public static storePageScreenShot(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 3

    if-eqz p0, :cond_2

    .line 135
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 138
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->getPageScreenShotFolderLocation(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 139
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_1

    .line 140
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 142
    :cond_1
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 143
    :try_start_0
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    const-string v0, "storing screenshot: %s"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    .line 144
    invoke-static {v0, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 145
    sget-object p0, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v0, 0x50

    invoke-virtual {p2, p0, v0, p1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 146
    :try_start_2
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 143
    :try_start_3
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p2

    .line 146
    :try_start_4
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception p1

    :try_start_5
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p2
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    :catch_0
    move-exception p0

    .line 147
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_1
    return-void
.end method


# virtual methods
.method public activate(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/application/Globals$ReaderEngines;)V
    .locals 1

    const/4 v0, 0x1

    .line 44
    iput-boolean v0, p0, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->wasActivated:Z

    .line 45
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->getImageOfDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/application/Globals$ReaderEngines;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 46
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_PRELOADING()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 47
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->entryPreloading()Z

    .line 48
    invoke-static {p1}, Lde/telekom/epub/utils/ScreenHelper;->drawToFramebuffer(Landroid/graphics/Bitmap;)Z

    .line 49
    sget-object p1, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->DEFAULT_UI_MODE:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget p1, p1, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-static {p1}, Lde/telekom/epub/utils/ScreenHelper;->postFB(I)Z

    :cond_0
    return-void
.end method

.method public deactivate()V
    .locals 1

    .line 57
    invoke-direct {p0}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->isActivated()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 58
    iput-boolean v0, p0, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->wasActivated:Z

    .line 59
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    :cond_0
    return-void
.end method

.method public getCoverFromCoverUrl(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .locals 1

    .line 116
    new-instance v0, Lde/telekom/epub/provider/CoverImageProvider;

    invoke-direct {v0}, Lde/telekom/epub/provider/CoverImageProvider;-><init>()V

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 120
    :cond_0
    invoke-static {p1, p2}, Lde/telekom/epub/persistence/BitmapManager;->createSizeParameterEnhancedUrl(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 121
    invoke-virtual {v0, p1}, Lde/telekom/epub/provider/CoverImageProvider;->getFromBitmapManager(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method
