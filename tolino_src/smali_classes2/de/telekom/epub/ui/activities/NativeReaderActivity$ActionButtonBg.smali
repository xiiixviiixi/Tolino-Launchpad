.class Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;
.super Landroid/graphics/drawable/Drawable;
.source "NativeReaderActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ActionButtonBg"
.end annotation


# instance fields
.field private final borderColor:I

.field private final filled:Z

.field private final paint:Landroid/graphics/Paint;

.field private final radius:F

.field private final rect:Landroid/graphics/RectF;

.field private final strokeWidth:F


# direct methods
.method constructor <init>(ZFFI)V
    .registers 7

    .line 3419
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 3416
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->paint:Landroid/graphics/Paint;

    .line 3417
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->rect:Landroid/graphics/RectF;

    .line 3420
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->filled:Z

    .line 3421
    iput p2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->radius:F

    .line 3422
    iput p3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->strokeWidth:F

    .line 3423
    iput p4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->borderColor:I

    .line 3424
    return-void
.end method

.method private pressed()Z
    .registers 7

    .line 3427
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->getState()[I

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_7
    if-ge v3, v1, :cond_15

    aget v4, v0, v3

    const v5, 0x10100a7

    if-ne v4, v5, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 3428
    :cond_15
    return v2
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 7

    .line 3432
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->rect:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 3433
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->pressed()Z

    move-result v0

    .line 3434
    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->strokeWidth:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 3435
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->rect:Landroid/graphics/RectF;

    invoke-virtual {v2, v1, v1}, Landroid/graphics/RectF;->inset(FF)V

    .line 3436
    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->filled:Z

    const/4 v2, -0x1

    const/high16 v3, -0x1000000

    if-eqz v1, :cond_21

    if-eqz v0, :cond_23

    goto :goto_25

    :cond_21
    if-eqz v0, :cond_25

    :cond_23
    const/high16 v2, -0x1000000

    .line 3437
    :cond_25
    :goto_25
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 3438
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 3439
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->rect:Landroid/graphics/RectF;

    iget v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->radius:F

    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 3440
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 3441
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->paint:Landroid/graphics/Paint;

    iget v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->strokeWidth:F

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 3442
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->paint:Landroid/graphics/Paint;

    if-eqz v0, :cond_4d

    goto :goto_4f

    :cond_4d
    iget v3, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->borderColor:I

    :goto_4f
    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 3443
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->rect:Landroid/graphics/RectF;

    iget v1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->radius:F

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 3444
    return-void
.end method

.method public getOpacity()I
    .registers 2

    .line 3450
    const/4 v0, -0x3

    return v0
.end method

.method public isStateful()Z
    .registers 2

    .line 3446
    const/4 v0, 0x1

    return v0
.end method

.method protected onStateChange([I)Z
    .registers 2

    .line 3447
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->invalidateSelf()V

    const/4 p1, 0x1

    return p1
.end method

.method public setAlpha(I)V
    .registers 3

    .line 3448
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    .line 3449
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$ActionButtonBg;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
