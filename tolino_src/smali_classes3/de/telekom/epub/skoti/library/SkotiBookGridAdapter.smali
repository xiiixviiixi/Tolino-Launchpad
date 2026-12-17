.class public Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;
.super Landroid/widget/BaseAdapter;
.source "SkotiBookGridAdapter.java"

# interfaces
.implements Landroid/widget/ListAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;
    }
.end annotation


# static fields
.field private static compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;


# instance fields
.field private activity:Landroid/app/Activity;

.field private contentList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation
.end field

.field private final contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

.field private final counterTouchExt:I

.field private coverPaddingBottom:I

.field private coverPaddingLeftRightInner:I

.field private coverPaddingLeftRightMiddleItem:I

.field private coverPaddingLeftRightOuter:I

.field private coverPaddingTop:I

.field private coverPaddingTopFirstLine:I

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

.field private final progressBarMarginRightWithoutHook:I

.field private skotiBookContainer:Lde/telekom/epub/skoti/library/SkotiBookContainer;

.field private final skotiPresenter:Lde/telekom/epub/skoti/library/SkotiPresenter;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/util/List;Lde/telekom/epub/skoti/library/SkotiBookContainer;Lde/telekom/epub/skoti/library/SkotiPresenter;Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;",
            "Lde/telekom/epub/skoti/library/SkotiBookContainer;",
            "Lde/telekom/epub/skoti/library/SkotiPresenter;",
            "Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;",
            ")V"
        }
    .end annotation

    .line 77
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    if-nez p2, :cond_0

    .line 79
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 81
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->activity:Landroid/app/Activity;

    .line 82
    iput-object p2, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->contentList:Ljava/util/List;

    .line 83
    iput-object p3, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->skotiBookContainer:Lde/telekom/epub/skoti/library/SkotiBookContainer;

    const-string p2, "layout_inflater"

    .line 84
    invoke-virtual {p1, p2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    iput-object p2, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 85
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f06006c

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iput p2, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->counterTouchExt:I

    .line 87
    new-instance p2, Lde/telekom/epub/provider/CoverImageProvider;

    invoke-direct {p2}, Lde/telekom/epub/provider/CoverImageProvider;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    .line 88
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f060073

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->progressBarMarginRightWithoutHook:I

    .line 89
    invoke-direct {p0}, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->initDynamicCoverPaddings()V

    .line 90
    iput-object p4, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->skotiPresenter:Lde/telekom/epub/skoti/library/SkotiPresenter;

    .line 91
    iput-object p5, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    return-void
.end method

.method private static addDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    .locals 1

    .line 302
    sget-object v0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 303
    :cond_0
    new-instance v0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-direct {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;-><init>()V

    sput-object v0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    .line 305
    :cond_1
    sget-object v0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0, p0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->add(Lio/reactivex/rxjava3/disposables/Disposable;)Z

    return-void
.end method

.method private adjustCoverImagePadding(Landroid/view/View;III)V
    .locals 6

    mul-int p3, p3, p4

    .line 118
    rem-int/2addr p2, p3

    .line 119
    rem-int p3, p2, p4

    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p3, v0, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-nez p3, :cond_1

    const/4 p3, 0x1

    goto :goto_1

    :cond_1
    const/4 p3, 0x0

    :goto_1
    sub-int/2addr p2, p4

    if-gez p2, :cond_2

    const/4 p2, 0x1

    goto :goto_2

    :cond_2
    const/4 p2, 0x0

    :goto_2
    if-eqz p2, :cond_3

    .line 127
    iget p2, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->coverPaddingTopFirstLine:I

    const/4 p4, 0x0

    goto :goto_3

    .line 130
    :cond_3
    iget p2, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->coverPaddingTop:I

    .line 131
    iget p4, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->coverPaddingBottom:I

    :goto_3
    const/4 v4, 0x3

    const/4 v5, 0x4

    if-eqz v3, :cond_5

    .line 134
    sget-boolean p3, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p3, :cond_4

    new-array p3, v5, [Ljava/lang/Object;

    .line 135
    iget v3, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->coverPaddingLeftRightInner:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, p3, v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, p3, v1

    iget v1, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->coverPaddingLeftRightOuter:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, p3, v0

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p3, v4

    const-string v0, "adjustCoverImagePadding isRightElement %d,%d,%d,%d"

    invoke-static {v0, p3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 137
    :cond_4
    iget p3, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->coverPaddingLeftRightInner:I

    iget v0, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->coverPaddingLeftRightOuter:I

    invoke-virtual {p1, p3, p2, v0, p4}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_4

    :cond_5
    if-eqz p3, :cond_7

    .line 139
    sget-boolean p3, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p3, :cond_6

    new-array p3, v5, [Ljava/lang/Object;

    .line 140
    iget v3, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->coverPaddingLeftRightOuter:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, p3, v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, p3, v1

    iget v1, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->coverPaddingLeftRightInner:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, p3, v0

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p3, v4

    const-string v0, "adjustCoverImagePadding isLeftElement  %d,%d,%d,%d"

    invoke-static {v0, p3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 142
    :cond_6
    iget p3, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->coverPaddingLeftRightOuter:I

    iget v0, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->coverPaddingLeftRightInner:I

    invoke-virtual {p1, p3, p2, v0, p4}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_4

    .line 144
    :cond_7
    sget-boolean p3, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p3, :cond_8

    new-array p3, v5, [Ljava/lang/Object;

    .line 145
    iget v3, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->coverPaddingLeftRightMiddleItem:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, p3, v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, p3, v1

    iget v1, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->coverPaddingLeftRightMiddleItem:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, p3, v0

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p3, v4

    const-string v0, "adjustCoverImagePadding else           %d,%d,%d,%d"

    invoke-static {v0, p3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 147
    :cond_8
    iget p3, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->coverPaddingLeftRightMiddleItem:I

    invoke-virtual {p1, p3, p2, p3, p4}, Landroid/view/View;->setPadding(IIII)V

    :goto_4
    return-void
.end method

.method public static disposeAll()V
    .locals 1

    .line 309
    sget-object v0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->isDisposed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 310
    sget-object v0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->compositeDisposable:Lio/reactivex/rxjava3/disposables/CompositeDisposable;

    invoke-virtual {v0}, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose()V

    :cond_0
    return-void
.end method

.method private initCoverImage(Landroid/view/ViewGroup;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;)V
    .locals 6

    .line 186
    iget-object v0, p3, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    iget-object v1, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x1

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lde/telekom/epub/ui/views/GridCoverImageView;->initialize(Lde/telekom/epub/provider/CoverImageProvider;Lde/telekom/epub/business/beans/BeanDeliverable;ZZZ)V

    .line 187
    iget-object v0, p3, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    new-instance v1, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiBookGridAdapter$dn3zvkXjicJ1pHnvaKpL3jbSKRc;

    invoke-direct {v1, p0, p2, p1}, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiBookGridAdapter$dn3zvkXjicJ1pHnvaKpL3jbSKRc;-><init>(Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/ViewGroup;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/GridCoverImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 191
    iget-object p1, p3, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    new-instance p3, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiBookGridAdapter$_yS-WjhCDz08cElM4lqNPDtrTiA;

    invoke-direct {p3, p0, p2}, Lde/telekom/epub/skoti/library/-$$Lambda$SkotiBookGridAdapter$_yS-WjhCDz08cElM4lqNPDtrTiA;-><init>(Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    invoke-virtual {p1, p3}, Lde/telekom/epub/ui/views/GridCoverImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method private initDynamicCoverPaddings()V
    .locals 2

    .line 103
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f06006d

    .line 104
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->coverPaddingBottom:I

    const v1, 0x7f060072

    .line 105
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->coverPaddingTop:I

    const v1, 0x7f060071

    .line 106
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->coverPaddingTopFirstLine:I

    const v1, 0x7f06006e

    .line 108
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->coverPaddingLeftRightInner:I

    const v1, 0x7f060070

    .line 110
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->coverPaddingLeftRightOuter:I

    const v1, 0x7f06006f

    .line 112
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->coverPaddingLeftRightMiddleItem:I

    return-void
.end method

.method private initReadingProgressBar(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;)V
    .locals 6

    .line 261
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getProgress()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-nez v1, :cond_2

    .line 263
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result v0

    .line 264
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

    .line 268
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

    .line 273
    :goto_1
    iget-object v0, p2, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v2, v1

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 274
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->isFinishedReading()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    const/4 p1, 0x0

    goto :goto_2

    :cond_3
    iget p1, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->progressBarMarginRightWithoutHook:I

    .line 275
    :goto_2
    iget-object v1, p2, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v1}, Landroid/widget/ProgressBar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 276
    iget v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {v1, v2, v3, p1, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 277
    iget-object p1, p2, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 278
    iget-object p1, p2, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method

.method private initTextViews(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;)V
    .locals 2

    .line 283
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->skotiBookContainer:Lde/telekom/epub/skoti/library/SkotiBookContainer;

    const-string v1, ""

    if-eqz v0, :cond_0

    .line 284
    invoke-virtual {v0, p1}, Lde/telekom/epub/skoti/library/SkotiBookContainer;->getViewItemFirstText(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 288
    :goto_0
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    move-object v1, p1

    .line 292
    :goto_1
    iget-object p1, p2, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->firstText:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 293
    iget-object p1, p2, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->secondText:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public cleanUp()V
    .locals 1

    const/4 v0, 0x0

    .line 155
    iput-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->activity:Landroid/app/Activity;

    .line 156
    iput-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->contentList:Ljava/util/List;

    .line 157
    iput-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 158
    iput-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->imageProvider:Lde/telekom/epub/provider/CoverImageProvider;

    .line 159
    iput-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->skotiBookContainer:Lde/telekom/epub/skoti/library/SkotiBookContainer;

    .line 160
    invoke-static {}, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->disposeAll()V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 165
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->contentList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 166
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 173
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->contentList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 174
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->contentList:Ljava/util/List;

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
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    .line 200
    sget-boolean v2, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    .line 201
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v4, 0x1

    aput-object p2, v2, v4

    const/4 v4, 0x2

    aput-object v1, v2, v4

    const-string v4, "getView(%d,%s,%s)"

    invoke-static {v4, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    const/4 v2, 0x0

    if-nez p2, :cond_1

    .line 204
    iget-object v4, v0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->inflater:Landroid/view/LayoutInflater;

    const v5, 0x7f0b002a

    invoke-virtual {v4, v5, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    .line 205
    new-instance v5, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;

    invoke-direct {v5, v2}, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;-><init>(Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$1;)V

    const v6, 0x7f080088

    .line 206
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v5, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->firstText:Landroid/widget/TextView;

    const v6, 0x7f08008c

    .line 207
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v5, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->secondText:Landroid/widget/TextView;

    const v6, 0x7f080089

    .line 209
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lde/telekom/epub/ui/views/GridCoverImageView;

    iput-object v6, v5, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    const v6, 0x7f080086

    .line 210
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, v5, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->itemCounter:Landroid/widget/TextView;

    const v6, 0x7f080087

    .line 211
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    iput-object v6, v5, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    const v6, 0x7f08008a

    .line 212
    invoke-virtual {v4, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ProgressBar;

    iput-object v6, v5, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    .line 213
    iget-object v6, v5, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->itemCounter:Landroid/widget/TextView;

    iget v7, v0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->counterTouchExt:I

    invoke-static {v6, v7, v7, v7, v7}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/view/View;IIII)V

    .line 215
    invoke-virtual {v4, v5}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 217
    :cond_1
    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;

    move-object/from16 v4, p2

    .line 220
    :goto_0
    move-object v6, v1

    check-cast v6, Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {v6}, Lde/telekom/epub/ui/views/PagingView;->getNumberOfVerticalElements()I

    move-result v7

    .line 221
    invoke-virtual {v6}, Lde/telekom/epub/ui/views/PagingView;->getNumberOfHorizontalElements()I

    move-result v6

    move/from16 v8, p1

    .line 220
    invoke-direct {v0, v4, v8, v7, v6}, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->adjustCoverImagePadding(Landroid/view/View;III)V

    .line 223
    invoke-virtual/range {p0 .. p1}, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lde/telekom/epub/business/beans/BeanDeliverable;

    const/16 v7, 0x8

    if-eqz v6, :cond_4

    .line 226
    invoke-direct {v0, v6, v5}, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->initTextViews(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;)V

    .line 227
    iget-object v2, v5, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    if-eqz v2, :cond_3

    .line 228
    invoke-virtual {v6}, Lde/telekom/epub/business/beans/BeanDeliverable;->isFinishedReading()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 229
    iget-object v2, v5, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 231
    :cond_2
    iget-object v2, v5, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    invoke-virtual {v2, v7}, Landroid/view/View;->setVisibility(I)V

    .line 235
    :cond_3
    :goto_1
    invoke-direct {v0, v6, v5}, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->initReadingProgressBar(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;)V

    const/high16 v2, 0x3f800000    # 1.0f

    .line 236
    invoke-static {v4, v2}, Lde/telekom/epub/utils/Utils;->setAlpha(Landroid/view/View;F)V

    .line 237
    iget-object v2, v5, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/GridCoverImageView;->setDisabled(Z)V

    .line 238
    invoke-direct {v0, v1, v6, v5}, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->initCoverImage(Landroid/view/ViewGroup;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;)V

    .line 239
    iget-object v1, v5, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->itemCounter:Landroid/widget/TextView;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_2

    .line 241
    :cond_4
    iget-object v8, v5, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-virtual/range {v8 .. v16}, Lde/telekom/epub/ui/views/GridCoverImageView;->initialize(Lde/telekom/epub/provider/CoverImageProvider;Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 242
    iget-object v1, v5, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/GridCoverImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 243
    iget-object v1, v5, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->coverImage:Lde/telekom/epub/ui/views/GridCoverImageView;

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/GridCoverImageView;->setFileLocationIndicator(Lde/telekom/epub/application/SDCardHelper$FileLocationIndicator;)V

    .line 244
    iget-object v1, v5, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->itemCounter:Landroid/widget/TextView;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 245
    iget-object v1, v5, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->firstText:Landroid/widget/TextView;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 246
    iget-object v1, v5, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->secondText:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 247
    iget-object v1, v5, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->readingProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v7}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 248
    iget-object v1, v5, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter$ViewHolder;->finishedReadingMark:Landroid/view/View;

    invoke-virtual {v1, v7}, Landroid/view/View;->setVisibility(I)V

    :goto_2
    return-object v4
.end method

.method public synthetic lambda$initCoverImage$0$SkotiBookGridAdapter(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/ViewGroup;Landroid/view/View;)V
    .locals 0

    .line 188
    iget-object p3, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->skotiPresenter:Lde/telekom/epub/skoti/library/SkotiPresenter;

    invoke-virtual {p3, p1}, Lde/telekom/epub/skoti/library/SkotiPresenter;->checkValidityOpenBook(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 189
    check-cast p2, Lde/telekom/epub/ui/views/PagingView;

    invoke-virtual {p2}, Lde/telekom/epub/ui/views/PagingView;->hideKeyboard()Z

    return-void
.end method

.method public synthetic lambda$initCoverImage$1$SkotiBookGridAdapter(Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/View;)Z
    .locals 3

    .line 192
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->contextMenuHandler:Lde/telekom/epub/ui/interfaces/ContextMenuHandlerLibrary;

    check-cast v0, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;

    iget-object v1, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->skotiPresenter:Lde/telekom/epub/skoti/library/SkotiPresenter;

    iget-object v2, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->skotiBookContainer:Lde/telekom/epub/skoti/library/SkotiBookContainer;

    invoke-virtual {v0, p2, p1, v1, v2}, Lde/telekom/epub/ui/handler/ContextMenuHandlerForSkotiLibrary;->showContextMenu(Landroid/view/View;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/skoti/library/SkotiPresenter;Lde/telekom/epub/skoti/library/SkotiBookContainer;)V

    const/4 p1, 0x1

    return p1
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

    .line 297
    iput-object p1, p0, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->contentList:Ljava/util/List;

    .line 298
    invoke-virtual {p0}, Lde/telekom/epub/skoti/library/SkotiBookGridAdapter;->notifyDataSetChanged()V

    return-void
.end method
