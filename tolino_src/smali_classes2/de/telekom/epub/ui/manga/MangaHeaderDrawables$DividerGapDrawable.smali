.class final Lde/telekom/epub/ui/manga/MangaHeaderDrawables$DividerGapDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "MangaHeaderDrawables.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/manga/MangaHeaderDrawables;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DividerGapDrawable"
.end annotation


# instance fields
.field private final fill:Landroid/graphics/Paint;

.field private final line:Landroid/graphics/Paint;

.field private final side:I


# direct methods
.method constructor <init>(I)V
    .registers 4

    .line 86
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 82
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$DividerGapDrawable;->fill:Landroid/graphics/Paint;

    .line 83
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$DividerGapDrawable;->line:Landroid/graphics/Paint;

    .line 87
    iput p1, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$DividerGapDrawable;->side:I

    .line 88
    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 89
    const/high16 p1, -0x1a000000

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 90
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 10

    .line 94
    invoke-virtual {p0}, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$DividerGapDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 95
    iget-object v1, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$DividerGapDrawable;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 96
    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v3, v1

    iget v1, v0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v1

    iget v1, v0, Landroid/graphics/Rect;->left:I

    iget v2, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$DividerGapDrawable;->side:I

    add-int/2addr v1, v2

    int-to-float v5, v1

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v1

    iget-object v7, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$DividerGapDrawable;->line:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 97
    iget v1, v0, Landroid/graphics/Rect;->right:I

    iget v2, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$DividerGapDrawable;->side:I

    sub-int/2addr v1, v2

    int-to-float v3, v1

    iget v1, v0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v1

    iget v1, v0, Landroid/graphics/Rect;->right:I

    int-to-float v5, v1

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v0

    iget-object v7, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$DividerGapDrawable;->line:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 98
    return-void
.end method

.method public getOpacity()I
    .registers 2

    .line 114
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .registers 3

    .line 102
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$DividerGapDrawable;->fill:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 103
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$DividerGapDrawable;->line:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 104
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    .line 108
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$DividerGapDrawable;->fill:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 109
    iget-object v0, p0, Lde/telekom/epub/ui/manga/MangaHeaderDrawables$DividerGapDrawable;->line:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 110
    return-void
.end method
