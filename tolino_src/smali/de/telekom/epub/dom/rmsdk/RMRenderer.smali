.class public Lde/telekom/epub/dom/rmsdk/RMRenderer;
.super Ljava/lang/Object;
.source "RMRenderer.java"

# interfaces
.implements Lde/telekom/epub/dom/interfaces/Renderer;


# static fields
.field public static final HF_EVENT:I = 0x1

.field public static final HF_FORCE:I = 0x100

.field public static final HF_SELECT:I = 0x10


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addHighlight(Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)I
    .locals 6

    if-eqz p2, :cond_1

    if-eqz p3, :cond_1

    .line 48
    instance-of v0, p2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v0, :cond_0

    instance-of v0, p3, Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v0, :cond_0

    .line 51
    check-cast p2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 52
    check-cast p3, Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 54
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {p1}, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->getType()I

    move-result v1

    invoke-virtual {p2}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide v2

    invoke-virtual {p3}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide v4

    invoke-virtual/range {v0 .. v5}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->addHighlight(IJJ)I

    move-result p1

    return p1

    .line 49
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "locations must be of RMLocation type"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 46
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "locations can not be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public changeHighlight(ILde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Ljava/lang/String;)I
    .locals 8

    .line 63
    instance-of v0, p2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v0, :cond_0

    instance-of v0, p3, Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v0, :cond_0

    .line 64
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v1

    check-cast p2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    invoke-virtual {p2}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide v3

    check-cast p3, Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 65
    invoke-virtual {p3}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide v5

    move v2, p1

    move-object v7, p4

    .line 64
    invoke-virtual/range {v1 .. v7}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->changeHighlight(IJJLjava/lang/String;)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public freeBitmap(Ljava/nio/ByteBuffer;)V
    .locals 1

    .line 76
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->freeBitmap(Ljava/nio/ByteBuffer;)V

    return-void
.end method

.method public getBboxOfLocations(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;ZLandroid/graphics/RectF;)Z
    .locals 8

    .line 85
    instance-of v0, p1, Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v0, :cond_0

    instance-of v0, p2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v0, :cond_0

    .line 86
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v1

    check-cast p1, Lde/telekom/epub/dom/rmsdk/RMLocation;

    invoke-virtual {p1}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide v2

    check-cast p2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 87
    invoke-virtual {p2}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide v4

    move v6, p3

    move-object v7, p4

    .line 86
    invoke-virtual/range {v1 .. v7}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getBboxOfLocations(JJZLandroid/graphics/RectF;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getCoordinatesOfLocations(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;ZLandroid/graphics/RectF;)Z
    .locals 7

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 98
    instance-of v0, p1, Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v0, :cond_1

    instance-of v0, p2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-nez v0, :cond_0

    goto :goto_0

    .line 103
    :cond_0
    check-cast p1, Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 104
    check-cast p2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 105
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {p1}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide v1

    .line 106
    invoke-virtual {p2}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide v3

    move v5, p3

    move-object v6, p4

    .line 105
    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getCoordinatesOfLocations(JJZLandroid/graphics/RectF;)Z

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public getCurrentLocation()Lde/telekom/epub/dom/interfaces/Location;
    .locals 4

    .line 115
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getCurrentLocation()J

    move-result-wide v0

    .line 116
    new-instance v2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    new-instance v3, Lde/telekom/epub/dom/rmsdk/NativePointer;

    invoke-direct {v3, v0, v1}, Lde/telekom/epub/dom/rmsdk/NativePointer;-><init>(J)V

    invoke-direct {v2, v3}, Lde/telekom/epub/dom/rmsdk/RMLocation;-><init>(Lde/telekom/epub/dom/rmsdk/NativePointer;)V

    return-object v2
.end method

.method public getMiddleOfLocations(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;ZLandroid/graphics/PointF;)Z
    .locals 7

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 125
    instance-of v0, p1, Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v0, :cond_1

    instance-of v0, p2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-nez v0, :cond_0

    goto :goto_0

    .line 130
    :cond_0
    check-cast p1, Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 131
    check-cast p2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 132
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {p1}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide v1

    invoke-virtual {p2}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide v3

    move v5, p3

    move-object v6, p4

    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getMiddleOfLocations(JJZLandroid/graphics/PointF;)Z

    move-result p1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public getRangeInfo(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Lde/telekom/epub/dom/interfaces/RangeInfo;
    .locals 3

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 142
    instance-of v0, p1, Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v0, :cond_1

    instance-of v0, p2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-nez v0, :cond_0

    goto :goto_0

    .line 146
    :cond_0
    check-cast p1, Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 147
    check-cast p2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 149
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {p1}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide v1

    .line 150
    invoke-virtual {p2}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide p1

    .line 149
    invoke-virtual {v0, v1, v2, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getRangeInfo(JJ)J

    move-result-wide p1

    .line 151
    new-instance v0, Lde/telekom/epub/dom/rmsdk/RMRangeInfo;

    invoke-direct {v0, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMRangeInfo;-><init>(J)V

    return-object v0

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getScreenBeginning()Lde/telekom/epub/dom/interfaces/Location;
    .locals 5

    .line 160
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getScreenBeginning()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 164
    :cond_0
    new-instance v2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    new-instance v3, Lde/telekom/epub/dom/rmsdk/NativePointer;

    invoke-direct {v3, v0, v1}, Lde/telekom/epub/dom/rmsdk/NativePointer;-><init>(J)V

    invoke-direct {v2, v3}, Lde/telekom/epub/dom/rmsdk/RMLocation;-><init>(Lde/telekom/epub/dom/rmsdk/NativePointer;)V

    return-object v2
.end method

.method public getScreenEnd()Lde/telekom/epub/dom/interfaces/Location;
    .locals 5

    .line 173
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getScreenEnd()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 177
    :cond_0
    new-instance v2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    new-instance v3, Lde/telekom/epub/dom/rmsdk/NativePointer;

    invoke-direct {v3, v0, v1}, Lde/telekom/epub/dom/rmsdk/NativePointer;-><init>(J)V

    invoke-direct {v2, v3}, Lde/telekom/epub/dom/rmsdk/RMLocation;-><init>(Lde/telekom/epub/dom/rmsdk/NativePointer;)V

    return-object v2
.end method

.method public handleTap(II)Z
    .locals 1

    .line 186
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->handleClick(II)Z

    move-result p1

    return p1
.end method

.method public hitTest(DD)Lde/telekom/epub/dom/interfaces/Location;
    .locals 6

    .line 196
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    const/4 v5, 0x6

    move-wide v1, p1

    move-wide v3, p3

    invoke-virtual/range {v0 .. v5}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->hitTest(DDI)J

    move-result-wide p1

    const-wide/16 p3, -0x1

    cmp-long v0, p1, p3

    if-eqz v0, :cond_1

    const-wide/16 p3, 0x0

    cmp-long v0, p1, p3

    if-nez v0, :cond_0

    goto :goto_0

    .line 200
    :cond_0
    new-instance p3, Lde/telekom/epub/dom/rmsdk/RMLocation;

    new-instance p4, Lde/telekom/epub/dom/rmsdk/NativePointer;

    invoke-direct {p4, p1, p2}, Lde/telekom/epub/dom/rmsdk/NativePointer;-><init>(J)V

    invoke-direct {p3, p4}, Lde/telekom/epub/dom/rmsdk/RMLocation;-><init>(Lde/telekom/epub/dom/rmsdk/NativePointer;)V

    return-object p3

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public hitTest(DDI)Lde/telekom/epub/dom/interfaces/Location;
    .locals 6

    .line 208
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    move-wide v1, p1

    move-wide v3, p3

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->hitTest(DDI)J

    move-result-wide p1

    const-wide/16 p3, -0x1

    cmp-long p5, p1, p3

    if-eqz p5, :cond_1

    const-wide/16 p3, 0x0

    cmp-long p5, p1, p3

    if-nez p5, :cond_0

    goto :goto_0

    .line 212
    :cond_0
    new-instance p3, Lde/telekom/epub/dom/rmsdk/RMLocation;

    new-instance p4, Lde/telekom/epub/dom/rmsdk/NativePointer;

    invoke-direct {p4, p1, p2}, Lde/telekom/epub/dom/rmsdk/NativePointer;-><init>(J)V

    invoke-direct {p3, p4}, Lde/telekom/epub/dom/rmsdk/RMLocation;-><init>(Lde/telekom/epub/dom/rmsdk/NativePointer;)V

    return-object p3

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public isAtBeginning()Z
    .locals 1

    .line 221
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->isAtBeginning()Z

    move-result v0

    return v0
.end method

.method public isAtEnd()Z
    .locals 1

    .line 230
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->isAtEnd()Z

    move-result v0

    return v0
.end method

.method public removeHighlight(Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;I)V
    .locals 1

    .line 239
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {p1}, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->getType()I

    move-result p1

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->removeHighlight(II)V

    return-void
.end method

.method public render(DIIIIIZ)[I
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 249
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    move-wide v1, p1

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-virtual/range {v0 .. v8}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->renderPage(DIIIIIZ)[I

    move-result-object v0

    return-object v0
.end method

.method public render(IIIIIZ)[I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 259
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->render(IIIIIZ)[I

    move-result-object p1

    return-object p1
.end method

.method public render(Lde/telekom/epub/dom/Tile;)[I
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 279
    invoke-virtual {p1}, Lde/telekom/epub/dom/Tile;->getPage()D

    move-result-wide v1

    invoke-virtual {p1}, Lde/telekom/epub/dom/Tile;->getZoom()I

    move-result v3

    invoke-virtual {p1}, Lde/telekom/epub/dom/Tile;->getX()I

    move-result v4

    invoke-virtual {p1}, Lde/telekom/epub/dom/Tile;->getY()I

    move-result v5

    invoke-virtual {p1}, Lde/telekom/epub/dom/Tile;->getWidth()I

    move-result v6

    invoke-virtual {p1}, Lde/telekom/epub/dom/Tile;->getHeight()I

    move-result v7

    .line 280
    invoke-virtual {p1}, Lde/telekom/epub/dom/Tile;->isGrayScale()Z

    move-result v8

    move-object v0, p0

    .line 279
    invoke-virtual/range {v0 .. v8}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->render(DIIIIIZ)[I

    move-result-object p1

    return-object p1
.end method

.method public renderDirectly(Ljava/nio/ByteBuffer;IIIIIZ)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 290
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->renderDirectly(Ljava/nio/ByteBuffer;IIIIIZ)V

    return-void
.end method

.method public renderTarget([IIIIIIZ)[I
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 268
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    const-class v0, Lde/telekom/epub/dom/rmsdk/RMRenderer;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "renderTarget(,"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v2, p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v6, p3

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v7, p4

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v8, p5

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v9, p6

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v10, p7

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    move v2, p2

    move v6, p3

    move v7, p4

    move/from16 v8, p5

    move/from16 v9, p6

    move/from16 v10, p7

    .line 269
    :goto_0
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v3

    move-object v4, p1

    move v5, p2

    move v6, p3

    move v7, p4

    move/from16 v8, p5

    move/from16 v9, p6

    move/from16 v10, p7

    invoke-virtual/range {v3 .. v10}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->renderTarget([IIIIIIZ)[I

    move-result-object v0

    return-object v0
.end method

.method public resetZoom()V
    .locals 1

    .line 299
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->resetZoom()V

    return-void
.end method

.method public setDefaultFont()V
    .locals 1

    .line 308
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setDefaultFont()V

    return-void
.end method

.method public setFontsize(D)V
    .locals 1

    .line 317
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setFontsizeScaled(D)V

    return-void
.end method

.method public setHighlightColor(Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;ILjava/lang/String;)V
    .locals 1

    .line 326
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {p1}, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->getType()I

    move-result p1

    invoke-virtual {v0, p1, p2, p3}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setHighlightColor(IILjava/lang/String;)V

    return-void
.end method

.method public setMargins(DDDD)V
    .locals 9

    .line 335
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    move-wide v1, p1

    move-wide v3, p3

    move-wide v5, p5

    move-wide/from16 v7, p7

    invoke-virtual/range {v0 .. v8}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setMargins(DDDD)V

    return-void
.end method

.method public setParams(DDZDDDDDZ)V
    .locals 17

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    move/from16 v5, p5

    move-wide/from16 v6, p6

    move-wide/from16 v8, p8

    move-wide/from16 v10, p10

    move-wide/from16 v12, p12

    move-wide/from16 v14, p14

    move/from16 v16, p16

    .line 345
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual/range {v0 .. v16}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setParamsScaled(DDZDDDDDZ)V

    return-void
.end method

.method public setSelectionColor(Ljava/lang/String;)V
    .locals 1

    .line 356
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setSelectionColor(Ljava/lang/String;)V

    return-void
.end method

.method public setViewport(DDZ)V
    .locals 6

    .line 365
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    move-wide v1, p1

    move-wide v3, p3

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->setViewport(DDZ)V

    return-void
.end method

.method public updateSelection(ILde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;Z)I
    .locals 9

    .line 375
    instance-of v0, p2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v0, :cond_0

    instance-of v0, p3, Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v0, :cond_0

    .line 376
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v1

    check-cast p2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    invoke-virtual {p2}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide v2

    check-cast p3, Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 377
    invoke-virtual {p3}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide v4

    move v6, p1

    move-object v7, p4

    move v8, p5

    .line 376
    invoke-virtual/range {v1 .. v8}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->updateSelection(JJILde/telekom/epub/dom/rmsdk/RMSelectionInfo;Z)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method public updateSelectionWithoutImage(ILde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/rmsdk/RMSelectionInfo;Z)I
    .locals 9

    .line 389
    instance-of v0, p2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v0, :cond_0

    instance-of v0, p3, Lde/telekom/epub/dom/rmsdk/RMLocation;

    if-eqz v0, :cond_0

    .line 390
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v1

    check-cast p2, Lde/telekom/epub/dom/rmsdk/RMLocation;

    invoke-virtual {p2}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide v2

    check-cast p3, Lde/telekom/epub/dom/rmsdk/RMLocation;

    .line 391
    invoke-virtual {p3}, Lde/telekom/epub/dom/rmsdk/RMLocation;->getPeerAddress()J

    move-result-wide v4

    move v6, p1

    move-object v7, p4

    move v8, p5

    .line 390
    invoke-virtual/range {v1 .. v8}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->updateSelectionWithoutImage(JJILde/telekom/epub/dom/rmsdk/RMSelectionInfo;Z)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method
