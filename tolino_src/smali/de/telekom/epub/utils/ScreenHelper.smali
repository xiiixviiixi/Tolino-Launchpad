.class public Lde/telekom/epub/utils/ScreenHelper;
.super Ljava/lang/Object;
.source "ScreenHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/utils/ScreenHelper$RefreshMode;
    }
.end annotation


# static fields
.field public static final DEFAULT_INVALIDATE_DELAY_TIME:J = 0x32L

.field public static final DEFAULT_REFRESH_DELAY_TIME:J = 0x32L

.field public static final DEFAULT_REFRESH_LIMITER_TIMEOUT:I = 0x3e8

.field public static final EINK_IAF_SURFACE_FLINGER_OFF:I = 0x2000000

.field public static final EINK_IAF_SURFACE_FLINGER_ON:I = 0x1000000

.field public static final FB_COLOR_CODE_WHITE:I = 0xff

.field public static final NATIVE_UPDATE_MODE_FULL:I = 0x1

.field public static final NATIVE_WAVEFORM_MODE_GC16:I = 0x2

.field private static final POWEROFF_BLANK_SCREEN:I = 0x3

.field private static final RESUME_BLANK_SCREEN:I = 0x2

.field private static final SUSPEND_BLANK_SCREEN:I = 0x1

.field private static final SlEEPSCREEN_BLANK_TIMING:I = 0x7a120

.field private static final device_normal_state:I = 0x1

.field private static final device_sleep_state:I = 0x2

.field private static epubDialogOpened:Z = false

.field public static goBackFromSleep:Z = false

.field private static is2StepsSuspend:Z = false

.field private static preloader:Lntx/preloading/PreloaderIfc; = null

.field private static readyToSuspendBy3Min:Z = false

.field public static wasPreloaderEnabledFlag:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 245
    invoke-static {}, Lde/telekom/epub/application/Globals;->evaluateHardwareConfigProperties()V

    .line 246
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 247
    new-instance v0, Lntx/preloading/PreloadingHandler;

    invoke-direct {v0}, Lntx/preloading/PreloadingHandler;-><init>()V

    sput-object v0, Lde/telekom/epub/utils/ScreenHelper;->preloader:Lntx/preloading/PreloaderIfc;

    goto :goto_0

    :cond_0
    const-string v0, "epd"

    .line 249
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const-string v0, "nightmode"

    .line 250
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 251
    new-instance v0, Lntx/PowerEnhance/DemoPreload;

    invoke-direct {v0}, Lntx/PowerEnhance/DemoPreload;-><init>()V

    sput-object v0, Lde/telekom/epub/utils/ScreenHelper;->preloader:Lntx/preloading/PreloaderIfc;

    :goto_0
    const/4 v0, 0x0

    .line 467
    sput-boolean v0, Lde/telekom/epub/utils/ScreenHelper;->goBackFromSleep:Z

    .line 595
    sput-boolean v0, Lde/telekom/epub/utils/ScreenHelper;->readyToSuspendBy3Min:Z

    .line 603
    sput-boolean v0, Lde/telekom/epub/utils/ScreenHelper;->epubDialogOpened:Z

    .line 611
    sput-boolean v0, Lde/telekom/epub/utils/ScreenHelper;->is2StepsSuspend:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static native BlankFullRefresh()I
.end method

.method private static native FullRefresh()I
.end method

.method private static native GetScreen()[B
.end method

.method private static native GetSleeping()I
.end method

.method private static native RegionalRefresh(IIIIII)I
.end method

.method private static native SetFBColor(IIIIII)I
.end method

.method private static native SetFBColorArray(IIII[II)I
.end method

.method private static native SetUpdateMode(I)I
.end method

.method static synthetic access$000()I
    .locals 1

    .line 51
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->getDefaultUpdateMode()I

    move-result v0

    return v0
.end method

.method static synthetic access$102(Z)Z
    .locals 0

    .line 51
    sput-boolean p0, Lde/telekom/epub/utils/ScreenHelper;->is2StepsSuspend:Z

    return p0
.end method

.method public static blankFullRefresh()I
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "blankFullRefresh()"

    .line 326
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 327
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->BlankFullRefresh()I

    move-result v0

    return v0
.end method

.method public static checkConditions(Landroid/app/Activity;)Z
    .locals 3

    .line 748
    instance-of v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_PRELOADING()Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    .line 750
    :cond_0
    instance-of p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    if-eqz p0, :cond_1

    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_PRELOADING_READIUM()Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_1
    if-eqz p0, :cond_2

    .line 753
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method public static checkConditionsOf2ss(Landroid/app/Activity;)Z
    .locals 3

    .line 758
    instance-of v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    .line 760
    :cond_0
    instance-of p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_1
    if-eqz p0, :cond_2

    .line 763
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method public static disable2Stepssuspend(Landroid/content/Context;)V
    .locals 3

    .line 684
    sget-boolean v0, Lde/telekom/epub/utils/ScreenHelper;->is2StepsSuspend:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "disable2Stepssuspend()"

    .line 685
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 686
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "power_enhance_enable"

    invoke-static {p0, v1, v0}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 687
    sput-boolean v0, Lde/telekom/epub/utils/ScreenHelper;->is2StepsSuspend:Z

    :cond_0
    return-void
.end method

.method public static disableMandatoryMode()V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "disableMandatoryMode()"

    .line 223
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 224
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 225
    invoke-static {}, Lcom/ntx/api/OreoRefreshClass;->disableMandatoryMode()V

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    .line 227
    invoke-static {v0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->view_setUpdateModeMandatory(I)V

    :goto_0
    return-void
.end method

.method public static drawToFramebuffer(Landroid/graphics/Bitmap;)Z
    .locals 5

    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_PRELOADING()Z

    move-result v0

    if-nez v0, :preload_disabled_bitmap

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p0, v1, v0

    .line 589
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const/4 v2, 0x2

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v2

    const-string v2, "drawToFramebuffer(bitmap %s) bitmap.getWidth(): %d, bitmap.getHeight(): %d"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 591
    sget-object v1, Lde/telekom/epub/utils/ScreenHelper;->preloader:Lntx/preloading/PreloaderIfc;

    sget-object v2, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->DEFAULT_UI_MODE:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v2, v2, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-interface {v1, p0, v2, v0}, Lntx/preloading/PreloaderIfc;->drawBitmapToFB(Landroid/graphics/Bitmap;IZ)V

    return v3

    :preload_disabled_bitmap
    const/4 v0, 0x0

    return v0

.end method

.method public static drawToFramebuffer(Lde/telekom/epub/ui/drawable/EpubPageDrawable;)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 577
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->mergeBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 579
    invoke-static {p0}, Lde/telekom/epub/utils/ScreenHelper;->drawToFramebuffer(Landroid/graphics/Bitmap;)Z

    move-result v0

    .line 580
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1
    return v0
.end method

.method public static enable2Stepssuspend(Landroid/content/Context;)V
    .locals 2

    .line 624
    invoke-static {}, Lde/telekom/epub/application/EPubApplication;->getInstance()Lde/telekom/epub/application/EPubApplication;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/EPubApplication;->getCurrentActivity()Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->checkConditionsOf2ss(Landroid/app/Activity;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    new-array p0, v1, [Ljava/lang/Object;

    const-string v0, "enable2Stepssuspend() not able to start 2ss"

    .line 625
    invoke-static {v0, p0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 628
    :cond_0
    sget-boolean v0, Lde/telekom/epub/utils/ScreenHelper;->is2StepsSuspend:Z

    if-nez v0, :cond_1

    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean v0, Lde/telekom/epub/utils/ScreenHelper;->readyToSuspendBy3Min:Z

    if-eqz v0, :cond_1

    sget-boolean v0, Lde/telekom/epub/utils/ScreenHelper;->epubDialogOpened:Z

    if-nez v0, :cond_1

    .line 629
    invoke-static {p0}, Lde/telekom/epub/ui/utils/UsbUtils;->isCharging(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "enable2Stepssuspend() turnoff wifi and enable 2ss"

    .line 630
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 632
    new-instance v0, Lde/telekom/epub/utils/ScreenHelper$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/utils/ScreenHelper$3;-><init>(Landroid/content/Context;)V

    .line 647
    invoke-virtual {v0}, Lde/telekom/epub/utils/ScreenHelper$3;->start()V

    :cond_1
    return-void
.end method

.method public static enable2StepssuspendWithoutCancer(Landroid/content/Context;)V
    .locals 2

    .line 657
    sget-boolean v0, Lde/telekom/epub/utils/ScreenHelper;->is2StepsSuspend:Z

    if-nez v0, :cond_0

    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-boolean v0, Lde/telekom/epub/utils/ScreenHelper;->epubDialogOpened:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "enable2StepssuspendWithoutCancer() turnoff wifi and enable 2ss"

    .line 658
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 660
    new-instance v0, Lde/telekom/epub/utils/ScreenHelper$4;

    invoke-direct {v0, p0}, Lde/telekom/epub/utils/ScreenHelper$4;-><init>(Landroid/content/Context;)V

    .line 674
    invoke-virtual {v0}, Lde/telekom/epub/utils/ScreenHelper$4;->start()V

    :cond_0
    return-void
.end method

.method public static enableMandatoryMode(I)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 211
    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "enableMandatoryMode(%s)"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 212
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 213
    invoke-static {p0}, Lcom/ntx/api/OreoRefreshClass;->enableMandatoryMode(I)V

    goto :goto_0

    .line 215
    :cond_0
    invoke-static {p0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->view_setUpdateModeMandatory(I)V

    :goto_0
    return-void
.end method

.method public static entryPreloading()Z
    .locals 2

    .line 516
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_PRELOADING()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 519
    :cond_0
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->isPreloading()Z

    move-result v0

    if-nez v0, :cond_1

    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "entryPreloading()"

    .line 520
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 521
    sget-object v0, Lde/telekom/epub/utils/ScreenHelper;->preloader:Lntx/preloading/PreloaderIfc;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lntx/preloading/PreloaderIfc;->setPreloading(Z)V

    :cond_1
    return v1
.end method

.method public static fullRefresh(Z)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 269
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "fullRefresh(delay: %b)"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p0, :cond_0

    const-wide/16 v0, 0x3e8

    .line 275
    invoke-static {v0, v1}, Lde/telekom/epub/utils/ScreenHelper;->fullRefreshDelay(J)V

    goto :goto_0

    .line 277
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 278
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v2}, Lcom/ntx/api/OreoRefreshClass;->fullRefresh(Landroid/content/Context;Z)V

    goto :goto_0

    .line 281
    :cond_1
    :try_start_0
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->FullRefresh()I
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 283
    invoke-virtual {p0}, Ljava/lang/UnsatisfiedLinkError;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static fullRefreshDelay(J)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 296
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "fullRefresh(delay: %d ms)"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 297
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 298
    new-instance v1, Lde/telekom/epub/utils/ScreenHelper$2;

    invoke-direct {v1}, Lde/telekom/epub/utils/ScreenHelper$2;-><init>()V

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static fullRefreshPartial(Landroid/view/View;J)V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    .line 195
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "fullRefreshPartial(view: %s, delay: %d)"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_0

    .line 197
    sget-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->FULL_REFRESH:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v0, v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-static {p0, p1, p2, v0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->view_postInvalidateDelayed(Landroid/view/View;JI)V

    goto :goto_0

    .line 199
    :cond_0
    sget-object p1, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->FULL_REFRESH:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget p1, p1, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-static {p0, p1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->view_invalidate(Landroid/view/View;I)V

    :goto_0
    return-void
.end method

.method public static fullRefreshPartial(Landroid/view/View;Z)V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    .line 185
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "fullRefreshPartial(view: %s, delay: %b)"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_0

    const-wide/16 v0, 0x32

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    .line 186
    :goto_0
    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/ScreenHelper;->fullRefreshPartial(Landroid/view/View;J)V

    return-void
.end method

.method private static getDefaultUpdateMode()I
    .locals 2

    .line 97
    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelIdentifier()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Unknown device! Can\'t determine default refresh mode!"

    .line 121
    invoke-static {v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, -0x1

    return v0

    :pswitch_0
    const v0, 0x8000

    return v0

    :pswitch_1
    const/16 v0, 0x48

    return v0

    :pswitch_2
    const/16 v0, 0x47

    return v0

    :pswitch_3
    const/16 v0, 0x28

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_2
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x10
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static getFramebufferBytes()[B
    .locals 1

    .line 315
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->GetScreen()[B

    move-result-object v0

    return-object v0
.end method

.method public static getScreenRefreshReceiver(Landroid/app/Activity;)Landroid/content/BroadcastReceiver;
    .locals 1

    .line 235
    new-instance v0, Lde/telekom/epub/epd/ScreenRefreshReceiver;

    invoke-direct {v0, p0}, Lde/telekom/epub/epd/ScreenRefreshReceiver;-><init>(Landroid/app/Activity;)V

    return-object v0
.end method

.method public static is2StepsSuspend()Z
    .locals 1

    .line 615
    sget-boolean v0, Lde/telekom/epub/utils/ScreenHelper;->is2StepsSuspend:Z

    return v0
.end method

.method public static isPreloading()Z
    .locals 1

    .line 710
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_PRELOADING()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 713
    :cond_0
    sget-object v0, Lde/telekom/epub/utils/ScreenHelper;->preloader:Lntx/preloading/PreloaderIfc;

    invoke-interface {v0}, Lntx/preloading/PreloaderIfc;->isPreloading()Z

    move-result v0

    return v0
.end method

.method public static isSleeping()Z
    .locals 3

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "isSleeping()"

    .line 477
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return v0
.end method

.method public static leavePreloading()Z
    .locals 3

    .line 497
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_PRELOADING()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 500
    :cond_0
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->isPreloading()Z

    move-result v0

    if-eqz v0, :cond_1

    new-array v0, v1, [Ljava/lang/Object;

    const-string v2, "leavePreloading()"

    .line 501
    invoke-static {v2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 502
    sget-object v0, Lde/telekom/epub/utils/ScreenHelper;->preloader:Lntx/preloading/PreloaderIfc;

    invoke-interface {v0, v1}, Lntx/preloading/PreloaderIfc;->setPreloading(Z)V

    const/4 v0, 0x1

    return v0

    :cond_1
    return v1
.end method

.method public static makeBitmapFramebufferFriendly(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 1

    .line 557
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/rotation/SensorOrientationManager;->getLastUsedSystemScreenOrientation()I

    move-result v0

    invoke-static {p0, v0}, Lde/telekom/epub/utils/ScreenHelper;->makeBitmapFramebufferFriendly(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static makeBitmapFramebufferFriendly(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .locals 10

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 565
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v0

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 566
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 567
    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v5, 0x0

    invoke-direct {v1, v5, v5, v2, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v2, Landroid/graphics/Rect;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v4

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v6

    invoke-direct {v2, v5, v5, v4, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v0, p0, v1, v2, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    const/4 v4, 0x0

    .line 569
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    invoke-static {p1}, Lde/telekom/epub/application/Globals;->getFrameBufferTransformMatrix(I)Landroid/graphics/Matrix;

    move-result-object v8

    const/4 v9, 0x1

    invoke-static/range {v3 .. v9}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static postFB(I)Z
    .locals 4

    .line 529
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_PRELOADING()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x1

    new-array v2, v0, [Ljava/lang/Object;

    .line 532
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v1

    const-string v3, "postFB(mode: %d)"

    invoke-static {v3, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 533
    sget-object v2, Lde/telekom/epub/utils/ScreenHelper;->preloader:Lntx/preloading/PreloaderIfc;

    invoke-interface {v2, p0}, Lntx/preloading/PreloaderIfc;->postFB(I)I

    move-result p0

    if-nez p0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public static postFB(Lde/telekom/epub/ui/drawable/EpubPageDrawable;Lde/telekom/epub/ui/views/EpubView;I)Z
    .locals 3

    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_PRELOADING()Z

    move-result v0

    if-nez v0, :preload_disabled_postfb

    .line 538
    sget-object v0, Lde/telekom/epub/utils/ScreenHelper;->preloader:Lntx/preloading/PreloaderIfc;

    invoke-interface {v0, p2}, Lntx/preloading/PreloaderIfc;->postFB(I)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-ne v0, v2, :cond_1

    .line 540
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/EpubView;->nextDocument()V

    .line 541
    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->mergeBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 545
    sget-object p1, Lde/telekom/epub/utils/ScreenHelper;->preloader:Lntx/preloading/PreloaderIfc;

    invoke-interface {p1, p0, p2, v1}, Lntx/preloading/PreloaderIfc;->drawBitmapToFB(Landroid/graphics/Bitmap;IZ)V

    :cond_0
    const/4 p0, 0x0

    return p0

    .line 551
    :cond_1
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/EpubView;->nextDocument()V

    return v1

    :preload_disabled_postfb
    const/4 v0, 0x0

    return v0

.end method

.method public static refreshPartial(Landroid/view/View;Landroid/graphics/Rect;ZI)V
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const/4 v1, 0x1

    aput-object p1, v0, v1

    .line 162
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const-string v1, "refreshPartial(view: %s, Rect: %s, delay: %b, updateMode %s)"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p2, :cond_0

    const-wide/16 v0, 0x32

    .line 164
    invoke-static {p0, p1, v0, v1, p3}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->view_postInvalidateDelayed(Landroid/view/View;Landroid/graphics/Rect;JI)V

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    .line 166
    invoke-static {p0, p1, v0, v1, p3}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->view_postInvalidateDelayed(Landroid/view/View;Landroid/graphics/Rect;JI)V

    :goto_0
    return-void
.end method

.method public static refreshPartial(Landroid/view/View;ZI)V
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    .line 141
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "refreshPartial(view: %s, delay: %b, updateMode %s)"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_0

    const-wide/16 v0, 0x32

    .line 144
    invoke-static {p0, v0, v1, p2}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->view_postInvalidateDelayed(Landroid/view/View;JI)V

    goto :goto_0

    .line 146
    :cond_0
    invoke-static {p0, p2}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->view_invalidate(Landroid/view/View;I)V

    :goto_0
    return-void
.end method

.method public static regionalRefresh(IIII)Z
    .locals 10

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    .line 347
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v4, 0x2

    aput-object v1, v0, v4

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v4, 0x3

    aput-object v1, v0, v4

    const-string v1, "regionalRefresh(left: %d, top: %d, right: %d, bottom: %d)"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v8, 0x2

    const/4 v9, 0x1

    move v4, p0

    move v5, p1

    move v6, p2

    move v7, p3

    .line 348
    invoke-static/range {v4 .. v9}, Lde/telekom/epub/utils/ScreenHelper;->RegionalRefresh(IIIIII)I

    move-result p0

    if-ne p0, v3, :cond_0

    return v3

    :cond_0
    new-array p1, v3, [Ljava/lang/Object;

    .line 352
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, p1, v2

    const-string p0, "regionalRefresh() failed with value: %s"

    invoke-static {p0, p1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return v2
.end method

.method public static regionalRefresh(Landroid/graphics/Rect;)Z
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-string v1, "regionalRefresh(rect: %s)"

    .line 366
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 367
    iget v0, p0, Landroid/graphics/Rect;->left:I

    iget v1, p0, Landroid/graphics/Rect;->top:I

    iget v2, p0, Landroid/graphics/Rect;->right:I

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    invoke-static {v0, v1, v2, p0}, Lde/telekom/epub/utils/ScreenHelper;->regionalRefresh(IIII)Z

    move-result p0

    return p0
.end method

.method public static regionalRefresh(Landroid/view/View;)Z
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-string v1, "regionalRefresh(view: %s)"

    .line 379
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 380
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 381
    invoke-virtual {p0, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 382
    iget p0, v0, Landroid/graphics/Rect;->left:I

    iget v1, v0, Landroid/graphics/Rect;->top:I

    iget v2, v0, Landroid/graphics/Rect;->right:I

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    invoke-static {p0, v1, v2, v0}, Lde/telekom/epub/utils/ScreenHelper;->regionalRefresh(IIII)Z

    move-result p0

    return p0
.end method

.method public static setAutoShutdown(Landroid/content/ContentResolver;Z)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 727
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "setAutoShutdown(%b)"

    invoke-static {v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v0, "poweroff_timeout"

    if-eqz p1, :cond_0

    const p1, 0x112a880

    .line 729
    invoke-static {p0, v0, p1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    .line 731
    invoke-static {p0, v0, p1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    :goto_0
    return-void
.end method

.method public static setEpubDialogOpened(Z)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 607
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "setEpubDialogOpened(%b)"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 608
    sput-boolean p0, Lde/telekom/epub/utils/ScreenHelper;->epubDialogOpened:Z

    return-void
.end method

.method public static setFBColor(Landroid/graphics/Rect;II)Z
    .locals 10

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 398
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "setFBColor(rect: , rgb: %d, microsecond: %d)"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 400
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v0

    if-le v0, v3, :cond_0

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-le v0, v3, :cond_0

    .line 401
    iget v4, p0, Landroid/graphics/Rect;->left:I

    iget v5, p0, Landroid/graphics/Rect;->top:I

    iget v6, p0, Landroid/graphics/Rect;->right:I

    iget v7, p0, Landroid/graphics/Rect;->bottom:I

    move v8, p1

    move v9, p2

    invoke-static/range {v4 .. v9}, Lde/telekom/epub/utils/ScreenHelper;->SetFBColor(IIIIII)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    new-array p1, v3, [Ljava/lang/Object;

    .line 404
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, p1, v2

    const-string p0, "setFBColor failed! with error: %d"

    invoke-static {p0, p1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return v2

    :cond_1
    return v3
.end method

.method public static setFBColor(Landroid/view/View;II)Z
    .locals 1

    .line 420
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 421
    invoke-virtual {p0, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 422
    invoke-static {v0, p1, p2}, Lde/telekom/epub/utils/ScreenHelper;->setFBColor(Landroid/graphics/Rect;II)Z

    move-result p0

    return p0
.end method

.method public static setNightMode(Z)V
    .locals 4

    .line 804
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "1"

    const-string v1, "0"

    if-eqz p0, :cond_0

    move-object v2, v0

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    const-string v3, "persist.sys.nightmode"

    .line 805
    invoke-static {v3, v2}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->systemProperties_set(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    const-string v2, "/sys/class/disp/disp/waveform/night_mode"

    .line 808
    :try_start_0
    new-instance v3, Ljava/io/FileWriter;

    invoke-direct {v3, v2}, Ljava/io/FileWriter;-><init>(Ljava/lang/String;)V

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v1

    .line 809
    :goto_1
    invoke-virtual {v3, v0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    .line 810
    invoke-virtual {v3}, Ljava/io/FileWriter;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object v2, v0, v1

    const-string v1, "Could not write to %s"

    .line 812
    invoke-static {p0, v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2

    .line 815
    :cond_2
    invoke-static {p0}, Lde/telekom/epub/utils/ScreenHelper;->setNightModeEnabled(Z)I

    :goto_2
    return-void
.end method

.method private static native setNightModeEnabled(Z)I
.end method

.method public static setReadyToSuspendBy3Min(Z)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 599
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "setReadyToSuspendBy3Min(%b)"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 600
    sput-boolean p0, Lde/telekom/epub/utils/ScreenHelper;->readyToSuspendBy3Min:Z

    return-void
.end method

.method public static setSleepScreenBlankTiming(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x1

    const v1, 0x7a120

    .line 742
    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setSleepscreenBlankTiming(Landroid/content/Context;II)V

    const/4 v0, 0x2

    .line 743
    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setSleepscreenBlankTiming(Landroid/content/Context;II)V

    return-void
.end method

.method public static setUpdateMode(I)I
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 702
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "setUpdateMode(mode: %d)"

    invoke-static {v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 703
    invoke-static {p0}, Lde/telekom/epub/utils/ScreenHelper;->SetUpdateMode(I)I

    move-result p0

    return p0
.end method

.method public static startSuspend(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V
    .locals 1

    .line 781
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 782
    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->setEpubDialogOpened(Z)V

    .line 783
    invoke-static {p0}, Lde/telekom/epub/utils/ScreenHelper;->enable2Stepssuspend(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public static startSuspend(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 1

    .line 795
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_PRELOADING_READIUM()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 796
    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->setEpubDialogOpened(Z)V

    .line 797
    invoke-static {p0}, Lde/telekom/epub/utils/ScreenHelper;->enable2Stepssuspend(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public static stopSuspendLeavePreloading(Landroid/app/Activity;)V
    .locals 1

    .line 767
    invoke-static {p0}, Lde/telekom/epub/utils/ScreenHelper;->checkConditions(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 768
    invoke-static {p0}, Lde/telekom/epub/utils/ScreenHelper;->disable2Stepssuspend(Landroid/content/Context;)V

    .line 769
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    :cond_0
    return-void
.end method

.method public static stopSuspendLeavePreloading(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V
    .locals 1

    .line 774
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 775
    invoke-static {p0}, Lde/telekom/epub/utils/ScreenHelper;->disable2Stepssuspend(Landroid/content/Context;)V

    .line 776
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    :cond_0
    return-void
.end method

.method public static stopSuspendLeavePreloading(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 1

    .line 788
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_PRELOADING_READIUM()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 789
    invoke-static {p0}, Lde/telekom/epub/utils/ScreenHelper;->disable2Stepssuspend(Landroid/content/Context;)V

    .line 790
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    :cond_0
    return-void
.end method
