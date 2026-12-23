.class public Lde/telekom/epub/ui/types/FontType;
.super Ljava/lang/Object;
.source "FontType.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final BITTER_WEIGHTS:[I

.field public static final CACHE_FOLDER_SIZE_LIMIT:J = 0x2faf080L

.field private static final CACHE_FONTS:Ljava/lang/String; = "/cache/fonts"

.field public static final DEFAULT_WEIGHTS:[I

.field public static final FONT_ATKINSON:Ljava/lang/String; = "Atkinson Hyperlegible"

.field public static final FONT_BITTER:Ljava/lang/String; = "Bitter Pro"

.field public static final FONT_NOTOSANS:Ljava/lang/String; = "Noto Sans"

.field public static final FONT_OPEN_DYSLEXIC:Ljava/lang/String; = "OpenDyslexicAlta"

.field private static final FONT_SIZES_PATH:Ljava/lang/String; = "/sdcard/fonts/size.csv"

.field public static final FONT_TEXTURINA:Ljava/lang/String; = "Texturina"

.field public static final FONT_UBUNTU:Ljava/lang/String; = "Ubuntu"

.field public static final FONT_VOLLKORN:Ljava/lang/String; = "Vollkorn"

.field private static final LARGE_FONT_SIZES_PATH:Ljava/lang/String; = "/sdcard/fonts/size_large.csv"

.field public static final NOTOSANS_WEIGHTS:[I

.field public static PUBLISHERS_DEFAULT:Lde/telekom/epub/ui/types/FontType; = null

.field private static final REGULAR_SUBFAMILY_TYPE:Ljava/lang/String; = "regular"

.field private static final SDCARD:Ljava/lang/String; = "/sdcard/"

.field private static final SDCARD_FONTS:Ljava/lang/String; = "/sdcard/fonts"

.field private static final SDCARD_FONTS_INCOMPATIBLE:Ljava/lang/String; = "/sdcard/fonts/incompatible"

.field private static final SIZE_CSV:Ljava/lang/String; = "size.csv"

.field private static final SIZE_LARGE_CSV:Ljava/lang/String; = "size_large.csv"

.field private static final SUBFAMILY_BLACK:Ljava/lang/String; = "Black"

.field private static final SUBFAMILY_EXTRA_BOLD:Ljava/lang/String; = "ExtraBold"

.field private static final SUBFAMILY_EXTRA_LIGHT:Ljava/lang/String; = "ExtraLight"

.field private static final SUBFAMILY_LIGHT:Ljava/lang/String; = "Light"

.field private static final SUBFAMILY_LIGHT_ITALIC:Ljava/lang/String; = "Light Italic"

.field private static final SUBFAMILY_MEDIUM:Ljava/lang/String; = "Medium"

.field private static final SUBFAMILY_MEDIUM_ITALIC:Ljava/lang/String; = "Medium Italic"

.field private static final SUBFAMILY_SEMI_BOLD:Ljava/lang/String; = "SemiBold"

.field private static final SUBFAMILY_THIN:Ljava/lang/String; = "Thin"

.field public static final TEXTURINA_WEIGHTS:[I

.field public static final UBUNTU_WEIGHTS:[I

.field public static final VOLLKORN_WEIGHTS:[I

.field public static oldUserfontsMap:Ljava/util/Map; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lde/telekom/epub/ui/types/FontType;",
            ">;"
        }
    .end annotation
.end field

.field public static final preInstalledArray:[Ljava/lang/String;

.field private static final serialVersionUID:J = 0x4f7fb0de6f981ad2L

.field public static sizeOfCacheFolder:J

.field private static userfontSizeMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[I>;"
        }
    .end annotation
.end field

.field public static userfontsMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lde/telekom/epub/ui/types/FontType;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private author:Ljava/lang/String;

.field private displayName:Ljava/lang/String;

.field private family:Ljava/lang/String;

.field private fileBold:Ljava/lang/String;

.field private fileBoldItalic:Ljava/lang/String;

.field private fileItalic:Ljava/lang/String;

.field private fileRegular:Ljava/lang/String;

.field private fontSizeArray:[I

.field private lineHeightArray:[I

.field private version:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 49

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 64
    fill-array-data v0, :array_0

    sput-object v0, Lde/telekom/epub/ui/types/FontType;->DEFAULT_WEIGHTS:[I

    const/4 v0, 0x5

    new-array v1, v0, [I

    .line 65
    fill-array-data v1, :array_1

    sput-object v1, Lde/telekom/epub/ui/types/FontType;->NOTOSANS_WEIGHTS:[I

    const/4 v1, 0x4

    new-array v2, v1, [I

    .line 66
    fill-array-data v2, :array_2

    sput-object v2, Lde/telekom/epub/ui/types/FontType;->UBUNTU_WEIGHTS:[I

    new-array v2, v0, [I

    .line 67
    fill-array-data v2, :array_3

    sput-object v2, Lde/telekom/epub/ui/types/FontType;->TEXTURINA_WEIGHTS:[I

    new-array v0, v0, [I

    .line 68
    fill-array-data v0, :array_4

    sput-object v0, Lde/telekom/epub/ui/types/FontType;->BITTER_WEIGHTS:[I

    new-array v0, v1, [I

    .line 69
    fill-array-data v0, :array_5

    sput-object v0, Lde/telekom/epub/ui/types/FontType;->VOLLKORN_WEIGHTS:[I

    const-string v1, "/system/fonts/Ubuntu-Bold.ttf"

    const-string v2, "/system/fonts/Ubuntu-Italic.ttf"

    const-string v3, "/system/fonts/Ubuntu-BoldItalic.ttf"

    const-string v4, "/system/fonts/Ubuntu-Light.ttf"

    const-string v5, "/system/fonts/Ubuntu-Medium.ttf"

    const-string v6, "/system/fonts/Ubuntu-Regular.ttf"

    const-string v7, "/system/fonts/NotoSans-Light.ttf"

    const-string v8, "/system/fonts/NotoSans-Medium.ttf"

    const-string v9, "/system/fonts/NotoSans-SemiBold.ttf"

    const-string v10, "/system/fonts/NotoSans-Bold.ttf"

    const-string v11, "/system/fonts/NotoSans-Black.ttf"

    const-string v12, "/system/fonts/NotoSans-Italic.ttf"

    const-string v13, "/system/fonts/NotoSans-BoldItalic.ttf"

    const-string v14, "/system/fonts/NotoSans-Regular.ttf"

    const-string v15, "/system/fonts/Texturina-Bold.otf"

    const-string v16, "/system/fonts/Texturina-Italic.otf"

    const-string v17, "/system/fonts/Texturina-BoldItalic.otf"

    const-string v18, "/system/fonts/Texturina-Black.otf"

    const-string v19, "/system/fonts/Texturina-ExtraBold.otf"

    const-string v20, "/system/fonts/Texturina-Light.otf"

    const-string v21, "/system/fonts/Texturina-Medium.otf"

    const-string v22, "/system/fonts/Texturina-SemiBold.otf"

    const-string v23, "/system/fonts/Texturina-Regular.otf"

    const-string v24, "/system/fonts/BitterPro-Bold.otf"

    const-string v25, "/system/fonts/BitterPro-Italic.otf"

    const-string v26, "/system/fonts/BitterPro-BoldItalic.otf"

    const-string v27, "/system/fonts/BitterPro-Black.otf"

    const-string v28, "/system/fonts/BitterPro-ExtraBold.otf"

    const-string v29, "/system/fonts/BitterPro-Light.otf"

    const-string v30, "/system/fonts/BitterPro-Medium.otf"

    const-string v31, "/system/fonts/BitterPro-SemiBold.otf"

    const-string v32, "/system/fonts/BitterPro-Regular.otf"

    const-string v33, "/system/fonts/OpenDyslexic-Bold.otf"

    const-string v34, "/system/fonts/OpenDyslexic-Italic.otf"

    const-string v35, "/system/fonts/OpenDyslexic-BoldItalic.otf"

    const-string v36, "/system/fonts/OpenDyslexic-Regular.otf"

    const-string v37, "/system/fonts/Atkinson-Hyperlegible-Bold-102.otf"

    const-string v38, "/system/fonts/Atkinson-Hyperlegible-Italic-102.otf"

    const-string v39, "/system/fonts/Atkinson-Hyperlegible-BoldItalic-102.otf"

    const-string v40, "/system/fonts/Atkinson-Hyperlegible-Regular-102.otf"

    const-string v41, "/system/fonts/Vollkorn-Medium.otf"

    const-string v42, "/system/fonts/Vollkorn-SemiBold.otf"

    const-string v43, "/system/fonts/Vollkorn-Bold.otf"

    const-string v44, "/system/fonts/Vollkorn-ExtraBold.otf"

    const-string v45, "/system/fonts/Vollkorn-Black.otf"

    const-string v46, "/system/fonts/Vollkorn-Italic.otf"

    const-string v47, "/system/fonts/Vollkorn-BoldItalic.otf"

    const-string v48, "/system/fonts/Vollkorn-Regular.otf"

    .line 81
    filled-new-array/range {v1 .. v48}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/types/FontType;->preInstalledArray:[Ljava/lang/String;

    .line 135
    new-instance v0, Lde/telekom/epub/ui/types/FontType$1;

    .line 136
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f020006

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f020007

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v2

    const-string v3, "publisher"

    invoke-direct {v0, v3, v1, v2}, Lde/telekom/epub/ui/types/FontType$1;-><init>(Ljava/lang/String;[I[I)V

    sput-object v0, Lde/telekom/epub/ui/types/FontType;->PUBLISHERS_DEFAULT:Lde/telekom/epub/ui/types/FontType;

    const/4 v0, 0x0

    .line 343
    sput-object v0, Lde/telekom/epub/ui/types/FontType;->oldUserfontsMap:Ljava/util/Map;

    .line 345
    sput-object v0, Lde/telekom/epub/ui/types/FontType;->userfontsMap:Ljava/util/Map;

    .line 516
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/types/FontType;->userfontSizeMap:Ljava/util/Map;

    const-wide/16 v0, 0x0

    .line 608
    sput-wide v0, Lde/telekom/epub/ui/types/FontType;->sizeOfCacheFolder:J

    return-void

    nop

    :array_0
    .array-data 4
        0x190
        0x2bc
    .end array-data

    :array_1
    .array-data 4
        0x12c
        0x190
        0x1f4
        0x258
        0x320
    .end array-data

    :array_2
    .array-data 4
        0x12c
        0x190
        0x1f4
        0x258
    .end array-data

    :array_3
    .array-data 4
        0x12c
        0x190
        0x1f4
        0x258
        0x320
    .end array-data

    :array_4
    .array-data 4
        0x12c
        0x190
        0x1f4
        0x258
        0x320
    .end array-data

    :array_5
    .array-data 4
        0x190
        0x1f4
        0x258
        0x320
    .end array-data
.end method

.method public constructor <init>(Ljava/lang/String;[I[I)V
    .locals 1

    .line 227
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 213
    iput-object v0, p0, Lde/telekom/epub/ui/types/FontType;->fileRegular:Ljava/lang/String;

    .line 214
    iput-object v0, p0, Lde/telekom/epub/ui/types/FontType;->fileBold:Ljava/lang/String;

    .line 215
    iput-object v0, p0, Lde/telekom/epub/ui/types/FontType;->fileItalic:Ljava/lang/String;

    .line 216
    iput-object v0, p0, Lde/telekom/epub/ui/types/FontType;->fileBoldItalic:Ljava/lang/String;

    .line 228
    iput-object p2, p0, Lde/telekom/epub/ui/types/FontType;->fontSizeArray:[I

    .line 229
    iput-object p3, p0, Lde/telekom/epub/ui/types/FontType;->lineHeightArray:[I

    .line 230
    iput-object p1, p0, Lde/telekom/epub/ui/types/FontType;->family:Ljava/lang/String;

    .line 231
    iput-object p1, p0, Lde/telekom/epub/ui/types/FontType;->displayName:Ljava/lang/String;

    return-void
.end method

.method private static copy(Ljava/io/File;Ljava/io/File;)Z
    .locals 4

    const/4 v0, 0x0

    .line 654
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 655
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v2, 0x400

    new-array v2, v2, [B

    .line 661
    :goto_0
    invoke-virtual {v1, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    .line 662
    invoke-virtual {p0, v2, v0, v3}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    .line 665
    :cond_0
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 666
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 668
    sget-boolean p0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    const/4 v1, 0x1

    if-eqz p0, :cond_1

    const-string p0, "##### successfully moved to %s"

    new-array v2, v1, [Ljava/lang/Object;

    .line 669
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v0

    invoke-static {p0, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return v1

    :catch_0
    move-exception p0

    .line 673
    invoke-static {p0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    return v0
.end method

.method private static deleteFolder(Ljava/io/File;)V
    .locals 5

    .line 679
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 681
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    if-eqz v3, :cond_0

    .line 682
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 683
    invoke-static {v3}, Lde/telekom/epub/ui/types/FontType;->deleteFolder(Ljava/io/File;)V

    goto :goto_1

    :cond_0
    if-eqz v3, :cond_1

    .line 685
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 689
    :cond_2
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-void
.end method

.method public static forDisplayString(Ljava/lang/String;)Lde/telekom/epub/ui/types/FontType;
    .locals 1

    .line 160
    sget-object v0, Lde/telekom/epub/ui/types/FontType;->PUBLISHERS_DEFAULT:Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 161
    sget-object p0, Lde/telekom/epub/ui/types/FontType;->PUBLISHERS_DEFAULT:Lde/telekom/epub/ui/types/FontType;

    return-object p0

    .line 164
    :cond_0
    sget-object v0, Lde/telekom/epub/ui/types/FontType;->userfontsMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/ui/types/FontType;

    return-object p0
.end method

.method public static forShortName(Ljava/lang/String;)Lde/telekom/epub/ui/types/FontType;
    .locals 1

    .line 181
    sget-object v0, Lde/telekom/epub/ui/types/FontType;->userfontsMap:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 182
    sget-object p0, Lde/telekom/epub/ui/types/FontType;->PUBLISHERS_DEFAULT:Lde/telekom/epub/ui/types/FontType;

    return-object p0

    .line 184
    :cond_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/ui/types/FontType;

    if-eqz p0, :cond_1

    return-object p0

    .line 188
    :cond_1
    sget-object p0, Lde/telekom/epub/ui/types/FontType;->PUBLISHERS_DEFAULT:Lde/telekom/epub/ui/types/FontType;

    return-object p0
.end method

.method public static getDisplayNamesArray()[Ljava/lang/String;
    .locals 3

    .line 581
    sget-object v0, Lde/telekom/epub/ui/types/FontType;->userfontsMap:Ljava/util/Map;

    if-eqz v0, :cond_0

    .line 582
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object v0

    .line 583
    invoke-static {v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 584
    array-length v1, v0

    const-class v2, [Ljava/lang/String;

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;ILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getDisplayNamesArrayForFontDialog()[Ljava/lang/String;
    .locals 6

    .line 592
    invoke-static {}, Lde/telekom/epub/ui/types/FontType;->getDisplayNamesArray()[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 596
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_2

    .line 597
    aget-object v3, v0, v2

    const-string v4, "publisher"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 598
    aget-object v3, v0, v1

    .line 599
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f0e060b

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v1

    .line 600
    aput-object v3, v0, v2

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 604
    :cond_2
    :goto_1
    array-length v1, v0

    const/4 v2, 0x1

    invoke-static {v0, v2, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;II)V

    return-object v0
.end method

.method public static getUserfontsMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lde/telekom/epub/ui/types/FontType;",
            ">;"
        }
    .end annotation

    .line 348
    sget-object v0, Lde/telekom/epub/ui/types/FontType;->userfontsMap:Ljava/util/Map;

    return-object v0
.end method

.method public static declared-synchronized importFonts(ZLde/telekom/epub/business/beans/BeanResultDataImport;)V
    .locals 9

    const-class v0, Lde/telekom/epub/ui/types/FontType;

    monitor-enter v0

    .line 614
    :try_start_0
    new-instance v1, Ljava/io/File;

    const-string v2, "/sdcard/fonts"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 615
    new-instance v2, Ljava/io/File;

    const-string v3, "/sdcard/fonts/size.csv"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 616
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    .line 617
    :cond_0
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->loadAssetsIfNecessary()V

    .line 620
    :cond_1
    new-instance v1, Ljava/io/File;

    const-string v2, "/cache/fonts"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    if-eqz p0, :cond_2

    .line 621
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "importFonts init delete"

    new-array v3, v2, [Ljava/lang/Object;

    .line 622
    invoke-static {p0, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 623
    invoke-static {v1}, Lde/telekom/epub/ui/types/FontType;->deleteFolder(Ljava/io/File;)V

    .line 625
    :cond_2
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_3

    .line 626
    invoke-static {v1}, Lde/telekom/epub/ui/types/FontType;->deleteFolder(Ljava/io/File;)V

    .line 628
    :cond_3
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_4

    .line 629
    invoke-virtual {v1}, Ljava/io/File;->mkdir()Z

    :cond_4
    const-wide/16 v3, 0x0

    .line 634
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_5

    const-string p0, "files is null. Probably this apk does not have correct signature"

    new-array v1, v2, [Ljava/lang/Object;

    .line 636
    invoke-static {p0, v1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v6, 0x0

    goto :goto_1

    .line 638
    :cond_5
    array-length v1, p0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    if-ge v5, v1, :cond_7

    aget-object v7, p0, v5

    if-eqz v7, :cond_6

    .line 640
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v7

    add-long/2addr v3, v7

    add-int/lit8 v6, v6, 0x1

    :cond_6
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 645
    :cond_7
    :goto_1
    sput-wide v3, Lde/telekom/epub/ui/types/FontType;->sizeOfCacheFolder:J

    const-string p0, "%s contains %d files and has size %d bytes "

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    const-string v5, "/cache/fonts"

    aput-object v5, v1, v2

    .line 646
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v5, 0x1

    aput-object v2, v1, v5

    const/4 v2, 0x2

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {p0, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 648
    invoke-static {p1}, Lde/telekom/epub/ui/types/FontType;->scanUserFonts(Lde/telekom/epub/business/beans/BeanResultDataImport;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 649
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    goto :goto_3

    :goto_2
    throw p0

    :goto_3
    goto :goto_2
.end method

.method private static parseTTF(Ljava/io/File;ZLde/telekom/epub/business/beans/BeanResultDataImport;)Z
    .locals 21

    move-object/from16 v1, p2

    const-string v0, "Black"

    .line 352
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    .line 353
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->length()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const/4 v7, 0x1

    aput-object v6, v4, v7

    const-string v6, "parseTTF %s has size %d bytes"

    invoke-static {v6, v4}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_0

    .line 356
    sget-wide v8, Lde/telekom/epub/ui/types/FontType;->sizeOfCacheFolder:J

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->length()J

    move-result-wide v10

    add-long/2addr v8, v10

    const-wide/32 v10, 0x2faf080

    cmp-long v4, v8, v10

    if-lez v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    .line 359
    :goto_0
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    .line 360
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "."

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_12

    const-string/jumbo v8, "ttf"

    invoke-virtual {v6, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_1

    const-string v8, "otf"

    invoke-virtual {v6, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_12

    .line 361
    :cond_1
    new-instance v6, Lde/telekom/epub/utils/TTFParser;

    invoke-direct {v6}, Lde/telekom/epub/utils/TTFParser;-><init>()V

    .line 365
    :try_start_0
    invoke-virtual {v6, v2}, Lde/telekom/epub/utils/TTFParser;->parse(Ljava/lang/String;)V

    .line 366
    invoke-virtual {v6}, Lde/telekom/epub/utils/TTFParser;->getFontProperties()Ljava/util/Map;

    move-result-object v6

    .line 368
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 369
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    const/4 v10, 0x4

    .line 370
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v6, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    const/16 v12, 0x8

    .line 371
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v6, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    const/4 v14, 0x5

    .line 372
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v6, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const-string v15, "file path %s----family----- %s -----subfamily-----%s -----fontname-----%s"

    new-array v12, v10, [Ljava/lang/Object;

    aput-object v2, v12, v5

    aput-object v8, v12, v7

    aput-object v9, v12, v3

    const/16 v16, 0x3

    aput-object v11, v12, v16

    .line 373
    invoke-static {v15, v12}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v12, "regular"

    if-eqz v9, :cond_2

    .line 374
    :try_start_1
    invoke-virtual {v9, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_2

    const-string v15, "Normal"

    invoke-virtual {v9, v15}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_2

    const-string v15, "bold"

    .line 375
    invoke-virtual {v9, v15}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_2

    const-string v15, "italic"

    invoke-virtual {v9, v15}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_2

    const-string v15, "bold italic"

    invoke-virtual {v9, v15}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_2

    .line 376
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " "

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    move-object v9, v12

    .line 381
    :cond_2
    invoke-virtual {v11, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    const-string v15, "Thin"

    const-string v14, "SemiBold"

    const-string v10, "Medium"

    const-string v3, "Light"

    const-string v7, "Medium Italic"

    const-string v5, "Light Italic"

    move-object/from16 v19, v8

    const-string v8, "ExtraLight"

    move-object/from16 v20, v2

    const-string v2, "ExtraBold"

    if-nez v12, :cond_4

    :try_start_2
    invoke-virtual {v11, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_4

    invoke-virtual {v11, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_4

    .line 382
    invoke-virtual {v11, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_4

    invoke-virtual {v11, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_4

    invoke-virtual {v11, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_4

    .line 383
    invoke-virtual {v11, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_4

    invoke-virtual {v11, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_4

    invoke-virtual {v11, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_3

    goto :goto_1

    :cond_3
    move-object/from16 v8, v19

    move-object/from16 v19, v9

    goto :goto_2

    :cond_4
    :goto_1
    const-string v12, " (%s|%s|%s|%s|%s|%s|%s|%s|%s)"

    move-object/from16 v19, v9

    const/16 v9, 0x9

    new-array v9, v9, [Ljava/lang/Object;

    const/16 v18, 0x0

    aput-object v0, v9, v18

    const/16 v17, 0x1

    aput-object v2, v9, v17

    const/4 v0, 0x2

    aput-object v8, v9, v0

    aput-object v5, v9, v16

    const/4 v0, 0x4

    aput-object v7, v9, v0

    const/4 v0, 0x5

    aput-object v3, v9, v0

    const/4 v0, 0x6

    aput-object v10, v9, v0

    const/4 v0, 0x7

    aput-object v14, v9, v0

    const/16 v0, 0x8

    aput-object v15, v9, v0

    .line 384
    invoke-static {v12, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v2, ""

    .line 386
    invoke-virtual {v11, v0, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :goto_2
    if-eqz v8, :cond_f

    .line 395
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f

    .line 396
    sget-object v0, Lde/telekom/epub/ui/types/FontType;->userfontsMap:Ljava/util/Map;

    invoke-interface {v0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/types/FontType;

    if-nez v0, :cond_6

    .line 398
    new-instance v0, Lde/telekom/epub/ui/types/FontType;

    const/4 v2, 0x0

    invoke-direct {v0, v8, v2, v2}, Lde/telekom/epub/ui/types/FontType;-><init>(Ljava/lang/String;[I[I)V

    .line 399
    invoke-virtual {v0, v6}, Lde/telekom/epub/ui/types/FontType;->setVersion(Ljava/lang/String;)V

    .line 400
    invoke-virtual {v0, v13}, Lde/telekom/epub/ui/types/FontType;->setAuthor(Ljava/lang/String;)V

    .line 401
    sget-object v2, Lde/telekom/epub/ui/types/FontType;->userfontSizeMap:Ljava/util/Map;

    invoke-interface {v2, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    if-eqz v2, :cond_5

    .line 403
    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/types/FontType;->setFontSizeArray([I)V

    goto :goto_3

    .line 405
    :cond_5
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f020006

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v2

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/types/FontType;->setFontSizeArray([I)V

    .line 407
    :goto_3
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f020007

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v2

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/types/FontType;->setLineHeightArray([I)V

    :cond_6
    if-eqz p1, :cond_b

    .line 411
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    .line 412
    new-instance v3, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "/cache/fonts/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 413
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_9

    if-eqz v4, :cond_8

    const/4 v2, 0x1

    if-eqz v1, :cond_7

    .line 416
    invoke-virtual {v1, v2}, Lde/telekom/epub/business/beans/BeanResultDataImport;->setCacheFolderOverSize(Z)V

    :cond_7
    new-array v0, v2, [Ljava/lang/Object;

    .line 418
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "Error : over size limit. therefore this file can\'t be created. %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return v2

    :cond_8
    move-object/from16 v4, p0

    const/4 v2, 0x0

    .line 421
    invoke-static {v4, v3}, Lde/telekom/epub/ui/types/FontType;->copy(Ljava/io/File;Ljava/io/File;)Z

    .line 422
    sget-wide v4, Lde/telekom/epub/ui/types/FontType;->sizeOfCacheFolder:J

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v6

    add-long/2addr v4, v6

    sput-wide v4, Lde/telekom/epub/ui/types/FontType;->sizeOfCacheFolder:J

    goto :goto_4

    :cond_9
    const/4 v2, 0x0

    .line 425
    sget-boolean v4, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v4, :cond_a

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Object;

    .line 426
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v5, v2

    const-string v2, "new file exists already in cache partition. %s"

    invoke-static {v2, v5}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 429
    :cond_a
    :goto_4
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v9, v19

    invoke-virtual {v0, v9, v2}, Lde/telekom/epub/ui/types/FontType;->setFile(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v2, v20

    goto :goto_5

    :cond_b
    move-object/from16 v9, v19

    move-object/from16 v2, v20

    .line 431
    invoke-virtual {v0, v9, v2}, Lde/telekom/epub/ui/types/FontType;->setFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 433
    :goto_5
    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontType;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v3

    if-nez v3, :cond_d

    const/4 v3, 0x1

    new-array v0, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v0, v4

    const-string v2, "Incompatible font: Typeface can\'t be created from fontType, file: %s"

    .line 434
    invoke-static {v2, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v1, :cond_c

    .line 436
    invoke-virtual/range {p2 .. p2}, Lde/telekom/epub/business/beans/BeanResultDataImport;->getNumberOfFailedImportedFonts()I

    move-result v0

    add-int/2addr v0, v3

    invoke-virtual {v1, v0}, Lde/telekom/epub/business/beans/BeanResultDataImport;->setNumberOfFailedImportedFonts(I)V

    :cond_c
    return v4

    .line 440
    :cond_d
    sget-object v2, Lde/telekom/epub/ui/types/FontType;->userfontsMap:Ljava/util/Map;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontType;->toShortString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v1, :cond_e

    .line 442
    sget-object v2, Lde/telekom/epub/ui/types/FontType;->oldUserfontsMap:Ljava/util/Map;

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontType;->toShortString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 443
    invoke-virtual/range {p2 .. p2}, Lde/telekom/epub/business/beans/BeanResultDataImport;->getNumberOfSuccessfullyImportedFonts()I

    move-result v0

    const/4 v2, 0x1

    add-int/2addr v0, v2

    invoke-virtual {v1, v0}, Lde/telekom/epub/business/beans/BeanResultDataImport;->setNumberOfSuccessfullyImportedFonts(I)V

    goto :goto_6

    :cond_e
    const/4 v2, 0x1

    :goto_6
    return v2

    :cond_f
    const/4 v2, 0x1

    const/4 v3, 0x0

    new-array v0, v3, [Ljava/lang/Object;

    const-string v4, "Error: family name is null"

    .line 448
    invoke-static {v4, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v1, :cond_10

    .line 450
    invoke-virtual/range {p2 .. p2}, Lde/telekom/epub/business/beans/BeanResultDataImport;->getNumberOfFailedImportedFonts()I

    move-result v0

    add-int/2addr v0, v2

    invoke-virtual {v1, v0}, Lde/telekom/epub/business/beans/BeanResultDataImport;->setNumberOfFailedImportedFonts(I)V

    :cond_10
    return v3

    :catch_0
    move-exception v0

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    const-string v4, " Error : ttfparser error"

    .line 389
    invoke-static {v0, v4, v3}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v1, :cond_11

    .line 391
    invoke-virtual/range {p2 .. p2}, Lde/telekom/epub/business/beans/BeanResultDataImport;->getNumberOfFailedImportedFonts()I

    move-result v0

    const/4 v3, 0x1

    add-int/2addr v0, v3

    invoke-virtual {v1, v0}, Lde/telekom/epub/business/beans/BeanResultDataImport;->setNumberOfFailedImportedFonts(I)V

    :cond_11
    return v2

    :cond_12
    const-string v0, "/sdcard/fonts/size.csv"

    .line 455
    invoke-virtual {v2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string v0, "/sdcard/fonts/size_large.csv"

    invoke-virtual {v2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_7

    :cond_13
    const/4 v1, 0x0

    goto :goto_8

    :cond_14
    :goto_7
    const/4 v1, 0x1

    new-array v0, v1, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object v2, v0, v1

    const-string v2, "Error: file name is not ttf or otf %s"

    .line 456
    invoke-static {v2, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_8
    return v1
.end method

.method public static refreshFontSizeArray(Lde/telekom/epub/ui/types/FontType;)V
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Object;

    const-string v0, "Passed null for FontType"

    .line 200
    invoke-static {v0, p0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 201
    sget-object p0, Lde/telekom/epub/ui/types/FontType;->PUBLISHERS_DEFAULT:Lde/telekom/epub/ui/types/FontType;

    .line 203
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FontType;->getFontSizeArray()[I

    move-result-object p0

    sput-object p0, Lde/telekom/epub/application/Constants;->EPUB_FONTSIZE_ARRAY:[I

    return-void
.end method

.method private static scanUserFontSize()V
    .locals 11

    .line 519
    sget-object v0, Lde/telekom/epub/ui/types/FontType;->userfontSizeMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 522
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isMagnModeEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 523
    new-instance v0, Ljava/io/File;

    const-string v1, "/sdcard/fonts/size_large.csv"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_0

    .line 525
    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/sdcard/fonts/size.csv"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 528
    :goto_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x0

    const-string v2, ","

    .line 536
    :try_start_0
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/FileReader;

    invoke-direct {v4, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 537
    :cond_2
    :goto_1
    :try_start_1
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 539
    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 540
    array-length v1, v0

    const/16 v4, 0xc

    if-ne v1, v4, :cond_2

    const/4 v1, 0x0

    .line 541
    aget-object v4, v0, v1

    const-string v5, "^\"|\"$"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0xb

    new-array v6, v5, [I
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v7, 0x1

    const/4 v8, 0x1

    :goto_2
    if-gt v8, v5, :cond_3

    add-int/lit8 v9, v8, -0x1

    .line 548
    :try_start_2
    aget-object v10, v0, v8

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    aput v10, v6, v9
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :catch_0
    move-exception v0

    .line 550
    :try_start_3
    invoke-static {v0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    const/4 v1, 0x1

    :cond_3
    if-eqz v1, :cond_4

    goto :goto_3

    .line 559
    :cond_4
    sget-object v0, Lde/telekom/epub/ui/types/FontType;->userfontSizeMap:Ljava/util/Map;

    invoke-interface {v0, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    .line 571
    :cond_5
    :goto_3
    :try_start_4
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_5

    goto :goto_6

    :catchall_0
    move-exception v0

    move-object v1, v3

    goto :goto_7

    :catch_1
    move-exception v0

    move-object v1, v3

    goto :goto_4

    :catch_2
    move-exception v0

    move-object v1, v3

    goto :goto_5

    :catchall_1
    move-exception v0

    goto :goto_7

    :catch_3
    move-exception v0

    .line 567
    :goto_4
    :try_start_5
    invoke-static {v0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-eqz v1, :cond_6

    .line 571
    :try_start_6
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_5

    goto :goto_6

    :catch_4
    move-exception v0

    .line 565
    :goto_5
    :try_start_7
    invoke-static {v0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    if-eqz v1, :cond_6

    .line 571
    :try_start_8
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_5

    goto :goto_6

    :catch_5
    move-exception v0

    .line 573
    invoke-static {v0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    :cond_6
    :goto_6
    return-void

    :goto_7
    if-eqz v1, :cond_7

    .line 571
    :try_start_9
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_6

    goto :goto_8

    :catch_6
    move-exception v1

    .line 573
    invoke-static {v1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    .line 576
    :cond_7
    :goto_8
    goto :goto_a

    :goto_9
    throw v0

    :goto_a
    goto :goto_9
.end method

.method private static scanUserFonts(Lde/telekom/epub/business/beans/BeanResultDataImport;)V
    .locals 10

    .line 463
    invoke-static {}, Lde/telekom/epub/ui/types/FontType;->scanUserFontSize()V

    .line 466
    sget-object v0, Lde/telekom/epub/ui/types/FontType;->userfontsMap:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 467
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/types/FontType;->userfontsMap:Ljava/util/Map;

    .line 469
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    sget-object v1, Lde/telekom/epub/ui/types/FontType;->userfontsMap:Ljava/util/Map;

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    sput-object v0, Lde/telekom/epub/ui/types/FontType;->oldUserfontsMap:Ljava/util/Map;

    .line 470
    sget-object v0, Lde/telekom/epub/ui/types/FontType;->userfontsMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 473
    sget-object v0, Lde/telekom/epub/ui/types/FontType;->preInstalledArray:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x0

    if-ge v3, v1, :cond_1

    aget-object v5, v0, v3

    .line 474
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v6, v2, v4}, Lde/telekom/epub/ui/types/FontType;->parseTTF(Ljava/io/File;ZLde/telekom/epub/business/beans/BeanResultDataImport;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 477
    :cond_1
    sget-object v0, Lde/telekom/epub/ui/types/FontType;->userfontsMap:Ljava/util/Map;

    sget-object v1, Lde/telekom/epub/ui/types/FontType;->PUBLISHERS_DEFAULT:Lde/telekom/epub/ui/types/FontType;

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontType;->toShortString()Ljava/lang/String;

    move-result-object v1

    sget-object v3, Lde/telekom/epub/ui/types/FontType;->PUBLISHERS_DEFAULT:Lde/telekom/epub/ui/types/FontType;

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    # Keep user fonts in place; the native reader scans /storage/sdcard1/Fonts itself.
    return-void

    .line 479
    new-instance v0, Ljava/io/File;

    const-string v1, "/sdcard/fonts"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 480
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v3

    const/4 v5, 0x1

    if-eqz v3, :cond_8

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_2

    goto/16 :goto_3

    .line 484
    :cond_2
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 486
    array-length v1, v0

    move-object v3, v4

    :goto_1
    if-ge v2, v1, :cond_5

    aget-object v6, v0, v2

    .line 487
    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-nez v7, :cond_4

    .line 488
    invoke-static {v6, v5, p0}, Lde/telekom/epub/ui/types/FontType;->parseTTF(Ljava/io/File;ZLde/telekom/epub/business/beans/BeanResultDataImport;)Z

    move-result v7

    if-nez v7, :cond_4

    .line 490
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanResultDataImport;->isCacheFolderOverSize()Z

    move-result v7

    if-nez v7, :cond_4

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const-string/jumbo v8, "size.csv"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const-string/jumbo v8, "size_large.csv"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    if-nez v3, :cond_3

    .line 492
    new-instance v3, Ljava/io/File;

    const-string v7, "/sdcard/fonts/incompatible"

    invoke-direct {v3, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 493
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v7

    if-nez v7, :cond_3

    .line 494
    invoke-virtual {v3}, Ljava/io/File;->mkdir()Z

    .line 497
    :cond_3
    new-instance v7, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v9, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 498
    invoke-virtual {v6, v7}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_5
    if-eqz p0, :cond_7

    .line 505
    sget-object v0, Lde/telekom/epub/ui/types/FontType;->oldUserfontsMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 506
    sget-object v2, Lde/telekom/epub/ui/types/FontType;->userfontsMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 507
    invoke-virtual {p0}, Lde/telekom/epub/business/beans/BeanResultDataImport;->getNumberOfSuccessfullyDeletedFonts()I

    move-result v1

    add-int/2addr v1, v5

    invoke-virtual {p0, v1}, Lde/telekom/epub/business/beans/BeanResultDataImport;->setNumberOfSuccessfullyDeletedFonts(I)V

    goto :goto_2

    .line 512
    :cond_7
    sget-object p0, Lde/telekom/epub/ui/types/FontType;->oldUserfontsMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    .line 513
    sput-object v4, Lde/telekom/epub/ui/types/FontType;->oldUserfontsMap:Ljava/util/Map;

    return-void

    :cond_8
    :goto_3
    new-array p0, v5, [Ljava/lang/Object;

    aput-object v1, p0, v2

    const-string v0, "%s does not exists."

    .line 481
    invoke-static {v0, p0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public getAuthor()Ljava/lang/String;
    .locals 1

    .line 248
    iget-object v0, p0, Lde/telekom/epub/ui/types/FontType;->author:Ljava/lang/String;

    return-object v0
.end method

.method public getDisplayName()Ljava/lang/String;
    .locals 1

    .line 283
    iget-object v0, p0, Lde/telekom/epub/ui/types/FontType;->displayName:Ljava/lang/String;

    return-object v0
.end method

.method public getFileBold()Ljava/lang/String;
    .locals 1

    .line 268
    iget-object v0, p0, Lde/telekom/epub/ui/types/FontType;->fileBold:Ljava/lang/String;

    return-object v0
.end method

.method public getFileBoldItalic()Ljava/lang/String;
    .locals 1

    .line 276
    iget-object v0, p0, Lde/telekom/epub/ui/types/FontType;->fileBoldItalic:Ljava/lang/String;

    return-object v0
.end method

.method public getFileItalic()Ljava/lang/String;
    .locals 1

    .line 272
    iget-object v0, p0, Lde/telekom/epub/ui/types/FontType;->fileItalic:Ljava/lang/String;

    return-object v0
.end method

.method public getFileRegular()Ljava/lang/String;
    .locals 1

    .line 264
    iget-object v0, p0, Lde/telekom/epub/ui/types/FontType;->fileRegular:Ljava/lang/String;

    return-object v0
.end method

.method public getFontSizeArray()[I
    .locals 1

    .line 293
    iget-object v0, p0, Lde/telekom/epub/ui/types/FontType;->fontSizeArray:[I

    return-object v0
.end method

.method public getLineHeightArray()[I
    .locals 1

    .line 307
    iget-object v0, p0, Lde/telekom/epub/ui/types/FontType;->lineHeightArray:[I

    return-object v0
.end method

.method public getTypeface()Landroid/graphics/Typeface;
    .locals 1

    .line 321
    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FontType;->getFileRegular()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FontType;->getFileRegular()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 322
    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FontType;->getFileRegular()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/utils/FontManager;->getTypefaceFromPath(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0

    .line 323
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FontType;->getFileBold()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FontType;->getFileBold()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 324
    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FontType;->getFileBold()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/utils/FontManager;->getTypefaceFromPath(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0

    .line 325
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FontType;->getFileItalic()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FontType;->getFileItalic()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 326
    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FontType;->getFileItalic()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/utils/FontManager;->getTypefaceFromPath(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0

    .line 327
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FontType;->getFileBoldItalic()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FontType;->getFileBoldItalic()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 328
    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FontType;->getFileBoldItalic()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/utils/FontManager;->getTypefaceFromPath(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0

    :cond_3
    const/4 v0, 0x0

    return-object v0
.end method

.method public getVersion()Ljava/lang/String;
    .locals 1

    .line 256
    iget-object v0, p0, Lde/telekom/epub/ui/types/FontType;->version:Ljava/lang/String;

    return-object v0
.end method

.method public setAuthor(Ljava/lang/String;)V
    .locals 0

    .line 252
    iput-object p1, p0, Lde/telekom/epub/ui/types/FontType;->author:Ljava/lang/String;

    return-void
.end method

.method public setFile(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 v1, 0x1

    aput-object p2, v0, v1

    const-string v1, "setFile subfamily %s fileName %s"

    .line 235
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v0, "regular"

    .line 236
    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Normal"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "bold"

    .line 238
    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 239
    iput-object p2, p0, Lde/telekom/epub/ui/types/FontType;->fileBold:Ljava/lang/String;

    goto :goto_1

    :cond_1
    const-string v0, "italic"

    .line 240
    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 241
    iput-object p2, p0, Lde/telekom/epub/ui/types/FontType;->fileItalic:Ljava/lang/String;

    goto :goto_1

    :cond_2
    const-string v0, "bold italic"

    .line 242
    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 243
    iput-object p2, p0, Lde/telekom/epub/ui/types/FontType;->fileBoldItalic:Ljava/lang/String;

    goto :goto_1

    .line 237
    :cond_3
    :goto_0
    iput-object p2, p0, Lde/telekom/epub/ui/types/FontType;->fileRegular:Ljava/lang/String;

    :cond_4
    :goto_1
    return-void
.end method

.method public setFontSizeArray([I)V
    .locals 0

    .line 297
    iput-object p1, p0, Lde/telekom/epub/ui/types/FontType;->fontSizeArray:[I

    return-void
.end method

.method public setLineHeightArray([I)V
    .locals 0

    .line 311
    iput-object p1, p0, Lde/telekom/epub/ui/types/FontType;->lineHeightArray:[I

    return-void
.end method

.method public setVersion(Ljava/lang/String;)V
    .locals 0

    .line 260
    iput-object p1, p0, Lde/telekom/epub/ui/types/FontType;->version:Ljava/lang/String;

    return-void
.end method

.method public toShortString()Ljava/lang/String;
    .locals 1

    .line 340
    iget-object v0, p0, Lde/telekom/epub/ui/types/FontType;->family:Ljava/lang/String;

    return-object v0
.end method
