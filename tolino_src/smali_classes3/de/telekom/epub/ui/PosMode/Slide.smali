.class public Lde/telekom/epub/ui/PosMode/Slide;
.super Ljava/lang/Object;
.source "Slide.java"

# interfaces
.implements Lde/telekom/epub/ui/PosMode/ISlide;


# instance fields
.field private shouldDie:Z

.field private slideConfig:Lde/telekom/epub/ui/PosMode/Config;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/PosMode/Config;)V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput-boolean v0, p0, Lde/telekom/epub/ui/PosMode/Slide;->shouldDie:Z

    .line 31
    iput-object p1, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/PosMode/Slide;)Lde/telekom/epub/ui/PosMode/Config;
    .locals 0

    .line 25
    iget-object p0, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/PosMode/Slide;Landroid/content/Context;F)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/PosMode/Slide;->handleCtm(Landroid/content/Context;F)V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/PosMode/Slide;Landroid/content/Context;F)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/PosMode/Slide;->handleBrightness(Landroid/content/Context;F)V

    return-void
.end method

.method private drawTextOntoBitmap(Landroid/graphics/Bitmap;Ljava/lang/String;ILandroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 4

    .line 148
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 149
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 151
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    .line 152
    iget-object v2, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v2}, Lde/telekom/epub/ui/PosMode/Config;->getText()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/PosMode/ConfigText;

    invoke-virtual {v2}, Lde/telekom/epub/ui/PosMode/ConfigText;->getColor()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 153
    iget-object v2, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v2}, Lde/telekom/epub/ui/PosMode/Config;->getText()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/PosMode/ConfigText;

    invoke-virtual {v2}, Lde/telekom/epub/ui/PosMode/ConfigText;->getSize()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 154
    iget-object v2, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v2}, Lde/telekom/epub/ui/PosMode/Config;->getText()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/PosMode/ConfigText;

    invoke-virtual {v2}, Lde/telekom/epub/ui/PosMode/ConfigText;->getTextPosX()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v2, p4}, Lde/telekom/epub/utils/MathUtils;->convertDpToPixel(FLandroid/content/Context;)F

    move-result v2

    .line 155
    iget-object v3, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v3}, Lde/telekom/epub/ui/PosMode/Config;->getText()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lde/telekom/epub/ui/PosMode/ConfigText;

    invoke-virtual {p3}, Lde/telekom/epub/ui/PosMode/ConfigText;->getTextPosY()I

    move-result p3

    int-to-float p3, p3

    invoke-static {p3, p4}, Lde/telekom/epub/utils/MathUtils;->convertDpToPixel(FLandroid/content/Context;)F

    move-result p3

    .line 157
    invoke-virtual {v0, p2, v2, p3, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-object p1
.end method

.method private endSlide(Lde/telekom/epub/ui/PosMode/ISlide$OnSlideFinishedHandler;)V
    .locals 4

    .line 131
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lde/telekom/epub/ui/PosMode/Slide$3;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/PosMode/Slide$3;-><init>(Lde/telekom/epub/ui/PosMode/Slide;Lde/telekom/epub/ui/PosMode/ISlide$OnSlideFinishedHandler;)V

    iget-object p1, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    .line 136
    invoke-virtual {p1}, Lde/telekom/epub/ui/PosMode/Config;->getScreenTime()I

    move-result p1

    int-to-long v2, p1

    .line 131
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private handleBrightness(Landroid/content/Context;F)V
    .locals 4

    .line 104
    iget-boolean v0, p0, Lde/telekom/epub/ui/PosMode/Slide;->shouldDie:Z

    if-eqz v0, :cond_0

    return-void

    .line 107
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setting light to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v1}, Lde/telekom/epub/ui/PosMode/Config;->getBrightnessStart()I

    move-result v1

    float-to-int v2, p2

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "wingandyBlight"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    invoke-static {}, Lde/telekom/epub/utils/reflection/ProxyPowerManagerFactory;->get()Lde/telekom/epub/utils/reflection/ProxyPowerManager;

    move-result-object v0

    iget-object v3, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v3}, Lde/telekom/epub/ui/PosMode/Config;->getBrightnessStart()I

    move-result v3

    add-int/2addr v3, v2

    invoke-interface {v0, v3}, Lde/telekom/epub/utils/reflection/ProxyPowerManager;->setBacklightBrightness(I)V

    .line 110
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v0}, Lde/telekom/epub/ui/PosMode/Config;->getBrightnessStart()I

    move-result v0

    iget-object v2, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v2}, Lde/telekom/epub/ui/PosMode/Config;->getBrightnessEnd()I

    move-result v2

    if-ne v0, v2, :cond_1

    return-void

    .line 114
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v0}, Lde/telekom/epub/ui/PosMode/Config;->getBrightnessEnd()I

    move-result v0

    iget-object v2, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v2}, Lde/telekom/epub/ui/PosMode/Config;->getBrightnessStart()I

    move-result v2

    sub-int/2addr v0, v2

    int-to-float v0, v0

    .line 115
    iget-object v2, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v2}, Lde/telekom/epub/ui/PosMode/Config;->getScreenTime()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x43480000    # 200.0f

    div-float/2addr v2, v3

    div-float/2addr v0, v2

    add-float/2addr p2, v0

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " start: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v2}, Lde/telekom/epub/ui/PosMode/Config;->getBrightnessStart()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " end: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v2}, Lde/telekom/epub/ui/PosMode/Config;->getBrightnessEnd()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " increment "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lde/telekom/epub/ui/PosMode/Slide$2;

    invoke-direct {v1, p0, p2, p1}, Lde/telekom/epub/ui/PosMode/Slide$2;-><init>(Lde/telekom/epub/ui/PosMode/Slide;FLandroid/content/Context;)V

    const-wide/16 p1, 0xc8

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private handleCtm(Landroid/content/Context;F)V
    .locals 4

    .line 77
    iget-boolean v0, p0, Lde/telekom/epub/ui/PosMode/Slide;->shouldDie:Z

    if-eqz v0, :cond_0

    return-void

    .line 81
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setting ctm to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v1}, Lde/telekom/epub/ui/PosMode/Config;->getLightColorStart()I

    move-result v1

    float-to-int v2, p2

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "wingandyBctm"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v0}, Lde/telekom/epub/ui/PosMode/Config;->getLightColorStart()I

    move-result v0

    add-int/2addr v0, v2

    invoke-static {p1, v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->setFrontLightTemperature(Landroid/content/Context;I)V

    .line 83
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v0}, Lde/telekom/epub/ui/PosMode/Config;->getLightColorStart()I

    move-result v0

    iget-object v2, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v2}, Lde/telekom/epub/ui/PosMode/Config;->getLightColorEnd()I

    move-result v2

    if-ne v0, v2, :cond_1

    return-void

    .line 87
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v0}, Lde/telekom/epub/ui/PosMode/Config;->getLightColorEnd()I

    move-result v0

    iget-object v2, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v2}, Lde/telekom/epub/ui/PosMode/Config;->getLightColorStart()I

    move-result v2

    sub-int/2addr v0, v2

    int-to-float v0, v0

    .line 88
    iget-object v2, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v2}, Lde/telekom/epub/ui/PosMode/Config;->getScreenTime()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x43480000    # 200.0f

    div-float/2addr v2, v3

    div-float/2addr v0, v2

    add-float/2addr p2, v0

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " start: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v2}, Lde/telekom/epub/ui/PosMode/Config;->getLightColorStart()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " end: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v2}, Lde/telekom/epub/ui/PosMode/Config;->getLightColorEnd()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " increment "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lde/telekom/epub/ui/PosMode/Slide$1;

    invoke-direct {v1, p0, p2, p1}, Lde/telekom/epub/ui/PosMode/Slide$1;-><init>(Lde/telekom/epub/ui/PosMode/Slide;FLandroid/content/Context;)V

    const-wide/16 p1, 0xc8

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private handleRefresh()V
    .locals 1

    .line 71
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v0}, Lde/telekom/epub/ui/PosMode/Config;->isRefresh()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 72
    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->fullRefresh(Z)V

    :cond_0
    return-void
.end method

.method private handleTextArrival(Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;Landroid/graphics/Bitmap;I)V
    .locals 2

    .line 162
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lde/telekom/epub/ui/PosMode/Slide$4;

    invoke-direct {v1, p0, p1, p2}, Lde/telekom/epub/ui/PosMode/Slide$4;-><init>(Lde/telekom/epub/ui/PosMode/Slide;Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;Landroid/graphics/Bitmap;)V

    iget-object p1, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    .line 167
    invoke-virtual {p1}, Lde/telekom/epub/ui/PosMode/Config;->getText()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/PosMode/ConfigText;

    invoke-virtual {p1}, Lde/telekom/epub/ui/PosMode/ConfigText;->getTextAriveTime()I

    move-result p1

    int-to-long p1, p1

    .line 162
    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private handleTextDisappearing(Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;Landroid/graphics/Bitmap;I)V
    .locals 2

    .line 171
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lde/telekom/epub/ui/PosMode/Slide$5;

    invoke-direct {v1, p0, p1, p2}, Lde/telekom/epub/ui/PosMode/Slide$5;-><init>(Lde/telekom/epub/ui/PosMode/Slide;Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;Landroid/graphics/Bitmap;)V

    iget-object p1, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    .line 176
    invoke-virtual {p1}, Lde/telekom/epub/ui/PosMode/Config;->getText()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/PosMode/ConfigText;

    invoke-virtual {p1}, Lde/telekom/epub/ui/PosMode/ConfigText;->getTextLeaveTime()I

    move-result p1

    int-to-long p1, p1

    .line 171
    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private loadMainImage()Landroid/graphics/Bitmap;
    .locals 2

    .line 140
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lde/telekom/epub/application/SDCardHelper;->getPathSdcardRoot()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "posdemo"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v1}, Lde/telekom/epub/ui/PosMode/Config;->getPicturePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method private loadTextToShow(I)Ljava/lang/String;
    .locals 1

    .line 144
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v0}, Lde/telekom/epub/ui/PosMode/Config;->getText()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/PosMode/ConfigText;

    invoke-virtual {p1}, Lde/telekom/epub/ui/PosMode/ConfigText;->getText()Ljava/util/Map;

    move-result-object p1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method private shouldShowSlide()Z
    .locals 2

    .line 180
    iget-object v0, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v0}, Lde/telekom/epub/ui/PosMode/Config;->getDevices()Ljava/util/List;

    move-result-object v0

    invoke-static {}, Lde/telekom/epub/application/Globals;->getModelName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private showPicture(Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;)Landroid/graphics/Bitmap;
    .locals 1

    .line 55
    invoke-direct {p0}, Lde/telekom/epub/ui/PosMode/Slide;->loadMainImage()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 56
    invoke-interface {p1, v0}, Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;->onNewSlideShowFrame(Landroid/graphics/Bitmap;)V

    return-object v0
.end method

.method private showText(Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;Landroid/graphics/Bitmap;Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    .line 61
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/PosMode/Slide;->slideConfig:Lde/telekom/epub/ui/PosMode/Config;

    invoke-virtual {v1}, Lde/telekom/epub/ui/PosMode/Config;->getText()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 62
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/PosMode/Slide;->loadTextToShow(I)Ljava/lang/String;

    move-result-object v1

    .line 63
    invoke-direct {p0, p2, v1, v0, p3}, Lde/telekom/epub/ui/PosMode/Slide;->drawTextOntoBitmap(Landroid/graphics/Bitmap;Ljava/lang/String;ILandroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 64
    invoke-direct {p0, p1, v1, v0}, Lde/telekom/epub/ui/PosMode/Slide;->handleTextArrival(Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;Landroid/graphics/Bitmap;I)V

    .line 65
    invoke-direct {p0, p1, p2, v0}, Lde/telekom/epub/ui/PosMode/Slide;->handleTextDisappearing(Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;Landroid/graphics/Bitmap;I)V

    add-int/lit8 v0, v0, 0x1

    move-object p2, v1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public kill()V
    .locals 1

    const/4 v0, 0x1

    .line 51
    iput-boolean v0, p0, Lde/telekom/epub/ui/PosMode/Slide;->shouldDie:Z

    return-void
.end method

.method public show(Landroid/content/Context;Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;Lde/telekom/epub/ui/PosMode/ISlide$OnSlideFinishedHandler;)V
    .locals 1

    const/4 v0, 0x0

    .line 36
    iput-boolean v0, p0, Lde/telekom/epub/ui/PosMode/Slide;->shouldDie:Z

    .line 37
    invoke-direct {p0}, Lde/telekom/epub/ui/PosMode/Slide;->shouldShowSlide()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 38
    invoke-direct {p0}, Lde/telekom/epub/ui/PosMode/Slide;->handleRefresh()V

    .line 39
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/PosMode/Slide;->showPicture(Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 40
    invoke-direct {p0, p2, v0, p1}, Lde/telekom/epub/ui/PosMode/Slide;->showText(Lde/telekom/epub/ui/PosMode/ISlideShow$SlideShowViewHandler;Landroid/graphics/Bitmap;Landroid/content/Context;)V

    const/4 p2, 0x0

    .line 41
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/PosMode/Slide;->handleCtm(Landroid/content/Context;F)V

    .line 42
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/PosMode/Slide;->handleBrightness(Landroid/content/Context;F)V

    .line 43
    invoke-direct {p0, p3}, Lde/telekom/epub/ui/PosMode/Slide;->endSlide(Lde/telekom/epub/ui/PosMode/ISlide$OnSlideFinishedHandler;)V

    goto :goto_0

    .line 45
    :cond_0
    invoke-interface {p3}, Lde/telekom/epub/ui/PosMode/ISlide$OnSlideFinishedHandler;->onSlideFinished()V

    :goto_0
    return-void
.end method
