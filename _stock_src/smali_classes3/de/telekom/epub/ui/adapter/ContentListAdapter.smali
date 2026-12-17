.class public Lde/telekom/epub/ui/adapter/ContentListAdapter;
.super Landroid/widget/BaseAdapter;
.source "ContentListAdapter.java"

# interfaces
.implements Landroid/widget/ListAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;,
        Lde/telekom/epub/ui/adapter/ContentListAdapter$CheckedChangeListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private final activity:Landroid/app/Activity;

.field private contentList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation
.end field

.field private controller:Lde/telekom/epub/ui/controller/ControllerContentView;

.field private final counterTouchExt:I

.field private imageProvider:Lde/telekom/epub/provider/CoverImageProvider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lde/telekom/epub/provider/CoverImageProvider<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private inflater:Landroid/view/LayoutInflater;

.field private final maxWidthOfProgressBar:I

.field private final minWidthOfProgressBar:I

.field private numberOfSelectableItems:I

.field private numberOfVerticalElements:I

.field private final pageInfoPaddingLeftWithoutFinishedReadingHook:I

.field private rightBorderPaddingNormalMode:I

.field private rightBorderPaddingSelectMode:I

.field private final selectModeOffset:I

.field private final selectedDeliverables:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation
.end field

.field private showFinishedReadings:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 112
    const-class v0, Lde/telekom/epub/ui/adapter/ContentListAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Ljava/util/List;Lde/telekom/epub/ui/controller/ControllerContentView;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;",
            "Lde/telekom/epub/ui/controller/ControllerContentView;",
            "Z)V"
        }
    .end annotation

    .line 149
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 119
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->selectedDeliverables:Ljava/util/List;

    const/4 v0, -0x1

    .line 121
    iput v0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->numberOfSelectableItems:I

    .line 128
    iput v0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->numberOfVerticalElements:I

    if-nez p2, :cond_0

    .line 151
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 153
    :cond_0
    iput-object p2, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->contentList:Ljava/util/List;

    .line 154
    iput-object p3, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerContentView;

    .line 155
    iput-boolean p4, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->showFinishedReadings:Z

    .line 156
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->activity:Landroid/app/Activity;

    const-string p2, "layout_inflater"

    .line 157
    invoke-virtual {p1, p2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 158
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0600a1

    .line 159
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->counterTouchExt:I

    .line 160
    new-instance p2, Lde/telekom/epub/provider/CoverImageProvider;

    invoke-direct {p2}, Lde/telekom/epub/provider/CoverImageProvider;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    const p2, 0x7f0600a9

    .line 162
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->rightBorderPaddingNormalMode:I

    const p2, 0x7f0600aa

    .line 163
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->rightBorderPaddingSelectMode:I

    const p2, 0x7f0600a2

    .line 166
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->pageInfoPaddingLeftWithoutFinishedReadingHook:I

    const p2, 0x7f06009a

    .line 167
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->maxWidthOfProgressBar:I

    const p2, 0x7f06009b

    .line 168
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->selectModeOffset:I

    .line 169
    iget p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->maxWidthOfProgressBar:I

    int-to-float p1, p1

    const/high16 p2, 0x42c80000    # 100.0f

    div-float/2addr p1, p2

    const/high16 p2, 0x41600000    # 14.0f

    mul-float p1, p1, p2

    float-to-int p1, p1

    iput p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->minWidthOfProgressBar:I

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/adapter/ContentListAdapter;)Z
    .locals 0

    .line 50
    iget-boolean p0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->showFinishedReadings:Z

    return p0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/adapter/ContentListAdapter;)Ljava/util/List;
    .locals 0

    .line 50
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->selectedDeliverables:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/adapter/ContentListAdapter;)Landroid/app/Activity;
    .locals 0

    .line 50
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/adapter/ContentListAdapter;)I
    .locals 0

    .line 50
    iget p0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->numberOfSelectableItems:I

    return p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/adapter/ContentListAdapter;)Lde/telekom/epub/ui/controller/ControllerContentView;
    .locals 0

    .line 50
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerContentView;

    return-object p0
.end method

.method static synthetic access$600()Ljava/lang/String;
    .locals 1

    .line 50
    sget-object v0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method private calculateSizeOfProgressBar(IZ)I
    .locals 6

    .line 456
    iget v0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->maxWidthOfProgressBar:I

    if-eqz p2, :cond_0

    .line 458
    iget p2, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->selectModeOffset:I

    sub-int/2addr v0, p2

    :cond_0
    int-to-double v0, v0

    const-wide v2, 0x4085e00000000000L    # 700.0

    .line 461
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double v2, v0, v2

    int-to-double p1, p1

    .line 462
    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    mul-double p1, p1, v2

    .line 465
    iget v2, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->minWidthOfProgressBar:I

    int-to-double v3, v2

    cmpg-double v5, p1, v3

    if-gez v5, :cond_1

    int-to-double v0, v2

    goto :goto_0

    :cond_1
    cmpl-double v2, p1, v0

    if-lez v2, :cond_2

    goto :goto_0

    :cond_2
    move-wide v0, p1

    .line 470
    :goto_0
    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide p1

    long-to-int p2, p1

    return p2
.end method

.method private initArchiveFunction(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;Z)V
    .locals 2

    .line 542
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getNumberOfPublishingElements()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 544
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 545
    iget-object v1, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->itemCounter:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 546
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->itemCounter:Lde/telekom/epub/ui/views/TelekomTextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    .line 547
    iget-object p2, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->itemCounter:Lde/telekom/epub/ui/views/TelekomTextView;

    new-instance v0, Lde/telekom/epub/ui/adapter/ContentListAdapter$3;

    invoke-direct {v0, p0, p3, p1}, Lde/telekom/epub/ui/adapter/ContentListAdapter$3;-><init>(Lde/telekom/epub/ui/adapter/ContentListAdapter;ZLde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 571
    :cond_0
    iget-object p1, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->itemCounter:Lde/telekom/epub/ui/views/TelekomTextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private initCoverImage(ILandroid/view/View;Landroid/view/ViewGroup;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;)V
    .locals 7

    .line 579
    invoke-virtual {p4}, Lde/telekom/epub/business/beans/BeanDeliverable;->isDefaultCover()Z

    move-result p1

    if-nez p1, :cond_0

    .line 580
    invoke-virtual {p4}, Lde/telekom/epub/business/beans/BeanDeliverable;->getScaledcoverUrl()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    .line 582
    invoke-virtual {p4}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFrontcoverUrl()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :cond_1
    :goto_0
    move-object v2, p1

    .line 587
    invoke-virtual {p4}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v3

    const/4 p1, 0x0

    const/4 p2, 0x1

    if-eqz v3, :cond_2

    .line 588
    sget-object p3, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    if-ne v3, p3, :cond_2

    invoke-virtual {p4}, Lde/telekom/epub/business/beans/BeanDeliverable;->isOfflineEdata()Z

    move-result p3

    if-eqz p3, :cond_2

    const/4 v6, 0x0

    goto :goto_1

    :cond_2
    const/4 v6, 0x1

    .line 591
    :goto_1
    invoke-virtual {p4}, Lde/telekom/epub/business/beans/BeanDeliverable;->hasLocalContent()Z

    move-result p3

    if-nez p3, :cond_3

    invoke-virtual {p4}, Lde/telekom/epub/business/beans/BeanDeliverable;->isInCloud()Z

    move-result p3

    if-eqz p3, :cond_3

    const/4 v5, 0x1

    goto :goto_2

    :cond_3
    const/4 v5, 0x0

    .line 592
    :goto_2
    invoke-virtual {p4}, Lde/telekom/epub/business/beans/BeanDeliverable;->isCurrenReading()Z

    move-result v4

    .line 593
    iget-object v0, p5, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/ListCoverImageView;

    iget-object v1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    invoke-virtual/range {v0 .. v6}, Lde/telekom/epub/ui/views/ListCoverImageView;->initialize(Lde/telekom/epub/provider/CoverImageProvider;Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;ZZZ)V

    return-void
.end method

.method private initFileLocationTextView(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;)V
    .locals 1

    .line 515
    invoke-static {p1}, Lde/telekom/epub/application/SDCardHelper;->getFileLocationIndicator(Lde/telekom/epub/business/beans/BeanDeliverable;)Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    move-result-object p1

    .line 517
    sget-object v0, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->CLOUD_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-ne p1, v0, :cond_0

    .line 518
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->activity:Landroid/app/Activity;

    const v0, 0x7f0e0169

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 519
    :cond_0
    sget-object v0, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->INTERNAL_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-ne p1, v0, :cond_1

    .line 520
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->activity:Landroid/app/Activity;

    const v0, 0x7f0e016c

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 521
    :cond_1
    sget-object v0, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->EXTERNAL_ONLY:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-ne p1, v0, :cond_2

    .line 522
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->activity:Landroid/app/Activity;

    const v0, 0x7f0e016a

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 523
    :cond_2
    sget-object v0, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->INTERNAL_CLOUD:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-ne p1, v0, :cond_3

    .line 524
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->activity:Landroid/app/Activity;

    const v0, 0x7f0e016d

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 525
    :cond_3
    sget-object v0, Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;->EXTERNAL_CLOUD:Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;

    if-ne p1, v0, :cond_4

    .line 526
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->activity:Landroid/app/Activity;

    const v0, 0x7f0e016b

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_4
    const-string p1, ""

    .line 530
    :goto_0
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->locationText:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 531
    iget-object p1, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->locationText:Lde/telekom/epub/ui/views/TelekomTextView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    return-void
.end method

.method private initReadingProgressBar(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;Z)V
    .locals 10

    .line 412
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result v0

    .line 413
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPageCount()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lez v1, :cond_0

    const/4 v4, -0x1

    if-eq v0, v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    .line 415
    :goto_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLastReadDate()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v9, v5, v7

    if-lez v9, :cond_3

    if-eqz v4, :cond_3

    .line 417
    iget-object v4, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v4, v1}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 418
    iget-object v4, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v4, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 424
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPageCount()I

    move-result v4

    invoke-direct {p0, v4, p3}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->calculateSizeOfProgressBar(IZ)I

    move-result p3

    if-eqz p3, :cond_1

    .line 426
    iget-object v4, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v4}, Landroid/widget/ProgressBar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    .line 427
    iput p3, v4, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 428
    iget-object p3, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p3, v4}, Landroid/widget/ProgressBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 429
    iget-object p3, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p3, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 431
    :cond_1
    iget-object p3, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->pageInfoText:Lde/telekom/epub/ui/views/TelekomTextView;

    iget-object v4, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->activity:Landroid/app/Activity;

    const v5, 0x7f0e0154

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    .line 432
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v6, v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v6, v2

    .line 431
    invoke-virtual {v4, v5, v6}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 434
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isFinishedReading()Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    goto :goto_1

    .line 437
    :cond_2
    iget p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->pageInfoPaddingLeftWithoutFinishedReadingHook:I

    .line 439
    :goto_1
    iget-object p3, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->pageInfoText:Lde/telekom/epub/ui/views/TelekomTextView;

    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->pageInfoText:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomTextView;->getPaddingTop()I

    move-result v0

    iget-object v1, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->pageInfoText:Lde/telekom/epub/ui/views/TelekomTextView;

    .line 440
    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TelekomTextView;->getPaddingRight()I

    move-result v1

    iget-object v2, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->pageInfoText:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v2}, Lde/telekom/epub/ui/views/TelekomTextView;->getPaddingBottom()I

    move-result v2

    .line 439
    invoke-virtual {p3, p1, v0, v1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setPadding(IIII)V

    .line 441
    iget-object p1, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->pageInfoText:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    goto :goto_2

    .line 443
    :cond_3
    iget-object p1, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->pageInfoText:Lde/telekom/epub/ui/views/TelekomTextView;

    const/16 p3, 0x8

    invoke-virtual {p1, p3}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    .line 444
    iget-object p1, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, p3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :goto_2
    return-void
.end method

.method private initSelectModeCheckbox(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;)V
    .locals 8

    .line 474
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->checkbox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setVisibility(I)V

    .line 476
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->checkbox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 477
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->checkbox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 478
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getNumberOfPublishingElements()I

    move-result v0

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x1

    if-le v0, v3, :cond_4

    .line 480
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFKeyPublishing()J

    move-result-wide v4

    iget-boolean v0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->showFinishedReadings:Z

    .line 479
    invoke-static {v4, v5, v0}, Lde/telekom/epub/business/DataFacade;->getDeliverablesForPublishing(JZ)Ljava/util/List;

    move-result-object v0

    .line 483
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v4, 0x0

    const/4 v5, 0x1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 484
    iget-object v7, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->selectedDeliverables:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    goto :goto_0

    :cond_1
    if-nez v4, :cond_2

    .line 491
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->checkbox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setChecked(Z)V

    goto :goto_1

    :cond_2
    if-eqz v5, :cond_3

    .line 494
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->checkbox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    invoke-static {v0, v2}, Lde/telekom/epub/utils/Utils;->setAlpha(Landroid/view/View;F)V

    .line 495
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->checkbox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setChecked(Z)V

    goto :goto_1

    .line 498
    :cond_3
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->checkbox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-static {v0, v1}, Lde/telekom/epub/utils/Utils;->setAlpha(Landroid/view/View;F)V

    .line 499
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->checkbox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setChecked(Z)V

    goto :goto_1

    .line 502
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->selectedDeliverables:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 503
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->checkbox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setChecked(Z)V

    .line 505
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->checkbox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    invoke-static {v0, v2}, Lde/telekom/epub/utils/Utils;->setAlpha(Landroid/view/View;F)V

    goto :goto_1

    .line 507
    :cond_5
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->checkbox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setChecked(Z)V

    .line 510
    :goto_1
    iget-object p2, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->checkbox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    new-instance v0, Lde/telekom/epub/ui/adapter/ContentListAdapter$CheckedChangeListener;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/adapter/ContentListAdapter$CheckedChangeListener;-><init>(Lde/telekom/epub/ui/adapter/ContentListAdapter;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-virtual {p2, v0}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method private initTextViews(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;Z)V
    .locals 6

    .line 600
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerContentView;

    const-string v1, ""

    if-eqz v0, :cond_0

    .line 601
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/controller/ControllerContentView;->getViewItemFirstText(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 605
    :goto_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    move-object v1, v2

    .line 609
    :goto_1
    iget-object v2, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->firstText:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v2, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 610
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->secondText:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 611
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->indicatorNewText:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isNew()Z

    move-result v1

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    const/4 v1, 0x0

    goto :goto_2

    :cond_2
    const/16 v1, 0x8

    :goto_2
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    .line 612
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/types/PublishingType;->EXTRACT:Lde/telekom/epub/business/types/PublishingType;

    const/4 v4, 0x1

    if-ne v0, v1, :cond_3

    const/4 v0, 0x1

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    .line 613
    :goto_3
    iget-object v1, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->indicatorExtractText:Lde/telekom/epub/ui/views/TelekomTextView;

    if-eqz v0, :cond_4

    const/4 v5, 0x0

    goto :goto_4

    :cond_4
    const/16 v5, 0x8

    :goto_4
    invoke-virtual {v1, v5}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    if-eqz v0, :cond_5

    .line 616
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->indicatorExtractText:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-direct {p0, v0, p3}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->setRightBorderPaddings(Landroid/view/View;Z)V

    .line 618
    :cond_5
    iget-object p3, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->indicatorLoanText:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p3}, Lde/telekom/epub/ui/views/TelekomTextView;->clearAnimation()V

    .line 619
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isLoanedDocument()Z

    move-result p3

    if-eqz p3, :cond_7

    .line 621
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isLoanExpired()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 622
    iget-object p1, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->indicatorLoanText:Lde/telekom/epub/ui/views/TelekomTextView;

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->activity:Landroid/app/Activity;

    const v1, 0x7f0e00a8

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_5

    .line 624
    :cond_6
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLoanExpirationDate()J

    move-result-wide v0

    .line 625
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->activity:Landroid/app/Activity;

    invoke-static {p1, v0, v1, v3}, Lde/telekom/epub/utils/Utils;->getRemainingLoanTimeString(Landroid/content/Context;JZ)Ljava/lang/String;

    move-result-object p1

    .line 626
    iget-object v0, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->indicatorLoanText:Lde/telekom/epub/ui/views/TelekomTextView;

    iget-object v1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->activity:Landroid/app/Activity;

    const v5, 0x7f0e00a9

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p1, v4, v3

    invoke-virtual {v1, v5, v4}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 629
    :cond_7
    :goto_5
    iget-object p1, p2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->indicatorLoanText:Lde/telekom/epub/ui/views/TelekomTextView;

    if-eqz p3, :cond_8

    const/4 v2, 0x0

    :cond_8
    invoke-virtual {p1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    return-void
.end method

.method private setRightBorderPaddings(Landroid/view/View;Z)V
    .locals 3

    if-eqz p2, :cond_0

    .line 394
    iget p2, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->rightBorderPaddingSelectMode:I

    goto :goto_0

    .line 396
    :cond_0
    iget p2, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->rightBorderPaddingNormalMode:I

    .line 398
    :goto_0
    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    .line 399
    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    .line 400
    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    move-result v2

    .line 401
    invoke-virtual {p1, v0, v1, p2, v2}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method


# virtual methods
.method public cleanUp()V
    .locals 1

    const/4 v0, 0x0

    .line 180
    iput-object v0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->contentList:Ljava/util/List;

    .line 181
    iput-object v0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 182
    iput-object v0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    .line 183
    iput-object v0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerContentView;

    return-void
.end method

.method public deselectAllItems()V
    .locals 1

    .line 187
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->selectedDeliverables:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 195
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->contentList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 196
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 217
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->getCount()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 218
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->contentList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getSelectedDeliverables()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 203
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->selectedDeliverables:Ljava/util/List;

    return-object v0
.end method

.method public getSelectedItemCount()I
    .locals 1

    .line 235
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->selectedDeliverables:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 15

    move-object v6, p0

    move/from16 v1, p1

    move-object/from16 v0, p2

    move-object/from16 v7, p3

    .line 244
    sget-boolean v2, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v2, :cond_0

    sget-object v2, Lde/telekom/epub/ui/adapter/ContentListAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getView("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 245
    :cond_0
    iget-object v2, v6, Lde/telekom/epub/ui/adapter/ContentListAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerContentView;

    const/4 v8, 0x0

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lde/telekom/epub/ui/controller/ControllerContentView;->isSelectionMode()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    const/4 v9, 0x1

    goto :goto_0

    :cond_1
    const/4 v9, 0x0

    :goto_0
    const/4 v10, 0x0

    if-nez v0, :cond_2

    .line 248
    iget-object v0, v6, Lde/telekom/epub/ui/adapter/ContentListAdapter;->inflater:Landroid/view/LayoutInflater;

    const v2, 0x7f0b002b

    invoke-virtual {v0, v2, v10}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 249
    new-instance v2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;

    invoke-direct {v2, v10}, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;-><init>(Lde/telekom/epub/ui/adapter/ContentListAdapter$1;)V

    const v3, 0x7f080091

    .line 251
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->firstText:Lde/telekom/epub/ui/views/TelekomTextView;

    const v3, 0x7f080099

    .line 253
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->secondText:Lde/telekom/epub/ui/views/TelekomTextView;

    const v3, 0x7f080092

    .line 255
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/ListCoverImageView;

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/ListCoverImageView;

    const v3, 0x7f08008e

    .line 257
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->itemCounter:Lde/telekom/epub/ui/views/TelekomTextView;

    .line 258
    iget-object v3, v2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->itemCounter:Lde/telekom/epub/ui/views/TelekomTextView;

    iget v4, v6, Lde/telekom/epub/ui/adapter/ContentListAdapter;->counterTouchExt:I

    invoke-static {v3, v4, v4, v4, v4}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/view/View;IIII)V

    const v3, 0x7f080097

    .line 261
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->productDetailButton:Landroid/view/View;

    const v3, 0x7f08008d

    .line 263
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomCheckBox;

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->checkbox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    const v3, 0x7f080096

    .line 265
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->locationText:Lde/telekom/epub/ui/views/TelekomTextView;

    const v3, 0x7f080090

    .line 266
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    const v3, 0x7f080098

    .line 267
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ProgressBar;

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    const v3, 0x7f080095

    .line 268
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->indicatorNewText:Lde/telekom/epub/ui/views/TelekomTextView;

    const v3, 0x7f08008f

    .line 269
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->pageInfoText:Lde/telekom/epub/ui/views/TelekomTextView;

    const v3, 0x7f080093

    .line 270
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->indicatorExtractText:Lde/telekom/epub/ui/views/TelekomTextView;

    const v3, 0x7f080094

    .line 271
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v3, v2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->indicatorLoanText:Lde/telekom/epub/ui/views/TelekomTextView;

    .line 272
    invoke-virtual {v0, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_1

    .line 274
    :cond_2
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;

    :goto_1
    move-object v11, v0

    move-object v12, v2

    .line 276
    iget v0, v6, Lde/telekom/epub/ui/adapter/ContentListAdapter;->numberOfVerticalElements:I

    const/4 v2, -0x1

    if-ne v0, v2, :cond_3

    .line 277
    move-object v0, v7

    check-cast v0, Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->getNumberOfVerticalElements()I

    move-result v0

    iput v0, v6, Lde/telekom/epub/ui/adapter/ContentListAdapter;->numberOfVerticalElements:I

    .line 279
    :cond_3
    iget v0, v6, Lde/telekom/epub/ui/adapter/ContentListAdapter;->numberOfVerticalElements:I

    invoke-static {v1, v11, v0}, Lde/telekom/epub/utils/Utils;->adjustListElement(ILandroid/view/View;I)V

    .line 280
    invoke-virtual/range {p0 .. p1}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lde/telekom/epub/business/beans/BeanDeliverable;

    const/16 v14, 0x8

    if-eqz v13, :cond_e

    .line 282
    invoke-direct {p0, v13, v12, v9}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->initTextViews(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;Z)V

    move-object v0, p0

    move/from16 v1, p1

    move-object v2, v11

    move-object/from16 v3, p3

    move-object v4, v13

    move-object v5, v12

    .line 283
    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->initCoverImage(ILandroid/view/View;Landroid/view/ViewGroup;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;)V

    .line 284
    invoke-direct {p0, v13, v12, v9}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->initArchiveFunction(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;Z)V

    if-eqz v9, :cond_4

    .line 288
    invoke-direct {p0, v13, v12}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->initFileLocationTextView(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;)V

    .line 289
    iget-object v0, v6, Lde/telekom/epub/ui/adapter/ContentListAdapter;->controller:Lde/telekom/epub/ui/controller/ControllerContentView;

    invoke-virtual {v0, v11, v13}, Lde/telekom/epub/ui/controller/ControllerContentView;->disableViewForSelection(Landroid/view/View;Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    move-result v0

    .line 290
    invoke-direct {p0, v13, v12}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->initSelectModeCheckbox(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;)V

    .line 291
    iget-object v1, v12, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->productDetailButton:Landroid/view/View;

    invoke-virtual {v1, v14}, Landroid/view/View;->setVisibility(I)V

    const/4 v1, 0x0

    goto :goto_2

    .line 293
    :cond_4
    iget-object v0, v12, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->productDetailButton:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/ui/adapter/ContentListAdapter$1;

    invoke-direct {v1, p0, v7, v13, v12}, Lde/telekom/epub/ui/adapter/ContentListAdapter$1;-><init>(Lde/telekom/epub/ui/adapter/ContentListAdapter;Landroid/view/ViewGroup;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 305
    iget-object v0, v12, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->productDetailButton:Landroid/view/View;

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    .line 306
    iget-object v0, v12, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->checkbox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    invoke-virtual {v0, v14}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setVisibility(I)V

    .line 307
    iget-object v0, v12, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->locationText:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, v14}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    .line 309
    invoke-virtual {v13}, Lde/telekom/epub/business/beans/BeanDeliverable;->isLoanExpired()Z

    move-result v0

    move v1, v0

    const/4 v0, 0x0

    :goto_2
    if-nez v0, :cond_7

    if-eqz v1, :cond_5

    goto :goto_3

    :cond_5
    const/high16 v1, 0x3f800000    # 1.0f

    .line 314
    invoke-static {v11, v1}, Lde/telekom/epub/utils/Utils;->setAlpha(Landroid/view/View;F)V

    .line 315
    invoke-virtual {v13}, Lde/telekom/epub/business/beans/BeanDeliverable;->isLoanedDocument()Z

    move-result v1

    if-eqz v1, :cond_8

    if-nez v9, :cond_6

    if-nez v9, :cond_8

    invoke-virtual {v13}, Lde/telekom/epub/business/beans/BeanDeliverable;->isLoanExpired()Z

    move-result v1

    if-nez v1, :cond_8

    .line 316
    :cond_6
    iget-object v1, v12, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->indicatorLoanText:Lde/telekom/epub/ui/views/TelekomTextView;

    const v2, 0x3f59999a    # 0.85f

    invoke-static {v1, v2}, Lde/telekom/epub/utils/Utils;->setAlpha(Landroid/view/View;F)V

    goto :goto_4

    .line 312
    :cond_7
    :goto_3
    invoke-static {v11}, Lde/telekom/epub/utils/Utils;->setAlphaForDisabledItems(Landroid/view/View;)V

    :cond_8
    :goto_4
    if-nez v0, :cond_a

    if-eqz v9, :cond_9

    .line 324
    iget-object v0, v12, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->checkbox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    invoke-virtual {v0, v8}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setVisibility(I)V

    .line 326
    :cond_9
    new-instance v10, Lde/telekom/epub/ui/adapter/ContentListAdapter$2;

    move-object v0, v10

    move-object v1, p0

    move-object/from16 v2, p3

    move v3, v9

    move-object v4, v13

    move-object v5, v12

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/adapter/ContentListAdapter$2;-><init>(Lde/telekom/epub/ui/adapter/ContentListAdapter;Landroid/view/ViewGroup;ZLde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;)V

    invoke-virtual {v11, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_5

    :cond_a
    if-eqz v9, :cond_b

    .line 354
    iget-object v0, v12, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->checkbox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setVisibility(I)V

    .line 356
    :cond_b
    invoke-virtual {v11, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 358
    :goto_5
    iget-object v0, v12, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    if-eqz v0, :cond_d

    .line 359
    invoke-virtual {v13}, Lde/telekom/epub/business/beans/BeanDeliverable;->isFinishedReading()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 360
    iget-object v0, v12, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    goto :goto_6

    .line 362
    :cond_c
    iget-object v0, v12, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    invoke-virtual {v0, v14}, Landroid/view/View;->setVisibility(I)V

    .line 365
    :cond_d
    :goto_6
    invoke-direct {p0, v13, v12, v9}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->initReadingProgressBar(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;Z)V

    goto :goto_7

    .line 367
    :cond_e
    iget-object v0, v12, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->firstText:Lde/telekom/epub/ui/views/TelekomTextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 368
    iget-object v0, v12, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->secondText:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 369
    iget-object v0, v12, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->itemCounter:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, v14}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    .line 370
    iget-object v0, v12, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->checkbox:Lde/telekom/epub/ui/views/TelekomCheckBox;

    invoke-virtual {v0, v14}, Lde/telekom/epub/ui/views/TelekomCheckBox;->setVisibility(I)V

    .line 371
    iget-object v0, v12, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v14}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 372
    iget-object v0, v12, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    invoke-virtual {v0, v14}, Landroid/view/View;->setVisibility(I)V

    .line 373
    iget-object v0, v12, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->indicatorNewText:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, v14}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    .line 374
    iget-object v0, v12, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->pageInfoText:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, v14}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    .line 375
    iget-object v0, v12, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->indicatorExtractText:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0, v14}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    .line 376
    iget-object v0, v12, Lde/telekom/epub/ui/adapter/ContentListAdapter$ViewHolder;->productDetailButton:Landroid/view/View;

    invoke-virtual {v0, v14}, Landroid/view/View;->setVisibility(I)V

    :goto_7
    return-object v11
.end method

.method public selectAllItems(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    .line 634
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->selectedDeliverables:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 635
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->selectedDeliverables:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public setNumberOfSelectableItems(I)V
    .locals 0

    .line 654
    iput p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->numberOfSelectableItems:I

    return-void
.end method

.method public setSelectedDeliverables(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    .line 207
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->selectedDeliverables:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 208
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->selectedDeliverables:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public updateContentList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 647
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 649
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/ContentListAdapter;->contentList:Ljava/util/List;

    .line 650
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/ContentListAdapter;->notifyDataSetChanged()V

    return-void
.end method
