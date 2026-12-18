.class public Lde/telekom/epub/ui/views/GridCoverImageView;
.super Landroid/view/View;
.source "GridCoverImageView.java"

# interfaces
.implements Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;


# static fields
.field private static final IMAGE_LOAD_FAIL_COUNTER_THRESHOLD:I = 0x3

.field public static final IS_CHECKED_FALSE:I = 0x0

.field public static final IS_CHECKED_HALF:I = 0x2

.field public static final IS_CHECKED_TRUE:I = 0x1

.field private static final MUTE_LOGS:Z = true

.field private static final SCALE_TYPE_FIT_XY:I = 0x6

.field private static final SCALE_TYPE_FIT_X_BOTTOM:I = 0x2

.field private static final SCALE_TYPE_FIT_X_CENTER:I = 0x1

.field private static final SCALE_TYPE_FIT_X_CENTER_BOTTOM:I = 0x8

.field private static final SCALE_TYPE_FIT_X_OR_Y_LEFT:I = 0x7

.field private static final SCALE_TYPE_FIT_X_TOP:I = 0x0

.field private static final SCALE_TYPE_FIT_Y_CENTER:I = 0x4

.field private static final SCALE_TYPE_FIT_Y_LEFT:I = 0x3

.field private static final SCALE_TYPE_FIT_Y_RIGHT:I = 0x5

.field private static final STATE_IDLE:I = 0x2

.field private static final STATE_PRESSED:I = 0x1

.field private static final TEXT_VERTICAL_DELTA:I = 0xc


# instance fields
.field private final RIBBON_SIZE_FACTOR:D

.field private additionalPaddingBottom:I

.field private additionalPaddingLeft:I

.field private additionalPaddingRight:I

.field private additionalPaddingTop:I

.field private backgroundWidthBottom:I

.field private backgroundWidthLeft:I

.field private backgroundWidthRight:I

.field private backgroundWidthTop:I

.field private checkboxIndicatorHeight:I

.field private checkboxIndicatorWidth:I

.field private cloudIndicatorHeight:I

.field private cloudIndicatorOffsetRight:I

.field private cloudIndicatorOffsetTop:I

.field private cloudIndicatorWidth:I

.field private coverBitmap:Landroid/graphics/Bitmap;

.field private coverMaxHeight:I

.field private coverMaxWidth:I

.field private coverUri:Ljava/lang/String;

.field private defaultBitmap:Landroid/graphics/Bitmap;

.field private defaultCoverBodyText:Ljava/lang/String;

.field private defaultCoverFirstLineText:Ljava/lang/String;

.field private defaultCoverSecondLineText:Ljava/lang/String;

.field private drawDefaultCover:Z

.field private drawableBackgroundImage:Landroid/graphics/drawable/Drawable;

.field private drawableIndicatorCheckboxChecked:Landroid/graphics/drawable/Drawable;

.field private drawableIndicatorCheckboxHalfchecked:Landroid/graphics/drawable/Drawable;

.field private drawableIndicatorCheckboxUnchecked:Landroid/graphics/drawable/Drawable;

.field private drawableIndicatorCloud:Landroid/graphics/drawable/Drawable;

.field private drawableIndicatorLastRead:Landroid/graphics/drawable/Drawable;

.field private drawableIndicatorLocationSdcard:Landroid/graphics/drawable/Drawable;

.field private drawableIndicatorLocationTolino:Landroid/graphics/drawable/Drawable;

.field private drawableIndicatorSleeveEmptyBottom:Landroid/graphics/drawable/Drawable;

.field private drawableTopLeftRibbon:Landroid/graphics/drawable/Drawable;

.field private expiresInText:Ljava/lang/String;

.field private fileLocationIndicator:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

.field private hasIndicator:Z

.field private ignoreSelectMode:Z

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

.field indicatorLoanStateInfoBackgroundHeight:I

.field indicatorLoanStateInfoTextPadding:I

.field indicatorLoanStateInfoTextSize:I

.field private indicatorSleeveBottomRightFontOffsetY:F

.field private indicatorSleeveBottomRightHeight:I

.field private indicatorSleeveBottomRightOffsetX:I

.field private indicatorSleeveBottomRightOffsetY:I

.field private indicatorSleeveBottomRightWidth:I

.field private indicatorSleeveFontSizeNormalization:I

.field private indicatorSleeveTextExtract:Ljava/lang/String;

.field private indicatorSleeveTextLoan:Ljava/lang/String;

.field private indicatorSleeveTextNew:Ljava/lang/String;

.field private indicatorSleeveTextSize:I

.field private indicatorSleeveTopLeftFontOffsetY:F

.field private indicatorSleeveTopLeftHeight:I

.field private indicatorSleeveTopLeftOffsetX:I

.field private indicatorSleeveTopLeftOffsetY:I

.field private indicatorSleeveTopLeftWidth:I

.field private isChecked:I

.field private isCoverLoaded:Z

.field private isDisabled:Z

.field private isEmptyCollectionItem:Z

.field private isExtract:Z

.field private isInCloud:Z

.field private isLastRead:Z

.field private isLoanExpired:Z

.field private isLoaned:Z

.field private isNew:Z

.field private isPreview:Z

.field private lastReadProgress:I

.field private lastReadIndicatorHeight:I

.field private lastReadIndicatorOffsetTop:I

.field private lastReadIndicatorPaddingRight:I

.field private lastReadIndicatorWidth:I

.field private locationIndicatorHeight:I

.field private locationIndicatorOffsetRight:I

.field private locationIndicatorOffsetTop:I

.field private locationIndicatorWidth:I

.field private outlinePaint:Landroid/graphics/Paint;

.field private outlineWidth:I

.field private pressedStatePaint:Landroid/graphics/Paint;

.field private publishingType:Lde/telekom/epub/business/types/PublishingType;

.field private rectBoundsCover:Landroid/graphics/Rect;

.field private rectBoundsIndicatorCheckbox:Landroid/graphics/Rect;

.field private rectBoundsIndicatorCloud:Landroid/graphics/Rect;

.field private rectBoundsIndicatorLastRead:Landroid/graphics/Rect;

.field private rectBoundsIndicatorLocation:Landroid/graphics/Rect;

.field private rectBoundsIndicatorSleeveEmptyBottomRight:Landroid/graphics/Rect;

.field private rectBoundsIndicatorSleeveEmptyTopLeft:Landroid/graphics/Rect;

.field private rectBoundsReusable:Landroid/graphics/Rect;

.field private ribbonTextColor:I

.field private scaleType:I

.field private showLoanInfoStateOverlay:Z

.field private final state:I

.field private targetBitmapProportion:F

.field private useUrlExtension:Z

.field private viewHeight:I

.field private viewWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 195
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x2

    .line 62
    iput p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->state:I

    const/4 p1, 0x0

    .line 66
    iput p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->imageLoadFailCounter:I

    .line 84
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isCoverLoaded:Z

    const/4 v0, 0x1

    .line 85
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->useUrlExtension:Z

    .line 86
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isEmptyCollectionItem:Z

    .line 87
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->ignoreSelectMode:Z

    .line 88
    iput p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isChecked:I

    .line 113
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsReusable:Landroid/graphics/Rect;

    .line 138
    iput p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->viewWidth:I

    .line 139
    iput p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->viewHeight:I

    const p1, 0x3f313b14

    .line 177
    iput p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->targetBitmapProportion:F

    const-wide v0, 0x3ffccccccccccccdL    # 1.8

    .line 178
    iput-wide v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->RIBBON_SIZE_FACTOR:D

    const/high16 p1, -0x1000000

    .line 180
    iput p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->ribbonTextColor:I

    const/4 p1, 0x0

    .line 1118
    iput-object p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    .line 196
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/views/GridCoverImageView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 210
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x2

    .line 62
    iput p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->state:I

    const/4 p1, 0x0

    .line 66
    iput p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->imageLoadFailCounter:I

    .line 84
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isCoverLoaded:Z

    const/4 p3, 0x1

    .line 85
    iput-boolean p3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->useUrlExtension:Z

    .line 86
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isEmptyCollectionItem:Z

    .line 87
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->ignoreSelectMode:Z

    .line 88
    iput p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isChecked:I

    .line 113
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    iput-object p3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsReusable:Landroid/graphics/Rect;

    .line 138
    iput p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->viewWidth:I

    .line 139
    iput p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->viewHeight:I

    const p1, 0x3f313b14

    .line 177
    iput p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->targetBitmapProportion:F

    const-wide v0, 0x3ffccccccccccccdL    # 1.8

    .line 178
    iput-wide v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->RIBBON_SIZE_FACTOR:D

    const/high16 p1, -0x1000000

    .line 180
    iput p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->ribbonTextColor:I

    const/4 p1, 0x0

    .line 1118
    iput-object p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    .line 211
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/views/GridCoverImageView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method private calculateCoverDimensions(II)V
    .locals 5

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 357
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getPaddingTop()I

    move-result v0

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->additionalPaddingTop:I

    add-int/2addr v0, v1

    .line 358
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getPaddingBottom()I

    move-result v1

    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->additionalPaddingBottom:I

    add-int/2addr v1, v2

    .line 359
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getPaddingLeft()I

    move-result v2

    iget v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->additionalPaddingLeft:I

    add-int/2addr v2, v3

    .line 360
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getPaddingRight()I

    move-result v3

    iget v4, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->additionalPaddingRight:I

    add-int/2addr v3, v4

    sub-int/2addr p1, v2

    sub-int/2addr p1, v3

    .line 368
    iput p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverMaxWidth:I

    sub-int/2addr p2, v0

    sub-int/2addr p2, v1

    .line 369
    iput p2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverMaxHeight:I

    :cond_1
    :goto_0
    return-void
.end method

.method private drawBitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;)V
    .locals 2

    .line 517
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, p2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 518
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsNightmodeEnabled()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 519
    new-instance p2, Landroid/graphics/ColorMatrixColorFilter;

    sget-object v1, Lde/telekom/epub/utils/BitmapUtils;->INVERTMATRIX:[F

    invoke-direct {p2, v1}, Landroid/graphics/ColorMatrixColorFilter;-><init>([F)V

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 521
    :cond_0
    iget-object p2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    invoke-direct {p0, p1, v0, p2}, Lde/telekom/epub/ui/views/GridCoverImageView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;Landroid/graphics/Rect;)V

    return-void
.end method

.method private drawCoverBackground(Landroid/graphics/Canvas;)V
    .locals 5

    .line 525
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawableBackgroundImage:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_0

    return-void

    .line 528
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlineWidth:I

    sub-int/2addr v0, v1

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->backgroundWidthLeft:I

    sub-int/2addr v0, v1

    .line 529
    iget-object v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlineWidth:I

    sub-int/2addr v1, v2

    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->backgroundWidthTop:I

    sub-int/2addr v1, v2

    .line 530
    iget-object v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    iget v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlineWidth:I

    add-int/2addr v2, v3

    iget v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->backgroundWidthRight:I

    add-int/2addr v2, v3

    .line 531
    iget-object v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    iget v4, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlineWidth:I

    add-int/2addr v3, v4

    iget v4, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->backgroundWidthBottom:I

    add-int/2addr v3, v4

    .line 532
    iget-object v4, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsReusable:Landroid/graphics/Rect;

    invoke-virtual {v4, v0, v1, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    .line 533
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawableBackgroundImage:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsReusable:Landroid/graphics/Rect;

    invoke-direct {p0, p1, v0, v1}, Lde/telekom/epub/ui/views/GridCoverImageView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;Landroid/graphics/Rect;)V

    return-void
.end method

.method private drawCoverOutline(Landroid/graphics/Canvas;)V
    .locals 5

    .line 537
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlinePaint:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    return-void

    .line 540
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlineWidth:I

    sub-int/2addr v0, v1

    .line 541
    iget-object v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlineWidth:I

    sub-int/2addr v1, v2

    .line 542
    iget-object v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    iget v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlineWidth:I

    add-int/2addr v2, v3

    .line 543
    iget-object v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    iget v4, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlineWidth:I

    add-int/2addr v3, v4

    .line 544
    iget-object v4, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsReusable:Landroid/graphics/Rect;

    invoke-virtual {v4, v0, v1, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    .line 545
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsReusable:Landroid/graphics/Rect;

    iget-object v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlinePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    return-void
.end method

.method private drawDeleteModeIndicator(Landroid/graphics/Canvas;)V
    .locals 2

    .line 549
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isDisabled:Z

    if-nez v0, :cond_3

    .line 550
    iget v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isChecked:I

    if-nez v0, :cond_0

    .line 551
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawableIndicatorCheckboxUnchecked:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorCheckbox:Landroid/graphics/Rect;

    invoke-direct {p0, p1, v0, v1}, Lde/telekom/epub/ui/views/GridCoverImageView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;Landroid/graphics/Rect;)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 553
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawableIndicatorCheckboxChecked:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorCheckbox:Landroid/graphics/Rect;

    invoke-direct {p0, p1, v0, v1}, Lde/telekom/epub/ui/views/GridCoverImageView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;Landroid/graphics/Rect;)V

    goto :goto_0

    .line 555
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawableIndicatorCheckboxHalfchecked:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorCheckbox:Landroid/graphics/Rect;

    invoke-direct {p0, p1, v0, v1}, Lde/telekom/epub/ui/views/GridCoverImageView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;Landroid/graphics/Rect;)V

    .line 559
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->fileLocationIndicator:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-eqz v0, :cond_3

    .line 560
    sget-object v1, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->EXTERNAL_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-ne v0, v1, :cond_2

    .line 561
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawableIndicatorLocationSdcard:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorLocation:Landroid/graphics/Rect;

    invoke-direct {p0, p1, v0, v1}, Lde/telekom/epub/ui/views/GridCoverImageView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;Landroid/graphics/Rect;)V

    goto :goto_1

    .line 562
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->fileLocationIndicator:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    sget-object v1, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->INTERNAL_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-ne v0, v1, :cond_3

    .line 563
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawableIndicatorLocationTolino:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorLocation:Landroid/graphics/Rect;

    invoke-direct {p0, p1, v0, v1}, Lde/telekom/epub/ui/views/GridCoverImageView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;Landroid/graphics/Rect;)V

    :cond_3
    :goto_1
    return-void
.end method

.method private drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;Landroid/graphics/Rect;)V
    .locals 1

    if-eqz p2, :cond_1

    if-eqz p3, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 573
    invoke-virtual {p2, v0}, Landroid/graphics/drawable/Drawable;->setDither(Z)V

    .line 574
    invoke-virtual {p2, p3}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 575
    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private drawIndicator(Landroid/graphics/Canvas;)V
    .locals 2

    .line 579
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isLastRead:Z

    if-eqz v0, :cond_0

    .line 580
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->lastReadProgress:I

    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/utils/ReadProgressBadge;->draw(Landroid/graphics/Canvas;Landroid/graphics/Rect;I)V

    .line 582
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isExtract:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isNew:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isPreview:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isLoaned:Z

    if-eqz v0, :cond_2

    .line 583
    :cond_1
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/GridCoverImageView;->drawIndicatorSleeveTopLeft(Landroid/graphics/Canvas;)V

    .line 585
    :cond_2
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isInCloud:Z

    if-eqz v0, :cond_3

    .line 586
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawableIndicatorCloud:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorCloud:Landroid/graphics/Rect;

    invoke-direct {p0, p1, v0, v1}, Lde/telekom/epub/ui/views/GridCoverImageView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;Landroid/graphics/Rect;)V

    .line 588
    :cond_3
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->ignoreSelectMode:Z

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Lde/telekom/epub/ui/activities/BasicContentActivity;

    if-eqz v0, :cond_4

    .line 589
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicContentActivity;->isSelectionMode()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 590
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/GridCoverImageView;->drawDeleteModeIndicator(Landroid/graphics/Canvas;)V

    :cond_4
    return-void
.end method

.method private drawIndicatorSleeveBottomRight(Landroid/graphics/Canvas;)V
    .locals 9
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 706
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawableIndicatorSleeveEmptyBottom:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorSleeveEmptyBottomRight:Landroid/graphics/Rect;

    if-eqz v0, :cond_6

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 709
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTextLoan:Ljava/lang/String;

    if-nez v0, :cond_1

    .line 710
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e00a6

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTextLoan:Ljava/lang/String;

    .line 712
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTextLoan:Ljava/lang/String;

    .line 714
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    const/high16 v2, -0x1000000

    .line 715
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 716
    iget-object v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawableIndicatorSleeveEmptyBottom:Landroid/graphics/drawable/Drawable;

    iget-object v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorSleeveEmptyBottomRight:Landroid/graphics/Rect;

    invoke-direct {p0, p1, v2, v3}, Lde/telekom/epub/ui/views/GridCoverImageView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;Landroid/graphics/Rect;)V

    .line 717
    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 718
    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTextSize:I

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    const/4 v2, 0x0

    .line 721
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x5

    if-le v3, v4, :cond_5

    .line 724
    iget-object v5, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorSleeveEmptyBottomRight:Landroid/graphics/Rect;

    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3f333333    # 0.7f

    mul-float v5, v5, v6

    const/high16 v6, 0x40000000    # 2.0f

    mul-float v6, v6, v5

    mul-float v6, v6, v5

    float-to-double v5, v6

    .line 725
    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    double-to-float v5, v5

    sub-int/2addr v4, v3

    .line 729
    iget v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTextSize:I

    iget v6, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveFontSizeNormalization:I

    sub-int v6, v3, v6

    int-to-float v6, v6

    const v7, 0x3fcccccd    # 1.6f

    mul-float v6, v6, v7

    const/high16 v7, 0x42c80000    # 100.0f

    div-float v7, v5, v7

    const v8, 0x411e6666    # 9.9f

    int-to-float v4, v4

    add-float/2addr v4, v8

    add-float/2addr v4, v6

    mul-float v7, v7, v4

    sub-float/2addr v5, v7

    int-to-float v3, v3

    :cond_2
    const/high16 v4, 0x41000000    # 8.0f

    cmpl-float v4, v3, v4

    if-lez v4, :cond_5

    const/high16 v4, 0x41800000    # 16.0f

    cmpl-float v4, v3, v4

    if-lez v4, :cond_3

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v3, v4

    goto :goto_1

    :cond_3
    const/high16 v4, 0x41200000    # 10.0f

    cmpl-float v4, v3, v4

    if-lez v4, :cond_4

    float-to-double v3, v3

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    .line 738
    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_0

    :cond_4
    float-to-double v3, v3

    const-wide v6, 0x3fc999999999999aL    # 0.2

    .line 740
    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    :goto_0
    sub-double/2addr v3, v6

    double-to-float v3, v3

    .line 742
    :goto_1
    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 743
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    cmpg-float v4, v4, v5

    if-gtz v4, :cond_2

    .line 748
    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTextSize:I

    int-to-float v2, v2

    sub-float/2addr v2, v3

    const/high16 v3, 0x40200000    # 2.5f

    div-float/2addr v2, v3

    .line 756
    :cond_5
    iget-object v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorSleeveEmptyBottomRight:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->centerX()I

    move-result v3

    int-to-float v3, v3

    .line 757
    iget-object v4, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorSleeveEmptyBottomRight:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->centerY()I

    move-result v4

    int-to-float v4, v4

    const v5, 0x439d8000    # 315.0f

    .line 758
    invoke-virtual {p1, v5, v3, v4}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 759
    iget v5, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveBottomRightFontOffsetY:F

    add-float/2addr v4, v5

    sub-float/2addr v4, v2

    invoke-virtual {p1, v0, v3, v4, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 760
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_6
    :goto_2
    return-void
.end method

.method private drawIndicatorSleeveTopLeft(Landroid/graphics/Canvas;)V
    .locals 9

    .line 595
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawableTopLeftRibbon:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_c

    iget-object v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorSleeveEmptyTopLeft:Landroid/graphics/Rect;

    if-eqz v1, :cond_c

    if-nez p1, :cond_0

    goto/16 :goto_4

    .line 598
    :cond_0
    invoke-direct {p0, p1, v0, v1}, Lde/telekom/epub/ui/views/GridCoverImageView;->drawDrawable(Landroid/graphics/Canvas;Landroid/graphics/drawable/Drawable;Landroid/graphics/Rect;)V

    .line 600
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isExtract:Z

    if-nez v0, :cond_6

    iget-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isPreview:Z

    if-eqz v0, :cond_1

    goto :goto_0

    .line 605
    :cond_1
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isLoaned:Z

    if-eqz v0, :cond_4

    .line 606
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->showLoanInfoStateOverlay:Z

    if-eqz v0, :cond_2

    .line 607
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/GridCoverImageView;->drawLoanStateInfo(Landroid/graphics/Canvas;)V

    .line 609
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTextLoan:Ljava/lang/String;

    if-nez v0, :cond_3

    .line 610
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e00a6

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTextLoan:Ljava/lang/String;

    .line 612
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTextLoan:Ljava/lang/String;

    goto :goto_1

    .line 614
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTextNew:Ljava/lang/String;

    if-nez v0, :cond_5

    .line 615
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e00a7

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTextNew:Ljava/lang/String;

    .line 617
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTextNew:Ljava/lang/String;

    goto :goto_1

    .line 601
    :cond_6
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTextExtract:Ljava/lang/String;

    if-nez v0, :cond_7

    .line 602
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e00a5

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTextExtract:Ljava/lang/String;

    .line 604
    :cond_7
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTextExtract:Ljava/lang/String;

    .line 619
    :goto_1
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    .line 620
    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->ribbonTextColor:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 621
    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const-string v2, "/system/fonts/Bariol-Bold.ttf"

    .line 622
    invoke-static {v2}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 623
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 628
    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTextSize:I

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    const/4 v2, 0x0

    .line 630
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x5

    if-le v3, v4, :cond_b

    .line 633
    iget-object v5, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorSleeveEmptyTopLeft:Landroid/graphics/Rect;

    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3f333333    # 0.7f

    mul-float v5, v5, v6

    const/high16 v6, 0x40000000    # 2.0f

    mul-float v6, v6, v5

    mul-float v6, v6, v5

    float-to-double v5, v6

    .line 634
    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    double-to-float v5, v5

    sub-int/2addr v4, v3

    .line 638
    iget v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTextSize:I

    iget v6, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveFontSizeNormalization:I

    sub-int v6, v3, v6

    int-to-float v6, v6

    const v7, 0x3fcccccd    # 1.6f

    mul-float v6, v6, v7

    const/high16 v7, 0x42c80000    # 100.0f

    div-float v7, v5, v7

    const v8, 0x411e6666    # 9.9f

    int-to-float v4, v4

    add-float/2addr v4, v8

    add-float/2addr v4, v6

    mul-float v7, v7, v4

    sub-float/2addr v5, v7

    int-to-float v3, v3

    :cond_8
    const/high16 v4, 0x41000000    # 8.0f

    cmpl-float v4, v3, v4

    if-lez v4, :cond_b

    const/high16 v4, 0x41800000    # 16.0f

    cmpl-float v4, v3, v4

    if-lez v4, :cond_9

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v3, v4

    goto :goto_3

    :cond_9
    const/high16 v4, 0x41200000    # 10.0f

    cmpl-float v4, v3, v4

    if-lez v4, :cond_a

    float-to-double v3, v3

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    .line 647
    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_2

    :cond_a
    float-to-double v3, v3

    const-wide v6, 0x3fc999999999999aL    # 0.2

    .line 649
    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    :goto_2
    sub-double/2addr v3, v6

    double-to-float v3, v3

    .line 651
    :goto_3
    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 652
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    cmpg-float v4, v4, v5

    if-gtz v4, :cond_8

    .line 657
    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTextSize:I

    int-to-float v2, v2

    sub-float/2addr v2, v3

    const/high16 v3, 0x40200000    # 2.5f

    div-float/2addr v2, v3

    :cond_b
    const-wide v3, 0x4009eb851eb851ecL    # 3.24

    .line 665
    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    long-to-float v3, v3

    .line 666
    iget-object v4, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorSleeveEmptyTopLeft:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->centerX()I

    move-result v4

    int-to-float v4, v4

    .line 667
    iget-object v5, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorSleeveEmptyTopLeft:Landroid/graphics/Rect;

    invoke-virtual {v5}, Landroid/graphics/Rect;->centerY()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v3

    const/high16 v6, 0x41400000    # 12.0f

    sub-float/2addr v5, v6

    const v6, 0x439d8000    # 315.0f

    .line 668
    invoke-virtual {p1, v6, v4, v5}, Landroid/graphics/Canvas;->rotate(FFF)V

    sub-float/2addr v4, v3

    .line 669
    iget v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTopLeftFontOffsetY:F

    add-float/2addr v5, v3

    sub-float/2addr v5, v2

    invoke-virtual {p1, v0, v4, v5, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 670
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_c
    :goto_4
    return-void
.end method

.method private drawLoanStateInfo(Landroid/graphics/Canvas;)V
    .locals 8

    .line 679
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    const/16 v1, 0xd8

    const/4 v2, 0x0

    .line 681
    invoke-static {v1, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 682
    iget-object v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    iget v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorLoanStateInfoBackgroundHeight:I

    sub-int/2addr v1, v3

    .line 683
    new-instance v3, Landroid/graphics/Rect;

    iget-object v4, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->left:I

    iget-object v5, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->right:I

    iget-object v6, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    iget v6, v6, Landroid/graphics/Rect;->bottom:I

    invoke-direct {v3, v4, v1, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 684
    invoke-virtual {p1, v3, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    const/4 v3, -0x1

    .line 687
    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 688
    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 689
    iget v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorLoanStateInfoTextSize:I

    .line 690
    iget v4, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorLoanStateInfoTextPadding:I

    int-to-float v5, v3

    .line 691
    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 692
    iget-object v5, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->left:I

    add-int/2addr v5, v4

    int-to-float v5, v5

    add-int/2addr v1, v4

    add-int/2addr v1, v3

    int-to-float v1, v1

    .line 693
    invoke-virtual {v0}, Landroid/graphics/Paint;->descent()F

    move-result v3

    sub-float/2addr v1, v3

    .line 694
    iget-object v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->expiresInText:Ljava/lang/String;

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    :goto_0
    if-ge v2, v4, :cond_0

    aget-object v6, v3, v2

    .line 695
    invoke-virtual {p1, v6, v5, v1, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 696
    invoke-virtual {v0}, Landroid/graphics/Paint;->descent()F

    move-result v6

    invoke-virtual {v0}, Landroid/graphics/Paint;->ascent()F

    move-result v7

    sub-float/2addr v6, v7

    add-float/2addr v1, v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private getCoverBitmap()Landroid/graphics/Bitmap;
    .locals 10

    .line 1088
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverUri:Ljava/lang/String;

    if-eqz v0, :cond_2

    const-string v3, ""

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->publishingType:Lde/telekom/epub/business/types/PublishingType;

    if-nez v0, :cond_0

    goto :goto_1

    .line 1091
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->imageLoadFailCounter:I

    const/4 v3, 0x3

    if-ge v0, v3, :cond_2

    sget-boolean v0, Lde/telekom/epub/application/EPubApplication;->isAppCompletelyInitialized:Z

    if-eqz v0, :cond_2

    .line 1092
    iget v9, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->viewHeight:I

    if-eqz v9, :cond_1

    iget v8, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->viewWidth:I

    if-eqz v8, :cond_1

    .line 1093
    iget-object v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    iget-object v4, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverUri:Ljava/lang/String;

    iget-object v5, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->publishingType:Lde/telekom/epub/business/types/PublishingType;

    iget-boolean v7, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->useUrlExtension:Z

    move-object v6, p0

    invoke-virtual/range {v3 .. v9}, Lde/telekom/epub/provider/CoverImageProvider;->getImageScaled(Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;ZII)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    .line 1095
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    iget-object v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverUri:Ljava/lang/String;

    iget-object v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->publishingType:Lde/telekom/epub/business/types/PublishingType;

    iget-boolean v4, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->useUrlExtension:Z

    invoke-virtual {v0, v2, v3, p0, v4}, Lde/telekom/epub/provider/CoverImageProvider;->getImage(Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_0
    move-object v2, v0

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 1097
    iget v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->viewWidth:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v1

    const/4 v3, 0x1

    iget v4, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->viewHeight:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v0, v3

    const-string v3, "COVER/RECO width %d height %d"

    invoke-static {v3, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2
    :goto_1
    if-eqz v2, :cond_3

    .line 1102
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_3
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawDefaultCover:Z

    if-nez v0, :cond_5

    :cond_4
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isEmptyCollectionItem:Z

    if-eqz v0, :cond_8

    .line 1103
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->defaultBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1104
    :cond_6
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->defaultCoverBodyText:Ljava/lang/String;

    iget-object v4, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->defaultCoverFirstLineText:Ljava/lang/String;

    iget-object v5, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->defaultCoverSecondLineText:Ljava/lang/String;

    const/4 v6, 0x0

    iget v7, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverMaxWidth:I

    iget v8, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverMaxHeight:I

    iget-boolean v9, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isEmptyCollectionItem:Z

    invoke-static/range {v2 .. v9}, Lde/telekom/epub/drawing/bitmaps/DeliverableDefaultCover;->drawBitmap(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap$Config;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->defaultBitmap:Landroid/graphics/Bitmap;

    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "COVER/RECO use default cover"

    .line 1107
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1109
    :cond_7
    iget-object v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->defaultBitmap:Landroid/graphics/Bitmap;

    :cond_8
    return-object v2
.end method

.method private hasCoverContentChanged(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    .line 1066
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverUri:Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    if-eqz p1, :cond_0

    .line 1067
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    :cond_0
    const/4 v1, 0x1

    :cond_1
    return v1

    :cond_2
    if-nez p1, :cond_3

    .line 1069
    iget-object p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->defaultCoverBodyText:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    :cond_3
    const/4 v1, 0x1

    :cond_4
    return v1
.end method

.method private hideAllIndicator()V
    .locals 1

    const/4 v0, 0x0

    .line 946
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isLastRead:Z

    .line 947
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isNew:Z

    .line 948
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isInCloud:Z

    .line 949
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isPreview:Z

    .line 950
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isExtract:Z

    .line 951
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isLoaned:Z

    .line 952
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isLoanExpired:Z

    .line 953
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->showLoanInfoStateOverlay:Z

    return-void
.end method

.method private init(Landroid/util/AttributeSet;)V
    .locals 6

    .line 770
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/R$styleable;->CoverImageView:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/16 v0, 0x10

    const/4 v1, 0x1

    .line 771
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->hasIndicator:Z

    if-eqz v0, :cond_0

    .line 773
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/GridCoverImageView;->initIndicatorIcons(Landroid/content/res/TypedArray;)V

    :cond_0
    const/16 v0, 0x2d

    const/4 v2, 0x0

    .line 776
    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlineWidth:I

    const/16 v0, 0x2c

    const/4 v3, -0x1

    .line 777
    invoke-virtual {p1, v0, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    const/4 v4, 0x0

    if-eq v0, v3, :cond_1

    .line 779
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    iput-object v5, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlinePaint:Landroid/graphics/Paint;

    .line 780
    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_0

    .line 782
    :cond_1
    iput-object v4, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlinePaint:Landroid/graphics/Paint;

    :goto_0
    const/16 v0, 0xf

    const/4 v5, 0x2

    .line 785
    invoke-virtual {p1, v0, v5}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->scaleType:I

    .line 786
    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawableBackgroundImage:Landroid/graphics/drawable/Drawable;

    .line 787
    invoke-virtual {p1, v5, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->backgroundWidthLeft:I

    const/4 v0, 0x3

    .line 788
    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->backgroundWidthRight:I

    const/4 v0, 0x4

    .line 789
    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->backgroundWidthTop:I

    .line 790
    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->backgroundWidthBottom:I

    .line 792
    iget v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlineWidth:I

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTopLeftOffsetX:I

    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->backgroundWidthLeft:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/2addr v0, v1

    const-wide v1, 0x3ffccccccccccccdL    # 1.8

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v2, v1

    add-int/2addr v0, v2

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->additionalPaddingLeft:I

    .line 793
    iget v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlineWidth:I

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->cloudIndicatorOffsetRight:I

    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->backgroundWidthRight:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveBottomRightOffsetX:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->additionalPaddingRight:I

    .line 794
    iget v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlineWidth:I

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->backgroundWidthTop:I

    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTopLeftOffsetY:I

    iget v5, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->lastReadIndicatorOffsetTop:I

    .line 795
    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v5, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->cloudIndicatorOffsetTop:I

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 794
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->additionalPaddingTop:I

    .line 796
    iget v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlineWidth:I

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->backgroundWidthBottom:I

    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveBottomRightOffsetY:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->additionalPaddingBottom:I

    const/16 v0, 0x2e

    .line 800
    invoke-virtual {p1, v0, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    if-eq v0, v3, :cond_2

    .line 802
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->pressedStatePaint:Landroid/graphics/Paint;

    .line 803
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_1

    .line 805
    :cond_2
    iput-object v4, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->pressedStatePaint:Landroid/graphics/Paint;

    .line 807
    :goto_1
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private initIndicatorIcons(Landroid/content/res/TypedArray;)V
    .locals 7

    .line 853
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/GridCoverImageView;->initIndicatorSizes(Landroid/content/res/TypedArray;)V

    const/16 v0, 0x1f

    const/4 v1, 0x0

    .line 854
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    const/16 v1, 0x19

    const/16 v2, 0x10

    .line 855
    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTextSize:I

    int-to-double v3, v1

    const-wide v5, 0x3ffccccccccccccdL    # 1.8

    .line 856
    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v5

    const-wide v5, 0x3feccccccccccccdL    # 0.9

    mul-double v3, v3, v5

    double-to-int v1, v3

    iput v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTextSize:I

    .line 857
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f0602d7

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveFontSizeNormalization:I

    const/16 v1, 0x1a

    const/4 v3, 0x6

    .line 858
    invoke-virtual {p1, v1, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    int-to-float v1, v1

    iput v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTopLeftFontOffsetY:F

    const/16 v1, 0x14

    const/16 v3, 0x8

    .line 859
    invoke-virtual {p1, v1, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    int-to-float v1, v1

    iput v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveBottomRightFontOffsetY:F

    const/16 v1, 0x11

    const/16 v3, 0x43

    .line 861
    invoke-virtual {p1, v1, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorLoanStateInfoBackgroundHeight:I

    const/16 v1, 0x12

    const/16 v3, 0xe

    .line 862
    invoke-virtual {p1, v1, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorLoanStateInfoTextPadding:I

    const/16 v1, 0x13

    .line 863
    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorLoanStateInfoTextSize:I

    .line 865
    invoke-direct {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->refreshTopLeftRibbonResources()V

    const/16 v1, 0x20

    const/16 v2, 0x36

    .line 867
    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    .line 868
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0e0316

    const v3, 0x7f0e0315

    const/4 v4, 0x1

    invoke-static {v1, v2, v3, v4, p1}, Lde/telekom/epub/ui/utils/IconFontUtils;->createLayerDrawable(Landroid/content/Context;IIZI)Landroid/graphics/drawable/LayerDrawable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawableIndicatorSleeveEmptyBottom:Landroid/graphics/drawable/Drawable;

    .line 871
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    const v1, 0x7f0e02f2

    const v2, 0x7f0e02f1

    invoke-static {p1, v1, v2, v4, v0}, Lde/telekom/epub/ui/utils/IconFontUtils;->createLayerDrawable(Landroid/content/Context;IIZI)Landroid/graphics/drawable/LayerDrawable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawableIndicatorLastRead:Landroid/graphics/drawable/Drawable;

    int-to-float p1, v0

    const/high16 v0, 0x3fa00000    # 1.25f

    div-float/2addr p1, v0

    float-to-int p1, p1

    .line 878
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0e02ff

    const v2, 0x7f0e02fe

    invoke-static {v0, v1, v2, v4, p1}, Lde/telekom/epub/ui/utils/IconFontUtils;->createLayerDrawable(Landroid/content/Context;IIZI)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawableIndicatorCloud:Landroid/graphics/drawable/Drawable;

    .line 881
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0e0341

    const v2, 0x7f0e0340

    invoke-static {v0, v1, v2, v4, p1}, Lde/telekom/epub/ui/utils/IconFontUtils;->createLayerDrawable(Landroid/content/Context;IIZI)Landroid/graphics/drawable/LayerDrawable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawableIndicatorLocationTolino:Landroid/graphics/drawable/Drawable;

    .line 883
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f0e032d

    const v1, 0x7f0e032c

    invoke-static {p1, v0, v1, v4}, Lde/telekom/epub/ui/utils/IconFontUtils;->createLayerDrawable(Landroid/content/Context;IIZ)Landroid/graphics/drawable/LayerDrawable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawableIndicatorLocationSdcard:Landroid/graphics/drawable/Drawable;

    .line 886
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f0e02fb

    const v1, 0x7f0e02fa

    invoke-static {p1, v0, v1, v4}, Lde/telekom/epub/ui/utils/IconFontUtils;->createLayerDrawable(Landroid/content/Context;IIZ)Landroid/graphics/drawable/LayerDrawable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawableIndicatorCheckboxChecked:Landroid/graphics/drawable/Drawable;

    .line 888
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    const v1, 0x7f0e02f9

    invoke-static {p1, v0, v1, v4}, Lde/telekom/epub/ui/utils/IconFontUtils;->createLayerDrawable(Landroid/content/Context;IIZ)Landroid/graphics/drawable/LayerDrawable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawableIndicatorCheckboxUnchecked:Landroid/graphics/drawable/Drawable;

    .line 890
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0e02fb

    const v2, 0x7f0e02fa

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-static/range {v0 .. v5}, Lde/telekom/epub/ui/utils/IconFontUtils;->createLayerDrawable(Landroid/content/Context;IIZIZ)Landroid/graphics/drawable/LayerDrawable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawableIndicatorCheckboxHalfchecked:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method private initIndicatorSizes(Landroid/content/res/TypedArray;)V
    .locals 6

    const/16 v0, 0x1e

    const/4 v1, 0x0

    .line 812
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    int-to-double v2, v0

    const-wide v4, 0x3ffccccccccccccdL    # 1.8

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v4

    double-to-int v0, v2

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTopLeftWidth:I

    const/16 v0, 0x1b

    .line 813
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    int-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v4

    double-to-int v0, v2

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTopLeftHeight:I

    const/16 v0, 0x1c

    .line 814
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTopLeftOffsetX:I

    const/16 v0, 0x1d

    .line 815
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTopLeftOffsetY:I

    const/16 v0, 0x16

    .line 817
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveBottomRightOffsetX:I

    const/16 v0, 0x17

    .line 818
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveBottomRightOffsetY:I

    const/16 v0, 0x18

    .line 820
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveBottomRightWidth:I

    const/16 v0, 0x15

    .line 821
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveBottomRightHeight:I

    const/16 v0, 0x25

    .line 823
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->lastReadIndicatorWidth:I

    const/16 v0, 0x21

    .line 825
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->lastReadIndicatorHeight:I

    const/16 v0, 0x22

    .line 827
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->lastReadIndicatorOffsetTop:I

    const/16 v0, 0x23

    .line 829
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->lastReadIndicatorPaddingRight:I

    const/16 v0, 0xe

    .line 835
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->cloudIndicatorWidth:I

    const/16 v0, 0xa

    .line 836
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->cloudIndicatorHeight:I

    const/16 v0, 0xc

    .line 837
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->cloudIndicatorOffsetTop:I

    const/16 v0, 0xb

    .line 839
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->cloudIndicatorOffsetRight:I

    const/16 v0, 0x8

    .line 841
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->checkboxIndicatorWidth:I

    const/4 v0, 0x7

    .line 842
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->checkboxIndicatorHeight:I

    const/16 v0, 0x29

    .line 844
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->locationIndicatorWidth:I

    const/16 v0, 0x26

    .line 845
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->locationIndicatorHeight:I

    const/16 v0, 0x27

    .line 847
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->locationIndicatorOffsetRight:I

    const/16 v0, 0x28

    .line 849
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->locationIndicatorOffsetTop:I

    return-void
.end method

.method private initRectCoverDest(II)Landroid/graphics/Rect;
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    const/4 v3, 0x0

    if-eqz v1, :cond_22

    if-nez v2, :cond_0

    goto/16 :goto_15

    .line 226
    :cond_0
    iget v4, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->scaleType:I

    const/4 v5, 0x4

    const/4 v6, 0x5

    const/4 v7, 0x3

    const/4 v8, 0x1

    if-eq v4, v5, :cond_2

    if-eq v4, v7, :cond_2

    if-ne v4, v6, :cond_1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v4, 0x1

    .line 228
    :goto_1
    iget v9, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->scaleType:I

    const/16 v10, 0x8

    const/4 v11, 0x2

    if-eq v9, v8, :cond_4

    if-eqz v9, :cond_4

    if-eq v9, v11, :cond_4

    if-ne v9, v10, :cond_3

    goto :goto_2

    :cond_3
    const/4 v9, 0x0

    goto :goto_3

    :cond_4
    :goto_2
    const/4 v9, 0x1

    .line 230
    :goto_3
    iget v12, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->scaleType:I

    if-eq v12, v5, :cond_6

    if-eq v12, v8, :cond_6

    const/4 v5, 0x6

    if-eq v12, v5, :cond_6

    if-ne v12, v10, :cond_5

    goto :goto_4

    :cond_5
    const/4 v5, 0x0

    goto :goto_5

    :cond_6
    :goto_4
    const/4 v5, 0x1

    .line 232
    :goto_5
    iget v12, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->scaleType:I

    const/4 v13, 0x7

    if-eq v12, v7, :cond_8

    if-eqz v12, :cond_8

    if-eq v12, v11, :cond_8

    if-ne v12, v13, :cond_7

    goto :goto_6

    :cond_7
    const/4 v12, 0x0

    goto :goto_7

    :cond_8
    :goto_6
    const/4 v12, 0x1

    .line 234
    :goto_7
    iget v14, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->scaleType:I

    if-eq v14, v11, :cond_a

    if-eq v14, v7, :cond_a

    if-eq v14, v6, :cond_a

    if-eq v14, v13, :cond_a

    if-ne v14, v10, :cond_9

    goto :goto_8

    :cond_9
    const/4 v14, 0x0

    goto :goto_9

    :cond_a
    :goto_8
    const/4 v14, 0x1

    :goto_9
    if-le v1, v2, :cond_b

    .line 243
    iget v15, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->scaleType:I

    if-eq v15, v13, :cond_b

    if-eqz v4, :cond_b

    move/from16 v17, v9

    move v9, v4

    move/from16 v4, v17

    :cond_b
    int-to-float v1, v1

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 256
    iget v2, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->scaleType:I

    const/high16 v15, 0x3f800000    # 1.0f

    const/high16 v16, 0x3f100000    # 0.5625f

    if-eq v2, v7, :cond_c

    if-ne v2, v6, :cond_10

    .line 257
    :cond_c
    iget v2, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->targetBitmapProportion:F

    cmpl-float v2, v1, v2

    if-lez v2, :cond_d

    cmpg-float v2, v1, v15

    if-ltz v2, :cond_e

    :cond_d
    cmpl-float v2, v1, v16

    if-lez v2, :cond_f

    iget v2, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->targetBitmapProportion:F

    cmpg-float v2, v1, v2

    if-gez v2, :cond_f

    .line 259
    :cond_e
    iget v1, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->targetBitmapProportion:F

    goto :goto_a

    :cond_f
    cmpl-float v2, v1, v15

    if-lez v2, :cond_10

    const/4 v9, 0x1

    .line 266
    :cond_10
    :goto_a
    iget v2, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->scaleType:I

    if-ne v2, v13, :cond_12

    cmpl-float v2, v1, v16

    if-lez v2, :cond_11

    .line 267
    iget v2, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->targetBitmapProportion:F

    cmpg-float v3, v1, v2

    if-gez v3, :cond_11

    move v1, v2

    :cond_11
    cmpl-float v2, v1, v16

    if-lez v2, :cond_14

    :goto_b
    move v8, v4

    move v3, v5

    const/4 v9, 0x1

    goto :goto_d

    :cond_12
    if-eq v2, v10, :cond_15

    if-ne v2, v11, :cond_13

    goto :goto_c

    :cond_13
    move v8, v4

    :cond_14
    move v3, v5

    goto :goto_d

    .line 276
    :cond_15
    :goto_c
    iget v2, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->targetBitmapProportion:F

    cmpl-float v2, v1, v2

    if-lez v2, :cond_16

    cmpg-float v2, v1, v15

    if-ltz v2, :cond_17

    :cond_16
    cmpl-float v2, v1, v16

    if-lez v2, :cond_18

    iget v2, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->targetBitmapProportion:F

    cmpg-float v2, v1, v2

    if-gez v2, :cond_18

    .line 278
    :cond_17
    iget v1, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->targetBitmapProportion:F

    :cond_18
    cmpl-float v2, v1, v16

    if-lez v2, :cond_19

    goto :goto_b

    .line 284
    :cond_19
    iget v2, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->scaleType:I

    if-ne v2, v10, :cond_14

    const/4 v12, 0x1

    :goto_d
    if-eqz v8, :cond_1a

    .line 298
    iget v2, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverMaxHeight:I

    int-to-float v4, v2

    mul-float v4, v4, v1

    float-to-int v1, v4

    .line 299
    iget v4, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverMaxWidth:I

    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_e

    :cond_1a
    if-eqz v9, :cond_1b

    .line 302
    iget v2, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverMaxWidth:I

    int-to-float v4, v2

    div-float/2addr v4, v1

    float-to-int v1, v4

    .line 303
    iget v4, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverMaxHeight:I

    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    move/from16 v17, v2

    move v2, v1

    move/from16 v1, v17

    goto :goto_e

    .line 305
    :cond_1b
    iget v1, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverMaxWidth:I

    .line 306
    iget v2, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverMaxHeight:I

    :goto_e
    if-eqz v3, :cond_1f

    .line 310
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getPaddingLeft()I

    move-result v3

    iget v4, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->additionalPaddingLeft:I

    add-int/2addr v3, v4

    .line 311
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getPaddingTop()I

    move-result v4

    iget v5, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->additionalPaddingTop:I

    add-int/2addr v4, v5

    .line 312
    iget v5, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverMaxWidth:I

    if-ne v1, v5, :cond_1c

    goto :goto_f

    :cond_1c
    sub-int/2addr v5, v1

    .line 316
    div-int/2addr v5, v11

    add-int/2addr v3, v5

    .line 318
    :goto_f
    iget v5, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverMaxHeight:I

    if-ne v2, v5, :cond_1d

    goto :goto_11

    :cond_1d
    if-eqz v14, :cond_1e

    sub-int/2addr v5, v2

    goto :goto_10

    :cond_1e
    sub-int/2addr v5, v2

    .line 325
    div-int/2addr v5, v11

    :goto_10
    add-int/2addr v4, v5

    :goto_11
    add-int/2addr v2, v4

    add-int/2addr v1, v3

    goto :goto_14

    :cond_1f
    if-eqz v12, :cond_20

    .line 331
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getPaddingLeft()I

    move-result v3

    iget v4, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->additionalPaddingLeft:I

    add-int/2addr v3, v4

    goto :goto_12

    .line 334
    :cond_20
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getPaddingRight()I

    move-result v3

    iget v4, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->additionalPaddingRight:I

    add-int/2addr v3, v4

    .line 335
    iget v4, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->viewWidth:I

    sub-int/2addr v4, v3

    sub-int/2addr v4, v1

    .line 336
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getPaddingLeft()I

    move-result v3

    iget v5, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->additionalPaddingLeft:I

    add-int/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    :goto_12
    add-int/2addr v1, v3

    if-eqz v14, :cond_21

    .line 340
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getPaddingBottom()I

    move-result v4

    iget v5, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->additionalPaddingBottom:I

    add-int/2addr v4, v5

    .line 341
    iget v5, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->viewHeight:I

    sub-int/2addr v5, v4

    sub-int/2addr v5, v2

    .line 342
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getPaddingTop()I

    move-result v4

    iget v6, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->additionalPaddingTop:I

    add-int/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    goto :goto_13

    .line 344
    :cond_21
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getPaddingTop()I

    move-result v4

    iget v5, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->additionalPaddingTop:I

    add-int/2addr v4, v5

    .line 346
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getPaddingTop()I

    move-result v5

    iget v6, v0, Lde/telekom/epub/ui/views/GridCoverImageView;->additionalPaddingTop:I

    add-int/2addr v5, v6

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    :goto_13
    add-int/2addr v2, v4

    .line 350
    :goto_14
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5, v3, v4, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v5

    .line 224
    :cond_22
    :goto_15
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1, v3, v3, v3, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v1
.end method

.method private initRectIndicator()V
    .locals 0

    .line 402
    invoke-direct {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->initRectIndicatorEmptySleeveTopLeft()V

    .line 403
    invoke-direct {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->initRectIndicatorEmptySleeveBottomRight()V

    .line 404
    invoke-direct {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->initRectIndicatorCheckbox()V

    .line 405
    invoke-direct {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->initRectIndicatorLocation()V

    .line 406
    invoke-direct {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->initRectIndicatorLastRead()V

    .line 407
    invoke-direct {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->initRectIndicatorCloud()V

    return-void
.end method

.method private initRectIndicatorCheckbox()V
    .locals 5

    .line 414
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorCheckbox:Landroid/graphics/Rect;

    if-nez v0, :cond_0

    .line 415
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorCheckbox:Landroid/graphics/Rect;

    .line 417
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverMaxWidth:I

    div-int/lit8 v0, v0, 0x2

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->checkboxIndicatorWidth:I

    div-int/lit8 v2, v1, 0x2

    sub-int/2addr v0, v2

    .line 418
    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverMaxHeight:I

    div-int/lit8 v2, v2, 0x2

    iget v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->checkboxIndicatorHeight:I

    div-int/lit8 v4, v3, 0x2

    sub-int/2addr v2, v4

    add-int/2addr v1, v0

    add-int/2addr v3, v2

    .line 421
    iget-object v4, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorCheckbox:Landroid/graphics/Rect;

    invoke-virtual {v4, v0, v2, v1, v3}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method private initRectIndicatorCloud()V
    .locals 5

    .line 377
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorCloud:Landroid/graphics/Rect;

    if-nez v0, :cond_0

    .line 378
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorCloud:Landroid/graphics/Rect;

    .line 381
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isLastRead:Z

    if-eqz v0, :cond_2

    .line 382
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorLastRead:Landroid/graphics/Rect;

    if-nez v0, :cond_1

    .line 383
    invoke-direct {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->initRectIndicatorLastRead()V

    .line 385
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorLastRead:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->cloudIndicatorWidth:I

    sub-int/2addr v0, v1

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->cloudIndicatorOffsetRight:I

    sub-int/2addr v0, v1

    goto :goto_0

    .line 387
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlineWidth:I

    add-int/2addr v0, v1

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->cloudIndicatorWidth:I

    sub-int/2addr v0, v1

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->cloudIndicatorOffsetRight:I

    add-int/2addr v0, v1

    .line 389
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlineWidth:I

    sub-int/2addr v1, v2

    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->cloudIndicatorOffsetTop:I

    sub-int/2addr v1, v2

    .line 390
    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->cloudIndicatorWidth:I

    add-int/2addr v2, v0

    .line 391
    iget v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->cloudIndicatorHeight:I

    add-int/2addr v3, v1

    .line 392
    iget-object v4, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorCloud:Landroid/graphics/Rect;

    invoke-virtual {v4, v0, v1, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method private initRectIndicatorEmptySleeveBottomRight()V
    .locals 5

    .line 503
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorSleeveEmptyBottomRight:Landroid/graphics/Rect;

    if-nez v0, :cond_0

    .line 504
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorSleeveEmptyBottomRight:Landroid/graphics/Rect;

    .line 506
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlineWidth:I

    add-int/2addr v0, v1

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveBottomRightOffsetY:I

    add-int/2addr v0, v1

    .line 507
    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveBottomRightHeight:I

    sub-int v1, v0, v1

    .line 508
    iget-object v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->right:I

    iget v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlineWidth:I

    add-int/2addr v2, v3

    iget v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveBottomRightOffsetX:I

    add-int/2addr v2, v3

    .line 509
    iget v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveBottomRightWidth:I

    sub-int v3, v2, v3

    .line 510
    iget-object v4, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorSleeveEmptyBottomRight:Landroid/graphics/Rect;

    invoke-virtual {v4, v3, v1, v2, v0}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method private initRectIndicatorEmptySleeveTopLeft()V
    .locals 7

    .line 486
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorSleeveEmptyTopLeft:Landroid/graphics/Rect;

    if-nez v0, :cond_0

    .line 487
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorSleeveEmptyTopLeft:Landroid/graphics/Rect;

    .line 489
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlineWidth:I

    sub-int/2addr v0, v1

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTopLeftOffsetX:I

    sub-int/2addr v0, v1

    .line 490
    iget-object v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlineWidth:I

    sub-int/2addr v1, v2

    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTopLeftOffsetY:I

    sub-int/2addr v1, v2

    const-wide v2, 0x4009eb851eb851ecL    # 3.24

    .line 492
    iget-object v4, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorSleeveEmptyTopLeft:Landroid/graphics/Rect;

    const-wide v5, 0x3ffccccccccccccdL    # 1.8

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v6, v5

    sub-int v5, v0, v6

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int v3, v2

    sub-int v2, v1, v3

    iget v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTopLeftWidth:I

    add-int/2addr v0, v3

    iget v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->indicatorSleeveTopLeftHeight:I

    add-int/2addr v1, v3

    invoke-virtual {v4, v5, v2, v0, v1}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method private initRectIndicatorLastRead()V
    .locals 5

    .line 441
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorLastRead:Landroid/graphics/Rect;

    if-nez v0, :cond_0

    .line 442
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorLastRead:Landroid/graphics/Rect;

    .line 445
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->fileLocationIndicator:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-eqz v0, :cond_3

    sget-object v1, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->EXTERNAL_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->fileLocationIndicator:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    sget-object v1, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->INTERNAL_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-ne v0, v1, :cond_3

    .line 447
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorLocation:Landroid/graphics/Rect;

    if-nez v0, :cond_2

    .line 448
    invoke-direct {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->initRectIndicatorLocation()V

    .line 450
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorLocation:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlineWidth:I

    add-int/2addr v0, v1

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->lastReadIndicatorWidth:I

    sub-int/2addr v0, v1

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->lastReadIndicatorPaddingRight:I

    goto :goto_0

    .line 453
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlineWidth:I

    add-int/2addr v0, v1

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->lastReadIndicatorWidth:I

    sub-int/2addr v0, v1

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->lastReadIndicatorPaddingRight:I

    :goto_0
    sub-int/2addr v0, v1

    .line 455
    iget-object v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlineWidth:I

    sub-int/2addr v1, v2

    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->lastReadIndicatorOffsetTop:I

    sub-int/2addr v1, v2

    .line 456
    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->lastReadIndicatorWidth:I

    add-int/2addr v2, v0

    .line 457
    iget v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->lastReadIndicatorHeight:I

    add-int/2addr v3, v1

    .line 458
    iget-object v4, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorLastRead:Landroid/graphics/Rect;

    invoke-virtual {v4, v0, v1, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method private initRectIndicatorLocation()V
    .locals 5

    .line 468
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorLocation:Landroid/graphics/Rect;

    if-nez v0, :cond_0

    .line 469
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorLocation:Landroid/graphics/Rect;

    .line 471
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlineWidth:I

    sub-int/2addr v0, v1

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->locationIndicatorWidth:I

    sub-int/2addr v0, v1

    iget v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->locationIndicatorOffsetRight:I

    add-int/2addr v0, v1

    .line 472
    iget-object v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlineWidth:I

    sub-int/2addr v1, v2

    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->locationIndicatorOffsetTop:I

    sub-int/2addr v1, v2

    .line 473
    iget v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->locationIndicatorWidth:I

    add-int/2addr v2, v0

    .line 474
    iget v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->locationIndicatorHeight:I

    add-int/2addr v3, v1

    .line 475
    iget-object v4, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsIndicatorLocation:Landroid/graphics/Rect;

    invoke-virtual {v4, v0, v1, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method private refreshTopLeftRibbonResources()V
    .locals 4

    .line 895
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isPreview:Z

    const/high16 v1, -0x1000000

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isExtract:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 898
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isLoaned:Z

    if-eqz v0, :cond_1

    .line 899
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f070126

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    invoke-static {v0, v2, v3}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawableTopLeftRibbon:Landroid/graphics/drawable/Drawable;

    .line 900
    iput v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->ribbonTextColor:I

    goto :goto_1

    .line 901
    :cond_1
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isNew:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_2

    .line 902
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f070128

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    invoke-static {v0, v2, v3}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawableTopLeftRibbon:Landroid/graphics/drawable/Drawable;

    .line 903
    iput v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->ribbonTextColor:I

    goto :goto_1

    .line 905
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f070127

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    invoke-static {v0, v2, v3}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawableTopLeftRibbon:Landroid/graphics/drawable/Drawable;

    .line 906
    iput v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->ribbonTextColor:I

    goto :goto_1

    .line 896
    :cond_3
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f070129

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    invoke-static {v0, v2, v3}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawableTopLeftRibbon:Landroid/graphics/drawable/Drawable;

    .line 897
    iput v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->ribbonTextColor:I

    :goto_1
    return-void
.end method

.method private validateCachedBitmapAndSetValues(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 1031
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/views/GridCoverImageView;->hasCoverContentChanged(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 1032
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isCoverLoaded:Z

    const/4 v0, 0x0

    .line 1033
    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    .line 1034
    iget-object v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->defaultBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    iget-boolean v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isEmptyCollectionItem:Z

    if-nez v2, :cond_0

    .line 1035
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1036
    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->defaultBitmap:Landroid/graphics/Bitmap;

    .line 1039
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverUri:Ljava/lang/String;

    .line 1040
    iput-object p2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->defaultCoverBodyText:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public initialize(Lde/telekom/epub/provider/CoverImageProvider;Lde/telekom/epub/business/beans/BeanDeliverable;ZZZ)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/provider/CoverImageProvider<",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            "ZZZ)V"
        }
    .end annotation

    .line 967
    iput-object p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    invoke-static {p2}, Lde/telekom/epub/ui/utils/ReadProgressBadge;->compute(Lde/telekom/epub/business/beans/BeanDeliverable;)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->lastReadProgress:I

    .line 968
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->publishingType:Lde/telekom/epub/business/types/PublishingType;

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    .line 969
    sget-object v2, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    if-ne p1, v2, :cond_0

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 970
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->useUrlExtension:Z

    goto :goto_0

    .line 972
    :cond_0
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->useUrlExtension:Z

    .line 975
    :goto_0
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isDefaultCover()Z

    move-result p1

    const/4 v2, 0x0

    if-nez p1, :cond_1

    .line 976
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getScaledcoverUrl()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2

    .line 978
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFrontcoverUrl()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_1
    move-object p1, v2

    .line 981
    :cond_2
    :goto_1
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v3

    .line 982
    invoke-direct {p0, p1, v3}, Lde/telekom/epub/ui/views/GridCoverImageView;->validateCachedBitmapAndSetValues(Ljava/lang/String;Ljava/lang/String;)V

    .line 984
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawDefaultCover:Z

    .line 985
    iget-object p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->publishingType:Lde/telekom/epub/business/types/PublishingType;

    invoke-static {p2, p1}, Lde/telekom/epub/drawing/DrawingUtils;->getDefaultFirstLineText(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/types/PublishingType;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->defaultCoverFirstLineText:Ljava/lang/String;

    .line 986
    iget-object p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->publishingType:Lde/telekom/epub/business/types/PublishingType;

    invoke-static {p2, p1}, Lde/telekom/epub/drawing/DrawingUtils;->getDefaultSecondLineText(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/business/types/PublishingType;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->defaultCoverSecondLineText:Ljava/lang/String;

    if-eqz p4, :cond_9

    .line 990
    iput-boolean p5, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->showLoanInfoStateOverlay:Z

    .line 991
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isCurrenReading()Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isLastRead:Z

    .line 992
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isNew()Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isNew:Z

    if-eqz p3, :cond_3

    .line 994
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isInCloudAtHomeActivity()Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isInCloud:Z

    goto :goto_3

    .line 996
    :cond_3
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result p1

    if-nez p1, :cond_4

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isInCloud()Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 p1, 0x1

    goto :goto_2

    :cond_4
    const/4 p1, 0x0

    :goto_2
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isInCloud:Z

    .line 998
    :goto_3
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentPreview()Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isPreview:Z

    .line 999
    iget-object p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->publishingType:Lde/telekom/epub/business/types/PublishingType;

    if-eqz p1, :cond_5

    sget-object p3, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    if-ne p1, p3, :cond_5

    const/4 p1, 0x1

    goto :goto_4

    :cond_5
    const/4 p1, 0x0

    :goto_4
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isExtract:Z

    .line 1000
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isLoanedDocument()Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isLoaned:Z

    if-eqz p1, :cond_7

    .line 1002
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isLoanExpired()Z

    move-result p1

    iput-boolean p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isLoanExpired:Z

    if-eqz p5, :cond_8

    if-eqz p1, :cond_6

    .line 1005
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f0e009f

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->expiresInText:Ljava/lang/String;

    goto :goto_5

    .line 1007
    :cond_6
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLoanExpirationDate()J

    move-result-wide p1

    .line 1008
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3, p1, p2, v1}, Lde/telekom/epub/utils/Utils;->getRemainingLoanTimeString(Landroid/content/Context;JZ)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->expiresInText:Ljava/lang/String;

    goto :goto_5

    .line 1012
    :cond_7
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isLoanExpired:Z

    .line 1014
    :cond_8
    :goto_5
    invoke-direct {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->refreshTopLeftRibbonResources()V

    goto :goto_6

    .line 1016
    :cond_9
    invoke-direct {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->hideAllIndicator()V

    .line 1019
    :goto_6
    iput-object v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    .line 1020
    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->imageLoadFailCounter:I

    .line 1021
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->postInvalidate()V

    return-void
.end method

.method public initialize(Lde/telekom/epub/provider/CoverImageProvider;Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/provider/CoverImageProvider<",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Ljava/lang/String;",
            "Lde/telekom/epub/business/types/PublishingType;",
            "Z",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    .line 930
    iput-object p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    .line 931
    invoke-direct {p0, p2, p5}, Lde/telekom/epub/ui/views/GridCoverImageView;->validateCachedBitmapAndSetValues(Ljava/lang/String;Ljava/lang/String;)V

    .line 932
    iput-boolean p8, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->useUrlExtension:Z

    .line 933
    iput-object p3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->publishingType:Lde/telekom/epub/business/types/PublishingType;

    const/4 p1, 0x0

    if-eqz p3, :cond_0

    .line 934
    sget-object p2, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    if-ne p3, p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isExtract:Z

    .line 935
    iput-boolean p4, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->drawDefaultCover:Z

    .line 936
    iput-object p6, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->defaultCoverFirstLineText:Ljava/lang/String;

    .line 937
    iput-object p7, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->defaultCoverSecondLineText:Ljava/lang/String;

    .line 938
    invoke-direct {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->hideAllIndicator()V

    const/4 p2, 0x0

    .line 940
    iput-object p2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    .line 941
    iput p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->imageLoadFailCounter:I

    .line 942
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->postInvalidate()V

    return-void
.end method

.method public invalidateCoverBitmap()V
    .locals 1

    const/4 v0, 0x0

    .line 1048
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isCoverLoaded:Z

    .line 1049
    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->imageLoadFailCounter:I

    const/4 v0, 0x0

    .line 1051
    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    .line 1052
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->postInvalidate()V

    return-void
.end method

.method public isChecked()I
    .locals 1

    .line 1079
    iget v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isChecked:I

    return v0
.end method

.method public isDisabled()Z
    .locals 1

    .line 1083
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isDisabled:Z

    return v0
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 1126
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1127
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->getCoverBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    .line 1129
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_4

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 1130
    iget-object v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    iget-object v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    iget-object v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result v2

    int-to-double v2, v2

    const-wide v4, 0x408f400000000000L    # 1000.0

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x3

    iget-object v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverUri:Ljava/lang/String;

    aput-object v2, v0, v1

    const-string v1, "COVER/RECO Bitmap %s x %s, %skb uri: %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1131
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isCoverLoaded:Z

    if-eqz v0, :cond_3

    .line 1132
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/views/GridCoverImageView;->initRectCoverDest(II)Landroid/graphics/Rect;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->rectBoundsCover:Landroid/graphics/Rect;

    .line 1133
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->hasIndicator:Z

    if-eqz v0, :cond_3

    .line 1134
    invoke-direct {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->initRectIndicator()V

    .line 1137
    :cond_3
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/GridCoverImageView;->drawCoverBackground(Landroid/graphics/Canvas;)V

    .line 1138
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/GridCoverImageView;->drawCoverOutline(Landroid/graphics/Canvas;)V

    .line 1139
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/views/GridCoverImageView;->drawBitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;)V

    .line 1140
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->hasIndicator:Z

    if-eqz v0, :cond_4

    .line 1141
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/GridCoverImageView;->drawIndicator(Landroid/graphics/Canvas;)V

    :cond_4
    return-void
.end method

.method public onImageLoaded()V
    .locals 1

    const/4 v0, 0x1

    .line 1159
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isCoverLoaded:Z

    const/4 v0, 0x0

    .line 1160
    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    .line 1161
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->postInvalidate()V

    return-void
.end method

.method public onImageLoadingFailed()V
    .locals 4

    .line 1169
    iget v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->imageLoadFailCounter:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->imageLoadFailCounter:I

    const/4 v1, 0x3

    if-ge v0, v1, :cond_0

    .line 1170
    sget-boolean v0, Lde/telekom/epub/application/EPubApplication;->isAppCompletelyInitialized:Z

    if-nez v0, :cond_0

    .line 1171
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    iget-object v1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverUri:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->publishingType:Lde/telekom/epub/business/types/PublishingType;

    iget-boolean v3, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->useUrlExtension:Z

    invoke-virtual {v0, v1, v2, p0, v3}, Lde/telekom/epub/provider/CoverImageProvider;->getImage(Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1172
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->postInvalidate()V

    goto :goto_0

    .line 1178
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/GridCoverImageView;->postInvalidate()V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 1187
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    sub-int/2addr p4, p2

    .line 1191
    iput p4, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->viewWidth:I

    sub-int/2addr p5, p3

    .line 1192
    iput p5, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->viewHeight:I

    .line 1193
    invoke-direct {p0, p4, p5}, Lde/telekom/epub/ui/views/GridCoverImageView;->calculateCoverDimensions(II)V

    return-void
.end method

.method public setChecked(I)V
    .locals 0

    .line 1202
    iput p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isChecked:I

    return-void
.end method

.method public setCoverImage(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 1115
    iput-object p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->coverBitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method public setDisabled(Z)V
    .locals 0

    .line 1206
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isDisabled:Z

    return-void
.end method

.method public setEmptyCollectionItem(Z)V
    .locals 0

    .line 1211
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->isEmptyCollectionItem:Z

    return-void
.end method

.method public setFileLocationIndicator(Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;)V
    .locals 0

    .line 1215
    iput-object p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->fileLocationIndicator:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    return-void
.end method

.method public setIgnoreSelectMode(Z)V
    .locals 0

    .line 183
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->ignoreSelectMode:Z

    return-void
.end method

.method public setOutlineColor(I)V
    .locals 1

    .line 1220
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlinePaint:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    .line 1221
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlinePaint:Landroid/graphics/Paint;

    .line 1223
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->outlinePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public setTargetBitmapProportion(F)V
    .locals 0

    .line 215
    iput p1, p0, Lde/telekom/epub/ui/views/GridCoverImageView;->targetBitmapProportion:F

    return-void
.end method
