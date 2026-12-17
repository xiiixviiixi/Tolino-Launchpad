.class public Lde/telekom/epub/ui/activities/SlideshowActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "SlideshowActivity.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field static filesToShow:[Ljava/io/File;


# instance fields
.field flag:I

.field handler:Landroid/os/Handler;

.field imageView:Lde/telekom/epub/ui/views/POSImageView;

.field originalBrightness:I

.field originalFrontLightState:Z

.field posMode:Lde/telekom/epub/ui/PosMode/DemoMode;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 39
    const-class v0, Lde/telekom/epub/ui/activities/SlideshowActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/SlideshowActivity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    return-void
.end method

.method public static areThereSlidesToShow()Z
    .locals 2

    .line 135
    sget-object v0, Lde/telekom/epub/application/SDCardHelper;->FILE_SLIDESHOWDIR:Ljava/io/File;

    new-instance v1, Lde/telekom/epub/ui/activities/SlideshowActivity$4;

    invoke-direct {v1}, Lde/telekom/epub/ui/activities/SlideshowActivity$4;-><init>()V

    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/SlideshowActivity;->filesToShow:[Ljava/io/File;

    if-eqz v0, :cond_0

    .line 142
    array-length v0, v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f080623

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 54
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 58
    invoke-static {}, Lde/telekom/epub/utils/WakeLockManager;->getInstance()Lde/telekom/epub/utils/WakeLockManager;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/ui/activities/SlideshowActivity;->LOG_TAG:Ljava/lang/String;

    const/16 v1, 0x1a

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/utils/WakeLockManager;->acquireWakelock(Ljava/lang/String;I)V

    const p1, 0x7f0b0137

    .line 60
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/SlideshowActivity;->setContentView(I)V

    const p1, 0x7f080008

    .line 61
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/SlideshowActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/views/POSImageView;

    iput-object p1, p0, Lde/telekom/epub/ui/activities/SlideshowActivity;->imageView:Lde/telekom/epub/ui/views/POSImageView;

    const/4 v0, 0x0

    .line 62
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/POSImageView;->setRefreshEnabled(Z)V

    .line 64
    new-instance p1, Lde/telekom/epub/ui/PosMode/DemoMode;

    new-instance v0, Lde/telekom/epub/ui/activities/SlideshowActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/SlideshowActivity$1;-><init>(Lde/telekom/epub/ui/activities/SlideshowActivity;)V

    invoke-direct {p1, p0, v0}, Lde/telekom/epub/ui/PosMode/DemoMode;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/PosMode/DemoMode$DemoModeErrorListener;)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/SlideshowActivity;->posMode:Lde/telekom/epub/ui/PosMode/DemoMode;

    .line 78
    new-instance v0, Lde/telekom/epub/ui/activities/SlideshowActivity$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/SlideshowActivity$2;-><init>(Lde/telekom/epub/ui/activities/SlideshowActivity;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/PosMode/DemoMode;->start(Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;)V

    .line 87
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SlideshowActivity;->imageView:Lde/telekom/epub/ui/views/POSImageView;

    new-instance v0, Lde/telekom/epub/ui/activities/SlideshowActivity$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/SlideshowActivity$3;-><init>(Lde/telekom/epub/ui/activities/SlideshowActivity;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/POSImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 102
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SlideshowActivity;->posMode:Lde/telekom/epub/ui/PosMode/DemoMode;

    invoke-virtual {v0}, Lde/telekom/epub/ui/PosMode/DemoMode;->pause()V

    .line 103
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/SlideshowActivity;->originalFrontLightState:Z

    invoke-static {p0, v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->setFrontLightEnabled(Landroid/content/Context;Z)V

    .line 104
    iget v0, p0, Lde/telekom/epub/ui/activities/SlideshowActivity;->originalBrightness:I

    invoke-static {p0, v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->setFrontLightBrightness(Landroid/content/Context;I)V

    .line 105
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onPause()V

    .line 106
    invoke-static {}, Lde/telekom/epub/utils/WakeLockManager;->getInstance()Lde/telekom/epub/utils/WakeLockManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/WakeLockManager;->releaseWakelock()V

    .line 107
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/SlideshowActivity;->finish()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 112
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onResume()V

    .line 113
    invoke-static {p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->isFrontLightEnabled(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/SlideshowActivity;->originalFrontLightState:Z

    .line 114
    invoke-static {p0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->getCurrentBrightness(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/activities/SlideshowActivity;->originalBrightness:I

    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 0

    return-void
.end method
