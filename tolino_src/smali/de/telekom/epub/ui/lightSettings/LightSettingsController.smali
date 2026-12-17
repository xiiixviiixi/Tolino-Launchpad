.class public Lde/telekom/epub/ui/lightSettings/LightSettingsController;
.super Ljava/lang/Object;
.source "LightSettingsController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/lightSettings/LightSettingsController$ILightSettingsController;
    }
.end annotation


# static fields
.field private static final BRIGHTNESS_MAX_VALUE_EXTENDED:I

.field private static final BRIGHTNESS_MAX_VALUE_NORMAL:I

.field private static final BRIGHTNESS_MIN_VALUE:I

.field private static final BRIGHTNESS_SCALA_LED_OFFSET:I

.field private static final BRIGHTNESS_SEEKBAR_BUTTON_STEP:I = 0x2

.field private static final COLOR_SEEKBAR_BUTTON_STEP:I = 0xa

.field private static COLOR_TEMP_MAX:I = 0x0

.field private static COLOR_TEMP_MIN:I = 0x0

.field private static final IS_BRIGHTNESS_BOOST_DEVICE:Z

.field private static final IS_CTM_DEVICE:Z

.field private static final NTX_API_SCREEN_COLOR:Ljava/lang/String; = "screen_brightness_color"

.field private static brightnessMaxValue:I


# instance fields
.field private autoColorInfoDialog:Landroid/app/Dialog;

.field private autoColorTemperatureSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

.field private autoLightColorInfo:Landroid/view/View;

.field private brightnessSeekbar:Landroid/widget/SeekBar;

.field private closeButton:Landroid/view/View;

.field private coldColorButton:Landroid/view/View;

.field private colorSeekbar:Landroid/widget/SeekBar;

.field private final context:Landroid/content/Context;

.field private extendedBrightnessDialog:Landroid/app/Dialog;

.field private extendedBrightnessSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

.field private final iLightSettingsController:Lde/telekom/epub/ui/lightSettings/LightSettingsController$ILightSettingsController;

.field private increaseLightBrightness:Landroid/view/View;

.field private final isInBookDialog:Z

.field private lightOnOffSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

.field private nightModeOffRadioButton:Lde/telekom/epub/ui/views/TelekomRadioButton;

.field private nightModeOnRadioButton:Lde/telekom/epub/ui/views/TelekomRadioButton;

.field private nightmodeLandscapeSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

.field private reduceLightBrightness:Landroid/view/View;

.field private final rootView:Landroid/view/View;

.field private showInfoDialog:Z

.field private showMoreButton:Landroid/view/View;

.field private warmColorButton:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 39
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_ALLOW_LOW_BRIGHTNESS_LIMIT()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0x10

    :goto_0
    sput v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->BRIGHTNESS_MIN_VALUE:I

    .line 40
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x4

    :goto_1
    sput v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->BRIGHTNESS_SCALA_LED_OFFSET:I

    .line 41
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-eqz v0, :cond_2

    sget v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->BRIGHTNESS_SCALA_LED_OFFSET:I

    rsub-int/lit8 v0, v0, 0x46

    goto :goto_2

    :cond_2
    const/16 v0, 0xb0

    :goto_2
    sput v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->BRIGHTNESS_MAX_VALUE_NORMAL:I

    .line 42
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    const/16 v2, 0x64

    if-eqz v0, :cond_3

    sget v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->BRIGHTNESS_SCALA_LED_OFFSET:I

    rsub-int/lit8 v0, v0, 0x64

    goto :goto_3

    :cond_3
    const/16 v0, 0xfb

    :goto_3
    sput v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->BRIGHTNESS_MAX_VALUE_EXTENDED:I

    .line 43
    sget v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->BRIGHTNESS_MAX_VALUE_NORMAL:I

    sput v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->brightnessMaxValue:I

    .line 44
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_CTM_DEVICE()Z

    move-result v0

    sput-boolean v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->IS_CTM_DEVICE:Z

    .line 45
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_ALLOWED_BRIGHTNESS_BOOST()Z

    move-result v0

    sput-boolean v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->IS_BRIGHTNESS_BOOST_DEVICE:Z

    .line 48
    sput v1, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->COLOR_TEMP_MIN:I

    .line 49
    sput v2, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->COLOR_TEMP_MAX:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/view/View;Lde/telekom/epub/ui/lightSettings/LightSettingsController$ILightSettingsController;Z)V
    .locals 1

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 73
    iput-boolean v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->showInfoDialog:Z

    .line 76
    iput-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->context:Landroid/content/Context;

    .line 77
    iput-object p2, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    .line 78
    iput-object p3, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->iLightSettingsController:Lde/telekom/epub/ui/lightSettings/LightSettingsController$ILightSettingsController;

    .line 79
    iput-boolean p4, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->isInBookDialog:Z

    .line 81
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsBrightnessScalaExtended()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 82
    sget p2, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->BRIGHTNESS_MAX_VALUE_EXTENDED:I

    sput p2, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->brightnessMaxValue:I

    goto :goto_0

    .line 84
    :cond_0
    sget p2, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->BRIGHTNESS_MAX_VALUE_NORMAL:I

    sput p2, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->brightnessMaxValue:I

    .line 86
    :goto_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const/4 p2, 0x0

    const-string p3, "screen_brightness_mode"

    invoke-static {p1, p3, p2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 88
    invoke-direct {p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->initViews()V

    .line 90
    invoke-direct {p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->initTouch()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Lde/telekom/epub/ui/views/TelekomSwitchButton;
    .locals 0

    .line 36
    iget-object p0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->lightOnOffSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Landroid/app/Dialog;
    .locals 0

    .line 36
    iget-object p0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->autoColorInfoDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$1000()I
    .locals 1

    .line 36
    sget v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->BRIGHTNESS_MIN_VALUE:I

    return v0
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/lightSettings/LightSettingsController;I)I
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->brightnessToPercent(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$1200()I
    .locals 1

    .line 36
    sget v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->brightnessMaxValue:I

    return v0
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/lightSettings/LightSettingsController;Z)V
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->enableExtendedBrightness(Z)V

    return-void
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Z
    .locals 0

    .line 36
    iget-boolean p0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->showInfoDialog:Z

    return p0
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Landroid/app/Dialog;
    .locals 0

    .line 36
    iget-object p0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->extendedBrightnessDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/lightSettings/LightSettingsController;I)I
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->percentToBrightness(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/lightSettings/LightSettingsController;I)I
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->colorTemperatureToPercent(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$1800()I
    .locals 1

    .line 36
    sget v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->COLOR_TEMP_MIN:I

    return v0
.end method

.method static synthetic access$1900()I
    .locals 1

    .line 36
    sget v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->COLOR_TEMP_MAX:I

    return v0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Landroid/content/Context;
    .locals 0

    .line 36
    iget-object p0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$2000(Lde/telekom/epub/ui/lightSettings/LightSettingsController;I)I
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->percentToColorTemperature(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$2100(Lde/telekom/epub/ui/lightSettings/LightSettingsController;Z)V
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->setNightModePreviewImages(Z)V

    return-void
.end method

.method static synthetic access$2200(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Lde/telekom/epub/ui/views/TelekomRadioButton;
    .locals 0

    .line 36
    iget-object p0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->nightModeOnRadioButton:Lde/telekom/epub/ui/views/TelekomRadioButton;

    return-object p0
.end method

.method static synthetic access$2300(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Z
    .locals 0

    .line 36
    iget-boolean p0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->isInBookDialog:Z

    return p0
.end method

.method static synthetic access$2400(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Lde/telekom/epub/ui/views/TelekomSwitchButton;
    .locals 0

    .line 36
    iget-object p0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->nightmodeLandscapeSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    return-object p0
.end method

.method static synthetic access$2500(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Lde/telekom/epub/ui/views/TelekomRadioButton;
    .locals 0

    .line 36
    iget-object p0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->nightModeOffRadioButton:Lde/telekom/epub/ui/views/TelekomRadioButton;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Landroid/widget/SeekBar;
    .locals 0

    .line 36
    iget-object p0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->brightnessSeekbar:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/lightSettings/LightSettingsController;ZLandroid/widget/SeekBar;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->updateSeekBarAppearance(ZLandroid/widget/SeekBar;)V

    return-void
.end method

.method static synthetic access$500()Z
    .locals 1

    .line 36
    sget-boolean v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->IS_BRIGHTNESS_BOOST_DEVICE:Z

    return v0
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Lde/telekom/epub/ui/views/TelekomSwitchButton;
    .locals 0

    .line 36
    iget-object p0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->extendedBrightnessSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    return-object p0
.end method

.method static synthetic access$700()Z
    .locals 1

    .line 36
    sget-boolean v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->IS_CTM_DEVICE:Z

    return v0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Landroid/widget/SeekBar;
    .locals 0

    .line 36
    iget-object p0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->colorSeekbar:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)Lde/telekom/epub/ui/views/TelekomSwitchButton;
    .locals 0

    .line 36
    iget-object p0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->autoColorTemperatureSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    return-object p0
.end method

.method private brightnessToPercent(I)I
    .locals 2

    .line 545
    sget v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->brightnessMaxValue:I

    sget v1, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->BRIGHTNESS_MIN_VALUE:I

    sub-int/2addr v0, v1

    sub-int/2addr p1, v1

    int-to-float p1, p1

    int-to-float v0, v0

    div-float/2addr p1, v0

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float p1, p1, v0

    .line 546
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method public static checkColorScaleReversed(I)I
    .locals 2

    .line 647
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v0

    const/16 v1, 0x16

    if-ne v0, v1, :cond_0

    .line 648
    invoke-static {}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getColorTempMax()I

    move-result v0

    sub-int p0, v0, p0

    :cond_0
    return p0
.end method

.method private static clampToBoundsBrightness(I)I
    .locals 1

    .line 562
    sget v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->BRIGHTNESS_MIN_VALUE:I

    invoke-static {p0, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 563
    sget v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->brightnessMaxValue:I

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method private static clampToBoundsTemperature(I)I
    .locals 1

    .line 568
    sget v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->COLOR_TEMP_MAX:I

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 569
    sget v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->COLOR_TEMP_MIN:I

    invoke-static {p0, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private colorTemperatureToPercent(I)I
    .locals 2

    .line 557
    sget v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->COLOR_TEMP_MAX:I

    sget v1, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->COLOR_TEMP_MIN:I

    sub-int/2addr v0, v1

    sub-int/2addr p1, v1

    int-to-float p1, p1

    int-to-float v0, v0

    div-float/2addr p1, v0

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float p1, p1, v0

    .line 558
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method public static detectLightGesture(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 683
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x60

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x61

    if-ne v0, v1, :cond_1

    :cond_0
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p0

    if-lez p0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private enableExtendedBrightness(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 328
    sget p1, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->BRIGHTNESS_MAX_VALUE_EXTENDED:I

    sput p1, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->brightnessMaxValue:I

    goto :goto_0

    .line 330
    :cond_0
    sget p1, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->BRIGHTNESS_MAX_VALUE_NORMAL:I

    sput p1, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->brightnessMaxValue:I

    .line 332
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->brightnessSeekbar:Landroid/widget/SeekBar;

    sget v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->brightnessMaxValue:I

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->brightnessToPercent(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 333
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->context:Landroid/content/Context;

    sget v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->brightnessMaxValue:I

    invoke-static {p1, v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->setFrontLightBrightness(Landroid/content/Context;I)V

    return-void
.end method

.method public static getBrightnessMaxValue()I
    .locals 1

    .line 595
    sget v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->brightnessMaxValue:I

    return v0
.end method

.method public static getBrightnessMinValue()I
    .locals 1

    .line 591
    sget v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->BRIGHTNESS_MIN_VALUE:I

    return v0
.end method

.method public static getColorTempMax()I
    .locals 1

    .line 664
    sget v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->COLOR_TEMP_MAX:I

    return v0
.end method

.method public static getColorTempMin()I
    .locals 1

    .line 668
    sget v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->COLOR_TEMP_MIN:I

    return v0
.end method

.method public static getCurrentBrightness(Landroid/content/Context;)I
    .locals 2

    .line 599
    sget v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->BRIGHTNESS_MIN_VALUE:I

    .line 601
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "screen_brightness"

    invoke-static {p0, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 604
    invoke-static {p0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    .line 606
    :goto_0
    sget p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->BRIGHTNESS_SCALA_LED_OFFSET:I

    sub-int/2addr v0, p0

    .line 607
    invoke-static {v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->clampToBoundsBrightness(I)I

    move-result p0

    return p0
.end method

.method public static getCurrentFrontLightTemperature(Landroid/content/Context;)I
    .locals 1

    .line 655
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "screen_brightness_color"

    .line 656
    invoke-static {p0, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p0

    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xa

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    mul-int p0, p0, v0

    invoke-static {p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->checkColorScaleReversed(I)I

    move-result p0
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    .line 658
    invoke-virtual {p0}, Landroid/provider/Settings$SettingNotFoundException;->printStackTrace()V

    const/4 p0, -0x1

    return p0
.end method

.method private handleClose()V
    .locals 1

    .line 526
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->extendedBrightnessDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 527
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->extendedBrightnessDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 529
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->autoColorInfoDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 530
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->autoColorInfoDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_1
    const/4 v0, 0x0

    .line 532
    iput-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->extendedBrightnessDialog:Landroid/app/Dialog;

    .line 533
    iput-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->autoColorInfoDialog:Landroid/app/Dialog;

    .line 534
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->iLightSettingsController:Lde/telekom/epub/ui/lightSettings/LightSettingsController$ILightSettingsController;

    invoke-interface {v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController$ILightSettingsController;->handleClose()V

    return-void
.end method

.method private initAutoColorLightInfoText()V
    .locals 2

    .line 247
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->autoLightColorInfo:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/ui/lightSettings/LightSettingsController$3;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController$3;-><init>(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initAutoColorSwitch()V
    .locals 2

    .line 360
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->autoColorTemperatureSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    new-instance v1, Lde/telekom/epub/ui/lightSettings/LightSettingsController$9;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController$9;-><init>(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method private initBrightnessButtons()V
    .locals 2

    .line 286
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->reduceLightBrightness:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/ui/lightSettings/LightSettingsController$5;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController$5;-><init>(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 297
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->increaseLightBrightness:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/ui/lightSettings/LightSettingsController$6;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController$6;-><init>(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initBrightnessSeekbar()V
    .locals 2

    .line 337
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->brightnessSeekbar:Landroid/widget/SeekBar;

    new-instance v1, Lde/telekom/epub/ui/lightSettings/LightSettingsController$8;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController$8;-><init>(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void
.end method

.method private initCloseButton()V
    .locals 2

    .line 243
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->closeButton:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/ui/lightSettings/-$$Lambda$LightSettingsController$4RuP_m1qinzG10ZeG_XlGSIXTpo;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/lightSettings/-$$Lambda$LightSettingsController$4RuP_m1qinzG10ZeG_XlGSIXTpo;-><init>(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initColorButtons()V
    .locals 2

    .line 377
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->warmColorButton:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/ui/lightSettings/LightSettingsController$10;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController$10;-><init>(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 386
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->coldColorButton:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/ui/lightSettings/LightSettingsController$11;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController$11;-><init>(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initColorSeekbar()V
    .locals 2

    .line 398
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->colorSeekbar:Landroid/widget/SeekBar;

    new-instance v1, Lde/telekom/epub/ui/lightSettings/LightSettingsController$12;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController$12;-><init>(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void
.end method

.method private initExtendedBrightnessSwitch()V
    .locals 2

    .line 311
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->extendedBrightnessSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    new-instance v1, Lde/telekom/epub/ui/lightSettings/LightSettingsController$7;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController$7;-><init>(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method private initInfoDialogs()V
    .locals 2

    .line 155
    new-instance v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController$2;-><init>(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)V

    .line 162
    iget-object v1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->context:Landroid/content/Context;

    invoke-static {v1, v0}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExtendedLightInfoDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->extendedBrightnessDialog:Landroid/app/Dialog;

    .line 163
    iget-object v1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->context:Landroid/content/Context;

    invoke-static {v1, v0}, Lde/telekom/epub/ui/dialog/DialogFactory;->createAutoLightInfoDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->autoColorInfoDialog:Landroid/app/Dialog;

    return-void
.end method

.method private initInitialButtonState()V
    .locals 3

    .line 167
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->lightOnOffSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    iget-object v1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->context:Landroid/content/Context;

    invoke-static {v1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->isFrontLightEnabled(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    .line 168
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->brightnessSeekbar:Landroid/widget/SeekBar;

    iget-object v1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->context:Landroid/content/Context;

    invoke-static {v1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getCurrentBrightness(Landroid/content/Context;)I

    move-result v1

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->brightnessToPercent(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 170
    sget-boolean v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->IS_BRIGHTNESS_BOOST_DEVICE:Z

    if-eqz v0, :cond_0

    .line 171
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->extendedBrightnessSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsBrightnessScalaExtended()Z

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    .line 174
    :cond_0
    sget-boolean v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->IS_CTM_DEVICE:Z

    if-eqz v0, :cond_3

    .line 175
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->autoColorTemperatureSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsAutoColor()Z

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    .line 176
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsAutoColor()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 179
    invoke-static {}, Lde/telekom/epub/utils/CTMUtil;->getAutoColorTemperature()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_2

    .line 181
    iget-object v2, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->colorSeekbar:Landroid/widget/SeekBar;

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->colorTemperatureToPercent(I)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    goto :goto_0

    .line 189
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->colorSeekbar:Landroid/widget/SeekBar;

    iget-object v2, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->context:Landroid/content/Context;

    invoke-static {v2}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getCurrentFrontLightTemperature(Landroid/content/Context;)I

    move-result v2

    invoke-direct {p0, v2}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->colorTemperatureToPercent(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    :cond_2
    :goto_0
    xor-int/lit8 v0, v0, 0x1

    .line 191
    iget-object v1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->colorSeekbar:Landroid/widget/SeekBar;

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->updateSeekBarAppearance(ZLandroid/widget/SeekBar;)V

    .line 193
    :cond_3
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsNightmodeEnabled()Z

    move-result v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->setNightModeRadioButtonState(Z)V

    .line 194
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsNightmodeEnabled()Z

    move-result v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->setNightModePreviewImages(Z)V

    .line 195
    iget-boolean v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->isInBookDialog:Z

    if-eqz v0, :cond_4

    .line 196
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->nightmodeLandscapeSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsNightmodeEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setChecked(Z)V

    :cond_4
    return-void
.end method

.method private initLightOnOffSwitch()V
    .locals 2

    .line 258
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->lightOnOffSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    new-instance v1, Lde/telekom/epub/ui/lightSettings/LightSettingsController$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController$4;-><init>(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method private initNightModeTouch()V
    .locals 2

    .line 465
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->nightModeOffRadioButton:Lde/telekom/epub/ui/views/TelekomRadioButton;

    new-instance v1, Lde/telekom/epub/ui/lightSettings/LightSettingsController$14;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController$14;-><init>(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 478
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->nightModeOnRadioButton:Lde/telekom/epub/ui/views/TelekomRadioButton;

    new-instance v1, Lde/telekom/epub/ui/lightSettings/LightSettingsController$15;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController$15;-><init>(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 492
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    const v1, 0x7f0803b3

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/lightSettings/-$$Lambda$LightSettingsController$0pNeOLFD3JA6mY5kPTPwz1h-PsE;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/lightSettings/-$$Lambda$LightSettingsController$0pNeOLFD3JA6mY5kPTPwz1h-PsE;-><init>(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 493
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    const v1, 0x7f0803b4

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/lightSettings/-$$Lambda$LightSettingsController$kxMiV1u0cuzPbC34VpsdTAmnCp0;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/lightSettings/-$$Lambda$LightSettingsController$kxMiV1u0cuzPbC34VpsdTAmnCp0;-><init>(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 495
    iget-boolean v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->isInBookDialog:Z

    if-eqz v0, :cond_0

    .line 496
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->nightmodeLandscapeSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    new-instance v1, Lde/telekom/epub/ui/lightSettings/LightSettingsController$16;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController$16;-><init>(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomSwitchButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    :cond_0
    return-void
.end method

.method private initShowMore()V
    .locals 2

    .line 419
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->showMoreButton:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/ui/lightSettings/LightSettingsController$13;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController$13;-><init>(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initTouch()V
    .locals 1

    .line 223
    invoke-direct {p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->initCloseButton()V

    .line 224
    invoke-direct {p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->initLightOnOffSwitch()V

    .line 225
    invoke-direct {p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->initBrightnessButtons()V

    .line 226
    invoke-direct {p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->initBrightnessSeekbar()V

    .line 227
    invoke-direct {p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->initNightModeTouch()V

    .line 228
    iget-boolean v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->isInBookDialog:Z

    if-nez v0, :cond_0

    .line 229
    invoke-direct {p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->initAutoColorLightInfoText()V

    .line 231
    :cond_0
    sget-boolean v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->IS_BRIGHTNESS_BOOST_DEVICE:Z

    if-eqz v0, :cond_1

    .line 232
    invoke-direct {p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->initExtendedBrightnessSwitch()V

    .line 234
    :cond_1
    sget-boolean v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->IS_CTM_DEVICE:Z

    if-eqz v0, :cond_2

    .line 235
    invoke-direct {p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->initAutoColorSwitch()V

    .line 236
    invoke-direct {p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->initColorButtons()V

    .line 237
    invoke-direct {p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->initColorSeekbar()V

    .line 238
    invoke-direct {p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->initShowMore()V

    :cond_2
    return-void
.end method

.method private initViews()V
    .locals 4

    .line 106
    iget-boolean v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->isInBookDialog:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 108
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    const v2, 0x7f0803bf

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->closeButton:Landroid/view/View;

    .line 109
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    const v2, 0x7f0803d0

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomSwitchButton;

    iput-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->nightmodeLandscapeSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    goto :goto_0

    .line 112
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    const v2, 0x7f0803c8

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->closeButton:Landroid/view/View;

    .line 113
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    const v2, 0x7f0803b8

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->autoLightColorInfo:Landroid/view/View;

    .line 114
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 118
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->context:Landroid/content/Context;

    iget-object v2, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->closeButton:Landroid/view/View;

    const v3, 0x7f060108

    invoke-static {v0, v2, v3}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    .line 120
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->closeButton:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 121
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    const v2, 0x7f0803c7

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomSwitchButton;

    iput-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->lightOnOffSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    .line 122
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    const v2, 0x7f0803c6

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->increaseLightBrightness:Landroid/view/View;

    .line 123
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    const v2, 0x7f0803d2

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->reduceLightBrightness:Landroid/view/View;

    .line 124
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    const v2, 0x7f0803b9

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->brightnessSeekbar:Landroid/widget/SeekBar;

    .line 125
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    const v2, 0x7f0803c3

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->showMoreButton:Landroid/view/View;

    .line 126
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    const v2, 0x7f0803b5

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomRadioButton;

    iput-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->nightModeOffRadioButton:Lde/telekom/epub/ui/views/TelekomRadioButton;

    .line 127
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    const v2, 0x7f0803b6

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomRadioButton;

    iput-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->nightModeOnRadioButton:Lde/telekom/epub/ui/views/TelekomRadioButton;

    .line 129
    sget-boolean v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->IS_BRIGHTNESS_BOOST_DEVICE:Z

    if-eqz v0, :cond_1

    .line 130
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    const v2, 0x7f0803c1

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 131
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    const v2, 0x7f0803c2

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomSwitchButton;

    iput-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->extendedBrightnessSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    .line 134
    :cond_1
    sget-boolean v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->IS_CTM_DEVICE:Z

    if-eqz v0, :cond_2

    .line 135
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    const v2, 0x7f0803bc

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 136
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->showMoreButton:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 137
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    const v1, 0x7f0803bd

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->colorSeekbar:Landroid/widget/SeekBar;

    .line 138
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    const v1, 0x7f0803b7

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomSwitchButton;

    iput-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->autoColorTemperatureSwitch:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    .line 139
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    const v1, 0x7f0803be

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->warmColorButton:Landroid/view/View;

    .line 140
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    const v1, 0x7f0803bb

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->coldColorButton:Landroid/view/View;

    :cond_2
    return-void
.end method

.method public static isFrontLightEnabled(Landroid/content/Context;)Z
    .locals 0

    .line 587
    invoke-static {p0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->getFrontLightState(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method private percentToBrightness(I)I
    .locals 3

    .line 539
    sget v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->brightnessMaxValue:I

    sget v1, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->BRIGHTNESS_MIN_VALUE:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v0, v2

    int-to-float p1, p1

    mul-float v0, v0, p1

    .line 540
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    add-int/2addr v1, p1

    return v1
.end method

.method private percentToColorTemperature(I)I
    .locals 3

    .line 551
    sget v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->COLOR_TEMP_MAX:I

    sget v1, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->COLOR_TEMP_MIN:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v0, v2

    int-to-float p1, p1

    mul-float v0, v0, p1

    .line 552
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    add-int/2addr v1, p1

    return v1
.end method

.method public static setColorTempMax(I)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 672
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "setColorTempMax(newColorMax: %d)"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 673
    sput p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->COLOR_TEMP_MAX:I

    return-void
.end method

.method public static setColorTempMin(I)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 677
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "setColorTempMax(newColorMin: %d)"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 678
    sput p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->COLOR_TEMP_MIN:I

    return-void
.end method

.method public static setFrontLightBrightness(Landroid/content/Context;I)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 612
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "setFrontLightBrightness: %d"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 613
    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->clampToBoundsBrightness(I)I

    move-result p1

    .line 614
    sget v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->BRIGHTNESS_SCALA_LED_OFFSET:I

    add-int/2addr p1, v0

    .line 616
    :try_start_0
    invoke-static {}, Lde/telekom/epub/utils/reflection/ProxyPowerManagerFactory;->get()Lde/telekom/epub/utils/reflection/ProxyPowerManager;

    move-result-object v0

    .line 617
    invoke-interface {v0}, Lde/telekom/epub/utils/reflection/ProxyPowerManager;->isAvailable()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-boolean v1, Lde/telekom/epub/application/EPubApplication;->isGoingToSleep:Z

    if-nez v1, :cond_0

    .line 618
    invoke-interface {v0, p1}, Lde/telekom/epub/utils/reflection/ProxyPowerManager;->setBacklightBrightness(I)V

    .line 620
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "screen_brightness"

    invoke-static {p0, v0, p1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 622
    invoke-static {p0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public static setFrontLightEnabled(Landroid/content/Context;Z)V
    .locals 1

    .line 581
    sget-boolean v0, Lde/telekom/epub/application/EPubApplication;->isGoingToSleep:Z

    if-nez v0, :cond_0

    .line 582
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, p1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setFrontLightState(Landroid/content/Context;Z)V

    :cond_0
    return-void
.end method

.method public static setFrontLightTemperature(Landroid/content/Context;I)V
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 627
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "setFrontLightTemperature: %d"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v1, -0x1

    if-ne p1, v1, :cond_0

    new-array p0, v3, [Ljava/lang/Object;

    const-string p1, "Invalid color temperature value. Skip!"

    .line 629
    invoke-static {p1, p0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 634
    :cond_0
    :try_start_0
    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->clampToBoundsTemperature(I)I

    move-result p1

    .line 635
    invoke-static {}, Lde/telekom/epub/utils/reflection/ProxyPowerManagerFactory;->get()Lde/telekom/epub/utils/reflection/ProxyPowerManager;

    move-result-object v1

    .line 636
    invoke-interface {v1}, Lde/telekom/epub/utils/reflection/ProxyPowerManager;->isAvailable()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 637
    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->checkColorScaleReversed(I)I

    move-result v2

    invoke-interface {v1, v2}, Lde/telekom/epub/utils/reflection/ProxyPowerManager;->setFrontlightBrightnessColor(I)V

    .line 639
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "screen_brightness_color"

    .line 640
    invoke-static {p1}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->checkColorScaleReversed(I)I

    move-result p1

    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v2

    if-eqz v2, :cond_2

    const/16 v0, 0xa

    :cond_2
    div-int/2addr p1, v0

    invoke-static {p0, v1, p1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 642
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private setNightModePreviewImages(Z)V
    .locals 3

    .line 201
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    const v1, 0x7f0803cc

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 202
    iget-object v1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    const v2, 0x7f0803cd

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 203
    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasPagingHardwareButtons()Z

    move-result v2

    if-eqz v2, :cond_1

    if-eqz p1, :cond_0

    const p1, 0x7f070101

    .line 205
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    const p1, 0x7f070105

    .line 206
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    :cond_0
    const p1, 0x7f070100

    .line 208
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    const p1, 0x7f070104

    .line 209
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_2

    const p1, 0x7f0700ff

    .line 213
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    const p1, 0x7f070103

    .line 214
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    :cond_2
    const p1, 0x7f0700fe

    .line 216
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    const p1, 0x7f070102

    .line 217
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    :goto_0
    return-void
.end method

.method private setNightModeRadioButtonState(Z)V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 456
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->nightModeOnRadioButton:Lde/telekom/epub/ui/views/TelekomRadioButton;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    .line 457
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->nightModeOffRadioButton:Lde/telekom/epub/ui/views/TelekomRadioButton;

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    goto :goto_0

    .line 459
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->nightModeOnRadioButton:Lde/telekom/epub/ui/views/TelekomRadioButton;

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    .line 460
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->nightModeOffRadioButton:Lde/telekom/epub/ui/views/TelekomRadioButton;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    :goto_0
    return-void
.end method

.method public static toggleLightState(Landroid/content/Context;)Z
    .locals 1

    .line 691
    invoke-static {p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->isFrontLightEnabled(Landroid/content/Context;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 693
    invoke-static {p0, v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->setFrontLightEnabled(Landroid/content/Context;Z)V

    return v0
.end method

.method private updateSeekBarAppearance(ZLandroid/widget/SeekBar;)V
    .locals 2

    .line 514
    invoke-virtual {p2}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 516
    invoke-virtual {p2, p1}, Landroid/widget/SeekBar;->setSelected(Z)V

    .line 517
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->context:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f070082

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/SeekBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    .line 519
    invoke-virtual {p2, p1}, Landroid/widget/SeekBar;->setSelected(Z)V

    .line 520
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->context:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f070084

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/SeekBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 522
    :goto_0
    invoke-virtual {p2}, Landroid/widget/SeekBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    return-void
.end method


# virtual methods
.method public getLightHardwareButtonReceiver()Landroid/content/BroadcastReceiver;
    .locals 1

    .line 94
    new-instance v0, Lde/telekom/epub/ui/lightSettings/LightSettingsController$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController$1;-><init>(Lde/telekom/epub/ui/lightSettings/LightSettingsController;)V

    return-object v0
.end method

.method public synthetic lambda$initCloseButton$0$LightSettingsController(Landroid/view/View;)V
    .locals 0

    .line 243
    invoke-direct {p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->handleClose()V

    return-void
.end method

.method public synthetic lambda$initNightModeTouch$1$LightSettingsController(Landroid/view/View;)V
    .locals 1

    .line 492
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->nightModeOffRadioButton:Lde/telekom/epub/ui/views/TelekomRadioButton;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    return-void
.end method

.method public synthetic lambda$initNightModeTouch$2$LightSettingsController(Landroid/view/View;)V
    .locals 1

    .line 493
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->nightModeOnRadioButton:Lde/telekom/epub/ui/views/TelekomRadioButton;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomRadioButton;->setChecked(Z)V

    return-void
.end method

.method public setNightModeEnabled(Z)V
    .locals 1

    .line 431
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefNightmodeEnabled(Z)V

    .line 432
    invoke-static {p1}, Lde/telekom/epub/utils/ScreenHelper;->setNightMode(Z)V

    .line 433
    iget-object p1, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->context:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const v0, 0x1020002

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public showNightmodeLandscapeUI(Z)V
    .locals 4

    .line 441
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    const v1, 0x7f0803d1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    const/16 v3, 0x8

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 445
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v0

    const/16 v3, 0x13

    if-eq v0, v3, :cond_1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v0

    const/16 v3, 0x15

    if-ne v0, v3, :cond_2

    .line 446
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isMagnModeEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 451
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->rootView:Landroid/view/View;

    const v3, 0x7f0803cf

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_3

    const/4 v1, 0x0

    :cond_3
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public updateUI()V
    .locals 1

    const/4 v0, 0x0

    .line 148
    iput-boolean v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->showInfoDialog:Z

    .line 149
    invoke-direct {p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->initInfoDialogs()V

    .line 150
    invoke-direct {p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->initInitialButtonState()V

    const/4 v0, 0x1

    .line 151
    iput-boolean v0, p0, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->showInfoDialog:Z

    return-void
.end method
