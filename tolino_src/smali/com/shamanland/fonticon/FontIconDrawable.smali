.class public Lcom/shamanland/fonticon/FontIconDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "FontIconDrawable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/shamanland/fonticon/FontIconDrawable$MethodGetLayoutDirection;,
        Lcom/shamanland/fonticon/FontIconDrawable$SavedState;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final SNAPSHOT:Z = false


# instance fields
.field private mAutoMirrored:Z

.field private mBoundsChanged:Z

.field private mFontNumber:I

.field private mNeedMirroring:Z

.field private mPaint:Landroid/text/TextPaint;

.field private mRect:Landroid/graphics/Rect;

.field private mRestoring:Z

.field private mText:Ljava/lang/String;

.field private mTextColor:Landroid/content/res/ColorStateList;

.field private mTextSize:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 35
    const-class v0, Lcom/shamanland/fonticon/FontIconDrawable;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/shamanland/fonticon/FontIconDrawable;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 81
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    const/4 v0, 0x0

    .line 42
    iput v0, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mFontNumber:I

    const-string v0, ""

    .line 82
    iput-object v0, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mText:Ljava/lang/String;

    .line 83
    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0}, Landroid/text/TextPaint;-><init>()V

    iput-object v0, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mPaint:Landroid/text/TextPaint;

    .line 84
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mRect:Landroid/graphics/Rect;

    .line 86
    iget-object v0, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mPaint:Landroid/text/TextPaint;

    iget v1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mFontNumber:I

    invoke-static {v1}, Lcom/shamanland/fonticon/FontIconTypefaceHolder;->getTypeface(I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 87
    iget-object v0, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mPaint:Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 88
    iget-object v0, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mPaint:Landroid/text/TextPaint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method

.method private static fitRect(Landroid/graphics/Rect;I)V
    .locals 3

    .line 158
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v0

    if-le p1, v0, :cond_0

    sub-int v0, p1, v0

    .line 160
    div-int/lit8 v1, v0, 0x2

    sub-int/2addr v0, v1

    .line 162
    iget v2, p0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v2, v1

    iput v2, p0, Landroid/graphics/Rect;->left:I

    .line 163
    iget v1, p0, Landroid/graphics/Rect;->right:I

    add-int/2addr v1, v0

    iput v1, p0, Landroid/graphics/Rect;->right:I

    .line 166
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-le p1, v0, :cond_1

    sub-int/2addr p1, v0

    .line 168
    div-int/lit8 v0, p1, 0x2

    sub-int/2addr p1, v0

    .line 170
    iget v1, p0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, v0

    iput v1, p0, Landroid/graphics/Rect;->top:I

    .line 171
    iget v0, p0, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v0, p1

    iput v0, p0, Landroid/graphics/Rect;->bottom:I

    :cond_1
    return-void
.end method

.method public static inflate(Landroid/content/Context;I)Lcom/shamanland/fonticon/FontIconDrawable;
    .locals 3

    .line 50
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 57
    :goto_0
    :try_start_0
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    .line 58
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "font-icon"

    .line 64
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 65
    new-instance v0, Lcom/shamanland/fonticon/FontIconDrawable;

    invoke-direct {v0}, Lcom/shamanland/fonticon/FontIconDrawable;-><init>()V

    .line 66
    invoke-static {p1}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Lcom/shamanland/fonticon/FontIconDrawable;->inflate(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object v0

    .line 69
    :cond_1
    new-instance p0, Landroid/view/InflateException;

    invoke-direct {p0, v1}, Landroid/view/InflateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 78
    :cond_2
    new-instance p0, Landroid/view/InflateException;

    invoke-direct {p0}, Landroid/view/InflateException;-><init>()V

    throw p0

    :catch_0
    move-exception p0

    .line 75
    new-instance p1, Landroid/view/InflateException;

    invoke-direct {p1, p0}, Landroid/view/InflateException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :catch_1
    move-exception p0

    .line 73
    new-instance p1, Landroid/view/InflateException;

    invoke-direct {p1, p0}, Landroid/view/InflateException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    .line 52
    :cond_3
    new-instance p0, Landroid/view/InflateException;

    invoke-direct {p0}, Landroid/view/InflateException;-><init>()V

    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method

.method private updatePaint()V
    .locals 1

    const/4 v0, 0x0

    .line 128
    invoke-direct {p0, v0, v0}, Lcom/shamanland/fonticon/FontIconDrawable;->updatePaint(ZZ)V

    return-void
.end method

.method private updatePaint(ZZ)V
    .locals 5

    .line 132
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconDrawable;->getState()[I

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/shamanland/fonticon/FontIconDrawable;->updatePaintColor([I)Z

    move-result v0

    .line 136
    iget-object v1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mPaint:Landroid/text/TextPaint;

    invoke-virtual {v1}, Landroid/text/TextPaint;->getTextSize()F

    move-result v1

    .line 137
    iget v2, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mTextSize:F

    .line 139
    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    .line 140
    iget-object v1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mPaint:Landroid/text/TextPaint;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_1

    if-eqz p1, :cond_2

    .line 145
    :cond_1
    iput-boolean v3, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mBoundsChanged:Z

    .line 147
    iget-object p1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mPaint:Landroid/text/TextPaint;

    iget-object v1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mText:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    iget-object v4, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mRect:Landroid/graphics/Rect;

    invoke-virtual {p1, v1, v3, v2, v4}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 148
    iget-object p1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mRect:Landroid/graphics/Rect;

    iget v1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mTextSize:F

    float-to-int v1, v1

    invoke-static {p1, v1}, Lcom/shamanland/fonticon/FontIconDrawable;->fitRect(Landroid/graphics/Rect;I)V

    .line 149
    iget-object p1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mRect:Landroid/graphics/Rect;

    invoke-virtual {p0, p1}, Lcom/shamanland/fonticon/FontIconDrawable;->setBounds(Landroid/graphics/Rect;)V

    :cond_2
    if-nez v0, :cond_3

    if-nez p2, :cond_3

    .line 152
    iget-boolean p1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mBoundsChanged:Z

    if-eqz p1, :cond_4

    .line 153
    :cond_3
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconDrawable;->invalidateSelf()V

    :cond_4
    return-void
.end method

.method private updatePaintColor([I)Z
    .locals 3

    .line 176
    iget-object v0, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mPaint:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getColor()I

    move-result v0

    .line 177
    iget-object v1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mTextColor:Landroid/content/res/ColorStateList;

    invoke-virtual {v1}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v2

    invoke-virtual {v1, p1, v2}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result p1

    if-eq v0, p1, :cond_0

    .line 180
    iget-object v0, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setColor(I)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 319
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconDrawable;->needMirroring()Z

    move-result v0

    .line 322
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    if-eqz v0, :cond_0

    .line 324
    iget-object v0, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mRect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    iget-object v1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    const/high16 v0, -0x40800000    # -1.0f

    const/high16 v1, 0x3f800000    # 1.0f

    .line 325
    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 328
    :cond_0
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 329
    iget-object v0, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mText:Ljava/lang/String;

    iget-object v1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    neg-int v1, v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    neg-int v2, v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mPaint:Landroid/text/TextPaint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 333
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 303
    iget-object v0, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 298
    iget-object v0, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    return v0
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public getPaint()Landroid/text/TextPaint;
    .locals 1

    .line 199
    iget-object v0, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mPaint:Landroid/text/TextPaint;

    return-object v0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .line 203
    iget-object v0, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mText:Ljava/lang/String;

    return-object v0
.end method

.method public getTextColor()I
    .locals 3

    .line 227
    iget-object v0, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mTextColor:Landroid/content/res/ColorStateList;

    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconDrawable;->getState()[I

    move-result-object v1

    iget-object v2, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mTextColor:Landroid/content/res/ColorStateList;

    invoke-virtual {v2}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v0

    return v0
.end method

.method public getTextColorStateList()Landroid/content/res/ColorStateList;
    .locals 1

    .line 239
    iget-object v0, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mTextColor:Landroid/content/res/ColorStateList;

    return-object v0
.end method

.method public getTextSize()F
    .locals 1

    .line 215
    iget v0, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mTextSize:F

    return v0
.end method

.method public inflate(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 95
    sget-object v0, Lcom/shamanland/fonticon/R$styleable;->FontIconDrawable:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 105
    :cond_0
    :try_start_0
    sget p2, Lcom/shamanland/fonticon/R$styleable;->FontIconDrawable_text:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mText:Ljava/lang/String;

    if-nez p2, :cond_1

    const-string p2, ""

    .line 107
    iput-object p2, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mText:Ljava/lang/String;

    .line 110
    :cond_1
    sget p2, Lcom/shamanland/fonticon/R$styleable;->FontIconDrawable_textColor:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    iput-object p2, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mTextColor:Landroid/content/res/ColorStateList;

    const/4 v0, 0x0

    if-nez p2, :cond_2

    .line 112
    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    iput-object p2, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mTextColor:Landroid/content/res/ColorStateList;

    .line 115
    :cond_2
    sget p2, Lcom/shamanland/fonticon/R$styleable;->FontIconDrawable_textSize:I

    const/high16 v1, 0x41100000    # 9.0f

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mTextSize:F

    .line 117
    sget p2, Lcom/shamanland/fonticon/R$styleable;->FontIconDrawable_autoMirrored:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mAutoMirrored:Z

    .line 118
    sget p2, Lcom/shamanland/fonticon/R$styleable;->FontIconDrawable_needMirroring:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mNeedMirroring:Z

    .line 119
    sget p2, Lcom/shamanland/fonticon/R$styleable;->FontIconDrawable_drawableFontNumber:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mFontNumber:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 121
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    const/4 p1, 0x1

    .line 124
    invoke-direct {p0, p1, p1}, Lcom/shamanland/fonticon/FontIconDrawable;->updatePaint(ZZ)V

    return-void

    :catchall_0
    move-exception p2

    .line 121
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 122
    throw p2
.end method

.method public isAutoMirrored()Z
    .locals 1

    .line 254
    iget-boolean v0, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mAutoMirrored:Z

    return v0
.end method

.method public isNeedMirroring()Z
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 263
    iget-boolean v0, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mNeedMirroring:Z

    return v0
.end method

.method public isStateful()Z
    .locals 1

    .line 189
    iget-object v0, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mTextColor:Landroid/content/res/ColorStateList;

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->isStateful()Z

    move-result v0

    return v0
.end method

.method protected needMirroring()Z
    .locals 2

    .line 309
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x13

    if-ge v0, v1, :cond_0

    .line 311
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconDrawable;->isNeedMirroring()Z

    move-result v0

    return v0

    .line 313
    :cond_0
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconDrawable;->isAutoMirrored()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/shamanland/fonticon/FontIconDrawable$MethodGetLayoutDirection;->invoke(Landroid/graphics/drawable/Drawable;)I

    move-result v0

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .locals 0

    const/4 p1, 0x1

    .line 293
    iput-boolean p1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mBoundsChanged:Z

    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 3

    .line 351
    instance-of v0, p1, Lcom/shamanland/fonticon/FontIconDrawable$SavedState;

    if-eqz v0, :cond_0

    .line 352
    check-cast p1, Lcom/shamanland/fonticon/FontIconDrawable$SavedState;

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 355
    :try_start_0
    iput-boolean v0, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mRestoring:Z

    .line 357
    iget-object v2, p1, Lcom/shamanland/fonticon/FontIconDrawable$SavedState;->text:Ljava/lang/String;

    invoke-virtual {p0, v2}, Lcom/shamanland/fonticon/FontIconDrawable;->setText(Ljava/lang/String;)V

    .line 358
    iget-object v2, p1, Lcom/shamanland/fonticon/FontIconDrawable$SavedState;->textColor:Landroid/content/res/ColorStateList;

    invoke-virtual {p0, v2}, Lcom/shamanland/fonticon/FontIconDrawable;->setTextColorStateList(Landroid/content/res/ColorStateList;)V

    .line 359
    iget v2, p1, Lcom/shamanland/fonticon/FontIconDrawable$SavedState;->textSize:F

    invoke-virtual {p0, v2}, Lcom/shamanland/fonticon/FontIconDrawable;->setTextSize(F)V

    .line 360
    iget-boolean v2, p1, Lcom/shamanland/fonticon/FontIconDrawable$SavedState;->autoMirrored:Z

    invoke-virtual {p0, v2}, Lcom/shamanland/fonticon/FontIconDrawable;->setAutoMirrored(Z)V

    .line 362
    iget-boolean p1, p1, Lcom/shamanland/fonticon/FontIconDrawable$SavedState;->needMirroring:Z

    invoke-virtual {p0, p1}, Lcom/shamanland/fonticon/FontIconDrawable;->setNeedMirroring(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 364
    iput-boolean v1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mRestoring:Z

    .line 367
    invoke-direct {p0, v0, v1}, Lcom/shamanland/fonticon/FontIconDrawable;->updatePaint(ZZ)V

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 364
    iput-boolean v1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mRestoring:Z

    .line 365
    throw p1

    :cond_0
    :goto_0
    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    .line 338
    new-instance v0, Lcom/shamanland/fonticon/FontIconDrawable$SavedState;

    sget-object v1, Landroid/view/AbsSavedState;->EMPTY_STATE:Landroid/view/AbsSavedState;

    invoke-direct {v0, v1}, Lcom/shamanland/fonticon/FontIconDrawable$SavedState;-><init>(Landroid/os/Parcelable;)V

    .line 340
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconDrawable;->getText()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/shamanland/fonticon/FontIconDrawable$SavedState;->text:Ljava/lang/String;

    .line 341
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconDrawable;->getTextColorStateList()Landroid/content/res/ColorStateList;

    move-result-object v1

    iput-object v1, v0, Lcom/shamanland/fonticon/FontIconDrawable$SavedState;->textColor:Landroid/content/res/ColorStateList;

    .line 342
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconDrawable;->getTextSize()F

    move-result v1

    iput v1, v0, Lcom/shamanland/fonticon/FontIconDrawable$SavedState;->textSize:F

    .line 343
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconDrawable;->isAutoMirrored()Z

    move-result v1

    iput-boolean v1, v0, Lcom/shamanland/fonticon/FontIconDrawable$SavedState;->autoMirrored:Z

    .line 345
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconDrawable;->isNeedMirroring()Z

    move-result v1

    iput-boolean v1, v0, Lcom/shamanland/fonticon/FontIconDrawable$SavedState;->needMirroring:Z

    return-object v0
.end method

.method protected onStateChange([I)Z
    .locals 0

    .line 194
    invoke-direct {p0, p1}, Lcom/shamanland/fonticon/FontIconDrawable;->updatePaintColor([I)Z

    move-result p1

    return p1
.end method

.method public setAlpha(I)V
    .locals 1

    .line 274
    iget-object v0, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setAlpha(I)V

    .line 275
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconDrawable;->invalidateSelf()V

    return-void
.end method

.method public setAutoMirrored(Z)V
    .locals 0

    .line 258
    iput-boolean p1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mAutoMirrored:Z

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 280
    iget-object v0, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 281
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconDrawable;->invalidateSelf()V

    return-void
.end method

.method public setNeedMirroring(Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 269
    iput-boolean p1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mNeedMirroring:Z

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 207
    :goto_0
    iput-object p1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mText:Ljava/lang/String;

    .line 209
    iget-boolean p1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mRestoring:Z

    if-nez p1, :cond_1

    const/4 p1, 0x1

    const/4 v0, 0x0

    .line 210
    invoke-direct {p0, p1, v0}, Lcom/shamanland/fonticon/FontIconDrawable;->updatePaint(ZZ)V

    :cond_1
    return-void
.end method

.method public setTextColor(I)V
    .locals 0

    .line 231
    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    iput-object p1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mTextColor:Landroid/content/res/ColorStateList;

    .line 233
    iget-boolean p1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mRestoring:Z

    if-nez p1, :cond_0

    .line 234
    invoke-direct {p0}, Lcom/shamanland/fonticon/FontIconDrawable;->updatePaint()V

    :cond_0
    return-void
.end method

.method public setTextColorStateList(Landroid/content/res/ColorStateList;)V
    .locals 0

    .line 243
    iput-object p1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mTextColor:Landroid/content/res/ColorStateList;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 245
    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    iput-object p1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mTextColor:Landroid/content/res/ColorStateList;

    .line 248
    :cond_0
    iget-boolean p1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mRestoring:Z

    if-nez p1, :cond_1

    .line 249
    invoke-direct {p0}, Lcom/shamanland/fonticon/FontIconDrawable;->updatePaint()V

    :cond_1
    return-void
.end method

.method public setTextSize(F)V
    .locals 0

    .line 219
    iput p1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mTextSize:F

    .line 221
    iget-boolean p1, p0, Lcom/shamanland/fonticon/FontIconDrawable;->mRestoring:Z

    if-nez p1, :cond_0

    .line 222
    invoke-direct {p0}, Lcom/shamanland/fonticon/FontIconDrawable;->updatePaint()V

    :cond_0
    return-void
.end method
