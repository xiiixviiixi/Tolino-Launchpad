.class public final Lde/telekom/epub/ui/activities/NoteDrawView;
.super Landroid/view/View;
.source "NoteDrawView.java"

# White canvas with a black pen. One Path holds every stroke.
# An existing drawing can be loaded as a base bitmap and drawn over.
.field private path:Landroid/graphics/Path;
.field private paint:Landroid/graphics/Paint;
.field private base:Landroid/graphics/Bitmap;
.field private imagePaint:Landroid/graphics/Paint;
.field private strokes:I
.field private changed:Z

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NoteDrawView;->init()V
    return-void
.end method

.method private init()V
    .locals 4

    new-instance v0, Landroid/graphics/Path;
    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V
    iput-object v0, p0, Lde/telekom/epub/ui/activities/NoteDrawView;->path:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/Paint;
    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lde/telekom/epub/ui/activities/NoteDrawView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V
    const/high16 v1, -0x1000000
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NoteDrawView;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v2, v2, Landroid/util/DisplayMetrics;->density:F
    const/high16 v3, 0x40400000    # 3.0f
    mul-float/2addr v3, v2
    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    new-instance v0, Landroid/graphics/Paint;
    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V
    iput-object v0, p0, Lde/telekom/epub/ui/activities/NoteDrawView;->imagePaint:Landroid/graphics/Paint;

    const/4 v1, -0x1
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/NoteDrawView;->setBackgroundColor(I)V
    return-void
.end method

.method public setBaseBitmap(Landroid/graphics/Bitmap;)V
    .locals 1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/NoteDrawView;->base:Landroid/graphics/Bitmap;
    const/4 v0, 0x0
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/NoteDrawView;->changed:Z
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NoteDrawView;->invalidate()V
    return-void
.end method

.method public hasChanges()Z
    .locals 1

    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NoteDrawView;->changed:Z
    return v0
.end method

.method public clear()V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NoteDrawView;->path:Landroid/graphics/Path;
    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V
    const/4 v0, 0x0
    iput v0, p0, Lde/telekom/epub/ui/activities/NoteDrawView;->strokes:I
    iput-object v0, p0, Lde/telekom/epub/ui/activities/NoteDrawView;->base:Landroid/graphics/Bitmap;
    const/4 v0, 0x1
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/NoteDrawView;->changed:Z
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NoteDrawView;->invalidate()V
    return-void
.end method

.method public isEmpty()Z
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NoteDrawView;->base:Landroid/graphics/Bitmap;
    if-nez v0, :not_empty
    iget v0, p0, Lde/telekom/epub/ui/activities/NoteDrawView;->strokes:I
    if-nez v0, :not_empty
    const/4 v1, 0x1
    return v1

    :not_empty
    const/4 v1, 0x0
    return v1
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    const/4 v0, -0x1
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NoteDrawView;->base:Landroid/graphics/Bitmap;
    if-eqz v0, :no_base
    new-instance v1, Landroid/graphics/Rect;
    const/4 v2, 0x0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NoteDrawView;->getWidth()I
    move-result v3
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NoteDrawView;->getHeight()I
    move-result v4
    invoke-direct {v1, v2, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V
    const/4 v2, 0x0
    iget-object v3, p0, Lde/telekom/epub/ui/activities/NoteDrawView;->imagePaint:Landroid/graphics/Paint;
    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :no_base
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NoteDrawView;->path:Landroid/graphics/Path;
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NoteDrawView;->paint:Landroid/graphics/Paint;
    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    if-eqz p1, :done
    const/4 v0, 0x1
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/NoteDrawView;->changed:Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F
    move-result v1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F
    move-result v2

    iget-object v3, p0, Lde/telekom/epub/ui/activities/NoteDrawView;->path:Landroid/graphics/Path;

    if-nez v0, :try_move
    invoke-virtual {v3, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NoteDrawView;->invalidate()V
    goto :done

    :try_move
    const/4 v4, 0x2
    if-ne v0, v4, :try_up
    invoke-virtual {v3, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NoteDrawView;->invalidate()V
    goto :done

    :try_up
    const/4 v4, 0x1
    if-ne v0, v4, :done
    invoke-virtual {v3, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V
    iget v4, p0, Lde/telekom/epub/ui/activities/NoteDrawView;->strokes:I
    add-int/lit8 v4, v4, 0x1
    iput v4, p0, Lde/telekom/epub/ui/activities/NoteDrawView;->strokes:I
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NoteDrawView;->invalidate()V

    # E-Ink: merge the stroke into the screen so the canvas does not smear.
    :try_start
    const-wide/16 v4, 0x32
    invoke-static {p0, v4, v5}, Lde/telekom/epub/utils/ScreenHelper;->fullRefreshPartial(Landroid/view/View;J)V
    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :done

    :done
    const/4 v0, 0x1
    return v0
.end method

.method public toBitmap()Landroid/graphics/Bitmap;
    .locals 7

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NoteDrawView;->getWidth()I
    move-result v0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NoteDrawView;->getHeight()I
    move-result v1
    if-lez v0, :empty
    if-gtz v1, :have
    goto :empty

    :have
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v0

    new-instance v1, Landroid/graphics/Canvas;
    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
    const/4 v2, -0x1
    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NoteDrawView;->base:Landroid/graphics/Bitmap;
    if-eqz v2, :no_base
    new-instance v3, Landroid/graphics/Rect;
    const/4 v4, 0x0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NoteDrawView;->getWidth()I
    move-result v5
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/NoteDrawView;->getHeight()I
    move-result v6
    invoke-direct {v3, v4, v4, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V
    const/4 v4, 0x0
    iget-object v5, p0, Lde/telekom/epub/ui/activities/NoteDrawView;->imagePaint:Landroid/graphics/Paint;
    invoke-virtual {v1, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :no_base
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NoteDrawView;->path:Landroid/graphics/Path;
    iget-object v3, p0, Lde/telekom/epub/ui/activities/NoteDrawView;->paint:Landroid/graphics/Paint;
    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
    return-object v0

    :empty
    const/4 v0, 0x0
    return-object v0
.end method
