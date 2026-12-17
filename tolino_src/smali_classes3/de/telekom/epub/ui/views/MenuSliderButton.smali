.class public Lde/telekom/epub/ui/views/MenuSliderButton;
.super Landroid/widget/LinearLayout;
.source "MenuSliderButton.java"


# instance fields
.field private final context:Landroid/content/Context;

.field private menuButtonImage:Landroid/widget/ImageView;

.field private menuButtonLabel:Lde/telekom/epub/ui/views/TelekomTextView;

.field final scale:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 105
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 106
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->context:Landroid/content/Context;

    .line 107
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->scale:F

    const/4 p1, 0x0

    .line 108
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/MenuSliderButton;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 142
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 143
    iput-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->context:Landroid/content/Context;

    .line 144
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->scale:F

    .line 145
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/views/MenuSliderButton;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method private getParameterFromXml(Landroid/util/AttributeSet;)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    .line 225
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->context:Landroid/content/Context;

    sget-object v1, Lde/telekom/epub/R$styleable;->MenuSliderButton:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 v0, 0x2

    const/4 v1, -0x1

    .line 228
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    if-le v0, v1, :cond_1

    .line 230
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setMenuButtonImageResource(I)V

    :cond_1
    const/4 v0, 0x3

    const/high16 v2, -0x40800000    # -1.0f

    .line 234
    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    const/4 v3, 0x1

    .line 235
    invoke-virtual {p1, v3, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v2

    float-to-int v2, v2

    const/4 v4, -0x2

    if-ge v0, v3, :cond_2

    const/4 v0, -0x2

    :cond_2
    if-ge v2, v3, :cond_3

    const/4 v2, -0x2

    .line 243
    :cond_3
    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v4, v0, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 245
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/views/MenuSliderButton;->setMenuButtonImageLayoutParameter(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v0, 0x8

    .line 248
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    if-le v0, v1, :cond_4

    .line 250
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setMenuButtonLabelText(I)V

    :cond_4
    const/4 v0, 0x6

    const/high16 v2, 0x41400000    # 12.0f

    .line 254
    iget v4, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->scale:F

    mul-float v4, v4, v2

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v4, v2

    invoke-virtual {p1, v0, v4}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    .line 256
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setMenuButtonLabelSize(I)V

    const/4 v0, 0x4

    const/high16 v2, -0x1000000

    .line 259
    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    .line 260
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setMenuButtonLabelColor(I)V

    const/4 v0, 0x5

    .line 264
    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    .line 265
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setMenuButtonLabelColorList(Landroid/content/res/ColorStateList;)V

    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 268
    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    if-le v0, v1, :cond_5

    .line 270
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setMenuButtonGap(I)V

    :cond_5
    const/4 v0, 0x7

    .line 273
    invoke-virtual {p1, v0, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    invoke-static {v0}, Lde/telekom/epub/ui/utils/TelekomTypeface;->getTelekomTypefaceById(I)Lde/telekom/epub/ui/utils/TelekomTypeface;

    move-result-object v0

    .line 275
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setMenuButtonLabelTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V

    .line 276
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private init(Landroid/util/AttributeSet;)V
    .locals 1

    .line 281
    invoke-direct {p0}, Lde/telekom/epub/ui/views/MenuSliderButton;->initMenuSliderButton()V

    .line 282
    invoke-direct {p0}, Lde/telekom/epub/ui/views/MenuSliderButton;->initImage()V

    .line 283
    invoke-direct {p0}, Lde/telekom/epub/ui/views/MenuSliderButton;->initLabel()V

    .line 284
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/MenuSliderButton;->getParameterFromXml(Landroid/util/AttributeSet;)V

    .line 285
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonImage:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->addView(Landroid/view/View;I)V

    .line 286
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->addView(Landroid/view/View;I)V

    return-void
.end method

.method private initImage()V
    .locals 3

    .line 291
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonImage:Landroid/widget/ImageView;

    .line 292
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 293
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonImage:Landroid/widget/ImageView;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 295
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonImage:Landroid/widget/ImageView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setDuplicateParentStateEnabled(Z)V

    return-void
.end method

.method private initLabel()V
    .locals 3

    .line 300
    new-instance v0, Lde/telekom/epub/ui/views/TelekomTextView;

    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    .line 301
    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setSingleLine()V

    .line 302
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 303
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 305
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setDuplicateParentStateEnabled(Z)V

    return-void
.end method

.method private initMenuSliderButton()V
    .locals 1

    const/4 v0, 0x1

    .line 310
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MenuSliderButton;->setOrientation(I)V

    return-void
.end method


# virtual methods
.method public getMenuButtonGap()I
    .locals 1

    .line 157
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonImage:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getPaddingBottom()I

    move-result v0

    return v0
.end method

.method public getMenuButtonImageDrawable()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 167
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonImage:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public getMenuButtonImageLayoutParameter()Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 180
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonImage:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public getMenuButtonLabelColor()Landroid/content/res/ColorStateList;
    .locals 1

    .line 192
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomTextView;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object v0

    return-object v0
.end method

.method public getMenuButtonLabelSize()F
    .locals 1

    .line 204
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomTextView;->getTextSize()F

    move-result v0

    return v0
.end method

.method public getMenuButtonLabelText()Ljava/lang/String;
    .locals 1

    .line 214
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public setMenuButtonGap(I)V
    .locals 2

    .line 323
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v1, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonImage:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    .line 324
    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 325
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonImage:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 326
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderButton;->invalidate()V

    return-void
.end method

.method public setMenuButtonGapResource(I)V
    .locals 1

    .line 332
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderButton;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setMenuButtonGap(I)V

    return-void
.end method

.method public setMenuButtonImageBitmap(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 343
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonImage:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public setMenuButtonImageDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 354
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonImage:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setMenuButtonImageLayoutParameter(Landroid/view/ViewGroup$LayoutParams;)V
    .locals 1

    .line 370
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonImage:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setMenuButtonImageResource(I)V
    .locals 1

    .line 381
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonImage:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method public setMenuButtonLabelColor(I)V
    .locals 1

    .line 394
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextColor(I)V

    return-void
.end method

.method public setMenuButtonLabelColorList(Landroid/content/res/ColorStateList;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 408
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    :cond_0
    return-void
.end method

.method public setMenuButtonLabelSize(I)V
    .locals 2

    if-lez p1, :cond_0

    .line 423
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    int-to-float p1, p1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTextSize(IF)V

    .line 424
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    goto :goto_0

    .line 426
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public setMenuButtonLabelSizeResource(I)V
    .locals 1

    .line 432
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MenuSliderButton;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/MenuSliderButton;->setMenuButtonLabelSize(I)V

    return-void
.end method

.method public setMenuButtonLabelText(I)V
    .locals 1

    .line 443
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(I)V

    return-void
.end method

.method public setMenuButtonLabelText(Ljava/lang/String;)V
    .locals 1

    .line 454
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setMenuButtonLabelTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V
    .locals 1

    .line 459
    iget-object v0, p0, Lde/telekom/epub/ui/views/MenuSliderButton;->menuButtonLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setTelekomTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V

    return-void
.end method
