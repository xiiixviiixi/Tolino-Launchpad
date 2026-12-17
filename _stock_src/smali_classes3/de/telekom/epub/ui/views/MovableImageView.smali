.class public Lde/telekom/epub/ui/views/MovableImageView;
.super Landroid/widget/LinearLayout;
.source "MovableImageView.java"


# static fields
.field protected static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private currentXPosition:I

.field private currentYPosition:I

.field private imageView:Landroid/widget/ImageView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    const-class v0, Lde/telekom/epub/ui/views/MovableImageView;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/views/MovableImageView;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 35
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/views/MovableImageView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method private getParameterFromXml(Landroid/util/AttributeSet;)V
    .locals 5

    .line 91
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MovableImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/R$styleable;->MovableImageView:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 v0, 0x2

    const/4 v1, -0x1

    .line 93
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    if-le v0, v1, :cond_0

    .line 95
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MovableImageView;->setImageResource(I)V

    :cond_0
    const/4 v0, 0x3

    const/high16 v2, -0x40800000    # -1.0f

    .line 98
    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    const/4 v3, 0x0

    .line 100
    invoke-virtual {p1, v3, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v3

    float-to-int v3, v3

    const/4 v4, -0x2

    if-le v0, v1, :cond_1

    const/4 v0, -0x2

    :cond_1
    if-le v3, v1, :cond_2

    const/4 v3, -0x2

    .line 107
    :cond_2
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v0, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 108
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/views/MovableImageView;->setImageLayoutParameter(Landroid/widget/LinearLayout$LayoutParams;)V

    const/4 v0, 0x1

    .line 110
    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    if-le v0, v1, :cond_3

    .line 113
    invoke-virtual {p0, v0, v0, v0, v0}, Lde/telekom/epub/ui/views/MovableImageView;->setImagePadding(IIII)V

    .line 115
    :cond_3
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private init(Landroid/util/AttributeSet;)V
    .locals 0

    .line 120
    invoke-direct {p0}, Lde/telekom/epub/ui/views/MovableImageView;->initView()V

    .line 121
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/MovableImageView;->getParameterFromXml(Landroid/util/AttributeSet;)V

    return-void
.end method

.method private initView()V
    .locals 2

    .line 126
    new-instance v0, Landroid/widget/ImageView;

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MovableImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/ui/views/MovableImageView;->imageView:Landroid/widget/ImageView;

    .line 127
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 129
    iget-object v1, p0, Lde/telekom/epub/ui/views/MovableImageView;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    iget-object v0, p0, Lde/telekom/epub/ui/views/MovableImageView;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/MovableImageView;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public getCurrentXPosition()I
    .locals 1

    .line 40
    iget v0, p0, Lde/telekom/epub/ui/views/MovableImageView;->currentXPosition:I

    return v0
.end method

.method public getCurrentYPosition()I
    .locals 1

    .line 45
    iget v0, p0, Lde/telekom/epub/ui/views/MovableImageView;->currentYPosition:I

    return v0
.end method

.method public getImageDrawable()Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 50
    iget-object v0, p0, Lde/telekom/epub/ui/views/MovableImageView;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public getImageHeight()I
    .locals 1

    .line 55
    iget-object v0, p0, Lde/telekom/epub/ui/views/MovableImageView;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getHeight()I

    move-result v0

    return v0
.end method

.method public getImageLayoutParameter()Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 60
    iget-object v0, p0, Lde/telekom/epub/ui/views/MovableImageView;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public getImagePaddingBottom()I
    .locals 1

    .line 65
    iget-object v0, p0, Lde/telekom/epub/ui/views/MovableImageView;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getPaddingBottom()I

    move-result v0

    return v0
.end method

.method public getImagePaddingLeft()I
    .locals 1

    .line 70
    iget-object v0, p0, Lde/telekom/epub/ui/views/MovableImageView;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getPaddingLeft()I

    move-result v0

    return v0
.end method

.method public getImagePaddingRight()I
    .locals 1

    .line 75
    iget-object v0, p0, Lde/telekom/epub/ui/views/MovableImageView;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getPaddingRight()I

    move-result v0

    return v0
.end method

.method public getImagePaddingTop()I
    .locals 1

    .line 80
    iget-object v0, p0, Lde/telekom/epub/ui/views/MovableImageView;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getPaddingTop()I

    move-result v0

    return v0
.end method

.method public getImageWidth()I
    .locals 1

    .line 85
    iget-object v0, p0, Lde/telekom/epub/ui/views/MovableImageView;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    return v0
.end method

.method public intersects(Landroid/graphics/Rect;)Z
    .locals 3

    .line 135
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MovableImageView;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 138
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 139
    iget-object v2, p0, Lde/telekom/epub/ui/views/MovableImageView;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {p1, v0}, Landroid/graphics/Rect;->intersects(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public moveTo(IIII)V
    .locals 1

    .line 144
    iput p1, p0, Lde/telekom/epub/ui/views/MovableImageView;->currentXPosition:I

    .line 145
    iput p2, p0, Lde/telekom/epub/ui/views/MovableImageView;->currentYPosition:I

    .line 147
    iget-object v0, p0, Lde/telekom/epub/ui/views/MovableImageView;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr p1, v0

    sub-int/2addr p1, p3

    neg-int p1, p1

    .line 148
    iget-object p3, p0, Lde/telekom/epub/ui/views/MovableImageView;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p3}, Landroid/widget/ImageView;->getHeight()I

    move-result p3

    div-int/lit8 p3, p3, 0x2

    sub-int/2addr p2, p3

    sub-int/2addr p2, p4

    neg-int p2, p2

    .line 150
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/views/MovableImageView;->scrollTo(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public setImageBitmap(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 174
    iget-object v0, p0, Lde/telekom/epub/ui/views/MovableImageView;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 179
    iget-object v0, p0, Lde/telekom/epub/ui/views/MovableImageView;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setImageLayoutParameter(Landroid/widget/LinearLayout$LayoutParams;)V
    .locals 1

    .line 184
    iget-object v0, p0, Lde/telekom/epub/ui/views/MovableImageView;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setImagePadding(IIII)V
    .locals 1

    .line 189
    iget-object v0, p0, Lde/telekom/epub/ui/views/MovableImageView;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/widget/ImageView;->setPadding(IIII)V

    return-void
.end method

.method public setImageResource(I)V
    .locals 1

    .line 194
    iget-object v0, p0, Lde/telekom/epub/ui/views/MovableImageView;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method public setIndicatorOnTouchListener(Landroid/view/View$OnTouchListener;)V
    .locals 1

    .line 199
    iget-object v0, p0, Lde/telekom/epub/ui/views/MovableImageView;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public wasHit(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 204
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/MovableImageView;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 207
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 208
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2}, Landroid/graphics/Point;-><init>()V

    .line 209
    iget-object v3, p0, Lde/telekom/epub/ui/views/MovableImageView;->imageView:Landroid/widget/ImageView;

    invoke-virtual {v3, v0, v2}, Landroid/widget/ImageView;->getGlobalVisibleRect(Landroid/graphics/Rect;Landroid/graphics/Point;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {v0, v2, p1}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method
