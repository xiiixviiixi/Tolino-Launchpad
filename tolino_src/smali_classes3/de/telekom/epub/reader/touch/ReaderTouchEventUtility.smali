.class public Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;
.super Ljava/lang/Object;
.source "ReaderTouchEventUtility.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureHandler;,
        Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;
    }
.end annotation


# static fields
.field private static final LONG_PRESS_MIN_DURATION:J = 0x7d0L

.field private static final MIDDLE_TOUCH_AREA_START:I

.field private static final RIGHT_TOUCH_AREA_START:I

.field private static final TAP_PRECISION_OFFSET:I

.field private static lightGestureDetector:Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 19
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v0

    int-to-double v0, v0

    const-wide v2, 0x3fb999999999999aL    # 0.1

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    double-to-int v0, v0

    sput v0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->TAP_PRECISION_OFFSET:I

    .line 21
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v0

    int-to-double v0, v0

    const-wide v2, 0x3fd51eb851eb851fL    # 0.33

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    double-to-int v0, v0

    sput v0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->MIDDLE_TOUCH_AREA_START:I

    .line 22
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v0

    int-to-double v0, v0

    const-wide v2, 0x3fe51eb851eb851fL    # 0.66

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    double-to-int v0, v0

    sput v0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->RIGHT_TOUCH_AREA_START:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static calculateReaderTouchEventType(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Lde/telekom/epub/reader/touch/ReaderTouchEventType;
    .locals 2

    .line 42
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPresLeftHandMode()Z

    move-result v0

    .line 43
    invoke-static {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->isNextPageEvent(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz v0, :cond_0

    .line 44
    sget-object p0, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->PREVIOUS_PAGE:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    goto :goto_0

    :cond_0
    sget-object p0, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->NEXT_PAGE:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    :goto_0
    return-object p0

    .line 46
    :cond_1
    invoke-static {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->isPreviousPageEvent(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Z

    move-result v1

    if-eqz v1, :cond_3

    if-eqz v0, :cond_2

    .line 47
    sget-object p0, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->NEXT_PAGE:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    goto :goto_1

    :cond_2
    sget-object p0, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->PREVIOUS_PAGE:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    :goto_1
    return-object p0

    .line 49
    :cond_3
    invoke-static {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->isSwipeForwardEvent(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 50
    sget-object p0, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->NEXT_PAGE:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    return-object p0

    .line 52
    :cond_4
    invoke-static {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->isSwipeBackwardEvent(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 53
    sget-object p0, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->PREVIOUS_PAGE:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    return-object p0

    .line 55
    :cond_5
    invoke-static {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->isShowMenuEvent(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 56
    sget-object p0, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->SHOW_MENU:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    return-object p0

    .line 58
    :cond_6
    invoke-static {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->isLongPress(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Z

    move-result p0

    if-eqz p0, :cond_7

    .line 59
    sget-object p0, Lde/telekom/epub/reader/touch/ReaderTouchEventType;->LONG_PRESS:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    return-object p0

    :cond_7
    const/4 p0, 0x0

    return-object p0
.end method

.method public static detectLightGesture(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 151
    sget-object v0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->lightGestureDetector:Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 154
    :cond_0
    invoke-virtual {v0, p0}, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;->processMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static disableDetector()V
    .locals 2

    .line 144
    sget-object v0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->lightGestureDetector:Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 145
    invoke-static {v0, v1}, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;->access$002(Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureHandler;)Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureHandler;

    .line 147
    :cond_0
    sput-object v1, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->lightGestureDetector:Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;

    return-void
.end method

.method public static enableLightGestureDetection(Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureHandler;)V
    .locals 1

    .line 140
    new-instance v0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;-><init>(Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureHandler;)V

    sput-object v0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->lightGestureDetector:Lde/telekom/epub/reader/touch/ReaderTouchEventUtility$LightGestureDetector;

    return-void
.end method

.method private static isLongPress(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Z
    .locals 5

    .line 85
    invoke-virtual {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getMovedDistance()D

    move-result-wide v0

    sget v2, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->TAP_PRECISION_OFFSET:I

    int-to-double v2, v2

    cmpg-double v4, v0, v2

    if-gez v4, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getTouchDuration()J

    move-result-wide v0

    const-wide/16 v2, 0x7d0

    cmp-long p0, v0, v2

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isNextPageEvent(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Z
    .locals 1

    .line 65
    invoke-static {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->isTap(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getX_action_up()F

    move-result p0

    sget v0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->RIGHT_TOUCH_AREA_START:I

    int-to-float v0, v0

    cmpl-float p0, p0, v0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isPreviousPageEvent(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Z
    .locals 1

    .line 69
    invoke-static {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->isTap(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getX_action_up()F

    move-result p0

    sget v0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->MIDDLE_TOUCH_AREA_START:I

    int-to-float v0, v0

    cmpg-float p0, p0, v0

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isShowMenuEvent(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Z
    .locals 2

    .line 81
    invoke-static {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->isTap(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->MIDDLE_TOUCH_AREA_START:I

    int-to-float v0, v0

    invoke-virtual {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getX_action_up()F

    move-result v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getX_action_up()F

    move-result p0

    sget v0, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->RIGHT_TOUCH_AREA_START:I

    int-to-float v0, v0

    cmpg-float p0, p0, v0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isSwipeBackwardEvent(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Z
    .locals 5

    .line 77
    invoke-virtual {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->isHorizontalSwipe()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getMovedDistance()D

    move-result-wide v0

    sget v2, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->TAP_PRECISION_OFFSET:I

    int-to-double v2, v2

    cmpl-double v4, v0, v2

    if-lez v4, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getX_action_up()F

    move-result v0

    invoke-virtual {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getX_action_down()F

    move-result p0

    cmpl-float p0, v0, p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isSwipeForwardEvent(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Z
    .locals 5

    .line 73
    invoke-virtual {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->isHorizontalSwipe()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getMovedDistance()D

    move-result-wide v0

    sget v2, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->TAP_PRECISION_OFFSET:I

    int-to-double v2, v2

    cmpl-double v4, v0, v2

    if-lez v4, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getX_action_up()F

    move-result v0

    invoke-virtual {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getX_action_down()F

    move-result p0

    cmpg-float p0, v0, p0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isTap(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Z
    .locals 5

    .line 89
    invoke-virtual {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getMovedDistance()D

    move-result-wide v0

    sget v2, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->TAP_PRECISION_OFFSET:I

    int-to-double v2, v2

    cmpg-double v4, v0, v2

    if-gez v4, :cond_0

    invoke-virtual {p0}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->getTouchDuration()J

    move-result-wide v0

    const-wide/16 v2, 0x7d0

    cmp-long p0, v0, v2

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static processMotionEvent(Landroid/view/MotionEvent;FF)Lde/telekom/epub/reader/touch/ReaderTouchEvent;
    .locals 3

    .line 27
    new-instance v0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;

    invoke-direct {v0}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;-><init>()V

    .line 29
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->setTouchEventStartTime(J)V

    .line 30
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->setTouchEventEndTime(J)V

    .line 31
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->setX_action_up(F)V

    .line 32
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getY()F

    move-result p0

    invoke-virtual {v0, p0}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->setY_action_up(F)V

    .line 33
    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->setX_action_down(F)V

    .line 34
    invoke-virtual {v0, p2}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->setY_action_down(F)V

    .line 36
    invoke-static {v0}, Lde/telekom/epub/reader/touch/ReaderTouchEventUtility;->calculateReaderTouchEventType(Lde/telekom/epub/reader/touch/ReaderTouchEvent;)Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    move-result-object p0

    invoke-virtual {v0, p0}, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->setTouchEventType(Lde/telekom/epub/reader/touch/ReaderTouchEventType;)V

    return-object v0
.end method
