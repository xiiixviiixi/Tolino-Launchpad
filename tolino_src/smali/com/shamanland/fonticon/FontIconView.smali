.class public Lcom/shamanland/fonticon/FontIconView;
.super Landroid/widget/CheckedTextView;
.source "FontIconView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/shamanland/fonticon/FontIconView$SavedState;
    }
.end annotation


# static fields
.field private static final SNAPSHOT:Z = false

.field private static sAttrs:[I


# instance fields
.field private mAutoMirrored:Z

.field private mFontNumber:I

.field private mNeedMirroring:Z

.field private final mOldValuesSaver:Ljava/lang/Runnable;

.field private mOverridePressed:Z

.field private mPressedGlowColor:I

.field private mPressedGlowRadius:F

.field private mPressedOldShadowColor:I

.field private mPressedOldShadowDx:F

.field private mPressedOldShadowDy:F

.field private mPressedOldShadowRadius:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 53
    invoke-direct {p0, p1}, Landroid/widget/CheckedTextView;-><init>(Landroid/content/Context;)V

    .line 131
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconView;->isInEditMode()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 132
    iput-object p1, p0, Lcom/shamanland/fonticon/FontIconView;->mOldValuesSaver:Ljava/lang/Runnable;

    goto :goto_0

    .line 136
    :cond_0
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x10

    if-ge p1, v0, :cond_1

    .line 137
    new-instance p1, Lcom/shamanland/fonticon/FontIconView$1;

    invoke-direct {p1, p0}, Lcom/shamanland/fonticon/FontIconView$1;-><init>(Lcom/shamanland/fonticon/FontIconView;)V

    iput-object p1, p0, Lcom/shamanland/fonticon/FontIconView;->mOldValuesSaver:Ljava/lang/Runnable;

    goto :goto_0

    .line 144
    :cond_1
    new-instance p1, Lcom/shamanland/fonticon/FontIconView$2;

    invoke-direct {p1, p0}, Lcom/shamanland/fonticon/FontIconView$2;-><init>(Lcom/shamanland/fonticon/FontIconView;)V

    iput-object p1, p0, Lcom/shamanland/fonticon/FontIconView;->mOldValuesSaver:Ljava/lang/Runnable;

    .line 153
    :goto_0
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconView;->getPaint()Landroid/text/TextPaint;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setSubpixelText(Z)V

    .line 55
    invoke-direct {p0}, Lcom/shamanland/fonticon/FontIconView;->initDefaults()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 59
    invoke-direct {p0, p1, p2}, Landroid/widget/CheckedTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 131
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconView;->isInEditMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 132
    iput-object v0, p0, Lcom/shamanland/fonticon/FontIconView;->mOldValuesSaver:Ljava/lang/Runnable;

    goto :goto_0

    .line 136
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x10

    if-ge v0, v1, :cond_1

    .line 137
    new-instance v0, Lcom/shamanland/fonticon/FontIconView$1;

    invoke-direct {v0, p0}, Lcom/shamanland/fonticon/FontIconView$1;-><init>(Lcom/shamanland/fonticon/FontIconView;)V

    iput-object v0, p0, Lcom/shamanland/fonticon/FontIconView;->mOldValuesSaver:Ljava/lang/Runnable;

    goto :goto_0

    .line 144
    :cond_1
    new-instance v0, Lcom/shamanland/fonticon/FontIconView$2;

    invoke-direct {v0, p0}, Lcom/shamanland/fonticon/FontIconView$2;-><init>(Lcom/shamanland/fonticon/FontIconView;)V

    iput-object v0, p0, Lcom/shamanland/fonticon/FontIconView;->mOldValuesSaver:Ljava/lang/Runnable;

    .line 153
    :goto_0
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setSubpixelText(Z)V

    .line 61
    invoke-direct {p0, p1, p2}, Lcom/shamanland/fonticon/FontIconView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 62
    invoke-direct {p0}, Lcom/shamanland/fonticon/FontIconView;->initDefaults()V

    :cond_2
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 67
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/CheckedTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 131
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconView;->isInEditMode()Z

    move-result p3

    if-eqz p3, :cond_0

    const/4 p3, 0x0

    .line 132
    iput-object p3, p0, Lcom/shamanland/fonticon/FontIconView;->mOldValuesSaver:Ljava/lang/Runnable;

    goto :goto_0

    .line 136
    :cond_0
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x10

    if-ge p3, v0, :cond_1

    .line 137
    new-instance p3, Lcom/shamanland/fonticon/FontIconView$1;

    invoke-direct {p3, p0}, Lcom/shamanland/fonticon/FontIconView$1;-><init>(Lcom/shamanland/fonticon/FontIconView;)V

    iput-object p3, p0, Lcom/shamanland/fonticon/FontIconView;->mOldValuesSaver:Ljava/lang/Runnable;

    goto :goto_0

    .line 144
    :cond_1
    new-instance p3, Lcom/shamanland/fonticon/FontIconView$2;

    invoke-direct {p3, p0}, Lcom/shamanland/fonticon/FontIconView$2;-><init>(Lcom/shamanland/fonticon/FontIconView;)V

    iput-object p3, p0, Lcom/shamanland/fonticon/FontIconView;->mOldValuesSaver:Ljava/lang/Runnable;

    .line 153
    :goto_0
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconView;->getPaint()Landroid/text/TextPaint;

    move-result-object p3

    const/4 v0, 0x1

    invoke-virtual {p3, v0}, Landroid/text/TextPaint;->setSubpixelText(Z)V

    .line 69
    invoke-direct {p0, p1, p2}, Lcom/shamanland/fonticon/FontIconView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 70
    invoke-direct {p0}, Lcom/shamanland/fonticon/FontIconView;->initDefaults()V

    :cond_2
    return-void
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)Z
    .locals 4

    .line 75
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 84
    :cond_0
    sget-object v1, Lcom/shamanland/fonticon/R$styleable;->FontIconView:[I

    invoke-virtual {p1, p2, v1, v0, v0}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v1

    if-nez v1, :cond_1

    return v0

    .line 94
    :cond_1
    :try_start_0
    sget v2, Lcom/shamanland/fonticon/R$styleable;->FontIconView_overridePressed:I

    invoke-virtual {v1, v2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    iput-boolean v2, p0, Lcom/shamanland/fonticon/FontIconView;->mOverridePressed:Z

    .line 95
    sget v2, Lcom/shamanland/fonticon/R$styleable;->FontIconView_pressedGlowColor:I

    invoke-virtual {v1, v2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v2

    iput v2, p0, Lcom/shamanland/fonticon/FontIconView;->mPressedGlowColor:I

    .line 96
    sget v2, Lcom/shamanland/fonticon/R$styleable;->FontIconView_pressedGlowRadius:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v2

    iput v2, p0, Lcom/shamanland/fonticon/FontIconView;->mPressedGlowRadius:F

    .line 97
    sget v2, Lcom/shamanland/fonticon/R$styleable;->FontIconView_viewFontNumber:I

    invoke-virtual {v1, v2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    iput v2, p0, Lcom/shamanland/fonticon/FontIconView;->mFontNumber:I

    .line 98
    invoke-static {v2}, Lcom/shamanland/fonticon/FontIconTypefaceHolder;->getTypeface(I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/shamanland/fonticon/FontIconView;->setTypeface(Landroid/graphics/Typeface;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 100
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 103
    sget-object v1, Lcom/shamanland/fonticon/R$styleable;->FontIconDrawable:[I

    invoke-virtual {p1, p2, v1, v0, v0}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    if-nez p1, :cond_2

    return v0

    .line 113
    :cond_2
    :try_start_1
    sget p2, Lcom/shamanland/fonticon/R$styleable;->FontIconDrawable_autoMirrored:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/shamanland/fonticon/FontIconView;->mAutoMirrored:Z

    .line 114
    sget p2, Lcom/shamanland/fonticon/R$styleable;->FontIconDrawable_needMirroring:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/shamanland/fonticon/FontIconView;->mNeedMirroring:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 116
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p2

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 117
    throw p2

    :catchall_1
    move-exception p1

    .line 100
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 101
    throw p1
.end method

.method private initDefaults()V
    .locals 2

    const/4 v0, 0x0

    .line 123
    iput-boolean v0, p0, Lcom/shamanland/fonticon/FontIconView;->mOverridePressed:Z

    .line 124
    iput v0, p0, Lcom/shamanland/fonticon/FontIconView;->mPressedGlowColor:I

    const/4 v1, 0x0

    .line 125
    iput v1, p0, Lcom/shamanland/fonticon/FontIconView;->mPressedGlowRadius:F

    .line 126
    iput v0, p0, Lcom/shamanland/fonticon/FontIconView;->mFontNumber:I

    return-void
.end method


# virtual methods
.method protected dispatchSetPressed(Z)V
    .locals 3

    .line 211
    invoke-super {p0, p1}, Landroid/widget/CheckedTextView;->dispatchSetPressed(Z)V

    .line 213
    iget-boolean v0, p0, Lcom/shamanland/fonticon/FontIconView;->mOverridePressed:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 218
    iget-object p1, p0, Lcom/shamanland/fonticon/FontIconView;->mOldValuesSaver:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 219
    iget p1, p0, Lcom/shamanland/fonticon/FontIconView;->mPressedGlowRadius:F

    iget v0, p0, Lcom/shamanland/fonticon/FontIconView;->mPressedGlowColor:I

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v1, v0}, Lcom/shamanland/fonticon/FontIconView;->setShadowLayer(FFFI)V

    goto :goto_0

    .line 221
    :cond_1
    iget p1, p0, Lcom/shamanland/fonticon/FontIconView;->mPressedOldShadowRadius:F

    iget v0, p0, Lcom/shamanland/fonticon/FontIconView;->mPressedOldShadowDx:F

    iget v1, p0, Lcom/shamanland/fonticon/FontIconView;->mPressedOldShadowDy:F

    iget v2, p0, Lcom/shamanland/fonticon/FontIconView;->mPressedOldShadowColor:I

    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/shamanland/fonticon/FontIconView;->setShadowLayer(FFFI)V

    :goto_0
    return-void
.end method

.method public isAutoMirrored()Z
    .locals 1

    .line 37
    iget-boolean v0, p0, Lcom/shamanland/fonticon/FontIconView;->mAutoMirrored:Z

    return v0
.end method

.method public isNeedMirroring()Z
    .locals 1

    .line 45
    iget-boolean v0, p0, Lcom/shamanland/fonticon/FontIconView;->mNeedMirroring:Z

    return v0
.end method

.method protected needMirroring()Z
    .locals 2

    .line 174
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x11

    if-ge v0, v1, :cond_0

    .line 176
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconView;->isNeedMirroring()Z

    move-result v0

    return v0

    .line 178
    :cond_0
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconView;->isAutoMirrored()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconView;->getLayoutDirection()I

    move-result v0

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 190
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconView;->needMirroring()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 196
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 197
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    const/high16 v1, -0x40800000    # -1.0f

    const/high16 v2, 0x3f800000    # 1.0f

    .line 198
    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 202
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/CheckedTextView;->onDraw(Landroid/graphics/Canvas;)V

    if-eqz v0, :cond_1

    .line 205
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_1
    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 1

    .line 242
    check-cast p1, Lcom/shamanland/fonticon/FontIconView$SavedState;

    .line 244
    invoke-virtual {p1}, Lcom/shamanland/fonticon/FontIconView$SavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/widget/CheckedTextView;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 245
    iget-boolean p1, p1, Lcom/shamanland/fonticon/FontIconView$SavedState;->checked:Z

    invoke-virtual {p0, p1}, Lcom/shamanland/fonticon/FontIconView;->setChecked(Z)V

    .line 246
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconView;->requestLayout()V

    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    const/4 v0, 0x1

    .line 234
    invoke-virtual {p0, v0}, Lcom/shamanland/fonticon/FontIconView;->setFreezesText(Z)V

    .line 235
    new-instance v0, Lcom/shamanland/fonticon/FontIconView$SavedState;

    invoke-super {p0}, Landroid/widget/CheckedTextView;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/shamanland/fonticon/FontIconView$SavedState;-><init>(Landroid/os/Parcelable;)V

    .line 236
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconView;->isChecked()Z

    move-result v1

    iput-boolean v1, v0, Lcom/shamanland/fonticon/FontIconView$SavedState;->checked:Z

    return-object v0
.end method

.method public performClick()Z
    .locals 1

    .line 227
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconView;->toggle()V

    .line 228
    invoke-super {p0}, Landroid/widget/CheckedTextView;->performClick()Z

    move-result v0

    return v0
.end method

.method protected saveOldValues()V
    .locals 1

    .line 157
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-static {v0}, Lcom/shamanland/fonticon/TextPaintHelper;->getShadowColor(Landroid/text/TextPaint;)I

    move-result v0

    iput v0, p0, Lcom/shamanland/fonticon/FontIconView;->mPressedOldShadowColor:I

    .line 158
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-static {v0}, Lcom/shamanland/fonticon/TextPaintHelper;->getShadowRadius(Landroid/text/TextPaint;)F

    move-result v0

    iput v0, p0, Lcom/shamanland/fonticon/FontIconView;->mPressedOldShadowRadius:F

    .line 159
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-static {v0}, Lcom/shamanland/fonticon/TextPaintHelper;->getShadowDx(Landroid/text/TextPaint;)F

    move-result v0

    iput v0, p0, Lcom/shamanland/fonticon/FontIconView;->mPressedOldShadowDx:F

    .line 160
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-static {v0}, Lcom/shamanland/fonticon/TextPaintHelper;->getShadowDy(Landroid/text/TextPaint;)F

    move-result v0

    iput v0, p0, Lcom/shamanland/fonticon/FontIconView;->mPressedOldShadowDy:F

    return-void
.end method

.method protected saveOldValuesJB()V
    .locals 1

    .line 165
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconView;->getShadowColor()I

    move-result v0

    iput v0, p0, Lcom/shamanland/fonticon/FontIconView;->mPressedOldShadowColor:I

    .line 166
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconView;->getShadowRadius()F

    move-result v0

    iput v0, p0, Lcom/shamanland/fonticon/FontIconView;->mPressedOldShadowRadius:F

    .line 167
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconView;->getShadowDx()F

    move-result v0

    iput v0, p0, Lcom/shamanland/fonticon/FontIconView;->mPressedOldShadowDx:F

    .line 168
    invoke-virtual {p0}, Lcom/shamanland/fonticon/FontIconView;->getShadowDy()F

    move-result v0

    iput v0, p0, Lcom/shamanland/fonticon/FontIconView;->mPressedOldShadowDy:F

    return-void
.end method

.method public setAutoMirrored(Z)V
    .locals 0

    .line 41
    iput-boolean p1, p0, Lcom/shamanland/fonticon/FontIconView;->mAutoMirrored:Z

    return-void
.end method

.method public setNeedMirroring(Z)V
    .locals 0

    .line 49
    iput-boolean p1, p0, Lcom/shamanland/fonticon/FontIconView;->mNeedMirroring:Z

    return-void
.end method
