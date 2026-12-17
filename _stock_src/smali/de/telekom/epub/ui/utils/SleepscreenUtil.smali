.class public Lde/telekom/epub/ui/utils/SleepscreenUtil;
.super Ljava/lang/Object;
.source "SleepscreenUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/utils/SleepscreenUtil$SleepScreenErrorHandler;
    }
.end annotation


# static fields
.field private static final JPG:Ljava/lang/String; = ".jpg"

.field public static final SLEEP_SCREEN_CUSTOM:I = 0x2

.field public static final SLEEP_SCREEN_DEFAULT:I = 0x0

.field public static final SLEEP_SCREEN_LAST_READ_BOOK:I = 0x1

.field public static errorHandler:Lde/telekom/epub/ui/utils/SleepscreenUtil$SleepScreenErrorHandler;

.field private static final filesDir:Ljava/lang/String;

.field private static mSleepScreen:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 36
    invoke-static {}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->getSleepScreenFromPref()Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/utils/SleepscreenUtil;->mSleepScreen:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;

    .line 37
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/utils/SleepscreenUtil;->filesDir:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;
    .locals 1

    .line 28
    sget-object v0, Lde/telekom/epub/ui/utils/SleepscreenUtil;->mSleepScreen:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;

    return-object v0
.end method

.method static synthetic access$002(Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;)Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;
    .locals 0

    .line 28
    sput-object p0, Lde/telekom/epub/ui/utils/SleepscreenUtil;->mSleepScreen:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;

    return-object p0
.end method

.method static synthetic access$100()Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;
    .locals 1

    .line 28
    invoke-static {}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->getSleepScreenFromPref()Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 28
    sget-object v0, Lde/telekom/epub/ui/utils/SleepscreenUtil;->filesDir:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Landroid/content/Context;)Z
    .locals 0

    .line 28
    invoke-static {p0}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->generateAndStoreSleepScreens(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$400(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 28
    invoke-static {p0, p1, p2}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->changeSymlink(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static changeSleepscreenOrientation(I)V
    .locals 8

    .line 44
    sget-object v0, Lde/telekom/epub/ui/utils/SleepscreenUtil;->mSleepScreen:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;

    if-eqz v0, :cond_0

    .line 46
    invoke-static {}, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;->values()[Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 47
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lde/telekom/epub/ui/utils/SleepscreenUtil;->mSleepScreen:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;

    invoke-interface {v5, v3, p0}, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;->getSleepScreenName(Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ".jpg"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 48
    sget-object v6, Lde/telekom/epub/ui/utils/SleepscreenUtil;->filesDir:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v4, v3}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->changeSymlink(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static changeSymlink(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    const/4 v0, 0x4

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_0
    new-array v0, v0, [Ljava/lang/String;

    const-string v3, "ln"

    aput-object v3, v0, v2

    const-string v3, "-s"

    aput-object v3, v0, v1

    const/4 v3, 0x2

    aput-object p1, v0, v3

    const/4 p1, 0x3

    aput-object p2, v0, p1

    .line 56
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 57
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p1

    const/4 p2, 0x0

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0, p2, v3}, Ljava/lang/Runtime;->exec([Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;)Ljava/lang/Process;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    new-array p1, v1, [Ljava/lang/Object;

    .line 59
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    aput-object p0, p1, v2

    const-string p0, "could not change sleep screen symlink%s"

    invoke-static {p0, p1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private static generateAndStoreSleepScreens(Landroid/content/Context;)Z
    .locals 9

    const/4 v0, 0x0

    .line 110
    :try_start_0
    invoke-static {}, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;->values()[Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x1

    if-ge v3, v2, :cond_1

    aget-object v5, v1, v3

    .line 111
    sget-object v6, Lde/telekom/epub/ui/utils/SleepscreenUtil;->mSleepScreen:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;

    invoke-interface {v6, p0, v5, v4}, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;->getSleepScreen(Landroid/content/Context;Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;I)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 112
    sget-object v7, Lde/telekom/epub/ui/utils/SleepscreenUtil;->mSleepScreen:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;

    invoke-interface {v7, v5, v4}, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;->getSleepScreenName(Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;I)Ljava/lang/String;

    move-result-object v5

    .line 113
    invoke-static {p0, v6, v5}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->storeBitmapInJPGFile(Landroid/content/Context;Landroid/graphics/Bitmap;Ljava/lang/String;)V

    .line 114
    sget-object v5, Lde/telekom/epub/ui/utils/SleepscreenUtil;->mSleepScreen:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;

    invoke-interface {v5}, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;->hasBatteryStateInfo()Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 118
    :cond_1
    :goto_1
    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasAutoRotate()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 119
    invoke-static {}, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;->values()[Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_2
    if-ge v3, v2, :cond_3

    aget-object v5, v1, v3

    .line 120
    sget-object v6, Lde/telekom/epub/ui/utils/SleepscreenUtil;->mSleepScreen:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;

    const/16 v7, 0x9

    invoke-interface {v6, p0, v5, v7}, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;->getSleepScreen(Landroid/content/Context;Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;I)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 121
    sget-object v8, Lde/telekom/epub/ui/utils/SleepscreenUtil;->mSleepScreen:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;

    invoke-interface {v8, v5, v7}, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;->getSleepScreenName(Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;I)Ljava/lang/String;

    move-result-object v5

    .line 122
    invoke-static {p0, v6, v5}, Lde/telekom/epub/ui/utils/SleepscreenUtil;->storeBitmapInJPGFile(Landroid/content/Context;Landroid/graphics/Bitmap;Ljava/lang/String;)V

    .line 123
    sget-object v5, Lde/telekom/epub/ui/utils/SleepscreenUtil;->mSleepScreen:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;

    invoke-interface {v5}, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;->hasBatteryStateInfo()Z

    move-result v5

    if-nez v5, :cond_2

    goto :goto_3

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 128
    :cond_3
    :goto_3
    sget-object p0, Lde/telekom/epub/ui/utils/SleepscreenUtil;->mSleepScreen:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;

    invoke-interface {p0}, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;->cleanUp()V
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    return v4

    :catch_0
    nop

    new-array p0, v0, [Ljava/lang/Object;

    const-string v1, "Out of memory during creation of sleep screens"

    .line 130
    invoke-static {v1, p0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 131
    sget-object p0, Lde/telekom/epub/ui/utils/SleepscreenUtil;->errorHandler:Lde/telekom/epub/ui/utils/SleepscreenUtil$SleepScreenErrorHandler;

    if-eqz p0, :cond_4

    .line 132
    invoke-interface {p0}, Lde/telekom/epub/ui/utils/SleepscreenUtil$SleepScreenErrorHandler;->onError()V

    :cond_4
    return v0
.end method

.method private static getSleepScreenFromPref()Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;
    .locals 2

    .line 88
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSleepScreenSetting()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 96
    new-instance v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;

    invoke-direct {v0}, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;-><init>()V

    return-object v0

    .line 91
    :cond_0
    new-instance v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/CustomSleepScreen;

    invoke-direct {v0}, Lde/telekom/epub/ui/utils/sleepscreenmodules/CustomSleepScreen;-><init>()V

    return-object v0

    .line 93
    :cond_1
    new-instance v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;

    invoke-direct {v0}, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;-><init>()V

    return-object v0
.end method

.method public static onSleepScreenChanged(Landroid/content/Context;)V
    .locals 4

    .line 68
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lde/telekom/epub/ui/utils/SleepscreenUtil$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/utils/SleepscreenUtil$1;-><init>(Landroid/content/Context;)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static storeBitmapInJPGFile(Landroid/content/Context;Landroid/graphics/Bitmap;Ljava/lang/String;)V
    .locals 4

    .line 143
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ".jpg"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    .line 145
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ctx="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "; filename="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {v1, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v1, 0x1

    .line 146
    invoke-virtual {p0, p2, v1}, Landroid/content/Context;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object p0

    .line 147
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x64

    invoke-virtual {p1, v2, v3, p0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1

    .line 149
    :try_start_1
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_0
    move-exception p0

    .line 151
    :try_start_2
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    const-string/jumbo p0, "sleepscreen sucessfull written to %s"

    new-array p1, v1, [Ljava/lang/Object;

    aput-object p2, p1, v0

    .line 153
    invoke-static {p0, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception p0

    new-array p1, v0, [Ljava/lang/Object;

    const-string p2, "Error writing sleepscreen!"

    .line 155
    invoke-static {p2, p1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 156
    invoke-virtual {p0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    :goto_1
    return-void
.end method
