.class final Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "MangaHeaderDrawables.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/MangaHeaderDrawables;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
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
    .registers 7

    .line 28
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 21
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;->fill:Landroid/graphics/Paint;

    .line 22
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;->stroke:Landroid/graphics/Paint;

    .line 23
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iput-object v2, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;->path:Landroid/graphics/Path;

    .line 29
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;->thickness:I

    .line 30
    iput p2, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;->topInset:I

    .line 31
    iput p3, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;->radius:I

    .line 32
    const/4 p2, -0x1

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 33
    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 34
    const/high16 p2, -0x1a000000

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 35
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 36
    int-to-float p1, p1

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 37
    sget-object p1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 38
    sget-object p1, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 39
    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 40
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 11

    .line 44
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 45
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 46
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;->thickness:I

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 47
    iget v3, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    add-float/2addr v3, v1

    .line 48
    iget v4, v0, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    sub-float/2addr v4, v1

    .line 49
    iget v5, v0, Landroid/graphics/Rect;->top:I

    iget v6, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;->topInset:I

    add-int/2addr v5, v6

    int-to-float v5, v5

    add-float/2addr v5, v1

    .line 50
    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    .line 51
    iget v1, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;->radius:I

    int-to-float v1, v1

    sub-float v6, v4, v3

    div-float/2addr v6, v2

    sub-float v7, v0, v5

    .line 52
    const/4 v8, 0x0

    invoke-static {v8, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    div-float/2addr v7, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 51
    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 53
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 54
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v2, v3, v0}, Landroid/graphics/Path;->moveTo(FF)V

    .line 55
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;->path:Landroid/graphics/Path;

    add-float v6, v5, v1

    invoke-virtual {v2, v3, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 56
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;->path:Landroid/graphics/Path;

    add-float v7, v3, v1

    invoke-virtual {v2, v3, v5, v7, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 57
    iget-object v2, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;->path:Landroid/graphics/Path;

    sub-float v1, v4, v1

    invoke-virtual {v2, v1, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 58
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v4, v5, v4, v6}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 59
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v4, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 60
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;->stroke:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 61
    return-void
.end method

.method public getOpacity()I
    .registers 2

    .line 77
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .registers 3

    .line 65
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;->fill:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 66
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 67
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    .line 71
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;->fill:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 72
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$ActiveBorderDrawable;->stroke:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 73
    return-void
.end method
