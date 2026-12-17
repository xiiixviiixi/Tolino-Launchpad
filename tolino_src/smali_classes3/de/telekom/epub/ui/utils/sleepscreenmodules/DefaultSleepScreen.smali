.class public Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;
.super Ljava/lang/Object;
.source "DefaultSleepScreen.java"

# interfaces
.implements Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenModuleInterface;


# instance fields
.field private final caseDesign:Lde/telekom/epub/application/deviceconfig/CaseDesign;

.field private configSaved:Z

.field private lastLocale:Ljava/lang/String;

.field private mResources:Landroid/content/res/Resources;

.field private final screenHeight:I

.field private final screenWidth:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->screenWidth:I

    .line 32
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->screenHeight:I

    .line 34
    invoke-static {}, Lde/telekom/epub/application/Globals;->getCaseDesign()Lde/telekom/epub/application/deviceconfig/CaseDesign;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->caseDesign:Lde/telekom/epub/application/deviceconfig/CaseDesign;

    const/4 v0, 0x0

    .line 36
    iput-boolean v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->configSaved:Z

    .line 39
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSleepScreenSettingLastCustomPicPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->lastLocale:Ljava/lang/String;

    return-void
.end method

.method private getBatteryChargedTextView(Landroid/content/Context;)Lde/telekom/epub/ui/views/TelekomTextView;
    .locals 5

    .line 193
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e00bf

    .line 194
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f0602be

    .line 195
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    const v3, 0x7f0602b7

    .line 196
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    mul-int/lit8 v3, v0, 0x2

    .line 199
    new-instance v4, Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-direct {v4, p1}, Lde/telekom/epub/ui/views/TelekomTextView;-><init>(Landroid/content/Context;)V

    .line 200
    invoke-virtual {v4, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, v2

    const/4 v1, 0x0

    .line 201
    invoke-virtual {v4, v1, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextSize(IF)V

    const/4 p1, 0x1

    .line 202
    invoke-virtual {v4, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setDrawingCacheEnabled(Z)V

    const/high16 p1, -0x1000000

    .line 203
    invoke-virtual {v4, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextColor(I)V

    .line 204
    invoke-virtual {v4, v3, v0, v3, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setPadding(IIII)V

    .line 206
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result p1

    const/16 v0, 0x10

    if-ne p1, v0, :cond_0

    const/16 p1, 0x33

    .line 207
    invoke-virtual {v4, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setGravity(I)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x35

    .line 209
    invoke-virtual {v4, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setGravity(I)V

    :goto_0
    return-object v4
.end method

.method private static getSleepscreenTextView(Landroid/content/Context;)Lde/telekom/epub/ui/views/TelekomTextView;
    .locals 8

    .line 164
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 165
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f0e00c4

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 166
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v3

    .line 167
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v2, 0x7f0e00c6

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 168
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f0602c0

    .line 170
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    const v4, 0x7f0602bf

    .line 171
    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 173
    new-instance v4, Landroid/text/SpannableString;

    invoke-direct {v4, v1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 174
    new-instance v5, Landroid/text/style/AbsoluteSizeSpan;

    invoke-direct {v5, v2}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v6, 0x0

    const/16 v7, 0x21

    invoke-interface {v4, v5, v6, v2, v7}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 176
    new-instance v2, Landroid/text/style/AbsoluteSizeSpan;

    invoke-direct {v2, v0}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    invoke-virtual {v1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 177
    invoke-virtual {v1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v1, v3

    .line 176
    invoke-interface {v4, v2, v0, v1, v7}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 179
    new-instance v0, Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/views/TelekomTextView;-><init>(Landroid/content/Context;)V

    const/16 p0, 0x51

    .line 180
    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/views/TelekomTextView;->setGravity(I)V

    .line 181
    invoke-virtual {v0, v4}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x1

    .line 182
    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/views/TelekomTextView;->setDrawingCacheEnabled(Z)V

    const/high16 p0, -0x1000000

    .line 183
    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextColor(I)V

    return-object v0
.end method

.method private getTextView(Landroid/content/Context;III)Lde/telekom/epub/ui/views/TelekomTextView;
    .locals 2

    .line 216
    iget-object v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->mResources:Landroid/content/res/Resources;

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 217
    iget-object v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->mResources:Landroid/content/res/Resources;

    invoke-virtual {v0, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    .line 218
    iget-object v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->mResources:Landroid/content/res/Resources;

    invoke-virtual {v0, p4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p4

    mul-int/lit8 v0, p4, 0x2

    .line 221
    new-instance v1, Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-direct {v1, p1}, Lde/telekom/epub/ui/views/TelekomTextView;-><init>(Landroid/content/Context;)V

    .line 222
    invoke-virtual {v1, p2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, p3

    const/4 p2, 0x0

    .line 223
    invoke-virtual {v1, p2, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextSize(IF)V

    const/4 p1, 0x1

    .line 224
    invoke-virtual {v1, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setDrawingCacheEnabled(Z)V

    const/high16 p1, -0x1000000

    .line 225
    invoke-virtual {v1, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextColor(I)V

    .line 226
    invoke-virtual {v1, v0, p4, v0, p2}, Lde/telekom/epub/ui/views/TelekomTextView;->setPadding(IIII)V

    return-object v1
.end method

.method private static scaleBitmap(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
    .locals 2

    .line 153
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 154
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 v1, 0x1

    .line 155
    invoke-static {p0, v0, p1, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public cleanUp()V
    .locals 1

    const/4 v0, 0x0

    .line 248
    iput-boolean v0, p0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->configSaved:Z

    return-void
.end method

.method public getSleepScreen(Landroid/content/Context;Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;I)Landroid/graphics/Bitmap;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 43
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iput-object v2, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->mResources:Landroid/content/res/Resources;

    .line 44
    iget-boolean v2, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->configSaved:Z

    if-nez v2, :cond_0

    .line 45
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->lastLocale:Ljava/lang/String;

    .line 46
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v2

    iget-object v3, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->lastLocale:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefSleepScreenSettingLastDefaultSleepScreenLanguage(Ljava/lang/String;)V

    const/4 v2, 0x1

    .line 47
    iput-boolean v2, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->configSaved:Z

    .line 51
    :cond_0
    iget v2, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->screenWidth:I

    iget v3, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->screenHeight:I

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 52
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v3, -0x1

    .line 53
    invoke-virtual {v2, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 54
    invoke-virtual {v2, v5, v3, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 55
    new-instance v12, Landroid/graphics/Matrix;

    invoke-direct {v12}, Landroid/graphics/Matrix;-><init>()V

    .line 59
    invoke-static/range {p1 .. p1}, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->getSleepscreenTextView(Landroid/content/Context;)Lde/telekom/epub/ui/views/TelekomTextView;

    move-result-object v6

    .line 60
    iget v7, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->screenWidth:I

    iget v8, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->screenHeight:I

    const/4 v13, 0x0

    invoke-virtual {v6, v13, v13, v7, v8}, Lde/telekom/epub/ui/views/TelekomTextView;->layout(IIII)V

    .line 61
    invoke-virtual {v6}, Lde/telekom/epub/ui/views/TelekomTextView;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object v6

    .line 63
    sget-object v7, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;->SUSPEND_BATTERYFULL:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

    if-ne v1, v7, :cond_1

    const v7, 0x7f0602b8

    goto :goto_0

    :cond_1
    const v7, 0x7f0602bd

    .line 64
    :goto_0
    iget-object v8, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->mResources:Landroid/content/res/Resources;

    invoke-virtual {v8, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v7

    int-to-float v7, v7

    .line 65
    invoke-virtual {v12, v3, v7}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 66
    invoke-virtual {v2, v6, v12, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 67
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    .line 70
    invoke-virtual {v12}, Landroid/graphics/Matrix;->reset()V

    .line 72
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v6

    const v7, 0x7f0701aa

    if-eqz v6, :cond_2

    .line 73
    iget-object v6, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->mResources:Landroid/content/res/Resources;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    .line 74
    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v7

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v8

    sget-object v9, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v7, v8, v9}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 75
    new-instance v8, Landroid/graphics/Canvas;

    invoke-direct {v8, v7}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 76
    invoke-virtual {v8}, Landroid/graphics/Canvas;->getWidth()I

    move-result v9

    invoke-virtual {v8}, Landroid/graphics/Canvas;->getHeight()I

    move-result v10

    invoke-virtual {v6, v13, v13, v9, v10}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 77
    invoke-virtual {v6, v8}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_1

    .line 79
    :cond_2
    iget-object v6, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->mResources:Landroid/content/res/Resources;

    invoke-static {v6, v7}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v7

    :goto_1
    const/high16 v6, 0x3f800000    # 1.0f

    if-eqz v7, :cond_3

    .line 83
    iget v6, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->screenWidth:I

    div-int/lit8 v6, v6, 0x2

    int-to-float v6, v6

    .line 84
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    add-int/lit16 v8, v8, -0x96

    int-to-float v8, v8

    div-float v6, v8, v6

    .line 85
    invoke-static {v7, v6}, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->scaleBitmap(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 86
    iget v9, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->screenWidth:I

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    sub-int/2addr v9, v10

    div-int/lit8 v9, v9, 0x2

    const-wide v10, 0x3fe7333333333333L    # 0.725

    .line 87
    iget v14, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->screenHeight:I

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v15

    sub-int/2addr v14, v15

    div-int/lit8 v14, v14, 0x2

    int-to-double v14, v14

    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v14, v14, v10

    double-to-int v10, v14

    int-to-float v9, v9

    int-to-float v10, v10

    .line 89
    invoke-virtual {v12, v9, v10}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 90
    invoke-virtual {v2, v8, v12, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 91
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->recycle()V

    .line 92
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_2

    .line 94
    :cond_3
    const-class v7, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;

    invoke-virtual {v7}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "! tolinoFace==null !"

    invoke-static {v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    :goto_2
    sget-object v7, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;->SUSPEND_CHARGING:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

    if-eq v1, v7, :cond_4

    sget-object v7, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;->SUSPEND_BATTERYFULL:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

    if-ne v1, v7, :cond_7

    .line 99
    :cond_4
    sget-object v7, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;->SUSPEND_CHARGING:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

    if-ne v1, v7, :cond_5

    const v7, 0x7f0701a0

    goto :goto_3

    :cond_5
    const v7, 0x7f07019f

    .line 100
    :goto_3
    iget-object v8, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->mResources:Landroid/content/res/Resources;

    invoke-static {v8, v7}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v7

    invoke-static {v7, v6}, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->scaleBitmap(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 101
    iget-object v8, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->mResources:Landroid/content/res/Resources;

    const v9, 0x7f0602b7

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v8

    .line 102
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    .line 103
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v10

    const/16 v11, 0x10

    if-ne v10, v11, :cond_6

    mul-int/lit8 v10, v8, 0x2

    goto :goto_4

    :cond_6
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    sub-int/2addr v10, v9

    .line 105
    :goto_4
    invoke-virtual {v12}, Landroid/graphics/Matrix;->reset()V

    int-to-float v10, v10

    .line 106
    invoke-virtual {v12, v10, v3}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 107
    invoke-virtual {v2, v7, v12, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 108
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->recycle()V

    .line 111
    sget-object v7, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;->SUSPEND_BATTERYFULL:Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;

    if-ne v1, v7, :cond_7

    .line 112
    iget-object v1, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->mResources:Landroid/content/res/Resources;

    const v7, 0x7f0701a1

    invoke-static {v1, v7}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-static {v1, v6}, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->scaleBitmap(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 113
    iget-object v6, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->mResources:Landroid/content/res/Resources;

    const v7, 0x7f0602b9

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v6

    .line 114
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    sub-int/2addr v7, v10

    div-int/lit8 v7, v7, 0x2

    .line 115
    invoke-virtual {v12}, Landroid/graphics/Matrix;->reset()V

    int-to-float v7, v7

    int-to-float v6, v6

    .line 116
    invoke-virtual {v12, v7, v6}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 117
    invoke-virtual {v2, v1, v12, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 119
    invoke-direct/range {p0 .. p1}, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->getBatteryChargedTextView(Landroid/content/Context;)Lde/telekom/epub/ui/views/TelekomTextView;

    move-result-object v1

    add-int/2addr v8, v9

    .line 121
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    sub-int/2addr v6, v9

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    invoke-virtual {v1, v8, v13, v6, v7}, Lde/telekom/epub/ui/views/TelekomTextView;->layout(IIII)V

    .line 122
    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TelekomTextView;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object v1

    .line 124
    invoke-virtual {v12}, Landroid/graphics/Matrix;->reset()V

    int-to-float v6, v8

    .line 125
    invoke-virtual {v12, v6, v3}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 126
    invoke-virtual {v2, v1, v12, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 131
    :cond_7
    invoke-virtual {v12}, Landroid/graphics/Matrix;->reset()V

    .line 132
    iget-object v1, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->caseDesign:Lde/telekom/epub/application/deviceconfig/CaseDesign;

    invoke-interface {v1}, Lde/telekom/epub/application/deviceconfig/CaseDesign;->getOnOffButtonTextResourceId()I

    move-result v1

    const v3, 0x7f0602be

    const v6, 0x7f0602bc

    move-object/from16 v7, p1

    invoke-direct {v0, v7, v1, v3, v6}, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->getTextView(Landroid/content/Context;III)Lde/telekom/epub/ui/views/TelekomTextView;

    move-result-object v1

    const/16 v3, 0x9

    move/from16 v6, p3

    if-ne v6, v3, :cond_8

    .line 135
    new-instance v10, Landroid/graphics/Matrix;

    invoke-direct {v10}, Landroid/graphics/Matrix;-><init>()V

    const/high16 v2, 0x43340000    # 180.0f

    .line 136
    invoke-virtual {v10, v2}, Landroid/graphics/Matrix;->postRotate(F)Z

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 137
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    const/4 v11, 0x1

    invoke-static/range {v5 .. v11}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 138
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 140
    :cond_8
    iget-object v3, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->caseDesign:Lde/telekom/epub/application/deviceconfig/CaseDesign;

    invoke-interface {v3, v1}, Lde/telekom/epub/application/deviceconfig/CaseDesign;->getOnOffButtonTextPosition(Lde/telekom/epub/ui/views/TelekomTextView;)Landroid/graphics/Point;

    move-result-object v3

    .line 141
    iget v6, v3, Landroid/graphics/Point;->x:I

    int-to-float v6, v6

    iget v3, v3, Landroid/graphics/Point;->y:I

    int-to-float v3, v3

    invoke-virtual {v12, v6, v3}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 142
    iget-object v3, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->caseDesign:Lde/telekom/epub/application/deviceconfig/CaseDesign;

    invoke-interface {v3}, Lde/telekom/epub/application/deviceconfig/CaseDesign;->getOnoffButtonTextRotation()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v12, v3}, Landroid/graphics/Matrix;->preRotate(F)Z

    .line 143
    iget v3, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->screenWidth:I

    iget v6, v0, Lde/telekom/epub/ui/utils/sleepscreenmodules/DefaultSleepScreen;->screenHeight:I

    invoke-virtual {v1, v13, v13, v3, v6}, Lde/telekom/epub/ui/views/TelekomTextView;->layout(IIII)V

    .line 144
    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TelekomTextView;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object v1

    .line 145
    invoke-virtual {v2, v1, v12, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 146
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    return-object v5
.end method

.method public getSleepScreenName(Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;I)Ljava/lang/String;
    .locals 2

    .line 236
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "default_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/ui/utils/sleepscreenmodules/SleepScreenType;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x9

    if-ne p2, v0, :cond_0

    .line 238
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_reverse"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public hasBatteryStateInfo()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public needToRegenerateSleepScreen()Z
    .locals 2

    .line 231
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSleepScreenSettingLastDefaultSleepScreenLanguage()Ljava/lang/String;

    move-result-object v0

    .line 232
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method
