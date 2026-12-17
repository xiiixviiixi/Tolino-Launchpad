.class public Lde/telekom/epub/ui/utils/sleepscreenmodules/CustomSleepScreen;
.super Ljava/lang/Object;
.source "CustomSleepScreen.java"

# interfaces
.implements Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;


# instance fields
.field private sleepScreen:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cleanUp()V
    .locals 1

    const/4 v0, 0x0

    .line 74
    iput-object v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/CustomSleepScreen;->sleepScreen:Landroid/graphics/Bitmap;

    return-void
.end method

.method public getSleepScreen(Landroid/content/Context;Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;I)Landroid/graphics/Bitmap;
    .locals 7

    .line 21
    iget-object v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/CustomSleepScreen;->sleepScreen:Landroid/graphics/Bitmap;

    if-nez v0, :cond_4

    .line 22
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSleepScreenSettingCustomPicPath()Ljava/lang/String;

    move-result-object v0

    .line 23
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_3

    .line 24
    new-instance v1, Ljava/io/File;

    const-string v2, "/system/media/preinstalled/DCIM"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 25
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 26
    array-length v2, v1

    const/4 v3, 0x0

    if-lez v2, :cond_2

    .line 29
    array-length p1, v1

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p1, :cond_1

    aget-object v2, v1, p2

    .line 30
    invoke-virtual {v2}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "flying_books.png"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 31
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/4 p1, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_1
    if-nez p1, :cond_3

    .line 38
    aget-object p1, v1, v3

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    move-object v0, p1

    goto :goto_2

    .line 41
    :cond_2
    new-instance v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;

    invoke-direct {v0}, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;-><init>()V

    invoke-virtual {v0, p1, p2, p3}, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->getSleepScreen(Landroid/content/Context;Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/CustomSleepScreen;->sleepScreen:Landroid/graphics/Bitmap;

    .line 42
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1, v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefSleepScreenSetting(I)V

    .line 43
    iget-object p1, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/CustomSleepScreen;->sleepScreen:Landroid/graphics/Bitmap;

    return-object p1

    .line 46
    :cond_3
    :goto_2
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result p1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result p2

    invoke-static {v0, p1, p2}, Lde/telekom/epub/utils/BitmapUtils;->getBitmapAdaptedToSize(Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/CustomSleepScreen;->sleepScreen:Landroid/graphics/Bitmap;

    .line 47
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefLastSleepScreenSettingCustomPicPath(Ljava/lang/String;)V

    :cond_4
    const/16 p1, 0x9

    if-ne p3, p1, :cond_5

    .line 50
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    const/high16 p1, 0x43340000    # 180.0f

    .line 51
    invoke-virtual {v5, p1}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 52
    iget-object v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/CustomSleepScreen;->sleepScreen:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    iget-object p1, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/CustomSleepScreen;->sleepScreen:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v6, 0x1

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    .line 54
    :cond_5
    iget-object p1, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/CustomSleepScreen;->sleepScreen:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method public getSleepScreenName(Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;I)Ljava/lang/String;
    .locals 0

    const/4 p1, 0x1

    if-ne p2, p1, :cond_0

    const-string p1, "custom"

    return-object p1

    :cond_0
    const-string p1, "custom_reverse"

    return-object p1
.end method

.method public hasBatteryStateInfo()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public needToRegenerateSleepScreen()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
