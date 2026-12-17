.class public Lde/telekom/epub/drawing/DrawableSpan;
.super Landroid/text/style/ReplacementSpan;
.source "DrawableSpan.java"


# static fields
.field public static final ALIGN_BASELINE:I = 0x1

.field public static final ALIGN_BOTTOM:I


# instance fields
.field protected final mDrawable:Landroid/graphics/drawable/Drawable;

.field public mOffsetY:I

.field protected final mVerticalAlign:I


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 2

    .line 45
    invoke-direct {p0}, Landroid/text/style/ReplacementSpan;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput v0, p0, Lde/telekom/epub/drawing/DrawableSpan;->mOffsetY:I

    .line 46
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/drawing/DrawableSpan;->mDrawable:Landroid/graphics/drawable/Drawable;

    .line 47
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p2

    iget-object v1, p0, Lde/telekom/epub/drawing/DrawableSpan;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    invoke-virtual {p1, v0, v0, p2, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 48
    iput p3, p0, Lde/telekom/epub/drawing/DrawableSpan;->mVerticalAlign:I

    return-void
.end method

.method public constructor <init>(Landroid/graphics/drawable/Drawable;I)V
    .locals 1

    .line 40
    invoke-direct {p0}, Landroid/text/style/ReplacementSpan;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput v0, p0, Lde/telekom/epub/drawing/DrawableSpan;->mOffsetY:I

    .line 41
    iput-object p1, p0, Lde/telekom/epub/drawing/DrawableSpan;->mDrawable:Landroid/graphics/drawable/Drawable;

    .line 42
    iput p2, p0, Lde/telekom/epub/drawing/DrawableSpan;->mVerticalAlign:I

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIFIIILandroid/graphics/Paint;)V
    .locals 0

    .line 90
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 93
    iget p2, p0, Lde/telekom/epub/drawing/DrawableSpan;->mVerticalAlign:I

    if-nez p2, :cond_0

    goto :goto_0

    .line 97
    :cond_0
    iget p2, p0, Lde/telekom/epub/drawing/DrawableSpan;->mOffsetY:I

    add-int p8, p7, p2

    .line 99
    :goto_0
    iget-object p2, p0, Lde/telekom/epub/drawing/DrawableSpan;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p2

    iget p2, p2, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p8, p2

    int-to-float p2, p8

    .line 101
    invoke-virtual {p1, p5, p2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 102
    iget-object p2, p0, Lde/telekom/epub/drawing/DrawableSpan;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 103
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public getDrawable()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 61
    iget-object v0, p0, Lde/telekom/epub/drawing/DrawableSpan;->mDrawable:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getSize(Landroid/graphics/Paint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)I
    .locals 0

    .line 72
    iget-object p1, p0, Lde/telekom/epub/drawing/DrawableSpan;->mDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    if-eqz p5, :cond_0

    .line 76
    iget p2, p1, Landroid/graphics/Rect;->bottom:I

    neg-int p2, p2

    iput p2, p5, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    const/4 p2, 0x0

    .line 77
    iput p2, p5, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    .line 79
    iget p3, p5, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    iput p3, p5, Landroid/graphics/Paint$FontMetricsInt;->top:I

    .line 80
    iput p2, p5, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    .line 83
    :cond_0
    iget p1, p1, Landroid/graphics/Rect;->right:I

    return p1
.end method

.method public getValign()I
    .locals 1

    .line 57
    iget v0, p0, Lde/telekom/epub/drawing/DrawableSpan;->mVerticalAlign:I

    return v0
.end method

.method public setOffsetY(I)V
    .locals 0

    .line 65
    iput p1, p0, Lde/telekom/epub/drawing/DrawableSpan;->mOffsetY:I

    return-void
.end method
