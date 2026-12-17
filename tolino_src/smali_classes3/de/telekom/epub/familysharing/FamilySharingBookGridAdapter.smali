.class public Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;
.super Landroid/widget/BaseAdapter;
.source "FamilySharingBookGridAdapter.java"

# interfaces
.implements Landroid/widget/ListAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private activity:Landroid/app/Activity;

.field private bookContainerController:Lde/telekom/epub/familysharing/FamilySharingBookContainer;

.field private contentList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation
.end field

.field private final counterTouchExt:I

.field private coverPaddingBottom:I

.field private coverPaddingLeftRightInner:I

.field private coverPaddingLeftRightMiddleItem:I

.field private coverPaddingLeftRightOuter:I

.field private coverPaddingTop:I

.field private coverPaddingTopFirstLine:I

.field private familySharingPresenter:Lde/telekom/epub/familysharing/FamilySharingPresenter;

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

.field private progressBarMarginRightWithoutHook:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 40
    const-class v0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Ljava/util/List;Lde/telekom/epub/familysharing/FamilySharingBookContainer;Lde/telekom/epub/familysharing/FamilySharingPresenter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;",
            "Lde/telekom/epub/familysharing/FamilySharingBookContainer;",
            "Lde/telekom/epub/familysharing/FamilySharingPresenter;",
            ")V"
        }
    .end annotation

    .line 78
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    if-nez p2, :cond_0

    .line 80
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 82
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->activity:Landroid/app/Activity;

    .line 83
    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->contentList:Ljava/util/List;

    .line 84
    iput-object p3, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->bookContainerController:Lde/telekom/epub/familysharing/FamilySharingBookContainer;

    const-string p2, "layout_inflater"

    .line 85
    invoke-virtual {p1, p2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 86
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f06006c

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->counterTouchExt:I

    .line 88
    new-instance p2, Lde/telekom/epub/provider/CoverImageProvider;

    invoke-direct {p2}, Lde/telekom/epub/provider/CoverImageProvider;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    .line 89
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f060073

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->progressBarMarginRightWithoutHook:I

    .line 90
    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->initDynamicCoverPaddings()V

    .line 92
    iput-object p4, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->familySharingPresenter:Lde/telekom/epub/familysharing/FamilySharingPresenter;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/ViewGroup;Landroid/view/View;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->shareBook(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/ViewGroup;Landroid/view/View;)V

    return-void
.end method

.method private adjustCoverImagePadding(Landroid/view/View;III)V
    .locals 3

    mul-int p3, p3, p4

    .line 120
    rem-int/2addr p2, p3

    .line 121
    rem-int p3, p2, p4

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ne p3, v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-nez p3, :cond_1

    const/4 p3, 0x1

    goto :goto_1

    :cond_1
    const/4 p3, 0x0

    :goto_1
    sub-int/2addr p2, p4

    if-gez p2, :cond_2

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    if-eqz v0, :cond_3

    .line 129
    iget p2, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->coverPaddingTopFirstLine:I

    goto :goto_3

    .line 132
    :cond_3
    iget p2, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->coverPaddingTop:I

    .line 133
    iget v1, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->coverPaddingBottom:I

    :goto_3
    const-string p4, ","

    if-eqz v2, :cond_5

    .line 136
    sget-boolean p3, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p3, :cond_4

    sget-object p3, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "adjustCoverImagePadding isRightElement "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->coverPaddingLeftRightInner:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->coverPaddingLeftRightOuter:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p3, p4}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    :cond_4
    iget p3, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->coverPaddingLeftRightInner:I

    iget p4, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->coverPaddingLeftRightOuter:I

    invoke-virtual {p1, p3, p2, p4, v1}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_4

    :cond_5
    if-eqz p3, :cond_7

    .line 139
    sget-boolean p3, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p3, :cond_6

    sget-object p3, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "adjustCoverImagePadding isLeftElement  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->coverPaddingLeftRightOuter:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->coverPaddingLeftRightInner:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p3, p4}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    :cond_6
    iget p3, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->coverPaddingLeftRightOuter:I

    iget p4, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->coverPaddingLeftRightInner:I

    invoke-virtual {p1, p3, p2, p4, v1}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_4

    .line 142
    :cond_7
    sget-boolean p3, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p3, :cond_8

    sget-object p3, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "adjustCoverImagePadding else           "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->coverPaddingLeftRightMiddleItem:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->coverPaddingLeftRightMiddleItem:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p3, p4}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    :cond_8
    iget p3, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->coverPaddingLeftRightMiddleItem:I

    invoke-virtual {p1, p3, p2, p3, v1}, Landroid/view/View;->setPadding(IIII)V

    :goto_4
    return-void
.end method

.method private initCoverImage(Landroid/view/ViewGroup;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;)V
    .locals 6

    .line 182
    iget-object v0, p3, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x1

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lde/telekom/epub/ui/views/GridCoverImageView;->initialize(Lde/telekom/epub/provider/CoverImageProvider;Lde/telekom/epub/business/beans/BeanDeliverable;ZZZ)V

    .line 183
    iget-object p3, p3, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    new-instance v0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$1;

    invoke-direct {v0, p0, p2, p1}, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$1;-><init>(Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/ViewGroup;)V

    invoke-virtual {p3, v0}, Lde/telekom/epub/ui/views/GridCoverImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initDynamicCoverPaddings()V
    .locals 2

    .line 104
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f06006d

    .line 105
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->coverPaddingBottom:I

    const v1, 0x7f060072

    .line 106
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->coverPaddingTop:I

    const v1, 0x7f060071

    .line 107
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->coverPaddingTopFirstLine:I

    const v1, 0x7f06006e

    .line 110
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->coverPaddingLeftRightInner:I

    const v1, 0x7f060070

    .line 112
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->coverPaddingLeftRightOuter:I

    const v1, 0x7f06006f

    .line 114
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->coverPaddingLeftRightMiddleItem:I

    return-void
.end method

.method private initReadingProgressBar(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;)V
    .locals 6

    .line 262
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getProgress()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-nez v1, :cond_2

    .line 264
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result v0

    .line 265
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPageCount()I

    move-result v1

    if-eqz v0, :cond_1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    int-to-double v4, v1

    int-to-double v0, v0

    .line 269
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v4, v0

    div-double/2addr v2, v4

    goto :goto_1

    :cond_1
    :goto_0
    const-wide/16 v2, 0x0

    goto :goto_1

    :cond_2
    const/high16 v1, 0x42c80000    # 100.0f

    mul-float v0, v0, v1

    float-to-double v2, v0

    .line 274
    :goto_1
    iget-object v0, p2, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v2, v1

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 275
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isFinishedReading()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    const/4 p1, 0x0

    goto :goto_2

    :cond_3
    iget p1, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->progressBarMarginRightWithoutHook:I

    .line 276
    :goto_2
    iget-object v1, p2, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v1}, Landroid/widget/ProgressBar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 277
    iget v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {v1, v2, v3, p1, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 278
    iget-object p1, p2, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 279
    iget-object p1, p2, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method

.method private initTextViews(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;)V
    .locals 2

    .line 284
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->bookContainerController:Lde/telekom/epub/familysharing/FamilySharingBookContainer;

    const-string v1, ""

    if-eqz v0, :cond_0

    .line 285
    invoke-virtual {v0, p1}, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->getViewItemFirstText(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 289
    :goto_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    move-object v1, p1

    .line 293
    :goto_1
    iget-object p1, p2, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->firstText:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 294
    iget-object p1, p2, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->secondText:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private shareBook(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/ViewGroup;Landroid/view/View;)V
    .locals 3

    .line 192
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->familySharingPresenter:Lde/telekom/epub/familysharing/FamilySharingPresenter;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->handleContentSelected(J)V

    .line 193
    sget-boolean p1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p1, :cond_0

    .line 194
    sget-object p1, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ShareBook: ImageCoverOnClickListener.onClick("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, ")"

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 196
    :cond_0
    check-cast p2, Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p2}, Lde/telekom/epub/ui/views/PagingView;->hideKeyboard()Z

    return-void
.end method


# virtual methods
.method public cleanUp()V
    .locals 1

    const/4 v0, 0x0

    .line 152
    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->activity:Landroid/app/Activity;

    .line 153
    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->contentList:Ljava/util/List;

    .line 154
    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 155
    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    .line 156
    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->bookContainerController:Lde/telekom/epub/familysharing/FamilySharingBookContainer;

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 161
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->contentList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 162
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 169
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->contentList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 170
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->contentList:Ljava/util/List;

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

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 12

    .line 201
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    sget-object v0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getView("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    if-nez p2, :cond_1

    .line 204
    iget-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->inflater:Landroid/view/LayoutInflater;

    const v1, 0x7f0b002a

    invoke-virtual {p2, v1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 205
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;

    invoke-direct {v1, v0}, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;-><init>(Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$1;)V

    const v2, 0x7f080088

    .line 206
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v1, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->firstText:Landroid/widget/TextView;

    const v2, 0x7f08008c

    .line 207
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v1, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->secondText:Landroid/widget/TextView;

    const v2, 0x7f080089

    .line 209
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/GridCoverImageView;

    iput-object v2, v1, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    const v2, 0x7f080086

    .line 210
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v1, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->itemCounter:Landroid/widget/TextView;

    const v2, 0x7f080087

    .line 211
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, v1, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    const v2, 0x7f08008a

    .line 212
    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ProgressBar;

    iput-object v2, v1, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    .line 213
    iget-object v2, v1, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->itemCounter:Landroid/widget/TextView;

    iget v3, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->counterTouchExt:I

    invoke-static {v2, v3, v3, v3, v3}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/view/View;IIII)V

    .line 215
    invoke-virtual {p2, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 217
    :cond_1
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;

    .line 220
    :goto_0
    move-object v2, p3

    check-cast v2, Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v2}, Lde/telekom/epub/ui/views/PagingView;->getNumberOfVerticalElements()I

    move-result v3

    .line 221
    invoke-virtual {v2}, Lde/telekom/epub/ui/views/PagingView;->getNumberOfHorizontalElements()I

    move-result v2

    .line 220
    invoke-direct {p0, p2, p1, v3, v2}, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->adjustCoverImagePadding(Landroid/view/View;III)V

    .line 223
    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanDeliverable;

    const/16 v2, 0x8

    if-eqz p1, :cond_4

    .line 226
    invoke-direct {p0, p1, v1}, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->initTextViews(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;)V

    .line 227
    iget-object v0, v1, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    const/4 v3, 0x0

    if-eqz v0, :cond_3

    .line 228
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isFinishedReading()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 229
    iget-object v0, v1, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 231
    :cond_2
    iget-object v0, v1, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 235
    :cond_3
    :goto_1
    invoke-direct {p0, p1, v1}, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->initReadingProgressBar(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 236
    invoke-static {p2, v0}, Lde/telekom/epub/utils/Utils;->setAlpha(Landroid/view/View;F)V

    .line 237
    iget-object v0, v1, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/GridCoverImageView;->setDisabled(Z)V

    .line 238
    invoke-direct {p0, p3, p1, v1}, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->initCoverImage(Landroid/view/ViewGroup;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;)V

    .line 239
    iget-object p1, v1, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->itemCounter:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_2

    .line 241
    :cond_4
    iget-object v3, v1, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual/range {v3 .. v11}, Lde/telekom/epub/ui/views/GridCoverImageView;->initialize(Lde/telekom/epub/provider/CoverImageProvider;Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 242
    iget-object p1, v1, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/GridCoverImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 243
    iget-object p1, v1, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/GridCoverImageView;->setFileLocationIndicator(Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;)V

    .line 244
    iget-object p1, v1, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->itemCounter:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 245
    iget-object p1, v1, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->firstText:Landroid/widget/TextView;

    const-string p3, ""

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 246
    iget-object p1, v1, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->secondText:Landroid/widget/TextView;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 247
    iget-object p1, v1, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 248
    iget-object p1, v1, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_2
    return-object p2
.end method

.method public updateContentList(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 298
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 301
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->contentList:Ljava/util/List;

    .line 302
    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->notifyDataSetChanged()V

    goto :goto_1

    .line 299
    :cond_1
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingBookGridAdapter;->familySharingPresenter:Lde/telekom/epub/familysharing/FamilySharingPresenter;

    invoke-virtual {p1}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->handleNoContentAvailable()V

    :goto_1
    return-void
.end method
