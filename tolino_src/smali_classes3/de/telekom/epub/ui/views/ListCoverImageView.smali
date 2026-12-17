.class public Lde/telekom/epub/ui/views/ListCoverImageView;
.super Landroid/view/View;
.source "ListCoverImageView.java"

# interfaces
.implements Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;


# static fields
.field private static final IMAGE_LOAD_FAIL_COUNTER_THRESHOLD:I = 0x3

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private cloudIndicator:Landroid/graphics/drawable/Drawable;

.field private cloudIndicatorHeight:I

.field private cloudIndicatorOffsetRight:I

.field private cloudIndicatorOffsetTop:I

.field private cloudIndicatorWidth:I

.field private coverBitmap:Landroid/graphics/Bitmap;

.field private coverUri:Ljava/lang/String;

.field private defaultBitmap:Landroid/graphics/Bitmap;

.field private imageLoadFailCounter:I

.field private imageProvider:Lde/telekom/epub/provider/CoverImageProvider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lde/telekom/epub/provider/CoverImageProvider<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private isCoverLoaded:Z

.field private isInCloud:Z

.field private isLastRead:Z

.field private lastReadIndicator:Landroid/graphics/drawable/Drawable;

.field private lastReadIndicatorHeight:I

.field private lastReadIndicatorOffsetTop:I

.field private lastReadIndicatorPaddingRight:I

.field private lastReadIndicatorWidth:I

.field private outlinePaint:Landroid/graphics/Paint;

.field private outlineWidth:I

.field private publishingType:Lde/telekom/epub/business/types/PublishingType;

.field private rectCoverDest:Landroid/graphics/Rect;

.field private rectIndicatorCloud:Landroid/graphics/Rect;

.field private rectIndicatorLastRead:Landroid/graphics/Rect;

.field private rectOutline:Landroid/graphics/Rect;

.field private useUrlExtension:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    const-class v0, Lde/telekom/epub/ui/views/ListCoverImageView;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/views/ListCoverImageView;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 83
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 39
    iput p1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->imageLoadFailCounter:I

    const/4 v0, 0x1

    .line 43
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->useUrlExtension:Z

    const/4 v0, 0x0

    .line 44
    iput-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    .line 45
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->isCoverLoaded:Z

    .line 53
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->isLastRead:Z

    .line 69
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectCoverDest:Landroid/graphics/Rect;

    .line 70
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectIndicatorLastRead:Landroid/graphics/Rect;

    .line 71
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectIndicatorCloud:Landroid/graphics/Rect;

    .line 84
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/views/ListCoverImageView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 99
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 39
    iput p1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->imageLoadFailCounter:I

    const/4 p3, 0x1

    .line 43
    iput-boolean p3, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->useUrlExtension:Z

    const/4 p3, 0x0

    .line 44
    iput-object p3, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    .line 45
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->isCoverLoaded:Z

    .line 53
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->isLastRead:Z

    .line 69
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectCoverDest:Landroid/graphics/Rect;

    .line 70
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectIndicatorLastRead:Landroid/graphics/Rect;

    .line 71
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectIndicatorCloud:Landroid/graphics/Rect;

    .line 100
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/views/ListCoverImageView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method private drawBitmap(Landroid/graphics/Canvas;)V
    .locals 3

    .line 105
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ListCoverImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 106
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsNightmodeEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 107
    new-instance v1, Landroid/graphics/ColorMatrixColorFilter;

    sget-object v2, Lde/telekom/epub/utils/BitmapUtils;->INVERTMATRIX:[F

    invoke-direct {v1, v2}, Landroid/graphics/ColorMatrixColorFilter;-><init>([F)V

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 109
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectCoverDest:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    const/4 v1, 0x0

    .line 110
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setDither(Z)V

    .line 111
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method private drawCoverOutline(Landroid/graphics/Canvas;)V
    .locals 6

    .line 116
    iget-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectOutline:Landroid/graphics/Rect;

    if-nez v0, :cond_0

    .line 117
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectOutline:Landroid/graphics/Rect;

    .line 119
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectOutline:Landroid/graphics/Rect;

    iget-object v1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectCoverDest:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    iget v2, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->outlineWidth:I

    sub-int/2addr v1, v2

    iget-object v2, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectCoverDest:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    iget v3, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->outlineWidth:I

    sub-int/2addr v2, v3

    iget-object v3, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectCoverDest:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    iget v4, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->outlineWidth:I

    add-int/2addr v3, v4

    iget-object v4, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectCoverDest:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    iget v5, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->outlineWidth:I

    add-int/2addr v4, v5

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    .line 121
    iget-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectOutline:Landroid/graphics/Rect;

    iget-object v1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->outlinePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    return-void
.end method

.method private drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;Landroid/graphics/Rect;)V
    .locals 0

    if-eqz p2, :cond_1

    if-eqz p3, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 129
    :cond_0
    invoke-virtual {p2, p3}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    const/4 p3, 0x1

    .line 130
    invoke-virtual {p2, p3}, Landroid/graphics/drawable/Drawable;->setDither(Z)V

    .line 131
    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private drawIndicator(Landroid/graphics/Canvas;)V
    .locals 2

    .line 336
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->isLastRead:Z

    if-eqz v0, :cond_0

    .line 337
    iget-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->lastReadIndicator:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectIndicatorLastRead:Landroid/graphics/Rect;

    invoke-direct {p0, p1, v0, v1}, Lde/telekom/epub/ui/views/ListCoverImageView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;Landroid/graphics/Rect;)V

    .line 339
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->isInCloud:Z

    if-eqz v0, :cond_1

    .line 340
    iget-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->cloudIndicator:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectIndicatorCloud:Landroid/graphics/Rect;

    invoke-direct {p0, p1, v0, v1}, Lde/telekom/epub/ui/views/ListCoverImageView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;Landroid/graphics/Rect;)V

    :cond_1
    return-void
.end method

.method private getCoverBitmap()Landroid/graphics/Bitmap;
    .locals 10

    .line 300
    iget-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->coverUri:Ljava/lang/String;

    if-eqz v0, :cond_1

    const-string v2, ""

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v4, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->publishingType:Lde/telekom/epub/business/types/PublishingType;

    if-nez v4, :cond_0

    goto :goto_0

    .line 303
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->imageLoadFailCounter:I

    const/4 v2, 0x3

    if-ge v0, v2, :cond_1

    .line 304
    iget-object v2, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    iget-object v3, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->coverUri:Ljava/lang/String;

    iget-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectCoverDest:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v6

    iget-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectCoverDest:Landroid/graphics/Rect;

    .line 305
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v7

    sget-object v8, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iget-boolean v9, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->useUrlExtension:Z

    move-object v5, p0

    .line 304
    invoke-virtual/range {v2 .. v9}, Lde/telekom/epub/provider/CoverImageProvider;->getImage(Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;IILandroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_1

    :cond_1
    :goto_0
    move-object v0, v1

    :goto_1
    if-eqz v0, :cond_2

    .line 310
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 311
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->defaultBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 312
    :cond_3
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ListCoverImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectCoverDest:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    iget-object v3, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectCoverDest:Landroid/graphics/Rect;

    .line 313
    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    .line 312
    invoke-static {v0, v1, v2, v3}, Lde/telekom/epub/drawing/bitmaps/DeliverableDefaultCoverThumbnail;->drawBitmap(Landroid/content/Context;Landroid/graphics/Bitmap$Config;II)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->defaultBitmap:Landroid/graphics/Bitmap;

    .line 315
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->defaultBitmap:Landroid/graphics/Bitmap;

    :cond_5
    return-object v0
.end method

.method private hasCoverContentChanged(Ljava/lang/String;)Z
    .locals 3

    .line 264
    iget-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->coverUri:Ljava/lang/String;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    if-eqz p1, :cond_1

    .line 265
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1

    :cond_2
    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    :goto_1
    return v1
.end method

.method private init(Landroid/util/AttributeSet;)V
    .locals 2

    .line 139
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ListCoverImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/R$styleable;->CoverImageView:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 140
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/ListCoverImageView;->initIndicatorIcons(Landroid/content/res/TypedArray;)V

    const/16 v0, 0x2d

    const/4 v1, 0x0

    .line 142
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->outlineWidth:I

    const/16 v0, 0x2c

    const/4 v1, -0x1

    .line 143
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    if-eq v0, v1, :cond_0

    .line 145
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->outlinePaint:Landroid/graphics/Paint;

    .line 146
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 148
    iput-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->outlinePaint:Landroid/graphics/Paint;

    .line 150
    :goto_0
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private initIndicatorIcons(Landroid/content/res/TypedArray;)V
    .locals 4

    .line 158
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/ListCoverImageView;->initIndicatorSizes(Landroid/content/res/TypedArray;)V

    .line 160
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ListCoverImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f0e02f2

    const v1, 0x7f0e02f1

    const/4 v2, 0x1

    const/16 v3, 0x18

    invoke-static {p1, v0, v1, v2, v3}, Lde/telekom/epub/ui/utils/IconFontUtils;->createLayerDrawable(Landroid/content/Context;IIZI)Landroid/graphics/drawable/LayerDrawable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->lastReadIndicator:Landroid/graphics/drawable/Drawable;

    .line 163
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ListCoverImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f0e02ff

    const v1, 0x7f0e02fe

    const/16 v3, 0x13

    invoke-static {p1, v0, v1, v2, v3}, Lde/telekom/epub/ui/utils/IconFontUtils;->createLayerDrawable(Landroid/content/Context;IIZI)Landroid/graphics/drawable/LayerDrawable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->cloudIndicator:Landroid/graphics/drawable/Drawable;

    .line 165
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->cloudIndicatorWidth:I

    .line 166
    sget-boolean p1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p1, :cond_0

    .line 167
    sget-object p1, Lde/telekom/epub/ui/views/ListCoverImageView;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "cloudIndicatorWidth 2 = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->cloudIndicatorWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method private initIndicatorSizes(Landroid/content/res/TypedArray;)V
    .locals 2

    const/16 v0, 0x25

    const/4 v1, 0x0

    .line 174
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->lastReadIndicatorWidth:I

    const/16 v0, 0x21

    .line 176
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->lastReadIndicatorHeight:I

    const/16 v0, 0x22

    .line 178
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->lastReadIndicatorOffsetTop:I

    const/16 v0, 0x23

    .line 180
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->lastReadIndicatorPaddingRight:I

    const/16 v0, 0xa

    .line 184
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->cloudIndicatorHeight:I

    const/16 v0, 0xc

    .line 185
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->cloudIndicatorOffsetTop:I

    const/16 v0, 0xb

    .line 187
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->cloudIndicatorOffsetRight:I

    return-void
.end method

.method private initRectCoverDest(II)V
    .locals 5

    .line 286
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ListCoverImageView;->getPaddingLeft()I

    move-result v0

    iget v1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->outlineWidth:I

    add-int/2addr v0, v1

    .line 287
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ListCoverImageView;->getPaddingRight()I

    move-result v1

    iget v2, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->outlineWidth:I

    add-int/2addr v1, v2

    iget v2, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->cloudIndicatorOffsetRight:I

    add-int/2addr v1, v2

    .line 288
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ListCoverImageView;->getPaddingTop()I

    move-result v2

    iget v3, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->outlineWidth:I

    add-int/2addr v2, v3

    iget v3, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->lastReadIndicatorOffsetTop:I

    iget v4, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->cloudIndicatorOffsetTop:I

    .line 289
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int/2addr v2, v3

    .line 290
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ListCoverImageView;->getPaddingBottom()I

    move-result v3

    iget v4, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->outlineWidth:I

    add-int/2addr v3, v4

    sub-int/2addr p1, v0

    sub-int/2addr p1, v1

    sub-int/2addr p2, v2

    sub-int/2addr p2, v3

    .line 294
    iget-object v1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectCoverDest:Landroid/graphics/Rect;

    add-int/2addr p1, v0

    add-int/2addr p2, v2

    invoke-virtual {v1, v0, v2, p1, p2}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method private initRectIndicatorCloud()V
    .locals 5

    .line 194
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->isLastRead:Z

    if-eqz v0, :cond_0

    .line 195
    iget-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectIndicatorLastRead:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    iget v1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->cloudIndicatorWidth:I

    sub-int/2addr v0, v1

    goto :goto_0

    .line 197
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectCoverDest:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    iget v1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->outlineWidth:I

    add-int/2addr v0, v1

    iget v1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->cloudIndicatorWidth:I

    sub-int/2addr v0, v1

    iget v1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->cloudIndicatorOffsetRight:I

    add-int/2addr v0, v1

    .line 199
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectCoverDest:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    iget v2, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->outlineWidth:I

    sub-int/2addr v1, v2

    iget v2, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->cloudIndicatorOffsetTop:I

    sub-int/2addr v1, v2

    .line 200
    iget v2, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->cloudIndicatorWidth:I

    add-int/2addr v2, v0

    .line 201
    iget v3, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->cloudIndicatorHeight:I

    add-int/2addr v3, v1

    .line 202
    iget-object v4, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectIndicatorCloud:Landroid/graphics/Rect;

    invoke-virtual {v4, v0, v1, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method private initRectIndicatorLastRead()V
    .locals 5

    .line 279
    iget-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectCoverDest:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    iget v1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->outlineWidth:I

    add-int/2addr v0, v1

    iget v1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->lastReadIndicatorWidth:I

    sub-int/2addr v0, v1

    iget v1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->lastReadIndicatorPaddingRight:I

    sub-int/2addr v0, v1

    .line 280
    iget-object v1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectCoverDest:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    iget v2, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->outlineWidth:I

    sub-int/2addr v1, v2

    iget v2, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->lastReadIndicatorOffsetTop:I

    sub-int/2addr v1, v2

    .line 281
    iget-object v2, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->rectIndicatorLastRead:Landroid/graphics/Rect;

    iget v3, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->lastReadIndicatorWidth:I

    add-int/2addr v3, v0

    iget v4, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->lastReadIndicatorHeight:I

    add-int/2addr v4, v1

    invoke-virtual {v2, v0, v1, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method private initRects(II)V
    .locals 0

    .line 273
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/views/ListCoverImageView;->initRectCoverDest(II)V

    .line 274
    invoke-direct {p0}, Lde/telekom/epub/ui/views/ListCoverImageView;->initRectIndicatorLastRead()V

    .line 275
    invoke-direct {p0}, Lde/telekom/epub/ui/views/ListCoverImageView;->initRectIndicatorCloud()V

    return-void
.end method


# virtual methods
.method public initialize(Lde/telekom/epub/provider/CoverImageProvider;Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;Z)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/provider/CoverImageProvider<",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Ljava/lang/String;",
            "Lde/telekom/epub/business/types/PublishingType;",
            "Z)V"
        }
    .end annotation

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v6, p4

    .line 218
    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/ui/views/ListCoverImageView;->initialize(Lde/telekom/epub/provider/CoverImageProvider;Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;ZZZ)V

    return-void
.end method

.method public initialize(Lde/telekom/epub/provider/CoverImageProvider;Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;ZZZ)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/provider/CoverImageProvider<",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Ljava/lang/String;",
            "Lde/telekom/epub/business/types/PublishingType;",
            "ZZZ)V"
        }
    .end annotation

    .line 238
    iget-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-direct {p0, p2}, Lde/telekom/epub/ui/views/ListCoverImageView;->hasCoverContentChanged(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 239
    iput-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    .line 240
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->isCoverLoaded:Z

    .line 242
    :cond_0
    iput v1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->imageLoadFailCounter:I

    .line 243
    iput-object p1, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    .line 244
    iput-object p2, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->coverUri:Ljava/lang/String;

    .line 245
    iput-boolean p6, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->useUrlExtension:Z

    .line 246
    iput-object p3, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->publishingType:Lde/telekom/epub/business/types/PublishingType;

    .line 247
    iput-boolean p4, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->isLastRead:Z

    .line 248
    iput-boolean p5, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->isInCloud:Z

    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 325
    iget-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 326
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/views/ListCoverImageView;->getCoverBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    .line 328
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_2

    .line 329
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/ListCoverImageView;->drawCoverOutline(Landroid/graphics/Canvas;)V

    .line 330
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/ListCoverImageView;->drawBitmap(Landroid/graphics/Canvas;)V

    .line 331
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/ListCoverImageView;->drawIndicator(Landroid/graphics/Canvas;)V

    :cond_2
    return-void
.end method

.method public onImageLoaded()V
    .locals 2

    .line 349
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 350
    sget-object v0, Lde/telekom/epub/ui/views/ListCoverImageView;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onImageLoaded()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x1

    .line 352
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->isCoverLoaded:Z

    const/4 v0, 0x0

    .line 353
    iput-object v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    .line 354
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/ListCoverImageView;->postInvalidate()V

    return-void
.end method

.method public onImageLoadingFailed()V
    .locals 1

    .line 363
    iget v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->imageLoadFailCounter:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/views/ListCoverImageView;->imageLoadFailCounter:I

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 372
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    .line 375
    invoke-direct {p0, p4, p5}, Lde/telekom/epub/ui/views/ListCoverImageView;->initRects(II)V

    return-void
.end method
