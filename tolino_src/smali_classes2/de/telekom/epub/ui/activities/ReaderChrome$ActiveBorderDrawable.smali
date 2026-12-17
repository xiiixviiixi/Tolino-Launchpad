.class Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "ReaderChrome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ReaderChrome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ActiveBorderDrawable"
.end annotation


# instance fields
.field private final fill:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final radius:I

.field private final stroke:Landroid/graphics/Paint;

.field private final thickness:I

.field private final topInset:I


# direct methods
.method constructor <init>(III)V
    .locals 3

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;->fill:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;->stroke:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iput-object v2, p0, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;->path:Landroid/graphics/Path;

    iput p1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;->thickness:I

    iput p2, p0, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;->topInset:I

    iput p3, p0, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;->radius:I

    const/4 p2, -0x1

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 p2, -0x1a000000

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setColor(I)V

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    int-to-float p1, p1

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object p1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    sget-object p1, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 9

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    iget v1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;->thickness:I

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    iget v3, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    add-float/2addr v3, v1

    iget v4, v0, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    sub-float/2addr v4, v1

    iget v5, v0, Landroid/graphics/Rect;->top:I

    iget v6, p0, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;->topInset:I

    add-int/2addr v5, v6

    int-to-float v5, v5

    add-float/2addr v5, v1

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    iget v1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;->radius:I

    int-to-float v1, v1

    sub-float v6, v4, v3

    div-float/2addr v6, v2

    const/4 v7, 0x0

    sub-float v8, v0, v5

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    div-float/2addr v7, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v3, v0}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;->path:Landroid/graphics/Path;

    add-float v6, v5, v1

    invoke-virtual {v2, v3, v6}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;->path:Landroid/graphics/Path;

    add-float v7, v3, v1

    invoke-virtual {v2, v3, v5, v7, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;->path:Landroid/graphics/Path;

    sub-float v1, v4, v1

    invoke-virtual {v2, v1, v5}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v4, v5, v4, v6}, Landroid/graphics/Path;->quadTo(FFFF)V

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v4, v0}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;->stroke:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;->fill:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;->fill:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReaderChrome$ActiveBorderDrawable;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
