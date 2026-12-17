.class public final Lde/telekom/epub/utils/SDCardChecker;
.super Ljava/lang/Object;
.source "SDCardChecker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/utils/SDCardChecker$StorageType;
    }
.end annotation


# static fields
.field private static final EXTERNAL_FILE_PATH:Ljava/lang/String;

.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    const-class v0, Lde/telekom/epub/utils/SDCardChecker;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/utils/SDCardChecker;->LOG_TAG:Ljava/lang/String;

    .line 32
    invoke-static {}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->environment_getExternalExtSDStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/utils/SDCardChecker;->EXTERNAL_FILE_PATH:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getRecommendedStorageDirectoryPath(Lde/telekom/epub/utils/SDCardChecker$StorageType;)Ljava/io/File;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;
        }
    .end annotation

    .line 37
    sget-object v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->PDF:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    if-ne p0, v0, :cond_1

    .line 38
    sget-object p0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->PDF:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    invoke-static {p0}, Lde/telekom/epub/utils/SDCardChecker;->recommendStorageOnInternalScard(Lde/telekom/epub/utils/SDCardChecker$StorageType;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 39
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_PDFDIR:Ljava/io/File;

    goto/16 :goto_0

    .line 41
    :cond_0
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_PDFDIR_EXT:Ljava/io/File;

    goto :goto_0

    .line 43
    :cond_1
    sget-object v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->EPUB:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    if-ne p0, v0, :cond_3

    .line 44
    sget-object p0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->EPUB:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    invoke-static {p0}, Lde/telekom/epub/utils/SDCardChecker;->recommendStorageOnInternalScard(Lde/telekom/epub/utils/SDCardChecker$StorageType;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 45
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_EPUBDIR:Ljava/io/File;

    goto :goto_0

    .line 47
    :cond_2
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_EPUBDIR_EXT:Ljava/io/File;

    goto :goto_0

    .line 49
    :cond_3
    sget-object v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->BITMAP:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    if-ne p0, v0, :cond_5

    .line 50
    sget-object p0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->BITMAP:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    invoke-static {p0}, Lde/telekom/epub/utils/SDCardChecker;->recommendStorageOnInternalScard(Lde/telekom/epub/utils/SDCardChecker$StorageType;)Z

    move-result p0

    if-eqz p0, :cond_4

    .line 51
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_BITMAP:Ljava/io/File;

    goto :goto_0

    .line 53
    :cond_4
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_BITMAP_EXT:Ljava/io/File;

    goto :goto_0

    .line 55
    :cond_5
    sget-object v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->DOCUMENT:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    if-ne p0, v0, :cond_7

    .line 56
    sget-object p0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->DOCUMENT:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    invoke-static {p0}, Lde/telekom/epub/utils/SDCardChecker;->recommendStorageOnInternalScard(Lde/telekom/epub/utils/SDCardChecker$StorageType;)Z

    move-result p0

    if-eqz p0, :cond_6

    .line 57
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_DOCUMENTS:Ljava/io/File;

    goto :goto_0

    .line 59
    :cond_6
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_DOCUMENTS_EXT:Ljava/io/File;

    goto :goto_0

    .line 61
    :cond_7
    sget-object v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->EXTRACT:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    if-ne p0, v0, :cond_9

    .line 62
    sget-object p0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->EXTRACT:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    invoke-static {p0}, Lde/telekom/epub/utils/SDCardChecker;->recommendStorageOnInternalScard(Lde/telekom/epub/utils/SDCardChecker$StorageType;)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 63
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_EXTRACTS:Ljava/io/File;

    goto :goto_0

    .line 65
    :cond_8
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_EXTRACTS_EXT:Ljava/io/File;

    goto :goto_0

    .line 67
    :cond_9
    sget-object v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->TXT:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    if-ne p0, v0, :cond_b

    .line 68
    sget-object p0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->TXT:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    invoke-static {p0}, Lde/telekom/epub/utils/SDCardChecker;->recommendStorageOnInternalScard(Lde/telekom/epub/utils/SDCardChecker$StorageType;)Z

    move-result p0

    if-eqz p0, :cond_a

    .line 69
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_TXTDIR:Ljava/io/File;

    goto :goto_0

    .line 71
    :cond_a
    sget-object p0, Lde/telekom/epub/application/SDCardHelper;->FILE_TXTDIR_EXT:Ljava/io/File;

    goto :goto_0

    :cond_b
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static getSDCardAvailableSpace(Z)J
    .locals 4

    .line 84
    invoke-static {p0}, Lde/telekom/epub/utils/SDCardChecker;->getStatFs(Z)Landroid/os/StatFs;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 87
    invoke-virtual {p0}, Landroid/os/StatFs;->getAvailableBlocks()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p0}, Landroid/os/StatFs;->getBlockSize()I

    move-result p0

    int-to-long v2, p0

    mul-long v0, v0, v2

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0
.end method

.method public static getSDCardTotalSpace(Z)J
    .locals 4

    .line 101
    invoke-static {p0}, Lde/telekom/epub/utils/SDCardChecker;->getStatFs(Z)Landroid/os/StatFs;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 104
    invoke-virtual {p0}, Landroid/os/StatFs;->getBlockCount()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p0}, Landroid/os/StatFs;->getBlockSize()I

    move-result p0

    int-to-long v2, p0

    mul-long v0, v0, v2

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0
.end method

.method public static getSDCardUsedSpace(Z)J
    .locals 4

    .line 118
    invoke-static {p0}, Lde/telekom/epub/utils/SDCardChecker;->getSDCardTotalSpace(Z)J

    move-result-wide v0

    .line 119
    invoke-static {p0}, Lde/telekom/epub/utils/SDCardChecker;->getSDCardAvailableSpace(Z)J

    move-result-wide v2

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method private static getStatFs(Z)Landroid/os/StatFs;
    .locals 5

    const-string v0, "mounted"

    const/4 v1, 0x0

    if-eqz p0, :cond_1

    .line 128
    :try_start_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 129
    new-instance p0, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    move-object v1, p0

    goto :goto_0

    .line 131
    :cond_0
    sget-object p0, Lde/telekom/epub/utils/SDCardChecker;->LOG_TAG:Ljava/lang/String;

    const-string v0, "dupa internal sd card is not available!!"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 135
    :cond_1
    invoke-static {}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->environment_getExternalExtSDStorageDirectory()Ljava/io/File;

    move-result-object p0

    .line 136
    sget-boolean v2, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v2, :cond_2

    .line 137
    sget-object v2, Lde/telekom/epub/utils/SDCardChecker;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "############### TODO: further observer whether error comes. ###################: file path is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 138
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 137
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    sget-object v2, Lde/telekom/epub/utils/SDCardChecker;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "############### TODO: further observer whether error comes. ###################: file absolute path is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 139
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    :cond_2
    invoke-static {}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->environment_getExternalExtSDStorageState()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 143
    new-instance v0, Landroid/os/StatFs;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    move-object v1, v0

    goto :goto_0

    .line 145
    :cond_3
    sget-object p0, Lde/telekom/epub/utils/SDCardChecker;->LOG_TAG:Ljava/lang/String;

    const-string v0, "dupa external sd card is not available!!"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception p0

    .line 150
    const-class v0, Lde/telekom/epub/utils/SDCardChecker;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Illegal Argument: Passed a path of a removed sdcard?"

    invoke-static {v0, v2, p0}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-object v1
.end method

.method public static isExternalMemoryAvailable()Z
    .locals 2

    .line 164
    invoke-static {}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->environment_getExternalExtSDStorageState()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mounted"

    .line 165
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isExternalMemoryInSlot()Z
    .locals 4

    .line 175
    invoke-static {}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->environment_getExternalExtSDStorageState()Ljava/lang/String;

    move-result-object v0

    const-string v1, "bad_removal"

    .line 176
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "removed"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string/jumbo v1, "unmountable"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 177
    :goto_0
    sget-object v1, Lde/telekom/epub/utils/SDCardChecker;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isExternalMemoryInSlot():"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public static isInternalMemoryAvailable()Z
    .locals 2

    .line 188
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mounted"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public static isOnInternalSdcard(Ljava/lang/String;)Z
    .locals 3

    .line 197
    sget-object v0, Lde/telekom/epub/utils/SDCardChecker;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isOnInternalSdcard(): EXTERNAL_FILE_PATH="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lde/telekom/epub/utils/SDCardChecker;->EXTERNAL_FILE_PATH:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    sget-object v0, Lde/telekom/epub/utils/SDCardChecker;->EXTERNAL_FILE_PATH:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static isSdcardAccessible(Z)Z
    .locals 0

    if-eqz p0, :cond_0

    .line 211
    invoke-static {}, Lde/telekom/epub/utils/SDCardChecker;->isInternalMemoryAvailable()Z

    move-result p0

    return p0

    .line 213
    :cond_0
    invoke-static {}, Lde/telekom/epub/utils/SDCardChecker;->isExternalMemoryAvailable()Z

    move-result p0

    return p0
.end method

.method private static recommendStorageOnInternalScard(Lde/telekom/epub/utils/SDCardChecker$StorageType;)Z
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;
        }
    .end annotation

    .line 227
    sget-object v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->PDF:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    if-eq p0, v0, :cond_2

    sget-object v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->DOCUMENT:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    if-eq p0, v0, :cond_2

    sget-object v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->EXTRACT:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    if-ne p0, v0, :cond_0

    goto :goto_0

    .line 229
    :cond_0
    sget-object v0, Lde/telekom/epub/utils/SDCardChecker$StorageType;->EPUB:Lde/telekom/epub/utils/SDCardChecker$StorageType;

    if-ne p0, v0, :cond_1

    const-wide/32 v0, 0x5a00000

    goto :goto_1

    :cond_1
    const-wide/32 v0, 0xa00000

    goto :goto_1

    :cond_2
    :goto_0
    const-wide/32 v0, 0x9600000

    :goto_1
    const/4 p0, 0x1

    .line 236
    invoke-static {p0}, Lde/telekom/epub/utils/SDCardChecker;->isSdcardAccessible(Z)Z

    move-result v2

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_3

    .line 237
    invoke-static {p0}, Lde/telekom/epub/utils/SDCardChecker;->getSDCardAvailableSpace(Z)J

    move-result-wide v5

    cmp-long v2, v5, v0

    if-lez v2, :cond_4

    return p0

    :cond_3
    move-wide v5, v3

    :cond_4
    const/4 v2, 0x0

    .line 242
    invoke-static {v2}, Lde/telekom/epub/utils/SDCardChecker;->isSdcardAccessible(Z)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 243
    invoke-static {v2}, Lde/telekom/epub/utils/SDCardChecker;->getSDCardAvailableSpace(Z)J

    move-result-wide v7

    cmp-long v9, v7, v0

    if-lez v9, :cond_6

    .line 245
    invoke-static {v2}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishDirectoryAvailability(Z)Z

    return v2

    :cond_5
    move-wide v7, v3

    :cond_6
    cmp-long v0, v5, v3

    if-nez v0, :cond_8

    cmp-long v0, v7, v3

    if-eqz v0, :cond_7

    goto :goto_2

    .line 250
    :cond_7
    new-instance p0, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;

    invoke-direct {p0}, Lde/telekom/epub/business/exceptions/BackendNoFreeSpaceException;-><init>()V

    throw p0

    :cond_8
    :goto_2
    cmp-long v0, v5, v7

    if-lez v0, :cond_9

    goto :goto_3

    :cond_9
    const/4 p0, 0x0

    :goto_3
    if-nez p0, :cond_a

    .line 255
    invoke-static {v2}, Lde/telekom/epub/application/SDCardHelper;->checkAndEstablishDirectoryAvailability(Z)Z

    :cond_a
    return p0
.end method
