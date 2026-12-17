.class public Lde/telekom/epub/ui/utils/IconFontUtils;
.super Ljava/lang/Object;
.source "IconFontUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createCheckboxDrawable(Landroid/content/Context;)Landroid/graphics/drawable/StateListDrawable;
    .locals 3

    .line 106
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f090002

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    const v1, 0x7f0e02f9

    const v2, 0x7f0e02fa

    invoke-static {p0, v1, v2, v0}, Lde/telekom/epub/ui/utils/IconFontUtils;->createStateListDrawable(Landroid/content/Context;III)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p0

    return-object p0
.end method

.method public static createFontIconDrawable(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 42
    new-instance v0, Lcom/shamanland/fonticon/FontIconDrawable;

    invoke-direct {v0}, Lcom/shamanland/fonticon/FontIconDrawable;-><init>()V

    .line 43
    sget-object v1, Lde/telekom/epub/R$styleable;->IconStyle:[I

    const v2, 0x7f0f01ce

    invoke-virtual {p0, v2, v1}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object v1

    const/4 v2, 0x1

    const/high16 v3, -0x1000000

    .line 44
    invoke-virtual {v1, v2, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/shamanland/fonticon/FontIconDrawable;->setTextColor(I)V

    int-to-float p2, p2

    .line 45
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 46
    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    const/4 v3, 0x2

    .line 45
    invoke-static {v3, p2, v2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p2

    const/4 v2, 0x0

    cmpl-float v2, p2, v2

    if-lez v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    const/high16 v2, 0x41c00000    # 24.0f

    .line 47
    invoke-virtual {v1, p2, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    :goto_0
    invoke-virtual {v0, p2}, Lcom/shamanland/fonticon/FontIconDrawable;->setTextSize(F)V

    .line 48
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/shamanland/fonticon/FontIconDrawable;->setText(Ljava/lang/String;)V

    .line 49
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    return-object v0
.end method

.method public static createFontIconDrawableWithoutContext(Landroid/content/res/Resources;II)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 55
    new-instance p2, Lcom/shamanland/fonticon/FontIconDrawable;

    invoke-direct {p2}, Lcom/shamanland/fonticon/FontIconDrawable;-><init>()V

    const/high16 v0, -0x1000000

    .line 56
    invoke-virtual {p2, v0}, Lcom/shamanland/fonticon/FontIconDrawable;->setTextColor(I)V

    .line 57
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x2

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-static {v1, v2, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    invoke-virtual {p2, v0}, Lcom/shamanland/fonticon/FontIconDrawable;->setTextSize(F)V

    .line 58
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/shamanland/fonticon/FontIconDrawable;->setText(Ljava/lang/String;)V

    return-object p2
.end method

.method public static createIconFontSpannableString(Landroid/content/Context;II)Landroid/text/SpannableString;
    .locals 6

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "<img/>"

    aput-object v3, v1, v2

    .line 130
    invoke-virtual {p0, p1, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 131
    new-instance v1, Landroid/text/SpannableString;

    invoke-direct {v1, p1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 132
    new-instance v4, Lde/telekom/epub/drawing/DrawableSpan;

    const/16 v5, 0xe

    invoke-static {p0, p2, v5}, Lde/telekom/epub/ui/utils/IconFontUtils;->createFontIconDrawable(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-direct {v4, p0, v0}, Lde/telekom/epub/drawing/DrawableSpan;-><init>(Landroid/graphics/drawable/Drawable;I)V

    .line 134
    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_0

    add-int/lit8 p1, p0, 0x6

    .line 138
    :try_start_0
    invoke-virtual {v1, v4, p0, p1, v2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 141
    invoke-virtual {p0}, Ljava/lang/IndexOutOfBoundsException;->printStackTrace()V

    :cond_0
    :goto_0
    return-object v1
.end method

.method public static createIconFontSpannableString(Landroid/content/Context;III)Landroid/text/SpannableString;
    .locals 7

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "<img/>"

    aput-object v2, v0, v1

    const/4 v3, 0x1

    const-string v4, "<img2/>"

    aput-object v4, v0, v3

    .line 159
    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 160
    new-instance v0, Landroid/text/SpannableString;

    invoke-direct {v0, p1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 162
    new-instance v5, Lde/telekom/epub/drawing/DrawableSpan;

    const/16 v6, 0x14

    invoke-static {p0, p2, v6}, Lde/telekom/epub/ui/utils/IconFontUtils;->createFontIconDrawable(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-direct {v5, p2, v3}, Lde/telekom/epub/drawing/DrawableSpan;-><init>(Landroid/graphics/drawable/Drawable;I)V

    .line 163
    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    add-int/lit8 v2, p2, 0x6

    .line 164
    invoke-virtual {v0, v5, p2, v2, v1}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 166
    new-instance p2, Lde/telekom/epub/drawing/DrawableSpan;

    invoke-static {p0, p3, v6}, Lde/telekom/epub/ui/utils/IconFontUtils;->createFontIconDrawable(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-direct {p2, p0, v3}, Lde/telekom/epub/drawing/DrawableSpan;-><init>(Landroid/graphics/drawable/Drawable;I)V

    .line 167
    invoke-virtual {p1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    add-int/lit8 p1, p0, 0x7

    .line 168
    invoke-virtual {v0, p2, p0, p1, v1}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    return-object v0
.end method

.method public static createIconFontSpannableString(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;)Landroid/text/SpannableString;
    .locals 3

    .line 120
    new-instance v0, Landroid/text/SpannableString;

    invoke-direct {v0, p1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 121
    new-instance v1, Lde/telekom/epub/drawing/DrawableSpan;

    const/16 v2, 0xe

    invoke-static {p0, p2, v2}, Lde/telekom/epub/ui/utils/IconFontUtils;->createFontIconDrawable(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    const/4 p2, 0x1

    invoke-direct {v1, p0, p2}, Lde/telekom/epub/drawing/DrawableSpan;-><init>(Landroid/graphics/drawable/Drawable;I)V

    .line 123
    invoke-virtual {p1, p3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    .line 124
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr p1, p0

    const/4 p2, 0x0

    invoke-virtual {v0, v1, p0, p1, p2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    return-object v0
.end method

.method public static createLayerDrawable(Landroid/content/Context;IIZ)Landroid/graphics/drawable/LayerDrawable;
    .locals 1

    const/4 v0, 0x0

    .line 89
    invoke-static {p0, p1, p2, p3, v0}, Lde/telekom/epub/ui/utils/IconFontUtils;->createLayerDrawable(Landroid/content/Context;IIZI)Landroid/graphics/drawable/LayerDrawable;

    move-result-object p0

    return-object p0
.end method

.method public static createLayerDrawable(Landroid/content/Context;IIZI)Landroid/graphics/drawable/LayerDrawable;
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    .line 85
    invoke-static/range {v0 .. v5}, Lde/telekom/epub/ui/utils/IconFontUtils;->createLayerDrawable(Landroid/content/Context;IIZIZ)Landroid/graphics/drawable/LayerDrawable;

    move-result-object p0

    return-object p0
.end method

.method public static createLayerDrawable(Landroid/content/Context;IIZIZ)Landroid/graphics/drawable/LayerDrawable;
    .locals 10

    const/4 v0, 0x2

    new-array v0, v0, [Landroid/graphics/drawable/Drawable;

    const/16 v1, 0x24

    const/16 v2, 0x14

    if-lez p4, :cond_0

    move v3, p4

    goto :goto_0

    :cond_0
    if-eqz p3, :cond_1

    const/16 v3, 0x24

    goto :goto_0

    :cond_1
    const/16 v3, 0x14

    .line 66
    :goto_0
    invoke-static {p0, p1, v3}, Lde/telekom/epub/ui/utils/IconFontUtils;->createFontIconDrawable(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v0, v3

    if-eqz p3, :cond_2

    .line 68
    aget-object p1, v0, v3

    const/4 v4, -0x1

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, v4, v5}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_1

    .line 70
    :cond_2
    aget-object p1, v0, v3

    const/16 v4, 0x55

    invoke-virtual {p1, v4}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :goto_1
    if-lez p4, :cond_3

    goto :goto_2

    :cond_3
    if-eqz p3, :cond_4

    const/16 p4, 0x24

    goto :goto_2

    :cond_4
    const/16 p4, 0x14

    .line 72
    :goto_2
    invoke-static {p0, p2, p4}, Lde/telekom/epub/ui/utils/IconFontUtils;->createFontIconDrawable(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    const/4 p1, 0x1

    aput-object p0, v0, p1

    if-eqz p5, :cond_5

    .line 74
    aget-object p0, v0, p1

    const/16 p2, 0x7f

    invoke-virtual {p0, p2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 76
    :cond_5
    new-instance p0, Landroid/graphics/drawable/LayerDrawable;

    invoke-direct {p0, v0}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 78
    invoke-virtual {p0, v3}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p2

    .line 79
    invoke-virtual {p0, p1}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    const/4 v5, 0x1

    .line 80
    iget p3, p1, Landroid/graphics/Rect;->left:I

    iget p4, p2, Landroid/graphics/Rect;->left:I

    sub-int v6, p3, p4

    iget p1, p1, Landroid/graphics/Rect;->top:I

    iget p2, p2, Landroid/graphics/Rect;->top:I

    sub-int v7, p1, p2

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v4, p0

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/drawable/LayerDrawable;->setLayerInset(IIIII)V

    return-object p0
.end method

.method public static createRadiobuttonDrawable(Landroid/content/Context;)Landroid/graphics/drawable/StateListDrawable;
    .locals 3

    .line 116
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f090003

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    const v1, 0x7f0e0326

    const v2, 0x7f0e0327

    invoke-static {p0, v1, v2, v0}, Lde/telekom/epub/ui/utils/IconFontUtils;->createStateListDrawable(Landroid/content/Context;III)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p0

    return-object p0
.end method

.method public static createStateListDrawable(Landroid/content/Context;III)Landroid/graphics/drawable/StateListDrawable;
    .locals 4

    .line 94
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const/4 v1, 0x1

    new-array v1, v1, [I

    const/4 v2, 0x0

    const v3, 0x10100a0

    aput v3, v1, v2

    .line 99
    invoke-static {p0, p2, p3}, Lde/telekom/epub/ui/utils/IconFontUtils;->createFontIconDrawable(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {v0, v1, p2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 100
    sget-object p2, Landroid/util/StateSet;->WILD_CARD:[I

    invoke-static {p0, p1, p3}, Lde/telekom/epub/ui/utils/IconFontUtils;->createFontIconDrawable(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {v0, p2, p0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method public static createSwitchDrawable(Landroid/content/Context;)Landroid/graphics/drawable/StateListDrawable;
    .locals 3

    .line 111
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f090002

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    const v1, 0x7f0e0339

    const v2, 0x7f0e033a

    invoke-static {p0, v1, v2, v0}, Lde/telekom/epub/ui/utils/IconFontUtils;->createStateListDrawable(Landroid/content/Context;III)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p0

    return-object p0
.end method

.method public static drawableToBitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    .locals 5

    .line 174
    instance-of v0, p0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_0

    .line 175
    check-cast p0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 178
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 180
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v2, -0x1

    .line 181
    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 182
    invoke-virtual {v1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {p0, v4, v4, v2, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 183
    invoke-virtual {p0, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-object v0
.end method

.method public static init([Ljava/lang/String;)V
    .locals 0

    .line 36
    invoke-static {p0}, Lcom/shamanland/fonticon/FontIconTypefaceHolder;->init([Ljava/lang/String;)V

    return-void
.end method
