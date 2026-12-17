.class public Lde/telekom/epub/drawing/bitmaps/DeliverableDefaultCoverThumbnail;
.super Ljava/lang/Object;
.source "DeliverableDefaultCoverThumbnail.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static drawBitmap(Landroid/content/Context;Landroid/graphics/Bitmap$Config;II)Landroid/graphics/Bitmap;
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    const/4 v1, 0x1

    if-lt p2, v1, :cond_2

    if-ge p3, v1, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    .line 27
    sget-object p1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    .line 30
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 33
    new-instance v2, Landroid/graphics/Rect;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v3, p2, p3}, Landroid/graphics/Rect;-><init>(IIII)V

    const v3, 0x7f0e0161

    .line 34
    invoke-virtual {p0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 37
    :try_start_0
    invoke-static {p2, p3, p1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 38
    new-instance p1, Landroid/graphics/Canvas;

    invoke-direct {p1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 40
    invoke-static {v1, p1, v2}, Lde/telekom/epub/drawing/bitmaps/DeliverableDefaultCoverThumbnail;->drawBookBackground(Landroid/content/res/Resources;Landroid/graphics/Canvas;Landroid/graphics/Rect;)V

    .line 42
    invoke-static {p0, v1, p1, v2, v3}, Lde/telekom/epub/drawing/bitmaps/DeliverableDefaultCoverThumbnail;->drawNoCoverText(Landroid/content/Context;Landroid/content/res/Resources;Landroid/graphics/Canvas;Landroid/graphics/Rect;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 44
    invoke-static {p0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    return-object v0
.end method

.method private static drawBookBackground(Landroid/content/res/Resources;Landroid/graphics/Canvas;Landroid/graphics/Rect;)V
    .locals 2

    .line 51
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const v1, 0x7f05005a

    .line 52
    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setColor(I)V

    .line 53
    invoke-virtual {p1, p2, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    return-void
.end method

.method private static drawNoCoverBackground(Landroid/content/Context;Landroid/content/res/Resources;Landroid/graphics/Canvas;Landroid/graphics/Rect;)V
    .locals 4

    const p0, 0x7f060148

    .line 59
    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    const v0, 0x7f060147

    .line 62
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 64
    new-instance v1, Landroid/graphics/Rect;

    iget v2, p3, Landroid/graphics/Rect;->left:I

    iget v3, p3, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v3, v0

    sub-int/2addr v3, p0

    iget v0, p3, Landroid/graphics/Rect;->right:I

    iget p3, p3, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p3, p0

    invoke-direct {v1, v2, v3, v0, p3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 66
    new-instance p0, Landroid/graphics/Paint;

    invoke-direct {p0}, Landroid/graphics/Paint;-><init>()V

    const p3, 0x7f05005c

    .line 67
    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 68
    invoke-virtual {p2, v1, p0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    return-void
.end method

.method private static drawNoCoverText(Landroid/content/Context;Landroid/content/res/Resources;Landroid/graphics/Canvas;Landroid/graphics/Rect;Ljava/lang/String;)V
    .locals 7

    const v0, 0x7f050046

    .line 73
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    const v1, 0x7f090018

    .line 75
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const v2, 0x7f0602d6

    .line 76
    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    const v3, 0x7f06014a

    .line 78
    invoke-virtual {p1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    const v4, 0x7f060149

    .line 80
    invoke-virtual {p1, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    const v5, 0x7f060148

    .line 83
    invoke-virtual {p1, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    const v6, 0x7f060147

    .line 85
    invoke-virtual {p1, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    .line 87
    invoke-virtual {p3}, Landroid/graphics/Rect;->height()I

    move-result v6

    sub-int/2addr v6, v5

    sub-int/2addr v6, p1

    .line 88
    invoke-virtual {p3}, Landroid/graphics/Rect;->width()I

    move-result p1

    sub-int/2addr p1, v4

    sub-int/2addr p1, v4

    .line 90
    new-instance v5, Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-direct {v5, p0}, Lde/telekom/epub/ui/views/TelekomTextView;-><init>(Landroid/content/Context;)V

    .line 92
    invoke-virtual {v5, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setLines(I)V

    int-to-float p0, v2

    const/4 v1, 0x0

    .line 93
    invoke-virtual {v5, v1, p0}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextSize(IF)V

    const/16 p0, 0x11

    .line 94
    invoke-virtual {v5, p0}, Lde/telekom/epub/ui/views/TelekomTextView;->setGravity(I)V

    .line 95
    invoke-virtual {v5, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextColor(I)V

    .line 96
    invoke-virtual {v5}, Lde/telekom/epub/ui/views/TelekomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p0

    const/4 v0, 0x1

    .line 97
    invoke-virtual {p0, v0}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 99
    invoke-virtual {v5, p4}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 101
    invoke-virtual {v5, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setDrawingCacheEnabled(Z)V

    const/high16 p0, 0x40000000    # 2.0f

    .line 103
    invoke-static {p1, p0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p4

    .line 104
    invoke-static {v6, p0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p0

    .line 103
    invoke-virtual {v5, p4, p0}, Lde/telekom/epub/ui/views/TelekomTextView;->measure(II)V

    .line 105
    invoke-virtual {v5, v1, v1, p1, v6}, Lde/telekom/epub/ui/views/TelekomTextView;->layout(IIII)V

    .line 107
    invoke-virtual {v5}, Lde/telekom/epub/ui/views/TelekomTextView;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object p0

    iget p1, p3, Landroid/graphics/Rect;->left:I

    add-int/2addr p1, v4

    int-to-float p1, p1

    iget p3, p3, Landroid/graphics/Rect;->top:I

    add-int/2addr p3, v3

    int-to-float p3, p3

    new-instance p4, Landroid/graphics/Paint;

    invoke-direct {p4}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {p2, p0, p1, p3, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 110
    invoke-virtual {v5, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setDrawingCacheEnabled(Z)V

    return-void
.end method

.method public static drawOnCanvas(Landroid/content/Context;Landroid/graphics/Canvas;Landroid/graphics/Rect;)V
    .locals 1

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 119
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 121
    invoke-static {v0, p1, p2}, Lde/telekom/epub/drawing/bitmaps/DeliverableDefaultCoverThumbnail;->drawBookBackground(Landroid/content/res/Resources;Landroid/graphics/Canvas;Landroid/graphics/Rect;)V

    .line 122
    invoke-static {p0, v0, p1, p2}, Lde/telekom/epub/drawing/bitmaps/DeliverableDefaultCoverThumbnail;->drawNoCoverBackground(Landroid/content/Context;Landroid/content/res/Resources;Landroid/graphics/Canvas;Landroid/graphics/Rect;)V

    :cond_1
    :goto_0
    return-void
.end method
