.class public Lde/telekom/epub/ui/drawable/PageDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "PageDrawable.java"

# interfaces
.implements Landroid/graphics/drawable/Drawable$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/drawable/PageDrawable$PrerenderAsyncTask;
    }
.end annotation


# instance fields
.field private dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

.field private final dogearMarginRight:I

.field private final dogearTouchExtension:I

.field private intrinsicHeight:I

.field private intrinsicWidth:I

.field private page:D

.field pageNumberPaint:Landroid/graphics/Paint;

.field private pageRenderingFinished:Lde/telekom/epub/ui/listeners/PageRenderingFinished;

.field private tileCountHorizontal:I

.field private tileCountVertical:I

.field private final tilesProvider:Lde/telekom/epub/provider/BitmapTilesProvider;

.field private final viewParent:Landroid/view/View;

.field private zoom:I


# direct methods
.method public constructor <init>(Landroid/view/View;Lde/telekom/epub/provider/BitmapTilesProvider;ILde/telekom/epub/ui/listeners/PageRenderingFinished;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 65
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    const/4 p3, 0x1

    .line 39
    iput p3, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->tileCountHorizontal:I

    .line 40
    iput p3, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->tileCountVertical:I

    const/4 p3, 0x0

    .line 44
    iput p3, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->intrinsicWidth:I

    .line 45
    iput p3, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->intrinsicHeight:I

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 70
    iput-object p1, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->viewParent:Landroid/view/View;

    .line 71
    iput-object p2, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->tilesProvider:Lde/telekom/epub/provider/BitmapTilesProvider;

    .line 72
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f06015d

    .line 73
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->dogearMarginRight:I

    const p2, 0x7f060160

    .line 74
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->dogearTouchExtension:I

    .line 75
    iput-object p4, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->pageRenderingFinished:Lde/telekom/epub/ui/listeners/PageRenderingFinished;

    return-void

    .line 68
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Parent view and tiles provider must not be null!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/drawable/PageDrawable;)Lde/telekom/epub/ui/listeners/PageRenderingFinished;
    .locals 0

    .line 34
    iget-object p0, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->pageRenderingFinished:Lde/telekom/epub/ui/listeners/PageRenderingFinished;

    return-object p0
.end method

.method private createDogearDrawble()Lde/telekom/epub/ui/drawable/DogearDrawable;
    .locals 4

    .line 98
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->viewParent:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 99
    new-instance v1, Lde/telekom/epub/ui/drawable/DogearDrawable;

    const v2, 0x7f06015e

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    const v3, 0x7f06015c

    .line 100
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-direct {v1, v0, v2, v3}, Lde/telekom/epub/ui/drawable/DogearDrawable;-><init>(Landroid/content/res/Resources;II)V

    .line 101
    invoke-virtual {v1, p0}, Lde/telekom/epub/ui/drawable/DogearDrawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    return-object v1
.end method

.method private drawDogear(Landroid/graphics/Canvas;)V
    .locals 1

    .line 118
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/drawable/DogearDrawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method private drawPageNumber(Landroid/graphics/Canvas;)V
    .locals 5

    .line 124
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->pageNumberPaint:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    .line 125
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->pageNumberPaint:Landroid/graphics/Paint;

    .line 127
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/PageDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 128
    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/PageDrawable;->getPageNumber()D

    move-result-wide v1

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    add-double/2addr v1, v3

    double-to-int v1, v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iget v2, v0, Landroid/graphics/Rect;->left:I

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    int-to-float v2, v2

    iget v3, v0, Landroid/graphics/Rect;->top:I

    .line 129
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v3, v0

    int-to-float v0, v3

    iget-object v3, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->pageNumberPaint:Landroid/graphics/Paint;

    .line 128
    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawTile(Landroid/util/Pair;Landroid/graphics/Bitmap;Landroid/graphics/Canvas;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/Pair<",
            "Landroid/graphics/RectF;",
            "Lde/telekom/epub/dom/Tile;",
            ">;",
            "Landroid/graphics/Bitmap;",
            "Landroid/graphics/Canvas;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 197
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_0

    .line 198
    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-direct {v1, v0, v0, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 199
    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {p3, p2, v1, p1, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_0

    .line 202
    :cond_0
    iget-object p2, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->tilesProvider:Lde/telekom/epub/provider/BitmapTilesProvider;

    const v1, 0x7ffffffe

    const-class v2, Landroid/graphics/Bitmap;

    iget-object v3, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Lde/telekom/epub/dom/Tile;

    invoke-virtual {p2, v1, v2, v3, v0}, Lde/telekom/epub/provider/BitmapTilesProvider;->requestTile(ILjava/lang/Class;Lde/telekom/epub/dom/Tile;Z)Landroid/graphics/Bitmap;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 204
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_1

    .line 205
    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-direct {v1, v0, v0, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 206
    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {p3, p2, v1, p1, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private drawTiles(Landroid/graphics/Canvas;)V
    .locals 6

    .line 223
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->viewParent:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    iget-object v2, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->viewParent:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/drawable/PageDrawable;->getTiles(Landroid/graphics/Rect;)Ljava/util/Vector;

    move-result-object v0

    .line 225
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v1

    if-lez v1, :cond_0

    add-int/lit8 v1, v1, -0x1

    .line 227
    invoke-virtual {v0, v1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    .line 228
    iget-object v4, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->tilesProvider:Lde/telekom/epub/provider/BitmapTilesProvider;

    iget-object v5, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Lde/telekom/epub/dom/Tile;

    invoke-virtual {v4, v5}, Lde/telekom/epub/provider/BitmapTilesProvider;->getBitmapForTile(Lde/telekom/epub/dom/Tile;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 230
    invoke-direct {p0, v2, v4, p1}, Lde/telekom/epub/ui/drawable/PageDrawable;->drawTile(Landroid/util/Pair;Landroid/graphics/Bitmap;Landroid/graphics/Canvas;)V

    :goto_0
    if-ge v3, v1, :cond_0

    .line 233
    invoke-virtual {v0, v3}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    .line 234
    iget-object v4, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->tilesProvider:Lde/telekom/epub/provider/BitmapTilesProvider;

    iget-object v5, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Lde/telekom/epub/dom/Tile;

    invoke-virtual {v4, v5}, Lde/telekom/epub/provider/BitmapTilesProvider;->getBitmapForTile(Lde/telekom/epub/dom/Tile;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 235
    invoke-direct {p0, v2, v4, p1}, Lde/telekom/epub/ui/drawable/PageDrawable;->drawTile(Landroid/util/Pair;Landroid/graphics/Bitmap;Landroid/graphics/Canvas;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public convertCoords(II)Landroid/graphics/Point;
    .locals 2

    .line 88
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0, p1, p2}, Landroid/graphics/Point;-><init>(II)V

    .line 90
    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/PageDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->left:I

    sub-int/2addr p1, v1

    iput p1, v0, Landroid/graphics/Point;->x:I

    .line 91
    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/PageDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Rect;->top:I

    sub-int/2addr p2, p1

    iput p2, v0, Landroid/graphics/Point;->y:I

    return-object v0
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 110
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/drawable/PageDrawable;->drawTiles(Landroid/graphics/Canvas;)V

    .line 111
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    if-eqz v0, :cond_0

    .line 112
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/drawable/PageDrawable;->drawDogear(Landroid/graphics/Canvas;)V

    :cond_0
    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 244
    iget v0, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->intrinsicHeight:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 251
    iget v0, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->intrinsicWidth:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public getPageNumber()D
    .locals 2

    .line 269
    iget-wide v0, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->page:D

    return-wide v0
.end method

.method public getTiles(Landroid/graphics/Rect;)Ljava/util/Vector;
    .locals 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Rect;",
            ")",
            "Ljava/util/Vector<",
            "Landroid/util/Pair<",
            "Landroid/graphics/RectF;",
            "Lde/telekom/epub/dom/Tile;",
            ">;>;"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 280
    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    .line 282
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/drawable/PageDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    .line 285
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    iget v4, v0, Lde/telekom/epub/ui/drawable/PageDrawable;->tileCountHorizontal:I

    int-to-float v4, v4

    div-float/2addr v3, v4

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    .line 286
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->height()I

    move-result v4

    int-to-float v4, v4

    iget v5, v0, Lde/telekom/epub/ui/drawable/PageDrawable;->tileCountVertical:I

    int-to-float v5, v5

    div-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    .line 287
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v5

    int-to-float v5, v5

    int-to-float v6, v3

    div-float/2addr v5, v6

    float-to-double v7, v5

    invoke-static {v7, v8}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v7

    double-to-int v5, v7

    .line 288
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v7

    int-to-float v7, v7

    int-to-float v8, v4

    div-float/2addr v7, v8

    float-to-double v9, v7

    invoke-static {v9, v10}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v9

    double-to-int v7, v9

    .line 290
    new-instance v9, Landroid/graphics/RectF;

    invoke-direct {v9}, Landroid/graphics/RectF;-><init>()V

    add-int/lit8 v7, v7, -0x1

    :goto_0
    const/4 v10, -0x1

    if-le v7, v10, :cond_2

    add-int/lit8 v11, v5, -0x1

    :goto_1
    if-le v11, v10, :cond_1

    mul-int v18, v11, v3

    mul-int v19, v7, v4

    .line 300
    iget v12, v2, Landroid/graphics/Rect;->left:I

    add-int v12, v12, v18

    int-to-float v12, v12

    iput v12, v9, Landroid/graphics/RectF;->left:F

    .line 301
    iget v12, v2, Landroid/graphics/Rect;->top:I

    add-int v12, v12, v19

    int-to-float v12, v12

    iput v12, v9, Landroid/graphics/RectF;->top:F

    .line 302
    iget v12, v2, Landroid/graphics/Rect;->right:I

    int-to-float v12, v12

    iget v13, v9, Landroid/graphics/RectF;->left:F

    add-float/2addr v13, v6

    invoke-static {v12, v13}, Ljava/lang/Math;->min(FF)F

    move-result v12

    iput v12, v9, Landroid/graphics/RectF;->right:F

    .line 303
    iget v12, v2, Landroid/graphics/Rect;->bottom:I

    int-to-float v12, v12

    iget v13, v9, Landroid/graphics/RectF;->top:F

    add-float/2addr v13, v8

    invoke-static {v12, v13}, Ljava/lang/Math;->min(FF)F

    move-result v12

    iput v12, v9, Landroid/graphics/RectF;->bottom:F

    .line 306
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->width()I

    move-result v12

    int-to-float v12, v12

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->height()I

    move-result v13

    int-to-float v13, v13

    const/4 v14, 0x0

    invoke-virtual {v9, v14, v14, v12, v13}, Landroid/graphics/RectF;->intersects(FFFF)Z

    move-result v12

    if-eqz v12, :cond_0

    .line 307
    new-instance v15, Landroid/util/Pair;

    new-instance v13, Landroid/graphics/RectF;

    invoke-direct {v13, v9}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    new-instance v14, Lde/telekom/epub/dom/Tile;

    move/from16 v23, v11

    iget-wide v10, v0, Lde/telekom/epub/ui/drawable/PageDrawable;->page:D

    iget v12, v0, Lde/telekom/epub/ui/drawable/PageDrawable;->zoom:I

    const/16 v16, 0x0

    const/16 v17, 0x0

    .line 308
    invoke-virtual {v9}, Landroid/graphics/RectF;->width()F

    move-result v0

    float-to-int v0, v0

    move-object/from16 v24, v2

    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v2

    float-to-int v2, v2

    const/16 v22, 0x1

    move/from16 v20, v12

    move-object v12, v14

    move/from16 v25, v3

    move/from16 v26, v4

    move-object v3, v13

    move-object v4, v14

    move-wide v13, v10

    move-object v10, v15

    move/from16 v15, v20

    move/from16 v20, v0

    move/from16 v21, v2

    invoke-direct/range {v12 .. v22}, Lde/telekom/epub/dom/Tile;-><init>(DIIIIIIIZ)V

    invoke-direct {v10, v3, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 307
    invoke-virtual {v1, v10}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_0
    move-object/from16 v24, v2

    move/from16 v25, v3

    move/from16 v26, v4

    move/from16 v23, v11

    :goto_2
    add-int/lit8 v11, v23, -0x1

    move-object/from16 v0, p0

    move-object/from16 v2, v24

    move/from16 v3, v25

    move/from16 v4, v26

    const/4 v10, -0x1

    goto/16 :goto_1

    :cond_1
    move-object/from16 v24, v2

    move/from16 v25, v3

    move/from16 v26, v4

    add-int/lit8 v7, v7, -0x1

    move-object/from16 v0, p0

    goto/16 :goto_0

    :cond_2
    return-object v1
.end method

.method public getZoomLevel()I
    .locals 1

    .line 320
    iget v0, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->zoom:I

    return v0
.end method

.method public hideDogear()V
    .locals 1

    .line 331
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    if-eqz v0, :cond_0

    .line 332
    invoke-virtual {v0}, Lde/telekom/epub/ui/drawable/DogearDrawable;->hideDogear()V

    :cond_0
    return-void
.end method

.method public intersects(Landroid/graphics/Canvas;)Z
    .locals 3

    .line 345
    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/PageDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result p1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v1, p1}, Landroid/graphics/Rect;->intersects(IIII)Z

    move-result p1

    return p1
.end method

.method public invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 354
    iget-object p1, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->viewParent:Landroid/view/View;

    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/PageDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->invalidate(Landroid/graphics/Rect;)V

    return-void
.end method

.method public isDogearShown()Z
    .locals 1

    .line 362
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/drawable/DogearDrawable;->isDogearShown()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final isInside(II)Z
    .locals 1

    .line 376
    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/PageDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    return p1
.end method

.method public prepareTiles()V
    .locals 8

    .line 174
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->viewParent:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    iget-object v2, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->viewParent:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/drawable/PageDrawable;->getTiles(Landroid/graphics/Rect;)Ljava/util/Vector;

    move-result-object v0

    .line 176
    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 179
    invoke-virtual {v0, v2}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/Pair;

    .line 180
    iget-object v5, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->tilesProvider:Lde/telekom/epub/provider/BitmapTilesProvider;

    iget-object v6, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v6, Lde/telekom/epub/dom/Tile;

    invoke-virtual {v5, v6}, Lde/telekom/epub/provider/BitmapTilesProvider;->getBitmapForTile(Lde/telekom/epub/dom/Tile;)Landroid/graphics/Bitmap;

    move-result-object v5

    if-nez v5, :cond_0

    .line 183
    iget-object v5, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->tilesProvider:Lde/telekom/epub/provider/BitmapTilesProvider;

    const v6, 0x7ffffffe

    const-class v7, Landroid/graphics/Bitmap;

    iget-object v4, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Lde/telekom/epub/dom/Tile;

    invoke-virtual {v5, v6, v7, v4, v3}, Lde/telekom/epub/provider/BitmapTilesProvider;->requestTile(ILjava/lang/Class;Lde/telekom/epub/dom/Tile;Z)Landroid/graphics/Bitmap;

    goto :goto_1

    .line 188
    :cond_0
    iget-object v6, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->tilesProvider:Lde/telekom/epub/provider/BitmapTilesProvider;

    iget-object v7, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v7, Lde/telekom/epub/dom/Tile;

    invoke-virtual {v6, v7}, Lde/telekom/epub/provider/BitmapTilesProvider;->remove(Lde/telekom/epub/dom/Tile;)V

    .line 189
    iget-object v6, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->tilesProvider:Lde/telekom/epub/provider/BitmapTilesProvider;

    iget-object v4, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Lde/telekom/epub/dom/Tile;

    invoke-virtual {v6, v4, v5}, Lde/telekom/epub/provider/BitmapTilesProvider;->putBitmapForTile(Lde/telekom/epub/dom/Tile;Landroid/graphics/Bitmap;)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V
    .locals 2

    .line 383
    iget-object p1, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->viewParent:Landroid/view/View;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sub-long/2addr p3, v0

    invoke-virtual {p1, p2, p3, p4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setBounds(IIII)V
    .locals 4

    .line 400
    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/PageDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 401
    iget-object v1, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    if-eqz v1, :cond_0

    .line 402
    invoke-virtual {v1}, Lde/telekom/epub/ui/drawable/DogearDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 403
    iget v2, v1, Landroid/graphics/Rect;->left:I

    iget v3, v0, Landroid/graphics/Rect;->left:I

    sub-int v3, p1, v3

    add-int/2addr v2, v3

    iput v2, v1, Landroid/graphics/Rect;->left:I

    .line 404
    iget v2, v1, Landroid/graphics/Rect;->top:I

    iget v3, v0, Landroid/graphics/Rect;->top:I

    sub-int v3, p2, v3

    add-int/2addr v2, v3

    iput v2, v1, Landroid/graphics/Rect;->top:I

    .line 406
    iget v2, v1, Landroid/graphics/Rect;->right:I

    iget v3, v0, Landroid/graphics/Rect;->left:I

    sub-int v3, p1, v3

    add-int/2addr v2, v3

    iput v2, v1, Landroid/graphics/Rect;->right:I

    .line 407
    iget v2, v1, Landroid/graphics/Rect;->bottom:I

    iget v0, v0, Landroid/graphics/Rect;->top:I

    sub-int v0, p2, v0

    add-int/2addr v2, v0

    iput v2, v1, Landroid/graphics/Rect;->bottom:I

    .line 410
    :cond_0
    invoke-super {p0, p1, p2, p3, p4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    return-void
.end method

.method public setBounds(Landroid/graphics/Rect;)V
    .locals 0

    .line 419
    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method

.method public setDogearRegion()V
    .locals 6

    .line 439
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    if-nez v0, :cond_0

    .line 440
    invoke-direct {p0}, Lde/telekom/epub/ui/drawable/PageDrawable;->createDogearDrawble()Lde/telekom/epub/ui/drawable/DogearDrawable;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    .line 442
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/PageDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 443
    iget-object v1, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    iget v2, v0, Landroid/graphics/Rect;->right:I

    iget-object v3, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    invoke-virtual {v3}, Lde/telekom/epub/ui/drawable/DogearDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    sub-int/2addr v2, v3

    iget v3, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->dogearMarginRight:I

    sub-int/2addr v2, v3

    iget v3, v0, Landroid/graphics/Rect;->top:I

    iget v4, v0, Landroid/graphics/Rect;->right:I

    iget v5, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->dogearMarginRight:I

    sub-int/2addr v4, v5

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget-object v5, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    .line 444
    invoke-virtual {v5}, Lde/telekom/epub/ui/drawable/DogearDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result v5

    add-int/2addr v0, v5

    .line 443
    invoke-virtual {v1, v2, v3, v4, v0}, Lde/telekom/epub/ui/drawable/DogearDrawable;->setBounds(IIII)V

    return-void
.end method

.method public setIntrinsicHeight(I)V
    .locals 1

    const/4 v0, -0x1

    if-le p1, v0, :cond_0

    .line 457
    iput p1, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->intrinsicHeight:I

    :cond_0
    return-void
.end method

.method public setIntrinsicWidth(I)V
    .locals 1

    const/4 v0, -0x1

    if-le p1, v0, :cond_0

    .line 471
    iput p1, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->intrinsicWidth:I

    :cond_0
    return-void
.end method

.method public setPageNumber(D)V
    .locals 0

    .line 481
    iput-wide p1, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->page:D

    return-void
.end method

.method public setPageNumberPaint(Landroid/graphics/Paint;)V
    .locals 0

    .line 490
    iput-object p1, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->pageNumberPaint:Landroid/graphics/Paint;

    return-void
.end method

.method public setTilesPerPage(II)V
    .locals 0

    .line 504
    iput p1, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->tileCountHorizontal:I

    .line 505
    iput p2, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->tileCountVertical:I

    return-void
.end method

.method public setZoomLevel(I)V
    .locals 0

    .line 514
    iput p1, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->zoom:I

    return-void
.end method

.method public showDogear()V
    .locals 1

    .line 525
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    if-nez v0, :cond_0

    .line 526
    invoke-direct {p0}, Lde/telekom/epub/ui/drawable/PageDrawable;->createDogearDrawble()Lde/telekom/epub/ui/drawable/DogearDrawable;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    .line 527
    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/PageDrawable;->setDogearRegion()V

    .line 529
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    invoke-virtual {v0}, Lde/telekom/epub/ui/drawable/DogearDrawable;->showDogear()V

    return-void
.end method

.method public startAsyncTaskPrepare(Z)V
    .locals 3

    .line 163
    new-instance v0, Lde/telekom/epub/ui/drawable/PageDrawable$PrerenderAsyncTask;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/drawable/PageDrawable$PrerenderAsyncTask;-><init>(Lde/telekom/epub/ui/drawable/PageDrawable;Lde/telekom/epub/ui/drawable/PageDrawable$1;)V

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Boolean;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/drawable/PageDrawable$PrerenderAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 536
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "page: "

    .line 538
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 539
    iget-wide v1, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->page:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;

    const-string v1, " | "

    .line 540
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string/jumbo v2, "zoom: "

    .line 541
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 542
    iget v2, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->zoom:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 543
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string/jumbo v2, "tileCountHorizontal: "

    .line 544
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 545
    iget v2, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->tileCountHorizontal:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 546
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string/jumbo v2, "tileCountVertical: "

    .line 547
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 548
    iget v2, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->tileCountVertical:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    .line 549
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string/jumbo v2, "showPageNumber: "

    .line 550
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 551
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 553
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V
    .locals 0

    .line 560
    iget-object p2, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->viewParent:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->unscheduleDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public wasDogearRegionTouched(II)Z
    .locals 6

    .line 574
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    if-eqz v0, :cond_0

    .line 575
    invoke-virtual {v0}, Lde/telekom/epub/ui/drawable/DogearDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 576
    new-instance v1, Landroid/graphics/Rect;

    iget v2, v0, Landroid/graphics/Rect;->left:I

    iget v3, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->dogearTouchExtension:I

    sub-int/2addr v2, v3

    iget v3, v0, Landroid/graphics/Rect;->top:I

    iget v4, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->dogearTouchExtension:I

    sub-int/2addr v3, v4

    iget v4, v0, Landroid/graphics/Rect;->right:I

    iget v5, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->dogearTouchExtension:I

    add-int/2addr v4, v5

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iget v5, p0, Lde/telekom/epub/ui/drawable/PageDrawable;->dogearTouchExtension:I

    add-int/2addr v0, v5

    invoke-direct {v1, v2, v3, v4, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 579
    invoke-virtual {v1, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
