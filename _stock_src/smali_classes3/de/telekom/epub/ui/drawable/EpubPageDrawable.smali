.class public Lde/telekom/epub/ui/drawable/EpubPageDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "EpubPageDrawable.java"

# interfaces
.implements Landroid/graphics/drawable/Drawable$Callback;


# static fields
.field private static final FONT_SCALING_VIEW_SPACE_TOP:I

.field private static final PRELOAD_LANDSCAPE_DEGRESS:I = 0x5a

.field private static final PRELOAD_VERTICAL_PADDING:I = 0x24

.field private static final WATERMARK_2STEP_DISTANCE_X:I

.field private static final WATERMARK_2STEP_DISTANCE_Y:I

.field private static final WATERMARK_2STEP_LANDSCAPE_X:I

.field private static final WATERMARK_2STEP_LANDSCAPE_Y:I


# instance fields
.field private final backgroundPaint:Landroid/graphics/Paint;

.field private cachedBitmapZoom:Landroid/graphics/Bitmap;

.field private cachedCanvasZoom:Landroid/graphics/Canvas;

.field public cachedExtractButton:Landroid/graphics/Bitmap;

.field public cachedLandscapeMergeBitmap:Landroid/graphics/Bitmap;

.field public cachedPortraitMergeBitmap:Landroid/graphics/Bitmap;

.field private disableCacheNextDraw:Z

.field private dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

.field private final dogearMarginRight:I

.field private final dogearTouchExtension:I

.field private dogearsEnabled:Z

.field private epubPageBounds:Landroid/graphics/Rect;

.field private final epubPagePaddingBottom:I

.field private final epubPagePaddingLeft:I

.field private final epubPagePaddingRight:I

.field private final epubPagePaddingTop:I

.field private final epubView:Lde/telekom/epub/ui/views/EpubView;

.field private isExtract:Z

.field private final pageDivider:Ljava/lang/String;

.field private pageNumberBounds:Landroid/graphics/Rect;

.field private final pageNumberFontMetricsInt:Landroid/graphics/Paint$FontMetricsInt;

.field private final pageNumberPaddingBottom:I

.field private final pageNumberPaint:Landroid/graphics/Paint;

.field private final pageNumberTouchExtension:I

.field private final pageNumberWidth:I

.field private screenPartTile:Lde/telekom/epub/dom/Tile;

.field private shouldSaveCacheZoom:Z

.field private final tilePaint:Landroid/graphics/Paint;

.field private final tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 55
    invoke-static {}, Lde/telekom/epub/application/Globals;->getFontSizeScaleFactor()D

    move-result-wide v0

    const-wide v2, 0x4086680000000000L    # 717.0

    mul-double v0, v0, v2

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    add-double/2addr v0, v2

    double-to-int v0, v0

    sput v0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->WATERMARK_2STEP_LANDSCAPE_X:I

    .line 56
    invoke-static {}, Lde/telekom/epub/application/Globals;->getFontSizeScaleFactor()D

    move-result-wide v0

    const-wide v4, 0x408e100000000000L    # 962.0

    mul-double v0, v0, v4

    add-double/2addr v0, v2

    double-to-int v0, v0

    sput v0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->WATERMARK_2STEP_LANDSCAPE_Y:I

    .line 57
    invoke-static {}, Lde/telekom/epub/application/Globals;->getFontSizeScaleFactor()D

    move-result-wide v0

    const-wide v4, 0x404f800000000000L    # 63.0

    mul-double v0, v0, v4

    add-double/2addr v0, v2

    double-to-int v0, v0

    sput v0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->WATERMARK_2STEP_DISTANCE_X:I

    .line 58
    invoke-static {}, Lde/telekom/epub/application/Globals;->getFontSizeScaleFactor()D

    move-result-wide v0

    const-wide v4, 0x4044800000000000L    # 41.0

    mul-double v0, v0, v4

    add-double/2addr v0, v2

    double-to-int v0, v0

    sput v0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->WATERMARK_2STEP_DISTANCE_Y:I

    .line 405
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 406
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f06031e

    .line 407
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    sput v0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->FONT_SCALING_VIEW_SPACE_TOP:I

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/ui/views/EpubView;Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 420
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    const/4 v0, 0x0

    .line 60
    iput-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedPortraitMergeBitmap:Landroid/graphics/Bitmap;

    .line 61
    iput-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedLandscapeMergeBitmap:Landroid/graphics/Bitmap;

    .line 62
    iput-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedExtractButton:Landroid/graphics/Bitmap;

    const/4 v0, 0x1

    .line 399
    iput-boolean v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearsEnabled:Z

    const/4 v1, 0x0

    .line 400
    iput-boolean v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->isExtract:Z

    .line 514
    iput-boolean v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->shouldSaveCacheZoom:Z

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 424
    iput-object p1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubView:Lde/telekom/epub/ui/views/EpubView;

    .line 425
    iput-object p2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    .line 426
    iput-boolean p3, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->isExtract:Z

    .line 428
    invoke-virtual {p1}, Lde/telekom/epub/ui/views/EpubView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f06015d

    .line 429
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearMarginRight:I

    const p2, 0x7f060160

    .line 430
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearTouchExtension:I

    const p2, 0x7f060164

    .line 433
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubPagePaddingLeft:I

    const p2, 0x7f060165

    .line 434
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubPagePaddingRight:I

    if-eqz p3, :cond_0

    const p2, 0x7f060167

    .line 436
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubPagePaddingTop:I

    goto :goto_0

    :cond_0
    const p2, 0x7f060166

    .line 438
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubPagePaddingTop:I

    :goto_0
    const p2, 0x7f060163

    .line 440
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubPagePaddingBottom:I

    .line 443
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, " "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v2, 0x7f0e061e

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageDivider:Ljava/lang/String;

    const p2, 0x7f06016c

    .line 445
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberWidth:I

    const p2, 0x7f06016a

    .line 446
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberPaddingBottom:I

    .line 448
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberPaint:Landroid/graphics/Paint;

    const p3, 0x7f050046

    .line 449
    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 450
    iget-object p2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberPaint:Landroid/graphics/Paint;

    const p3, 0x7f060169

    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 451
    iget-object p2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberPaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 452
    iget-object p2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 453
    iget-object p2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberPaint:Landroid/graphics/Paint;

    invoke-static {}, Lde/telekom/epub/ui/utils/FontManager;->getFontFiraNormal()Landroid/graphics/Typeface;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 455
    iget-object p2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberPaint:Landroid/graphics/Paint;

    invoke-virtual {p2}, Landroid/graphics/Paint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberFontMetricsInt:Landroid/graphics/Paint$FontMetricsInt;

    const p2, 0x7f06016b

    .line 457
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberTouchExtension:I

    .line 459
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->backgroundPaint:Landroid/graphics/Paint;

    const p3, 0x7f050065

    .line 460
    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 461
    iget-object p1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->backgroundPaint:Landroid/graphics/Paint;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 463
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->tilePaint:Landroid/graphics/Paint;

    .line 464
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 465
    iget-object p1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->tilePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setDither(Z)V

    return-void

    .line 422
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Parent view and tiles provider must not be null!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private createDogearDrawable()Lde/telekom/epub/ui/drawable/DogearDrawable;
    .locals 4

    .line 485
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 486
    new-instance v1, Lde/telekom/epub/ui/drawable/DogearDrawable;

    const v2, 0x7f06015e

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    const v3, 0x7f06015c

    .line 487
    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-direct {v1, v0, v2, v3}, Lde/telekom/epub/ui/drawable/DogearDrawable;-><init>(Landroid/content/res/Resources;II)V

    .line 488
    invoke-virtual {v1, p0}, Lde/telekom/epub/ui/drawable/DogearDrawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    return-object v1
.end method

.method private disableSaveCacheZoom()V
    .locals 1

    const/4 v0, 0x0

    .line 533
    iput-boolean v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->shouldSaveCacheZoom:Z

    return-void
.end method

.method private drawPageNumber(Landroid/graphics/Canvas;)V
    .locals 4

    .line 562
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberPaint:Landroid/graphics/Paint;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberBounds:Landroid/graphics/Rect;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubView:Lde/telekom/epub/ui/views/EpubView;

    if-nez v0, :cond_0

    goto :goto_0

    .line 565
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->getPageNumberString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 569
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberBounds:Landroid/graphics/Rect;

    iget-object v2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->backgroundPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 570
    iget-object v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberBounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberBounds:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    iget-object v3, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberFontMetricsInt:Landroid/graphics/Paint$FontMetricsInt;

    iget v3, v3, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    iget-object v3, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private drawTile(Lde/telekom/epub/dom/Tile;Landroid/graphics/Rect;Lde/telekom/epub/provider/beans/BitmapIntegerArray;Landroid/graphics/Canvas;)V
    .locals 6

    if-eqz p3, :cond_2

    .line 581
    invoke-virtual {p3}, Lde/telekom/epub/provider/beans/BitmapIntegerArray;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_2

    if-eqz p2, :cond_2

    if-eqz p4, :cond_2

    if-eqz p1, :cond_2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 585
    :try_start_0
    invoke-virtual {p3}, Lde/telekom/epub/provider/beans/BitmapIntegerArray;->getWidth()I

    move-result v2

    .line 586
    invoke-virtual {p3}, Lde/telekom/epub/provider/beans/BitmapIntegerArray;->getHeight()I

    move-result v3

    if-lez v2, :cond_0

    if-lez v3, :cond_0

    .line 588
    invoke-virtual {p3}, Lde/telekom/epub/provider/beans/BitmapIntegerArray;->getBitmap()[I

    move-result-object p3

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p3, v2, v3, v4}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 590
    invoke-virtual {p1}, Lde/telekom/epub/dom/Tile;->getX()I

    move-result p3

    iget v4, p2, Landroid/graphics/Rect;->left:I

    add-int/2addr p3, v4

    int-to-float p3, p3

    invoke-virtual {p1}, Lde/telekom/epub/dom/Tile;->getY()I

    move-result v4

    iget v5, p2, Landroid/graphics/Rect;->top:I

    add-int/2addr v4, v5

    int-to-float v4, v4

    iget-object v5, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->tilePaint:Landroid/graphics/Paint;

    invoke-virtual {p4, v0, p3, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_0
    const-string p3, "NextPage currentTileBitmap.getWidth() %s targetSourcPair.first. left %s epubPageBounds.left %s targetSourcPair.first.top %s epubPageBounds.top %s currentTileBitmap.getWidth() %s currentTileBitmap.getHeight() %s"

    const/4 p4, 0x7

    new-array p4, p4, [Ljava/lang/Object;

    .line 600
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, p4, v1

    const/4 v4, 0x1

    .line 601
    invoke-virtual {p1}, Lde/telekom/epub/dom/Tile;->getX()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, p4, v4

    const/4 v4, 0x2

    iget v5, p2, Landroid/graphics/Rect;->left:I

    .line 602
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, p4, v4

    const/4 v4, 0x3

    .line 603
    invoke-virtual {p1}, Lde/telekom/epub/dom/Tile;->getY()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p4, v4

    const/4 p1, 0x4

    iget p2, p2, Landroid/graphics/Rect;->top:I

    .line 604
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, p4, p1

    const/4 p1, 0x5

    .line 605
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, p4, p1

    const/4 p1, 0x6

    .line 606
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, p4, p1

    .line 593
    invoke-static {p3, p4}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_2

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 622
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/OutOfMemoryError;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    const-string p2, "draw tile failed due to out of memory"

    new-array p3, v1, [Ljava/lang/Object;

    invoke-static {p1, p2, p3}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v0, :cond_2

    goto :goto_0

    :catch_1
    move-exception p1

    .line 620
    invoke-virtual {p1}, Ljava/lang/ArrayIndexOutOfBoundsException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    const-string p2, "draw tile failed due to a mismatch of the bitmap array and the passed image dimensions"

    new-array p3, v1, [Ljava/lang/Object;

    invoke-static {p1, p2, p3}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_2

    .line 625
    :goto_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_2

    :goto_1
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 627
    :cond_1
    throw p1

    :cond_2
    :goto_2
    return-void
.end method

.method private drawTiles(Landroid/graphics/Canvas;)V
    .locals 4

    .line 640
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubPageBounds:Landroid/graphics/Rect;

    if-nez v0, :cond_0

    return-void

    .line 643
    :cond_0
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->getTile(Landroid/graphics/Rect;)Lde/telekom/epub/dom/Tile;

    move-result-object v0

    .line 644
    iget-object v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    invoke-virtual {v1, v0}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->getBitmapForTile(Lde/telekom/epub/dom/Tile;)Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    move-result-object v1

    if-nez v1, :cond_1

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "drawTiles(): requestTile()"

    .line 647
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 648
    iget-object v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    const-class v2, Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->requestTile(Ljava/lang/Class;Lde/telekom/epub/dom/Tile;Z)Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    move-result-object v1

    :cond_1
    if-eqz v1, :cond_2

    .line 651
    iget-object v2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubPageBounds:Landroid/graphics/Rect;

    invoke-direct {p0, v0, v2, v1, p1}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->drawTile(Lde/telekom/epub/dom/Tile;Landroid/graphics/Rect;Lde/telekom/epub/provider/beans/BitmapIntegerArray;Landroid/graphics/Canvas;)V

    :cond_2
    return-void
.end method

.method private drawWaterMark(Landroid/graphics/Canvas;II)V
    .locals 4

    .line 299
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefsAppproperties()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/16 v0, 0x19

    goto :goto_0

    :cond_0
    const/4 v0, 0x5

    .line 300
    :goto_0
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    const/high16 v3, -0x1000000

    .line 301
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v0, v0

    .line 302
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 303
    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 304
    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 305
    invoke-static {}, Lde/telekom/epub/ui/utils/FontManager;->getFontFiraNormal()Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    int-to-float p2, p2

    int-to-float p3, p3

    const-string v0, "o"

    .line 312
    invoke-virtual {p1, v0, p2, p3, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private enableSaveCacheZoom()V
    .locals 1

    const/4 v0, 0x1

    .line 528
    iput-boolean v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->shouldSaveCacheZoom:Z

    return-void
.end method

.method private getTileBitmap(Landroid/graphics/Rect;Lde/telekom/epub/provider/beans/BitmapIntegerArray;)Landroid/graphics/Bitmap;
    .locals 3

    if-eqz p2, :cond_0

    .line 363
    invoke-virtual {p2}, Lde/telekom/epub/provider/beans/BitmapIntegerArray;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 365
    :try_start_0
    invoke-virtual {p2}, Lde/telekom/epub/provider/beans/BitmapIntegerArray;->getBitmap()[I

    move-result-object v0

    invoke-virtual {p2}, Lde/telekom/epub/provider/beans/BitmapIntegerArray;->getWidth()I

    move-result v1

    .line 366
    invoke-virtual {p2}, Lde/telekom/epub/provider/beans/BitmapIntegerArray;->getHeight()I

    move-result p2

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 365
    invoke-static {v0, v1, p2, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p2

    .line 370
    invoke-virtual {p2}, Ljava/lang/OutOfMemoryError;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "outOfMemory"

    invoke-static {p2, v0, p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :catch_1
    move-exception p2

    .line 368
    invoke-virtual {p2}, Ljava/lang/ArrayIndexOutOfBoundsException;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "draw tile failed due to a mismatch of the bitmap array and the passed image dimensions"

    invoke-static {p2, v0, p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private getTilesBitmap()Landroid/graphics/Bitmap;
    .locals 5

    .line 318
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubPageBounds:Landroid/graphics/Rect;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 321
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->screenPartTile:Lde/telekom/epub/dom/Tile;

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 322
    iget-object v3, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    const-class v4, Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    invoke-virtual {v3, v4, v0, v2}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->requestTile(Ljava/lang/Class;Lde/telekom/epub/dom/Tile;Z)Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 325
    iget-object v3, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubPageBounds:Landroid/graphics/Rect;

    invoke-direct {p0, v3, v0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->getTileBitmap(Landroid/graphics/Rect;Lde/telekom/epub/provider/beans/BitmapIntegerArray;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 326
    invoke-virtual {v0}, Lde/telekom/epub/provider/beans/BitmapIntegerArray;->recycle()V

    if-eqz v3, :cond_1

    return-object v3

    .line 332
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubPageBounds:Landroid/graphics/Rect;

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->getTile(Landroid/graphics/Rect;)Lde/telekom/epub/dom/Tile;

    move-result-object v0

    .line 333
    iget-boolean v3, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->disableCacheNextDraw:Z

    if-eqz v3, :cond_2

    .line 334
    iget-object v3, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    invoke-virtual {v3, v0}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->removeAndClear(Lde/telekom/epub/dom/Tile;)V

    .line 336
    :cond_2
    iget-object v3, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    invoke-virtual {v3, v0}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->getBitmapForTile(Lde/telekom/epub/dom/Tile;)Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 338
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubPageBounds:Landroid/graphics/Rect;

    invoke-direct {p0, v0, v3}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->getTileBitmap(Landroid/graphics/Rect;Lde/telekom/epub/provider/beans/BitmapIntegerArray;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_4

    return-object v0

    .line 344
    :cond_3
    iget-object v3, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    const-class v4, Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    invoke-virtual {v3, v4, v0, v2}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->requestTile(Ljava/lang/Class;Lde/telekom/epub/dom/Tile;Z)Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 346
    iget-object v2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubPageBounds:Landroid/graphics/Rect;

    invoke-direct {p0, v2, v0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->getTileBitmap(Landroid/graphics/Rect;Lde/telekom/epub/provider/beans/BitmapIntegerArray;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_4

    return-object v0

    :cond_4
    const/4 v0, 0x0

    .line 352
    iput-boolean v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->disableCacheNextDraw:Z

    return-object v1
.end method

.method private initBounds(Landroid/graphics/Rect;)V
    .locals 0

    .line 735
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->initDogear(Landroid/graphics/Rect;)V

    .line 736
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->initEpubPageBounds(Landroid/graphics/Rect;)V

    .line 737
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->initPageNumberBounds(Landroid/graphics/Rect;)V

    return-void
.end method

.method private initDogear(Landroid/graphics/Rect;)V
    .locals 5

    .line 745
    iget-boolean v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearsEnabled:Z

    if-nez v0, :cond_0

    return-void

    .line 748
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    if-nez v0, :cond_1

    .line 749
    invoke-direct {p0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->createDogearDrawable()Lde/telekom/epub/ui/drawable/DogearDrawable;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    .line 751
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    iget v1, p1, Landroid/graphics/Rect;->right:I

    iget-object v2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    invoke-virtual {v2}, Lde/telekom/epub/ui/drawable/DogearDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    sub-int/2addr v1, v2

    iget v2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearMarginRight:I

    sub-int/2addr v1, v2

    iget v2, p1, Landroid/graphics/Rect;->top:I

    iget v3, p1, Landroid/graphics/Rect;->right:I

    iget v4, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearMarginRight:I

    sub-int/2addr v3, v4

    iget p1, p1, Landroid/graphics/Rect;->top:I

    iget-object v4, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    .line 752
    invoke-virtual {v4}, Lde/telekom/epub/ui/drawable/DogearDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    add-int/2addr p1, v4

    .line 751
    invoke-virtual {v0, v1, v2, v3, p1}, Lde/telekom/epub/ui/drawable/DogearDrawable;->setBounds(IIII)V

    return-void
.end method

.method private initEpubPageBounds(Landroid/graphics/Rect;)V
    .locals 3

    .line 757
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubPageBounds:Landroid/graphics/Rect;

    .line 758
    iget v1, p1, Landroid/graphics/Rect;->left:I

    iget v2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubPagePaddingLeft:I

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->left:I

    .line 759
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubPageBounds:Landroid/graphics/Rect;

    iget v1, p1, Landroid/graphics/Rect;->right:I

    iget v2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubPagePaddingRight:I

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->right:I

    .line 760
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubPageBounds:Landroid/graphics/Rect;

    iget v1, p1, Landroid/graphics/Rect;->top:I

    iget v2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubPagePaddingTop:I

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->top:I

    .line 761
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubPageBounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    iget v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubPagePaddingBottom:I

    sub-int/2addr p1, v1

    iput p1, v0, Landroid/graphics/Rect;->bottom:I

    return-void
.end method

.method private initPageNumberBounds(Landroid/graphics/Rect;)V
    .locals 4

    .line 766
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberBounds:Landroid/graphics/Rect;

    .line 767
    iget v1, p1, Landroid/graphics/Rect;->left:I

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v2

    iget v3, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberWidth:I

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->left:I

    .line 768
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberBounds:Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Rect;->left:I

    iget v2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberWidth:I

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Rect;->right:I

    .line 769
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberBounds:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    iget v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberPaddingBottom:I

    sub-int/2addr p1, v1

    iput p1, v0, Landroid/graphics/Rect;->bottom:I

    .line 771
    iget-object p1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberFontMetricsInt:Landroid/graphics/Paint$FontMetricsInt;

    iget p1, p1, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberFontMetricsInt:Landroid/graphics/Paint$FontMetricsInt;

    iget v0, v0, Landroid/graphics/Paint$FontMetricsInt;->top:I

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    add-int/2addr p1, v0

    .line 772
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberBounds:Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v1, p1

    iput v1, v0, Landroid/graphics/Rect;->top:I

    return-void
.end method

.method private mergeLandscapeOrientationPreloadingBitmap(IILandroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;
    .locals 10

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "mergeLandscapeOrientationPreloadingBitmap"

    .line 135
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 136
    iget-object v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedLandscapeMergeBitmap:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 138
    :cond_0
    :try_start_0
    sget-object v1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p1, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedLandscapeMergeBitmap:Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 145
    :cond_1
    new-instance v1, Landroid/graphics/Canvas;

    iget-object v3, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedLandscapeMergeBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v1, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v3, -0x1

    .line 148
    invoke-virtual {v1, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 151
    invoke-direct {p0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->getTilesBitmap()Landroid/graphics/Bitmap;

    move-result-object v3

    if-nez v3, :cond_2

    return-object v2

    :cond_2
    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/Object;

    .line 158
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v0

    const/4 v0, 0x1

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v0

    const-string v0, "NextPage width %s height %s"

    invoke-static {v0, v5}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 160
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 161
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    div-int/2addr v5, v4

    int-to-float v5, v5

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    div-int/2addr v6, v4

    int-to-float v6, v6

    const/high16 v7, 0x42b40000    # 90.0f

    invoke-virtual {v0, v7, v5, v6}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 163
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    div-int/2addr v5, v4

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    div-int/2addr v6, v4

    sub-int/2addr v5, v6

    add-int/lit8 v5, v5, -0x43

    neg-int v5, v5

    int-to-float v5, v5

    add-int/lit8 v6, p1, -0x24

    .line 164
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    div-int/2addr v8, v4

    .line 165
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    div-int/2addr v9, v4

    add-int/2addr v8, v9

    sub-int/2addr v6, v8

    int-to-float v6, v6

    .line 162
    invoke-virtual {v0, v5, v6}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 166
    invoke-virtual {v1, v3, v0, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 168
    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->getPageNumberString()Ljava/lang/String;

    move-result-object v3

    .line 169
    iget-object v5, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberPaint:Landroid/graphics/Paint;

    if-eqz v5, :cond_3

    iget-object v5, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberBounds:Landroid/graphics/Rect;

    if-eqz v5, :cond_3

    if-eqz v3, :cond_3

    .line 170
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 171
    invoke-virtual {v1, v7}, Landroid/graphics/Canvas;->rotate(F)V

    .line 172
    iget-object v5, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberBounds:Landroid/graphics/Rect;

    .line 174
    invoke-virtual {v5}, Landroid/graphics/Rect;->centerX()I

    move-result v5

    int-to-float v5, v5

    iget-object v6, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberBounds:Landroid/graphics/Rect;

    iget v6, v6, Landroid/graphics/Rect;->bottom:I

    iget-object v8, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberFontMetricsInt:Landroid/graphics/Paint$FontMetricsInt;

    iget v8, v8, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    .line 175
    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v8

    sub-int/2addr v6, v8

    sub-int/2addr v6, p2

    int-to-float v6, v6

    iget-object v8, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberPaint:Landroid/graphics/Paint;

    .line 172
    invoke-virtual {v1, v3, v5, v6, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 177
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 179
    :cond_3
    iget-boolean v3, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearsEnabled:Z

    if-eqz v3, :cond_4

    .line 181
    invoke-virtual {v0, v7}, Landroid/graphics/Matrix;->setRotate(F)V

    int-to-float v3, p2

    sub-int p4, p1, p4

    int-to-float p4, p4

    .line 182
    invoke-virtual {v0, v3, p4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 183
    invoke-virtual {v1, p3, v0, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 187
    :cond_4
    iget-object p3, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedExtractButton:Landroid/graphics/Bitmap;

    if-eqz p3, :cond_5

    iget-boolean p3, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->isExtract:Z

    if-eqz p3, :cond_5

    .line 188
    invoke-virtual {v0, v7}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 189
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const p4, 0x7f0602c6

    .line 190
    invoke-virtual {p3, p4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    sub-int/2addr p2, p3

    int-to-float p2, p2

    iget-object p3, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedExtractButton:Landroid/graphics/Bitmap;

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p3

    sub-int/2addr p1, p3

    div-int/2addr p1, v4

    int-to-float p1, p1

    .line 189
    invoke-virtual {v0, p2, p1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 192
    iget-object p1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedExtractButton:Landroid/graphics/Bitmap;

    invoke-virtual {v1, p1, v0, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 196
    :cond_5
    sget p1, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->WATERMARK_2STEP_LANDSCAPE_X:I

    add-int/lit8 p1, p1, 0x6

    sget p2, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->WATERMARK_2STEP_LANDSCAPE_Y:I

    invoke-direct {p0, v1, p1, p2}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->drawWaterMark(Landroid/graphics/Canvas;II)V

    .line 199
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->is2StepsSuspend()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 200
    sget p1, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->WATERMARK_2STEP_LANDSCAPE_X:I

    sget p2, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->WATERMARK_2STEP_LANDSCAPE_Y:I

    invoke-direct {p0, v1, p1, p2}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->drawWaterMark(Landroid/graphics/Canvas;II)V

    :cond_6
    if-eqz p5, :cond_7

    .line 205
    new-instance v7, Landroid/graphics/Matrix;

    invoke-direct {v7}, Landroid/graphics/Matrix;-><init>()V

    const/high16 p1, 0x43340000    # 180.0f

    .line 206
    invoke-virtual {v7, p1}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 207
    iget-object v2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedLandscapeMergeBitmap:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    iget-object p1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedLandscapeMergeBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    const/4 v8, 0x1

    invoke-static/range {v2 .. v8}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    .line 210
    :cond_7
    iget-object p1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedLandscapeMergeBitmap:Landroid/graphics/Bitmap;

    return-object p1

    :catch_0
    move-exception p1

    .line 141
    invoke-virtual {p1}, Ljava/lang/OutOfMemoryError;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    new-array p2, v0, [Ljava/lang/Object;

    const-string p3, "outOfMemory on creating bitmap"

    invoke-static {p1, p3, p2}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v2
.end method

.method private mergePortraitOrientationPreloadingBitmap(IILandroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;
    .locals 7

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "mergePortraitOrientationPreloadingBitmap"

    .line 82
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 83
    iget-object v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedPortraitMergeBitmap:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 85
    :cond_0
    :try_start_0
    sget-object v1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedPortraitMergeBitmap:Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 92
    :cond_1
    new-instance p2, Landroid/graphics/Canvas;

    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedPortraitMergeBitmap:Landroid/graphics/Bitmap;

    invoke-direct {p2, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v0, -0x1

    .line 95
    invoke-virtual {p2, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 97
    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->prepareTiles()V

    .line 98
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->drawTiles(Landroid/graphics/Canvas;)V

    .line 101
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->drawPageNumber(Landroid/graphics/Canvas;)V

    .line 104
    iget-boolean v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearsEnabled:Z

    if-eqz v0, :cond_2

    sub-int p4, p1, p4

    int-to-float p4, p4

    const/4 v0, 0x0

    .line 105
    invoke-virtual {p2, p3, p4, v0, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 109
    :cond_2
    iget-object p3, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedExtractButton:Landroid/graphics/Bitmap;

    if-eqz p3, :cond_3

    iget-boolean p4, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->isExtract:Z

    if-eqz p4, :cond_3

    .line 111
    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p4

    sub-int p4, p1, p4

    div-int/lit8 p4, p4, 0x2

    int-to-float p4, p4

    .line 112
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0602c6

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    .line 110
    invoke-virtual {p2, p3, p4, v0, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 116
    :cond_3
    sget p3, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->WATERMARK_2STEP_DISTANCE_X:I

    sub-int p3, p1, p3

    sget p4, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->WATERMARK_2STEP_DISTANCE_Y:I

    add-int/lit8 p4, p4, -0x6

    invoke-direct {p0, p2, p3, p4}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->drawWaterMark(Landroid/graphics/Canvas;II)V

    .line 119
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->is2StepsSuspend()Z

    move-result p3

    if-eqz p3, :cond_4

    .line 120
    sget p3, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->WATERMARK_2STEP_DISTANCE_X:I

    sub-int/2addr p1, p3

    sget p3, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->WATERMARK_2STEP_DISTANCE_Y:I

    invoke-direct {p0, p2, p1, p3}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->drawWaterMark(Landroid/graphics/Canvas;II)V

    :cond_4
    if-eqz p5, :cond_5

    .line 126
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    const/high16 p1, 0x43340000    # 180.0f

    .line 127
    invoke-virtual {v5, p1}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 128
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedPortraitMergeBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    iget-object p1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedPortraitMergeBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v6, 0x1

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    .line 131
    :cond_5
    iget-object p1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedPortraitMergeBitmap:Landroid/graphics/Bitmap;

    return-object p1

    :catch_0
    move-exception p1

    .line 87
    invoke-virtual {p1}, Ljava/lang/OutOfMemoryError;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    new-array p2, v0, [Ljava/lang/Object;

    const-string p3, "outOfMemory on creating bitmap"

    invoke-static {p1, p3, p2}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v2
.end method


# virtual methods
.method public clearCachedZoom()V
    .locals 1

    .line 519
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedBitmapZoom:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 520
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    const/4 v0, 0x0

    .line 522
    iput-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedCanvasZoom:Landroid/graphics/Canvas;

    .line 523
    invoke-direct {p0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->enableSaveCacheZoom()V

    return-void
.end method

.method public convertCoords(II)Landroid/graphics/Point;
    .locals 2

    .line 477
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0, p1, p2}, Landroid/graphics/Point;-><init>(II)V

    .line 478
    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->left:I

    sub-int/2addr p1, v1

    iput p1, v0, Landroid/graphics/Point;->x:I

    .line 479
    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Rect;->top:I

    sub-int/2addr p2, p1

    iput p2, v0, Landroid/graphics/Point;->y:I

    return-object v0
.end method

.method public disableCacheNextDraw()V
    .locals 1

    const/4 v0, 0x1

    .line 494
    iput-boolean v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->disableCacheNextDraw:Z

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 502
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->drawTiles(Landroid/graphics/Canvas;)V

    .line 503
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->drawPageNumber(Landroid/graphics/Canvas;)V

    .line 504
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    if-eqz v0, :cond_0

    .line 505
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/drawable/DogearDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 508
    :cond_0
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->is2StepsSuspend()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 509
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v0

    sget v1, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->WATERMARK_2STEP_DISTANCE_X:I

    sub-int/2addr v0, v1

    sget v1, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->WATERMARK_2STEP_DISTANCE_Y:I

    invoke-direct {p0, p1, v0, v1}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->drawWaterMark(Landroid/graphics/Canvas;II)V

    :cond_1
    return-void
.end method

.method public drawScreenPart(Lde/telekom/epub/dom/Tile;)V
    .locals 0

    .line 575
    iput-object p1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->screenPartTile:Lde/telekom/epub/dom/Tile;

    return-void
.end method

.method public getEpubPageBounds()Landroid/graphics/Rect;
    .locals 1

    .line 687
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubPageBounds:Landroid/graphics/Rect;

    return-object v0
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public getPageNumberString()Ljava/lang/String;
    .locals 7

    .line 278
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubView:Lde/telekom/epub/ui/views/EpubView;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 281
    :cond_0
    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView;->getDocument()Lde/telekom/epub/dom/interfaces/Document;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v1

    .line 285
    :cond_1
    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->getScreenBeginningLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v2

    .line 286
    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->getScreenEndLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    if-eqz v0, :cond_4

    if-nez v2, :cond_2

    goto :goto_0

    .line 290
    :cond_2
    invoke-interface {v2}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v3

    .line 291
    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v5

    sub-double/2addr v5, v3

    const-wide/16 v3, 0x0

    cmpl-double v1, v5, v3

    if-lez v1, :cond_3

    move-object v2, v0

    .line 293
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v2}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v1

    double-to-int v1, v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageDivider:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/EpubView;->getPageCount()D

    move-result-wide v1

    double-to-int v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_4
    :goto_0
    return-object v1
.end method

.method public getTile(Landroid/graphics/Rect;)Lde/telekom/epub/dom/Tile;
    .locals 14

    .line 707
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView;->getDocument()Lde/telekom/epub/dom/interfaces/Document;

    move-result-object v0

    .line 708
    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->isOpen()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "getTile() attempting to access RMSDK although document is already closed!!!"

    .line 709
    invoke-static {v0, p1}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v2

    .line 712
    :cond_0
    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->getCurrentLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 714
    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v4

    .line 715
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView;->getFontsize()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 716
    new-instance v2, Lde/telekom/epub/dom/Tile;

    const/16 v6, 0x3e8

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v11

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v12

    const/4 v13, 0x1

    move-object v3, v2

    invoke-direct/range {v3 .. v13}, Lde/telekom/epub/dom/Tile;-><init>(DIIIIIIIZ)V

    .line 717
    invoke-virtual {v2, v0}, Lde/telekom/epub/dom/Tile;->setDescription(Ljava/lang/String;)V

    :cond_1
    return-object v2
.end method

.method public hideDogear(Z)V
    .locals 1

    .line 728
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    if-eqz v0, :cond_0

    .line 729
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/drawable/DogearDrawable;->hideDogear(Z)V

    :cond_0
    return-void
.end method

.method public intersects(Landroid/graphics/Canvas;)Z
    .locals 3

    .line 789
    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result p1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v1, p1}, Landroid/graphics/Rect;->intersects(IIII)Z

    move-result p1

    return p1
.end method

.method public invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 4

    .line 798
    iget-object p1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->left:I

    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->right:I

    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p1, v0, v1, v2, v3}, Lde/telekom/epub/ui/views/EpubView;->postInvalidate(IIII)V

    return-void
.end method

.method public isDogearShown()Z
    .locals 1

    .line 779
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/drawable/DogearDrawable;->isDogearShown()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isDogearsEnabled()Z
    .locals 1

    .line 803
    iget-boolean v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearsEnabled:Z

    return v0
.end method

.method public final isInside(II)Z
    .locals 1

    .line 817
    invoke-virtual {p0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    return p1
.end method

.method public mergeBitmap()Landroid/graphics/Bitmap;
    .locals 10

    .line 215
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;

    .line 216
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getLastScreenOrientation()I

    move-result v1

    .line 217
    invoke-static {}, Lde/telekom/epub/application/Globals;->isConfigHasAutoRotate()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 218
    iget-object v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/EpubView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/rotation/SensorOrientationManager;->getLastUsedOrientation()I

    move-result v1

    .line 223
    :cond_0
    iget-boolean v2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearsEnabled:Z

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v2, :cond_3

    const-wide v5, 0x4054c00000000000L    # 83.0

    .line 224
    invoke-static {}, Lde/telekom/epub/application/Globals;->getFontSizeScaleFactor()D

    move-result-wide v7

    mul-double v7, v7, v5

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    add-double/2addr v7, v5

    double-to-int v2, v7

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Object;

    .line 225
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v4

    const-string v7, "dogearPositionX=%s"

    invoke-static {v7, v6}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 227
    iget-object v6, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {v6}, Lde/telekom/epub/ui/views/EpubView;->getControllerDogears()Lde/telekom/epub/ui/controller/ControllerDogears;

    move-result-object v6

    if-eqz v6, :cond_1

    .line 228
    iget-object v7, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubView:Lde/telekom/epub/ui/views/EpubView;

    .line 229
    invoke-virtual {v7}, Lde/telekom/epub/ui/views/EpubView;->getDocument()Lde/telekom/epub/dom/interfaces/Document;

    move-result-object v7

    invoke-virtual {v6, v7}, Lde/telekom/epub/ui/controller/ControllerDogears;->existsDogearOnCurrentPage(Lde/telekom/epub/dom/interfaces/Document;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_0

    :cond_1
    const/4 v5, 0x0

    :goto_0
    if-eqz v5, :cond_2

    const v5, 0x7f0e0307

    goto :goto_1

    :cond_2
    const v5, 0x7f0e0306

    .line 237
    :goto_1
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 236
    invoke-static {v0, v5, v4}, Lde/telekom/epub/ui/utils/IconFontUtils;->createFontIconDrawableWithoutContext(Landroid/content/res/Resources;II)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/utils/IconFontUtils;->drawableToBitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v0

    move-object v7, v0

    move v8, v2

    goto :goto_2

    :cond_3
    move-object v7, v3

    const/4 v8, 0x0

    .line 242
    :goto_2
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v5

    .line 243
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v6

    if-eqz v5, :cond_9

    if-nez v6, :cond_4

    goto :goto_4

    :cond_4
    if-eqz v1, :cond_7

    const/16 v0, 0x8

    if-eq v1, v0, :cond_6

    const/16 v0, 0x9

    if-eq v1, v0, :cond_5

    const/4 v9, 0x0

    move-object v4, p0

    .line 260
    invoke-direct/range {v4 .. v9}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->mergePortraitOrientationPreloadingBitmap(IILandroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_3

    :cond_5
    const/4 v9, 0x1

    move-object v4, p0

    .line 256
    invoke-direct/range {v4 .. v9}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->mergePortraitOrientationPreloadingBitmap(IILandroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_3

    :cond_6
    const/4 v9, 0x1

    move-object v4, p0

    .line 250
    invoke-direct/range {v4 .. v9}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->mergeLandscapeOrientationPreloadingBitmap(IILandroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_3

    :cond_7
    const/4 v9, 0x0

    move-object v4, p0

    .line 253
    invoke-direct/range {v4 .. v9}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->mergeLandscapeOrientationPreloadingBitmap(IILandroid/graphics/Bitmap;IZ)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_3
    move-object v1, v0

    if-eqz v1, :cond_8

    .line 264
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_8

    .line 265
    invoke-static {}, Lde/telekom/epub/application/Globals;->getFrameBufferTransformOffset()I

    move-result v0

    if-lez v0, :cond_8

    .line 267
    new-instance v6, Landroid/graphics/Matrix;

    invoke-direct {v6}, Landroid/graphics/Matrix;-><init>()V

    int-to-float v0, v0

    .line 268
    invoke-virtual {v6, v0}, Landroid/graphics/Matrix;->postRotate(F)Z

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 269
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    const/4 v7, 0x1

    invoke-static/range {v1 .. v7}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    :cond_8
    return-object v1

    :cond_9
    :goto_4
    return-object v3
.end method

.method public prepareTiles()V
    .locals 6

    .line 656
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubPageBounds:Landroid/graphics/Rect;

    if-nez v0, :cond_0

    return-void

    .line 659
    :cond_0
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->getTile(Landroid/graphics/Rect;)Lde/telekom/epub/dom/Tile;

    move-result-object v0

    .line 660
    iget-boolean v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->disableCacheNextDraw:Z

    if-eqz v1, :cond_1

    .line 661
    iget-object v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    invoke-virtual {v1, v0}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->removeAndClear(Lde/telekom/epub/dom/Tile;)V

    .line 663
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    invoke-virtual {v1, v0}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->getBitmapForTile(Lde/telekom/epub/dom/Tile;)Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    new-array v0, v3, [Ljava/lang/Object;

    const-string v1, "prepareTiles bitmap is already available"

    .line 666
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 667
    :cond_2
    iget-object v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/EpubView;->renderPageAsync()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 669
    iget-object v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    const v4, 0x7ffffffe

    const-class v5, Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    invoke-virtual {v1, v4, v5, v0, v2}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->requestTileAsynch(ILjava/lang/Class;Lde/telekom/epub/dom/Tile;Z)V

    goto :goto_0

    :cond_3
    new-array v1, v3, [Ljava/lang/Object;

    const-string v4, "prepareTiles requestTile"

    .line 672
    invoke-static {v4, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 673
    iget-object v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    const-class v4, Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    invoke-virtual {v1, v4, v0, v2}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->requestTile(Ljava/lang/Class;Lde/telekom/epub/dom/Tile;Z)Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    .line 675
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->screenPartTile:Lde/telekom/epub/dom/Tile;

    if-eqz v0, :cond_4

    .line 676
    iget-object v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    const-class v4, Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    invoke-virtual {v1, v4, v0, v2}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->requestTile(Ljava/lang/Class;Lde/telekom/epub/dom/Tile;Z)Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    .line 678
    :cond_4
    iput-boolean v3, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->disableCacheNextDraw:Z

    return-void
.end method

.method public recycleCachedMergedBitmap()V
    .locals 1

    .line 73
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedPortraitMergeBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 74
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedPortraitMergeBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 76
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedLandscapeMergeBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 77
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedLandscapeMergeBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1
    return-void
.end method

.method public saveCachedBitmapZoom()V
    .locals 4

    .line 538
    iget-boolean v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->shouldSaveCacheZoom:Z

    if-nez v0, :cond_0

    return-void

    .line 541
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedBitmapZoom:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 542
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1
    const/4 v0, 0x0

    .line 545
    :try_start_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedBitmapZoom:Landroid/graphics/Bitmap;

    .line 548
    iget-object v2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedCanvasZoom:Landroid/graphics/Canvas;

    if-nez v2, :cond_2

    .line 549
    new-instance v1, Landroid/graphics/Canvas;

    iget-object v2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedBitmapZoom:Landroid/graphics/Bitmap;

    invoke-direct {v1, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedCanvasZoom:Landroid/graphics/Canvas;

    goto :goto_0

    .line 551
    :cond_2
    iget-object v2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedCanvasZoom:Landroid/graphics/Canvas;

    invoke-virtual {v2, v1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 553
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedCanvasZoom:Landroid/graphics/Canvas;

    invoke-virtual {v1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    iget-object v2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedCanvasZoom:Landroid/graphics/Canvas;

    invoke-virtual {v2}, Landroid/graphics/Canvas;->getHeight()I

    move-result v2

    invoke-virtual {p0, v0, v0, v1, v2}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->setBounds(IIII)V

    .line 554
    iget-object v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedCanvasZoom:Landroid/graphics/Canvas;

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 555
    invoke-direct {p0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->disableSaveCacheZoom()V
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 557
    invoke-virtual {v1}, Ljava/lang/OutOfMemoryError;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    const-string v2, "outOfMemory on creating bitmap"

    invoke-static {v1, v2, v0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_1
    return-void
.end method

.method public scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V
    .locals 2

    .line 825
    iget-object p1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sub-long/2addr p3, v0

    invoke-virtual {p1, p2, p3, p4}, Lde/telekom/epub/ui/views/EpubView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setBounds(IIII)V
    .locals 1

    .line 843
    invoke-super {p0, p1, p2, p3, p4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 844
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, p1, p2, p3, p4}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->initBounds(Landroid/graphics/Rect;)V

    return-void
.end method

.method public setBounds(Landroid/graphics/Rect;)V
    .locals 0

    .line 853
    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    return-void
.end method

.method public setCachedBuyButton(Landroid/graphics/Bitmap;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 67
    iput-object p1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->cachedExtractButton:Landroid/graphics/Bitmap;

    :cond_0
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method

.method public setDogearsEnabled(Z)V
    .locals 0

    .line 867
    iput-boolean p1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearsEnabled:Z

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 869
    iput-object p1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    :cond_0
    return-void
.end method

.method public showDogear(Z)V
    .locals 1

    .line 878
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    if-eqz v0, :cond_0

    .line 879
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/drawable/DogearDrawable;->showDogear(Z)V

    :cond_0
    return-void
.end method

.method public unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V
    .locals 0

    .line 889
    iget-object p2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->epubView:Lde/telekom/epub/ui/views/EpubView;

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/EpubView;->unscheduleDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public wasDogearRegionTouched(II)Z
    .locals 6

    .line 901
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearLayer:Lde/telekom/epub/ui/drawable/DogearDrawable;

    if-eqz v0, :cond_0

    .line 902
    invoke-virtual {v0}, Lde/telekom/epub/ui/drawable/DogearDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 903
    new-instance v1, Landroid/graphics/Rect;

    iget v2, v0, Landroid/graphics/Rect;->left:I

    iget v3, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearTouchExtension:I

    sub-int/2addr v2, v3

    iget v3, v0, Landroid/graphics/Rect;->top:I

    iget v4, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearTouchExtension:I

    sub-int/2addr v3, v4

    iget v4, v0, Landroid/graphics/Rect;->right:I

    iget v5, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearTouchExtension:I

    add-int/2addr v4, v5

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iget v5, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->dogearTouchExtension:I

    add-int/2addr v0, v5

    invoke-direct {v1, v2, v3, v4, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 906
    invoke-virtual {v1, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public wasPageNumberRegionTouched(II)Z
    .locals 6

    .line 920
    iget-object v0, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberBounds:Landroid/graphics/Rect;

    if-eqz v0, :cond_0

    .line 921
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberBounds:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    iget v2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberTouchExtension:I

    sub-int/2addr v1, v2

    iget-object v2, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberBounds:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    iget v3, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberTouchExtension:I

    sub-int/2addr v2, v3

    iget-object v3, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberBounds:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    iget v4, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberTouchExtension:I

    add-int/2addr v3, v4

    iget-object v4, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberBounds:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    iget v5, p0, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->pageNumberTouchExtension:I

    add-int/2addr v4, v5

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 924
    invoke-virtual {v0, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
