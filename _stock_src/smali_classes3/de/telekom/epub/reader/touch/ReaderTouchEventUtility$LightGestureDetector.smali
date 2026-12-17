.class public Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;
.super Ljava/lang/Object;
.source "ReaderTouchEventUtility.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LightGestureDetector"
.end annotation


# instance fields
.field private final LONG_PRESS_DURATION_FOR_LIGHT_DIALOG:I

.field private lightHandler:Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureHandler;

.field private startPointOfLightGesture:Z

.field private timeOfLightGestureStart:J


# direct methods
.method public constructor <init>(Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureHandler;)V
    .locals 2

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x190

    .line 94
    iput v0, p0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;->LONG_PRESS_DURATION_FOR_LIGHT_DIALOG:I

    const/4 v0, 0x0

    .line 96
    iput-boolean v0, p0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;->startPointOfLightGesture:Z

    const-wide/16 v0, 0x0

    .line 97
    iput-wide v0, p0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;->timeOfLightGestureStart:J

    .line 100
    iput-object p1, p0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;->lightHandler:Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureHandler;

    return-void
.end method

.method static synthetic access$002(Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureHandler;)Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureHandler;
    .locals 0

    .line 92
    iput-object p1, p0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;->lightHandler:Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureHandler;

    return-object p1
.end method


# virtual methods
.method public processMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 11

    .line 104
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const-wide v1, 0x3fe570a3d70a3d71L    # 0.67

    const-wide v3, 0x3fd5c28f5c28f5c3L    # 0.34

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v0, :cond_4

    if-eq v0, v6, :cond_1

    const/4 v7, 0x2

    if-eq v0, v7, :cond_0

    goto/16 :goto_1

    .line 114
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;->startPointOfLightGesture:Z

    if-eqz v0, :cond_5

    .line 115
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-double v7, v0

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v0

    int-to-double v9, v0

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v9, v9, v3

    cmpl-double v0, v7, v9

    if-lez v0, :cond_5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-double v3, p1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result p1

    int-to-double v7, p1

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v1

    cmpg-double p1, v3, v7

    if-gez p1, :cond_5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;->timeOfLightGestureStart:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x190

    cmp-long p1, v0, v2

    if-lez p1, :cond_5

    .line 116
    iget-object p1, p0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;->lightHandler:Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureHandler;

    invoke-interface {p1}, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureHandler;->showLightSettings()V

    .line 117
    iput-boolean v5, p0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;->startPointOfLightGesture:Z

    return v6

    .line 124
    :cond_1
    iget-boolean v0, p0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;->startPointOfLightGesture:Z

    if-eqz v0, :cond_5

    .line 125
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v7

    div-int/lit8 v7, v7, 0xa

    int-to-float v7, v7

    cmpl-float v0, v0, v7

    if-lez v0, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-double v7, v0

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v0

    int-to-double v9, v0

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v9, v9, v3

    cmpl-double v0, v7, v9

    if-lez v0, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-double v7, v0

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v0

    int-to-double v9, v0

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v9, v9, v1

    cmpg-double v0, v7, v9

    if-gez v0, :cond_2

    .line 126
    iget-object p1, p0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;->lightHandler:Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureHandler;

    invoke-interface {p1}, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureHandler;->showLightSettings()V

    goto :goto_0

    .line 127
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v7

    div-int/lit8 v7, v7, 0x14

    int-to-float v7, v7

    cmpg-float v0, v0, v7

    if-gez v0, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-double v7, v0

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v0

    int-to-double v9, v0

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v9, v9, v3

    cmpl-double v0, v7, v9

    if-lez v0, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-double v3, p1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result p1

    int-to-double v7, p1

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v1

    cmpg-double p1, v3, v7

    if-gez p1, :cond_3

    .line 128
    iget-object p1, p0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;->lightHandler:Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureHandler;

    invoke-interface {p1}, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureHandler;->toggleLight()V

    .line 130
    :cond_3
    :goto_0
    iput-boolean v5, p0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;->startPointOfLightGesture:Z

    return v6

    .line 106
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v7

    div-int/lit8 v7, v7, 0x14

    int-to-float v7, v7

    cmpg-float v0, v0, v7

    if-gez v0, :cond_5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-double v7, v0

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v0

    int-to-double v9, v0

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v9, v9, v3

    cmpl-double v0, v7, v9

    if-lez v0, :cond_5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-double v3, p1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result p1

    int-to-double v7, p1

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v1

    cmpg-double p1, v3, v7

    if-gez p1, :cond_5

    .line 107
    iput-boolean v6, p0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;->startPointOfLightGesture:Z

    .line 108
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;->timeOfLightGestureStart:J

    :cond_5
    :goto_1
    return v5
.end method
