.class public Lde/telekom/epub/reader/touch/ReaderTouchEvent;
.super Ljava/lang/Object;
.source "ReaderTouchEvent.java"


# instance fields
.field private touchEventEndTime:J

.field private touchEventStartTime:J

.field private touchEventType:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

.field private x_action_down:F

.field private x_action_up:F

.field private y_action_down:F

.field private y_action_up:F


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getMovedDistance()D
    .locals 6

    .line 79
    iget v0, p0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->y_action_down:F

    iget v1, p0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->y_action_up:F

    sub-float/2addr v0, v1

    float-to-double v0, v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    iget v4, p0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->x_action_down:F

    iget v5, p0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->x_action_up:F

    sub-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    add-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    return-wide v0
.end method

.method public getTouchDuration()J
    .locals 4

    .line 43
    iget-wide v0, p0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->touchEventEndTime:J

    iget-wide v2, p0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->touchEventStartTime:J

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public getTouchEventEndTime()J
    .locals 2

    .line 35
    iget-wide v0, p0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->touchEventEndTime:J

    return-wide v0
.end method

.method public getTouchEventStartTime()J
    .locals 2

    .line 27
    iget-wide v0, p0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->touchEventStartTime:J

    return-wide v0
.end method

.method public getTouchEventType()Lde/telekom/epub/reader/touch/ReaderTouchEventType;
    .locals 1

    .line 19
    iget-object v0, p0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->touchEventType:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    return-object v0
.end method

.method public getX_action_down()F
    .locals 1

    .line 47
    iget v0, p0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->x_action_down:F

    return v0
.end method

.method public getX_action_up()F
    .locals 1

    .line 55
    iget v0, p0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->x_action_up:F

    return v0
.end method

.method public getY_action_down()F
    .locals 1

    .line 51
    iget v0, p0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->y_action_down:F

    return v0
.end method

.method public getY_action_up()F
    .locals 1

    .line 59
    iget v0, p0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->y_action_up:F

    return v0
.end method

.method public isHorizontalSwipe()Z
    .locals 3

    .line 83
    iget v0, p0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->y_action_down:F

    iget v1, p0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->y_action_up:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->x_action_down:F

    iget v2, p0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->x_action_up:F

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setTouchEventEndTime(J)V
    .locals 0

    .line 39
    iput-wide p1, p0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->touchEventEndTime:J

    return-void
.end method

.method public setTouchEventStartTime(J)V
    .locals 0

    .line 31
    iput-wide p1, p0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->touchEventStartTime:J

    return-void
.end method

.method public setTouchEventType(Lde/telekom/epub/reader/touch/ReaderTouchEventType;)V
    .locals 0

    .line 23
    iput-object p1, p0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->touchEventType:Lde/telekom/epub/reader/touch/ReaderTouchEventType;

    return-void
.end method

.method public setX_action_down(F)V
    .locals 0

    .line 63
    iput p1, p0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->x_action_down:F

    return-void
.end method

.method public setX_action_up(F)V
    .locals 0

    .line 67
    iput p1, p0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->x_action_up:F

    return-void
.end method

.method public setY_action_down(F)V
    .locals 0

    .line 71
    iput p1, p0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->y_action_down:F

    return-void
.end method

.method public setY_action_up(F)V
    .locals 0

    .line 75
    iput p1, p0, Lde/telekom/epub/reader/touch/ReaderTouchEvent;->y_action_up:F

    return-void
.end method
