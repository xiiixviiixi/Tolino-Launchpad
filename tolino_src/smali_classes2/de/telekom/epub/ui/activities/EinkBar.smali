.class public Lde/telekom/epub/ui/activities/EinkBar;
.super Landroid/view/View;
.source "EinkBar.java"


# instance fields
.field private final paint:Landroid/graphics/Paint;

.field private progress:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 16
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 13
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/EinkBar;->paint:Landroid/graphics/Paint;

    .line 17
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    .line 30
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/EinkBar;->getWidth()I

    move-result v0

    .line 31
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/EinkBar;->getHeight()I

    move-result v1

    .line 32
    if-lez v0, :cond_6d

    if-gtz v1, :cond_d

    goto :goto_6d

    .line 33
    :cond_d
    iget-object v2, p0, Lde/telekom/epub/ui/activities/EinkBar;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 34
    iget-object v2, p0, Lde/telekom/epub/ui/activities/EinkBar;->paint:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 35
    const/4 v5, 0x0

    const/4 v6, 0x0

    int-to-float v2, v0

    int-to-float v3, v1

    iget-object v9, p0, Lde/telekom/epub/ui/activities/EinkBar;->paint:Landroid/graphics/Paint;

    move-object v4, p1

    move v7, v2

    move v8, v3

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 36
    iget v4, p0, Lde/telekom/epub/ui/activities/EinkBar;->progress:I

    const/high16 v5, -0x1000000

    if-lez v4, :cond_49

    .line 37
    add-int/lit8 v0, v0, -0x2

    mul-int v0, v0, v4

    div-int/lit8 v0, v0, 0x64

    .line 38
    if-lez v0, :cond_49

    .line 39
    iget-object v4, p0, Lde/telekom/epub/ui/activities/EinkBar;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 40
    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    add-int/lit8 v0, v0, 0x1

    int-to-float v9, v0

    add-int/lit8 v1, v1, -0x1

    int-to-float v10, v1

    iget-object v11, p0, Lde/telekom/epub/ui/activities/EinkBar;->paint:Landroid/graphics/Paint;

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 43
    :cond_49
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EinkBar;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 44
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EinkBar;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 45
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EinkBar;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 46
    const/high16 v7, 0x3f000000    # 0.5f

    const/high16 v8, 0x3f000000    # 0.5f

    const/high16 v0, 0x3f000000    # 0.5f

    sub-float v9, v2, v0

    sub-float v10, v3, v0

    iget-object v11, p0, Lde/telekom/epub/ui/activities/EinkBar;->paint:Landroid/graphics/Paint;

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 47
    return-void

    .line 32
    :cond_6d
    :goto_6d
    return-void
.end method

.method public setProgress(I)V
    .registers 3

    .line 20
    if-gez p1, :cond_3

    const/4 p1, 0x0

    .line 21
    :cond_3
    const/16 v0, 0x64

    if-le p1, v0, :cond_9

    const/16 p1, 0x64

    .line 22
    :cond_9
    iget v0, p0, Lde/telekom/epub/ui/activities/EinkBar;->progress:I

    if-eq p1, v0, :cond_12

    .line 23
    iput p1, p0, Lde/telekom/epub/ui/activities/EinkBar;->progress:I

    .line 24
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/EinkBar;->invalidate()V

    .line 26
    :cond_12
    return-void
.end method
