.class public Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;
.super Ljava/lang/Object;
.source "LastReadBookSleepScreen.java"

# interfaces
.implements Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;


# instance fields
.field private lastReadBookImage:Landroid/graphics/Bitmap;

.field private mResources:Landroid/content/res/Resources;

.field private final screenHeight:I

.field private final screenWidth:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->screenWidth:I

    .line 29
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->screenHeight:I

    return-void
.end method

.method private createTextView(Landroid/content/Context;Ljava/lang/String;II)Lde/telekom/epub/ui/views/TelekomTextView;
    .locals 2

    .line 128
    iget-object v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->mResources:Landroid/content/res/Resources;

    invoke-virtual {v0, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    .line 129
    iget-object v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->mResources:Landroid/content/res/Resources;

    invoke-virtual {v0, p4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p4

    mul-int/lit8 v0, p4, 0x2

    .line 131
    new-instance v1, Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-direct {v1, p1}, Lde/telekom/epub/ui/views/TelekomTextView;-><init>(Landroid/content/Context;)V

    .line 132
    invoke-virtual {v1, p2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, p3

    const/4 p2, 0x0

    .line 133
    invoke-virtual {v1, p2, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextSize(IF)V

    const/4 p1, 0x1

    .line 134
    invoke-virtual {v1, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setDrawingCacheEnabled(Z)V

    const/high16 p1, -0x1000000

    .line 135
    invoke-virtual {v1, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextColor(I)V

    .line 136
    invoke-virtual {v1, v0, p4, v0, p2}, Lde/telekom/epub/ui/views/TelekomTextView;->setPadding(IIII)V

    return-object v1
.end method

.method private getTextView(Landroid/content/Context;III)Lde/telekom/epub/ui/views/TelekomTextView;
    .locals 2

    .line 114
    iget-object v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->mResources:Landroid/content/res/Resources;

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 115
    iget-object v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->mResources:Landroid/content/res/Resources;

    invoke-virtual {v0, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    .line 116
    iget-object v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->mResources:Landroid/content/res/Resources;

    invoke-virtual {v0, p4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p4

    mul-int/lit8 v0, p4, 0x2

    .line 118
    new-instance v1, Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-direct {v1, p1}, Lde/telekom/epub/ui/views/TelekomTextView;-><init>(Landroid/content/Context;)V

    .line 119
    invoke-virtual {v1, p2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, p3

    const/4 p2, 0x0

    .line 120
    invoke-virtual {v1, p2, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextSize(IF)V

    const/4 p1, 0x1

    .line 121
    invoke-virtual {v1, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setDrawingCacheEnabled(Z)V

    const/high16 p1, -0x1000000

    .line 122
    invoke-virtual {v1, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextColor(I)V

    .line 123
    invoke-virtual {v1, v0, p4, v0, p2}, Lde/telekom/epub/ui/views/TelekomTextView;->setPadding(IIII)V

    return-object v1
.end method

.method private lastReadBookNotFound(Landroid/content/Context;Lde/telekom/epub/ui/views/TelekomTextView;)Landroid/graphics/Bitmap;
    .locals 7

    .line 92
    iget v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->screenWidth:I

    iget v1, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->screenHeight:I

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 93
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v2, -0x1

    .line 94
    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 95
    invoke-virtual {v1, v0, v2, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 96
    new-instance v4, Landroid/graphics/Matrix;

    invoke-direct {v4}, Landroid/graphics/Matrix;-><init>()V

    if-nez p2, :cond_0

    const p2, 0x7f0e00c5

    const v5, 0x7f0602e0

    const v6, 0x7f0602bc

    .line 99
    invoke-direct {p0, p1, p2, v5, v6}, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->getTextView(Landroid/content/Context;III)Lde/telekom/epub/ui/views/TelekomTextView;

    move-result-object p2

    :cond_0
    const/16 p1, 0x11

    .line 101
    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setGravity(I)V

    .line 102
    iget p1, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->screenHeight:I

    add-int/lit16 p1, p1, -0xc8

    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    invoke-virtual {v4, v2, p1}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 103
    iget p1, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->screenWidth:I

    iget v2, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->screenHeight:I

    const/4 v5, 0x0

    invoke-virtual {p2, v5, v5, p1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->layout(IIII)V

    .line 104
    invoke-virtual {p2}, Lde/telekom/epub/ui/views/TelekomTextView;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 106
    invoke-virtual {v1, p1, v4, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 107
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1
    return-object v0
.end method


# virtual methods
.method public cleanUp()V
    .locals 1

    const/4 v0, 0x0

    .line 164
    iput-object v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->lastReadBookImage:Landroid/graphics/Bitmap;

    return-void
.end method

.method public getSleepScreen(Landroid/content/Context;Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;I)Landroid/graphics/Bitmap;
    .locals 7

    invoke-static {p1, p3}, Lde/telekom/epub/ui/manga/MangaSleepCover;->loadSleepCover(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :manga_sleep_none

    return-object v0

    :manga_sleep_none

    .line 34
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->mResources:Landroid/content/res/Resources;

    .line 36
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object p2

    const/4 v0, 0x1

    .line 37
    invoke-virtual {p2, v0, v0}, Lde/telekom/epub/persistence/db/DbHelper;->getDeliverableOfLastReading(ZZ)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p2

    const-string v1, ""

    if-eqz p2, :cond_1

    .line 40
    iget-object v2, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->lastReadBookImage:Landroid/graphics/Bitmap;

    if-nez v2, :cond_1

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v2

    sget-object v3, Lde/telekom/epub/business/types/DocumentType;->txt:Lde/telekom/epub/business/types/DocumentType;

    if-eq v2, v3, :cond_1

    invoke-static {p2}, Lde/telekom/epub/ui/utils/SleepCoverHighRes;->load(Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :no_highres

    iput-object v2, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->lastReadBookImage:Landroid/graphics/Bitmap;

    goto :cond_1

    :no_highres
    .line 42
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isDefaultCover()Z

    move-result v2

    if-nez v2, :cond_0

    .line 43
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFrontcoverUrl()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v1

    .line 46
    :goto_0
    new-instance v3, Lde/telekom/epub/provider/CoverImageProvider;

    invoke-direct {v3}, Lde/telekom/epub/provider/CoverImageProvider;-><init>()V

    .line 47
    new-instance v4, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen$1;

    invoke-direct {v4, p0, p1}, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen$1;-><init>(Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;Landroid/content/Context;)V

    .line 69
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v5

    invoke-virtual {v3, v2, v5, v4, v0}, Lde/telekom/epub/provider/CoverImageProvider;->getImage(Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->lastReadBookImage:Landroid/graphics/Bitmap;

    .line 73
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->lastReadBookImage:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_3

    .line 74
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFrontcoverUrl()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefSleepScreenSettingLastLastReadBook(Ljava/lang/String;)V

    const/16 p1, 0x9

    if-ne p3, p1, :cond_2

    .line 76
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    const/high16 p1, 0x43340000    # 180.0f

    .line 77
    invoke-virtual {v5, p1}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 78
    iget-object v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->lastReadBookImage:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    iget-object p1, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->lastReadBookImage:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v6, 0x1

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    .line 80
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->lastReadBookImage:Landroid/graphics/Bitmap;

    return-object p1

    :cond_3
    if-eqz p2, :cond_4

    .line 82
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p3

    invoke-virtual {p3, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefSleepScreenSettingLastLastReadBook(Ljava/lang/String;)V

    .line 83
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object p2

    const p3, 0x7f0602e0

    const v0, 0x7f0602bc

    invoke-direct {p0, p1, p2, p3, v0}, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->createTextView(Landroid/content/Context;Ljava/lang/String;II)Lde/telekom/epub/ui/views/TelekomTextView;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->lastReadBookNotFound(Landroid/content/Context;Lde/telekom/epub/ui/views/TelekomTextView;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    .line 85
    :cond_4
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p2

    invoke-virtual {p2, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefSleepScreenSettingLastLastReadBook(Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 86
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/utils/sleepscreenmodules/LastReadBookSleepScreen;->lastReadBookNotFound(Landroid/content/Context;Lde/telekom/epub/ui/views/TelekomTextView;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public getSleepScreenName(Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;I)Ljava/lang/String;
    .locals 0

    const/16 p1, 0x9

    if-ne p2, p1, :cond_0

    const-string p1, "lastread_reverse"

    return-object p1

    :cond_0
    const-string p1, "lastread"

    return-object p1
.end method

.method public hasBatteryStateInfo()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public needToRegenerateSleepScreen()Z
    .locals 3

    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/manga/MangaSleepCover;->needRegenerate(Landroid/content/Context;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :manga_regen_original

    const/4 v1, 0x1

    if-eq v0, v1, :manga_regen_true

    const/4 v0, 0x0

    return v0

    :manga_regen_true
    const/4 v0, 0x1

    return v0

    :manga_regen_original

    .line 141
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    const/4 v1, 0x1

    .line 142
    invoke-virtual {v0, v1, v1}, Lde/telekom/epub/persistence/db/DbHelper;->getDeliverableOfLastReading(ZZ)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 143
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFrontcoverUrl()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isDefaultCover()Z

    move-result v2

    if-nez v2, :cond_0

    .line 144
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSleepScreenSettingLastLastReadBook()Ljava/lang/String;

    move-result-object v2

    .line 145
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFrontcoverUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/2addr v0, v1

    return v0

    :cond_0
    return v1
.end method
