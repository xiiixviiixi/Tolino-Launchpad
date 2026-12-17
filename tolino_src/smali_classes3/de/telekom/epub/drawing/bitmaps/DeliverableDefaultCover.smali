.class public Lde/telekom/epub/drawing/bitmaps/DeliverableDefaultCover;
.super Ljava/lang/Object;
.source "DeliverableDefaultCover.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    const-class v0, Lde/telekom/epub/drawing/bitmaps/DeliverableDefaultCover;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/drawing/bitmaps/DeliverableDefaultCover;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static drawBitmap(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap$Config;IIZ)Landroid/graphics/Bitmap;
    .locals 9

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    move v6, p5

    move v7, p6

    move/from16 v8, p7

    .line 32
    invoke-static/range {v0 .. v8}, Lde/telekom/epub/drawing/bitmaps/DeliverableDefaultCover;->drawBitmap(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap$Config;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public static drawBitmap(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap$Config;IIZ)Landroid/graphics/Bitmap;
    .locals 7

    const/4 p4, 0x0

    if-eqz p0, :cond_5

    const/4 v0, 0x1

    if-lt p6, v0, :cond_5

    if-ge p7, v0, :cond_0

    goto/16 :goto_1

    .line 41
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f090019

    .line 42
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    int-to-float v2, v1

    int-to-float p6, p6

    div-float/2addr v2, p6

    int-to-float p6, p7

    mul-float p6, p6, v2

    float-to-int p6, p6

    const-string p7, ""

    if-nez p1, :cond_1

    move-object p1, p7

    :cond_1
    if-nez p2, :cond_2

    const p2, 0x7f0e0160

    .line 51
    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    :cond_2
    move-object v5, p2

    if-nez p3, :cond_3

    move-object v6, p7

    goto :goto_0

    :cond_3
    move-object v6, p3

    :goto_0
    if-nez p5, :cond_4

    .line 57
    sget-object p5, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    .line 61
    :cond_4
    new-instance p2, Landroid/graphics/Rect;

    const/4 p3, 0x0

    invoke-direct {p2, p3, p3, v1, p6}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 64
    :try_start_0
    invoke-static {v1, p6, p5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p4

    .line 65
    sget-object p3, Lde/telekom/epub/drawing/bitmaps/DeliverableDefaultCover;->LOG_TAG:Ljava/lang/String;

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string p7, "width="

    invoke-virtual {p5, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p7, "; height="

    invoke-virtual {p5, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-static {p3, p5}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    new-instance p3, Landroid/graphics/Canvas;

    invoke-direct {p3, p4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 67
    invoke-static {v0, p3, p2, p8}, Lde/telekom/epub/drawing/bitmaps/DeliverableDefaultCover;->drawBookBackground(Landroid/content/res/Resources;Landroid/graphics/Canvas;Landroid/graphics/Rect;Z)V

    if-nez p8, :cond_5

    move-object v1, p0

    move-object v2, v0

    move-object v3, p3

    move-object v4, p2

    .line 69
    invoke-static/range {v1 .. v6}, Lde/telekom/epub/drawing/bitmaps/DeliverableDefaultCover;->drawTextLines(Landroid/content/Context;Landroid/content/res/Resources;Landroid/graphics/Canvas;Landroid/graphics/Rect;Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    invoke-static {p0, v0, p3, p2}, Lde/telekom/epub/drawing/bitmaps/DeliverableDefaultCover;->drawDividerLine(Landroid/content/Context;Landroid/content/res/Resources;Landroid/graphics/Canvas;Landroid/graphics/Rect;)V

    .line 71
    invoke-static {p0, v0, p3, p2, p1}, Lde/telekom/epub/drawing/bitmaps/DeliverableDefaultCover;->drawTextBody(Landroid/content/Context;Landroid/content/res/Resources;Landroid/graphics/Canvas;Landroid/graphics/Rect;Ljava/lang/String;)V

    .line 72
    invoke-static {p0, v0, p3, p2}, Lde/telekom/epub/drawing/bitmaps/DeliverableDefaultCover;->drawTolinoLogo(Landroid/content/Context;Landroid/content/res/Resources;Landroid/graphics/Canvas;Landroid/graphics/Rect;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 75
    invoke-static {p0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    :cond_5
    :goto_1
    return-object p4
.end method

.method private static drawBookBackground(Landroid/content/res/Resources;Landroid/graphics/Canvas;Landroid/graphics/Rect;Z)V
    .locals 1

    .line 100
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    if-eqz p3, :cond_0

    const p3, 0x7f05005b

    .line 102
    invoke-virtual {p0, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_0

    :cond_0
    const p3, 0x7f05005a

    .line 104
    invoke-virtual {p0, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setColor(I)V

    .line 106
    :goto_0
    invoke-virtual {p1, p2, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    return-void
.end method

.method private static drawDividerLine(Landroid/content/Context;Landroid/content/res/Resources;Landroid/graphics/Canvas;Landroid/graphics/Rect;)V
    .locals 6

    .line 87
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    const p0, 0x7f050036

    .line 88
    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0

    invoke-virtual {v5, p0}, Landroid/graphics/Paint;->setColor(I)V

    const p0, 0x7f090006

    .line 89
    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v5, p0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p0, 0x7f09000f

    .line 91
    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    const v0, 0x7f090010

    .line 92
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    const v1, 0x7f090007

    .line 93
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    .line 94
    invoke-virtual {p3}, Landroid/graphics/Rect;->width()I

    move-result p3

    sub-int/2addr p3, p0

    sub-int/2addr p3, v0

    int-to-float v1, p0

    int-to-float v4, p1

    add-int/2addr p0, p3

    int-to-float v3, p0

    move-object v0, p2

    move v2, v4

    .line 96
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawNoCoverText(Landroid/content/Context;Landroid/content/res/Resources;Landroid/graphics/Canvas;Landroid/graphics/Rect;Ljava/lang/String;)V
    .locals 10

    const v0, 0x7f05005d

    .line 111
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    const v1, 0x7f09000a

    .line 113
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const v2, 0x7f090009

    .line 114
    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    const v3, 0x7f090017

    .line 115
    invoke-virtual {p1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    const v4, 0x7f09000b

    .line 116
    invoke-virtual {p1, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v4

    const v5, 0x7f09000c

    .line 117
    invoke-virtual {p1, v5}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v5

    .line 118
    invoke-virtual {p3}, Landroid/graphics/Rect;->width()I

    move-result v6

    sub-int/2addr v6, v4

    sub-int/2addr v6, v5

    .line 119
    new-instance v5, Landroid/graphics/Rect;

    iget v7, p3, Landroid/graphics/Rect;->left:I

    iget v8, p3, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v8, v2

    sub-int/2addr v8, v1

    iget v9, p3, Landroid/graphics/Rect;->right:I

    iget p3, p3, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p3, v1

    invoke-direct {v5, v7, v8, v9, p3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 122
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3}, Landroid/graphics/Paint;-><init>()V

    const v1, 0x7f05005c

    .line 123
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {p3, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 124
    invoke-virtual {p2, v5, p3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 126
    new-instance p1, Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/views/TelekomTextView;-><init>(Landroid/content/Context;)V

    .line 127
    invoke-virtual {p1, p4}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 128
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setSingleLine()V

    .line 129
    sget-object p0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p0}, Lde/telekom/epub/ui/views/TelekomTextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    int-to-float p0, v3

    const/4 p3, 0x0

    .line 130
    invoke-virtual {p1, p3, p0}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextSize(IF)V

    .line 131
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextColor(I)V

    const/16 p0, 0x10

    .line 132
    invoke-virtual {p1, p0}, Lde/telekom/epub/ui/views/TelekomTextView;->setGravity(I)V

    .line 133
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TelekomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p0

    const/4 p4, 0x1

    .line 134
    invoke-virtual {p0, p4}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 136
    invoke-virtual {p1, p4}, Lde/telekom/epub/ui/views/TelekomTextView;->setDrawingCacheEnabled(Z)V

    const/4 p0, -0x2

    .line 137
    invoke-static {p0, p3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p0

    const/high16 p4, 0x40000000    # 2.0f

    .line 138
    invoke-static {v2, p4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p4

    .line 137
    invoke-virtual {p1, p0, p4}, Lde/telekom/epub/ui/views/TelekomTextView;->measure(II)V

    .line 139
    invoke-virtual {p1, p3, p3, v6, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->layout(IIII)V

    .line 140
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TelekomTextView;->getMeasuredWidth()I

    move-result p0

    sub-int/2addr v6, p0

    div-int/lit8 v6, v6, 0x2

    .line 141
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TelekomTextView;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object p0

    iget p4, v5, Landroid/graphics/Rect;->left:I

    add-int/2addr p4, v6

    add-int/2addr p4, v4

    int-to-float p4, p4

    iget v0, v5, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {p2, p0, p4, v0, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 144
    invoke-virtual {p1, p3}, Lde/telekom/epub/ui/views/TelekomTextView;->setDrawingCacheEnabled(Z)V

    return-void
.end method

.method private static drawTextBody(Landroid/content/Context;Landroid/content/res/Resources;Landroid/graphics/Canvas;Landroid/graphics/Rect;Ljava/lang/String;)V
    .locals 15

    move-object/from16 v0, p1

    move-object/from16 v1, p3

    const v2, 0x7f050046

    .line 148
    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    const v3, 0x7f09000e

    .line 149
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v6

    const v3, 0x7f090012

    .line 150
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    .line 151
    sget-boolean v4, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v4, :cond_0

    .line 152
    sget-object v4, Lde/telekom/epub/drawing/bitmaps/DeliverableDefaultCover;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "textBodySize="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const v4, 0x7f09000f

    .line 154
    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v10

    const v4, 0x7f090010

    .line 155
    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v4

    const v5, 0x7f090011

    .line 156
    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v11

    const v5, 0x7f09000d

    .line 157
    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 158
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Rect;->width()I

    move-result v5

    sub-int/2addr v5, v10

    sub-int v12, v5, v4

    .line 160
    new-instance v13, Lde/telekom/epub/ui/views/TelekomTextView;

    move-object v4, p0

    invoke-direct {v13, p0}, Lde/telekom/epub/ui/views/TelekomTextView;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    const/4 v14, 0x1

    .line 161
    invoke-virtual {v13, v4, v14}, Lde/telekom/epub/ui/views/TelekomTextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 162
    invoke-virtual {v13, v6}, Lde/telekom/epub/ui/views/TelekomTextView;->setLines(I)V

    int-to-float v7, v3

    const/4 v3, 0x0

    .line 163
    invoke-virtual {v13, v3, v7}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextSize(IF)V

    const/16 v4, 0x30

    .line 164
    invoke-virtual {v13, v4}, Lde/telekom/epub/ui/views/TelekomTextView;->setGravity(I)V

    .line 165
    invoke-virtual {v13, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextColor(I)V

    const/4 v2, 0x0

    const v4, 0x3f8ccccd    # 1.1f

    .line 166
    invoke-virtual {v13, v2, v4}, Lde/telekom/epub/ui/views/TelekomTextView;->setLineSpacing(FF)V

    .line 168
    invoke-virtual {v13}, Lde/telekom/epub/ui/views/TelekomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v8

    .line 169
    sget-boolean v2, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v2, :cond_1

    .line 170
    sget-object v2, Lde/telekom/epub/drawing/bitmaps/DeliverableDefaultCover;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "paint.density="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v8, Landroid/text/TextPaint;->density:F

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v5, "; canvas.getDensity():"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Canvas;->getDensity()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    :cond_1
    invoke-virtual {v8, v14}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 174
    sget-object v9, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    move-object/from16 v4, p4

    move v5, v12

    invoke-static/range {v4 .. v9}, Lde/telekom/epub/drawing/DrawingUtils;->generateShortenedText(Ljava/lang/String;IIFLandroid/text/TextPaint;Landroid/text/TextUtils$TruncateAt;)Ljava/lang/String;

    move-result-object v2

    .line 176
    invoke-virtual {v13, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 177
    invoke-virtual {v13, v14}, Lde/telekom/epub/ui/views/TelekomTextView;->setDrawingCacheEnabled(Z)V

    add-int/lit8 v12, v12, 0xa

    const/high16 v2, 0x40000000    # 2.0f

    .line 178
    invoke-static {v12, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 179
    invoke-static {v0, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 178
    invoke-virtual {v13, v4, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->measure(II)V

    .line 180
    invoke-virtual {v13, v3, v3, v12, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->layout(IIII)V

    .line 181
    invoke-virtual {v13}, Lde/telekom/epub/ui/views/TelekomTextView;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object v0

    iget v2, v1, Landroid/graphics/Rect;->left:I

    add-int/2addr v2, v10

    int-to-float v2, v2

    iget v1, v1, Landroid/graphics/Rect;->top:I

    add-int/2addr v1, v11

    int-to-float v1, v1

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    move-object/from16 v5, p2

    invoke-virtual {v5, v0, v2, v1, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 183
    invoke-virtual {v13, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setDrawingCacheEnabled(Z)V

    return-void
.end method

.method private static drawTextLines(Landroid/content/Context;Landroid/content/res/Resources;Landroid/graphics/Canvas;Landroid/graphics/Rect;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    const v0, 0x7f05005e

    .line 188
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    const v1, 0x7f090017

    .line 189
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    const v2, 0x7f090014

    .line 190
    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    const v3, 0x7f090015

    .line 191
    invoke-virtual {p1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    const v4, 0x7f090016

    .line 192
    invoke-virtual {p1, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v4

    const v5, 0x7f090013

    .line 193
    invoke-virtual {p1, v5}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    .line 194
    invoke-virtual {p3}, Landroid/graphics/Rect;->width()I

    move-result v5

    sub-int/2addr v5, v2

    sub-int/2addr v5, v3

    .line 196
    new-instance v3, Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/views/TelekomTextView;-><init>(Landroid/content/Context;)V

    .line 197
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, " "

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 198
    invoke-virtual {v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setSingleLine()V

    .line 199
    sget-object p0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, p0}, Lde/telekom/epub/ui/views/TelekomTextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    int-to-float p0, v1

    const/4 p4, 0x0

    .line 200
    invoke-virtual {v3, p4, p0}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextSize(IF)V

    const/16 p0, 0x30

    .line 201
    invoke-virtual {v3, p0}, Lde/telekom/epub/ui/views/TelekomTextView;->setGravity(I)V

    .line 202
    invoke-virtual {v3}, Lde/telekom/epub/ui/views/TelekomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p0

    .line 203
    invoke-virtual {v3, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextColor(I)V

    const/4 p5, 0x1

    .line 204
    invoke-virtual {p0, p5}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 206
    invoke-virtual {v3, p5}, Lde/telekom/epub/ui/views/TelekomTextView;->setDrawingCacheEnabled(Z)V

    const/high16 p0, 0x40000000    # 2.0f

    .line 207
    invoke-static {v5, p0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p5

    .line 208
    invoke-static {p1, p0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p0

    .line 207
    invoke-virtual {v3, p5, p0}, Lde/telekom/epub/ui/views/TelekomTextView;->measure(II)V

    .line 209
    invoke-virtual {v3, p4, p4, v5, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->layout(IIII)V

    .line 210
    invoke-virtual {v3}, Lde/telekom/epub/ui/views/TelekomTextView;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object p0

    iget p1, p3, Landroid/graphics/Rect;->left:I

    add-int/2addr p1, v2

    int-to-float p1, p1

    iget p3, p3, Landroid/graphics/Rect;->top:I

    add-int/2addr p3, v4

    int-to-float p3, p3

    new-instance p5, Landroid/graphics/Paint;

    invoke-direct {p5}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {p2, p0, p1, p3, p5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 212
    invoke-virtual {v3, p4}, Lde/telekom/epub/ui/views/TelekomTextView;->setDrawingCacheEnabled(Z)V

    return-void
.end method

.method private static drawTolinoLogo(Landroid/content/Context;Landroid/content/res/Resources;Landroid/graphics/Canvas;Landroid/graphics/Rect;)V
    .locals 2

    const p0, 0x7f070116

    .line 81
    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 82
    check-cast p0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    .line 83
    invoke-virtual {p3}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-virtual {p3}, Landroid/graphics/Rect;->height()I

    move-result p3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    sub-int/2addr p3, v1

    const v1, 0x7f090008

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    sub-int/2addr p3, p1

    int-to-float p1, p3

    const/4 p3, 0x0

    invoke-virtual {p2, p0, v0, p1, p3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-void
.end method
