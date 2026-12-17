.class public Lde/telekom/epub/ui/views/DrawingView;
.super Landroid/view/View;
.source "DrawingView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;,
        Lde/telekom/epub/ui/views/DrawingView$TouchListFullListener;
    }
.end annotation


# instance fields
.field private circlePoints:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation
.end field

.field private currentTouchPoint:Landroid/graphics/Point;

.field private drawPaint:Landroid/graphics/Paint;

.field private drawTextPaint:Landroid/graphics/Paint;

.field private index:I

.field private final paintColor:I

.field private textSize:I

.field private touchListFullListener:Lde/telekom/epub/ui/views/DrawingView$TouchListFullListener;

.field private touchPointsList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 92
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 p1, -0x1000000

    .line 24
    iput p1, p0, Lde/telekom/epub/ui/views/DrawingView;->paintColor:I

    .line 31
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    const/4 p1, 0x0

    .line 33
    iput p1, p0, Lde/telekom/epub/ui/views/DrawingView;->index:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 96
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/high16 p1, -0x1000000

    .line 24
    iput p1, p0, Lde/telekom/epub/ui/views/DrawingView;->paintColor:I

    .line 31
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    const/4 p1, 0x0

    .line 33
    iput p1, p0, Lde/telekom/epub/ui/views/DrawingView;->index:I

    .line 97
    invoke-direct {p0}, Lde/telekom/epub/ui/views/DrawingView;->setupPaint()V

    .line 98
    new-instance p1, Landroid/graphics/Point;

    const/4 p2, -0x1

    invoke-direct {p1, p2, p2}, Landroid/graphics/Point;-><init>(II)V

    iput-object p1, p0, Lde/telekom/epub/ui/views/DrawingView;->currentTouchPoint:Landroid/graphics/Point;

    .line 99
    iget-object p1, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_0

    .line 100
    invoke-direct {p0}, Lde/telekom/epub/ui/views/DrawingView;->setupCirclePointsDefault()V

    .line 102
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/views/DrawingView;->touchPointsList:Ljava/util/List;

    return-void
.end method

.method private checkIfListIsFull()V
    .locals 3

    .line 175
    iget-object v0, p0, Lde/telekom/epub/ui/views/DrawingView;->touchPointsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    mul-int/lit8 v1, v1, 0x3

    if-lt v0, v1, :cond_0

    .line 177
    iget-object v0, p0, Lde/telekom/epub/ui/views/DrawingView;->touchListFullListener:Lde/telekom/epub/ui/views/DrawingView$TouchListFullListener;

    invoke-interface {v0}, Lde/telekom/epub/ui/views/DrawingView$TouchListFullListener;->listIsFull()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 179
    :goto_0
    iget-object v2, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 180
    iget-object v2, p0, Lde/telekom/epub/ui/views/DrawingView;->touchPointsList:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private setupCirclePointsDefault()V
    .locals 9

    .line 187
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v0

    .line 188
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v1

    .line 190
    iget-object v2, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    new-instance v3, Landroid/graphics/Point;

    div-int/lit8 v4, v0, 0x2

    div-int/lit8 v5, v1, 0x2

    invoke-direct {v3, v4, v5}, Landroid/graphics/Point;-><init>(II)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 191
    iget-object v2, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    new-instance v3, Landroid/graphics/Point;

    div-int/lit8 v1, v1, 0xa

    invoke-direct {v3, v1, v1}, Landroid/graphics/Point;-><init>(II)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 192
    iget-object v2, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    new-instance v3, Landroid/graphics/Point;

    div-int/lit8 v0, v0, 0xa

    mul-int/lit8 v6, v0, 0x7

    invoke-direct {v3, v6, v1}, Landroid/graphics/Point;-><init>(II)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 193
    iget-object v2, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    new-instance v3, Landroid/graphics/Point;

    mul-int/lit8 v7, v1, 0x8

    invoke-direct {v3, v1, v7}, Landroid/graphics/Point;-><init>(II)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 194
    iget-object v2, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    new-instance v3, Landroid/graphics/Point;

    mul-int/lit8 v7, v0, 0x9

    mul-int/lit8 v8, v1, 0x9

    invoke-direct {v3, v7, v8}, Landroid/graphics/Point;-><init>(II)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 195
    iget-object v2, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v7, v5}, Landroid/graphics/Point;-><init>(II)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 196
    iget-object v2, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v0, v8}, Landroid/graphics/Point;-><init>(II)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 197
    iget-object v2, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    new-instance v3, Landroid/graphics/Point;

    mul-int/lit8 v0, v0, 0x3

    mul-int/lit8 v5, v1, 0x3

    invoke-direct {v3, v0, v5}, Landroid/graphics/Point;-><init>(II)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 198
    iget-object v0, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    new-instance v2, Landroid/graphics/Point;

    mul-int/lit8 v1, v1, 0x7

    invoke-direct {v2, v6, v1}, Landroid/graphics/Point;-><init>(II)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 199
    iget-object v0, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1, v4, v8}, Landroid/graphics/Point;-><init>(II)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private setupPaint()V
    .locals 4

    .line 203
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/DrawingView;->drawPaint:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    .line 204
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 205
    iget-object v0, p0, Lde/telekom/epub/ui/views/DrawingView;->drawPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 206
    iget-object v0, p0, Lde/telekom/epub/ui/views/DrawingView;->drawPaint:Landroid/graphics/Paint;

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 207
    iget-object v0, p0, Lde/telekom/epub/ui/views/DrawingView;->drawPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 208
    iget-object v0, p0, Lde/telekom/epub/ui/views/DrawingView;->drawPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 209
    iget-object v0, p0, Lde/telekom/epub/ui/views/DrawingView;->drawPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 212
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f0602d6

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/DrawingView;->textSize:I

    .line 214
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/DrawingView;->drawTextPaint:Landroid/graphics/Paint;

    .line 215
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 216
    iget-object v0, p0, Lde/telekom/epub/ui/views/DrawingView;->drawTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 217
    iget-object v0, p0, Lde/telekom/epub/ui/views/DrawingView;->drawTextPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 218
    iget-object v0, p0, Lde/telekom/epub/ui/views/DrawingView;->drawTextPaint:Landroid/graphics/Paint;

    iget v1, p0, Lde/telekom/epub/ui/views/DrawingView;->textSize:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    return-void
.end method


# virtual methods
.method public getCirclePoints()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation

    .line 80
    iget-object v0, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    return-object v0
.end method

.method public getTouchPointsList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;",
            ">;"
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lde/telekom/epub/ui/views/DrawingView;->touchPointsList:Ljava/util/List;

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 107
    :goto_0
    iget-object v2, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 109
    iget-object v2, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->x:I

    int-to-float v2, v2

    iget-object v3, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->y:I

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    iget-object v5, p0, Lde/telekom/epub/ui/views/DrawingView;->drawPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 110
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " x: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->x:I

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "y: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->y:I

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->x:I

    add-int/lit8 v3, v3, -0xa

    int-to-float v3, v3

    iget-object v4, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->y:I

    add-int/lit8 v4, v4, -0xa

    int-to-float v4, v4

    iget-object v5, p0, Lde/telekom/epub/ui/views/DrawingView;->drawTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 114
    :cond_0
    :goto_1
    iget-object v1, p0, Lde/telekom/epub/ui/views/DrawingView;->touchPointsList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_4

    .line 116
    iget-object v1, p0, Lde/telekom/epub/ui/views/DrawingView;->touchPointsList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;->getIndex()I

    move-result v1

    .line 117
    iget-object v2, p0, Lde/telekom/epub/ui/views/DrawingView;->touchPointsList:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;

    invoke-virtual {v2}, Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;->getTouchPoint()Landroid/graphics/Point;

    move-result-object v2

    .line 118
    iget-object v3, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Point;

    .line 119
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "x: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v2, Landroid/graphics/Point;->x:I

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " y: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v2, Landroid/graphics/Point;->y:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 122
    iget-object v3, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    div-int v3, v0, v3

    if-eqz v3, :cond_3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eq v3, v5, :cond_2

    if-eq v3, v4, :cond_1

    goto :goto_2

    .line 134
    :cond_1
    iget v3, v1, Landroid/graphics/Point;->x:I

    int-to-float v3, v3

    iget v1, v1, Landroid/graphics/Point;->y:I

    iget v4, p0, Lde/telekom/epub/ui/views/DrawingView;->textSize:I

    mul-int/lit8 v4, v4, 0x3

    add-int/2addr v1, v4

    int-to-float v1, v1

    iget-object v4, p0, Lde/telekom/epub/ui/views/DrawingView;->drawTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v1, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_2

    .line 130
    :cond_2
    iget v3, v1, Landroid/graphics/Point;->x:I

    int-to-float v3, v3

    iget v1, v1, Landroid/graphics/Point;->y:I

    iget v5, p0, Lde/telekom/epub/ui/views/DrawingView;->textSize:I

    mul-int/lit8 v5, v5, 0x2

    add-int/2addr v1, v5

    int-to-float v1, v1

    iget-object v4, p0, Lde/telekom/epub/ui/views/DrawingView;->drawTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v1, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_2

    .line 126
    :cond_3
    iget v3, v1, Landroid/graphics/Point;->x:I

    int-to-float v3, v3

    iget v1, v1, Landroid/graphics/Point;->y:I

    iget v4, p0, Lde/telekom/epub/ui/views/DrawingView;->textSize:I

    add-int/2addr v1, v4

    int-to-float v1, v1

    iget-object v4, p0, Lde/telekom/epub/ui/views/DrawingView;->drawTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v1, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    .line 140
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/views/DrawingView;->currentTouchPoint:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_5

    .line 141
    iget-object v0, p0, Lde/telekom/epub/ui/views/DrawingView;->currentTouchPoint:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    int-to-float v0, v0

    iget-object v1, p0, Lde/telekom/epub/ui/views/DrawingView;->currentTouchPoint:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    int-to-float v1, v1

    const/high16 v2, 0x40a00000    # 5.0f

    iget-object v3, p0, Lde/telekom/epub/ui/views/DrawingView;->drawPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_5
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 8

    .line 147
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 148
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 150
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v2, 0x1

    if-eq p1, v2, :cond_0

    goto :goto_0

    .line 158
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/views/DrawingView;->checkIfListIsFull()V

    .line 160
    iget-object p1, p0, Lde/telekom/epub/ui/views/DrawingView;->touchPointsList:Ljava/util/List;

    new-instance v3, Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;

    iget v4, p0, Lde/telekom/epub/ui/views/DrawingView;->index:I

    new-instance v5, Landroid/graphics/Point;

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/graphics/Point;-><init>(II)V

    invoke-direct {v3, p0, v4, v5}, Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;-><init>(Lde/telekom/epub/ui/views/DrawingView;ILandroid/graphics/Point;)V

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 161
    iget p1, p0, Lde/telekom/epub/ui/views/DrawingView;->index:I

    iget-object v3, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, v2

    if-ne p1, v3, :cond_1

    const/4 p1, 0x0

    .line 162
    iput p1, p0, Lde/telekom/epub/ui/views/DrawingView;->index:I

    goto :goto_0

    .line 164
    :cond_1
    iget p1, p0, Lde/telekom/epub/ui/views/DrawingView;->index:I

    add-int/2addr p1, v2

    iput p1, p0, Lde/telekom/epub/ui/views/DrawingView;->index:I

    .line 169
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/views/DrawingView;->currentTouchPoint:Landroid/graphics/Point;

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Point;->set(II)V

    .line 170
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/DrawingView;->postInvalidate()V

    return v2
.end method

.method public setCirclePoints(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;)V"
        }
    .end annotation

    .line 84
    iput-object p1, p0, Lde/telekom/epub/ui/views/DrawingView;->circlePoints:Ljava/util/List;

    return-void
.end method

.method public setTouchListFullListener(Lde/telekom/epub/ui/views/DrawingView$TouchListFullListener;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lde/telekom/epub/ui/views/DrawingView;->touchListFullListener:Lde/telekom/epub/ui/views/DrawingView$TouchListFullListener;

    return-void
.end method

.method public setTouchPointsList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;",
            ">;)V"
        }
    .end annotation

    .line 76
    iput-object p1, p0, Lde/telekom/epub/ui/views/DrawingView;->touchPointsList:Ljava/util/List;

    return-void
.end method
