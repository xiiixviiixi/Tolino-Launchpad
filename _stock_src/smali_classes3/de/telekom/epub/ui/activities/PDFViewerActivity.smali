.class public Lde/telekom/epub/ui/activities/PDFViewerActivity;
.super Lde/telekom/epub/ui/activities/BasicViewerActivity;
.source "PDFViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/listeners/PageRenderingFinished;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomMenuButtonListener;,
        Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;,
        Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;,
        Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;,
        Lde/telekom/epub/ui/activities/PDFViewerActivity$DogearClickListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final TILE_COUNT_HORIZONTAL:I = 0x1

.field private static final TILE_COUNT_VERTICAL:I = 0x1


# instance fields
.field private broadFormat:Z

.field private documentsSettingsPdf:Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;

.field private mOpenTask:Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;

.field private mTilesProvider:Lde/telekom/epub/provider/BitmapTilesProvider;

.field private pageView:Lde/telekom/epub/ui/views/PageView;

.field private pagingInProgress:Z

.field private pdfViewerListener:Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;

.field private resetZoomRunnable:Ljava/lang/Runnable;

.field private resetZoomWasCalled:Z

.field private scaleDetector:Landroid/view/ScaleGestureDetector;

.field private searchStartPage:D

.field private selectionController:Lde/telekom/epub/ui/controller/ControllerSelection;

.field private selectionRect:Landroid/graphics/RectF;

.field private startPage:D

.field private viewerGestureDetector:Landroid/view/GestureDetector;

.field private viewerGestureListener:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

.field private zoomInButton:Landroid/view/View;

.field private zoomInButtonStatus:Z

.field private zoomOutButton:Landroid/view/View;

.field private zoomOutButtonStatus:Z

.field private zoomResetButton:Landroid/view/View;

.field private zoomResetButtonStatus:Z

.field private zoomingHandler:Landroid/os/Handler;

.field private zoomingInRunnable:Ljava/lang/Runnable;

.field private zoomingOutRunnable:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 545
    const-class v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 64
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;-><init>()V

    .line 491
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomingHandler:Landroid/os/Handler;

    .line 492
    new-instance v0, Lde/telekom/epub/ui/activities/PDFViewerActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity$1;-><init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomingInRunnable:Ljava/lang/Runnable;

    .line 505
    new-instance v0, Lde/telekom/epub/ui/activities/PDFViewerActivity$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity$2;-><init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomingOutRunnable:Ljava/lang/Runnable;

    .line 518
    new-instance v0, Lde/telekom/epub/ui/activities/PDFViewerActivity$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity$3;-><init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->resetZoomRunnable:Ljava/lang/Runnable;

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    .line 555
    iput-wide v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->searchStartPage:D

    const-wide/16 v0, 0x0

    .line 558
    iput-wide v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->startPage:D

    const/4 v0, 0x0

    .line 567
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pagingInProgress:Z

    .line 572
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->resetZoomWasCalled:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/PDFViewerActivity;Lde/telekom/epub/dom/interfaces/Location;Z)V
    .locals 0

    .line 64
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->setDogear(Lde/telekom/epub/dom/interfaces/Location;Z)V

    return-void
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 64
    sget-object v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1002(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z
    .locals 0

    .line 64
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomInButtonStatus:Z

    return p1
.end method

.method static synthetic access$1102(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z
    .locals 0

    .line 64
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomOutButtonStatus:Z

    return p1
.end method

.method static synthetic access$1202(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z
    .locals 0

    .line 64
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomResetButtonStatus:Z

    return p1
.end method

.method static synthetic access$1302(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z
    .locals 0

    .line 64
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->resetZoomWasCalled:Z

    return p1
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Ljava/lang/Runnable;
    .locals 0

    .line 64
    iget-object p0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomingInRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Landroid/os/Handler;
    .locals 0

    .line 64
    iget-object p0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomingHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Ljava/lang/Runnable;
    .locals 0

    .line 64
    iget-object p0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomingOutRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Ljava/lang/Runnable;
    .locals 0

    .line 64
    iget-object p0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->resetZoomRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/PDFViewerActivity;)D
    .locals 2

    .line 64
    iget-wide v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->startPage:D

    return-wide v0
.end method

.method static synthetic access$302(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z
    .locals 0

    .line 64
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->broadFormat:Z

    return p1
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Lde/telekom/epub/ui/views/PageView;
    .locals 0

    .line 64
    iget-object p0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Z
    .locals 0

    .line 64
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pagingInProgress:Z

    return p0
.end method

.method static synthetic access$502(Lde/telekom/epub/ui/activities/PDFViewerActivity;Z)Z
    .locals 0

    .line 64
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pagingInProgress:Z

    return p1
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Landroid/view/View;
    .locals 0

    .line 64
    iget-object p0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomInButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Landroid/view/View;
    .locals 0

    .line 64
    iget-object p0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomOutButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/PDFViewerActivity;)Landroid/view/View;
    .locals 0

    .line 64
    iget-object p0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomResetButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/PDFViewerActivity;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->notifyPageChanged()V

    return-void
.end method

.method private initCommonViews()V
    .locals 5

    const v0, 0x7f080478

    .line 697
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/PageView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    .line 698
    new-instance v0, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;-><init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;Lde/telekom/epub/ui/activities/PDFViewerActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pdfViewerListener:Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;

    .line 699
    new-instance v0, Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pdfViewerListener:Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;

    invoke-direct {v0, v2, v3}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/interfaces/ViewerGestureAction;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->viewerGestureListener:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    .line 700
    new-instance v0, Landroid/view/GestureDetector;

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->viewerGestureListener:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    invoke-direct {v0, v2, v3}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->viewerGestureDetector:Landroid/view/GestureDetector;

    .line 701
    new-instance v0, Landroid/view/ScaleGestureDetector;

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;

    invoke-direct {v3, p0, v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomListener;-><init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;Lde/telekom/epub/ui/activities/PDFViewerActivity$1;)V

    invoke-direct {v0, v2, v3}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->scaleDetector:Landroid/view/ScaleGestureDetector;

    .line 702
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/PageView;->enableRecommendations(Z)V

    .line 703
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/PageView;->setIsStarted(Z)V

    .line 704
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/PageView;->setStartPagePosition(Z)V

    .line 705
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {v0, p0}, Lde/telekom/epub/ui/views/PageView;->setPageRenderingFinished(Lde/telekom/epub/ui/listeners/PageRenderingFinished;)V

    .line 707
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_2

    .line 708
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/PageView;->enableDogears(Z)V

    .line 709
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    new-instance v4, Lde/telekom/epub/ui/activities/PDFViewerActivity$DogearClickListener;

    invoke-direct {v4, p0, v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity$DogearClickListener;-><init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;Lde/telekom/epub/ui/activities/PDFViewerActivity$1;)V

    invoke-virtual {v0, v4}, Lde/telekom/epub/ui/views/PageView;->setOnDogearClickedListener(Lde/telekom/epub/ui/views/PageView$OnDogearClickedListener;)V

    .line 710
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/types/PublishingType;->BOOK:Lde/telekom/epub/business/types/PublishingType;

    if-ne v0, v1, :cond_0

    .line 711
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {v0, v3}, Lde/telekom/epub/ui/views/PageView;->enableRecommendations(Z)V

    .line 713
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->mUserTurned:Z

    if-nez v0, :cond_1

    .line 714
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->documentsSettingsPdf:Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;->getLastZoomFactor()F

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PageView;->setZoomFactor(F)V

    goto :goto_0

    .line 716
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PageView;->setZoomFactor(F)V

    .line 717
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->mUserTurned:Z

    goto :goto_0

    .line 720
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/PageView;->enableDogears(Z)V

    .line 721
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PageView;->setOnDogearClickedListener(Lde/telekom/epub/ui/views/PageView$OnDogearClickedListener;)V

    .line 724
    :goto_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->initZoomMenu()V

    return-void
.end method

.method private initZoomMenu()V
    .locals 6

    .line 729
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->documentsSettingsPdf:Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;->getLastZoomFactor()F

    move-result v0

    .line 730
    iget-object v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/PageView;->getMaxZoom()F

    move-result v1

    .line 731
    iget-object v2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {v2}, Lde/telekom/epub/ui/views/PageView;->getPinchZoomFactor()F

    move-result v2

    const v3, 0x7f0806da

    .line 733
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomInButton:Landroid/view/View;

    const v3, 0x7f0806db

    .line 734
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomOutButton:Landroid/view/View;

    const v3, 0x7f0806dc

    .line 735
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomResetButton:Landroid/view/View;

    .line 737
    new-instance v3, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomMenuButtonListener;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lde/telekom/epub/ui/activities/PDFViewerActivity$ZoomMenuButtonListener;-><init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;Lde/telekom/epub/ui/activities/PDFViewerActivity$1;)V

    .line 738
    iget-object v4, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomInButton:Landroid/view/View;

    invoke-virtual {v4, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 739
    iget-object v4, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomOutButton:Landroid/view/View;

    invoke-virtual {v4, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 740
    iget-object v4, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomResetButton:Landroid/view/View;

    invoke-virtual {v4, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 742
    iget-object v3, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomInButton:Landroid/view/View;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    .line 743
    iget-object v3, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomOutButton:Landroid/view/View;

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    .line 744
    iget-object v3, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomResetButton:Landroid/view/View;

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    const/4 v3, 0x1

    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v5, v0, v5

    if-nez v5, :cond_0

    .line 747
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomInButton:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setEnabled(Z)V

    .line 748
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomOutButton:Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/view/View;->setEnabled(Z)V

    .line 749
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomResetButton:Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/view/View;->setEnabled(Z)V

    .line 750
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomInButtonStatus:Z

    .line 751
    iput-boolean v4, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomOutButtonStatus:Z

    .line 752
    iput-boolean v4, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomResetButtonStatus:Z

    goto :goto_0

    :cond_0
    mul-float v0, v0, v2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 754
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomInButton:Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/view/View;->setEnabled(Z)V

    .line 755
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomOutButton:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setEnabled(Z)V

    .line 756
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomResetButton:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setEnabled(Z)V

    .line 757
    iput-boolean v4, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomInButtonStatus:Z

    .line 758
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomOutButtonStatus:Z

    .line 759
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomResetButtonStatus:Z

    goto :goto_0

    .line 761
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomInButton:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setEnabled(Z)V

    .line 762
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomOutButton:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setEnabled(Z)V

    .line 763
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomResetButton:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setEnabled(Z)V

    .line 764
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomInButtonStatus:Z

    .line 765
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomOutButtonStatus:Z

    .line 766
    iput-boolean v3, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomResetButtonStatus:Z

    :goto_0
    return-void
.end method

.method private notifyPageChanged()V
    .locals 3

    .line 820
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.EINK_REFRESH"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "delay"

    const/16 v2, 0x64

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method private openDocumentAsync()V
    .locals 2

    .line 1056
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->mOpenTask:Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->isCancelled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1057
    :cond_0
    new-instance v0, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;-><init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;Lde/telekom/epub/ui/activities/PDFViewerActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->mOpenTask:Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;

    .line 1059
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->mOpenTask:Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object v0

    sget-object v1, Landroid/os/AsyncTask$Status;->RUNNING:Landroid/os/AsyncTask$Status;

    if-eq v0, v1, :cond_2

    .line 1060
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->mOpenTask:Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity$OpenDocumentAsync;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_2
    return-void
.end method

.method private setDogear(Lde/telekom/epub/dom/interfaces/Location;Z)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 1148
    :cond_0
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object p2

    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->gotoPage(D)V

    .line 1149
    iget-object p2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    if-eqz p2, :cond_2

    .line 1151
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1152
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0, p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDogearByPosition(Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDogear;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 1154
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDogear;->isDeleted()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, p2, v1}, Lde/telekom/epub/ui/controller/ControllerDogears;->updateIsDeleted(Lde/telekom/epub/business/beans/BeanDogear;Z)V

    goto :goto_0

    .line 1157
    :cond_1
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getScreenText()Ljava/lang/String;

    move-result-object p2

    .line 1158
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p2, p0}, Lde/telekom/epub/ui/controller/ControllerDogears;->addDogearAsync(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    .line 1161
    :cond_2
    :goto_0
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    return-void
.end method

.method private switchPageViewMode()V
    .locals 3

    .line 1169
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 1170
    invoke-virtual {v0, v1, v1}, Lde/telekom/epub/ui/views/PageView;->setPagesPerView(II)V

    .line 1171
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/views/PageView;->setPageAlignment(ILandroid/view/MotionEvent;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public addSelection(Landroid/util/Pair;)I
    .locals 2

    .line 586
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->selectionController:Lde/telekom/epub/ui/controller/ControllerSelection;

    iget-object v1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lde/telekom/epub/dom/interfaces/Location;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Lde/telekom/epub/dom/interfaces/Location;

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/ui/controller/ControllerSelection;->addSelection(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)I

    move-result p1

    return p1
.end method

.method protected checkForDogEarsOnPages(D)V
    .locals 8

    .line 598
    sget-object v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "checkForDogearsOnPages("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 599
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDogears()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 603
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDogears()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanDogear;

    .line 604
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDogear;->getPosition()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 606
    iget-object v3, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v3, v2}, Lde/telekom/epub/dom/interfaces/Document;->getLocationFromBookmark(Ljava/lang/String;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 608
    invoke-interface {v2}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v3

    sub-double v3, p1, v3

    .line 609
    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    const-wide v5, 0x3e7ad7f29abcaf48L    # 1.0E-7

    cmpg-double v7, v3, v5

    if-gez v7, :cond_1

    const/4 p1, 0x1

    .line 610
    invoke-virtual {p0, v1, p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->updateDogearVisibility(Lde/telekom/epub/business/beans/BeanDogear;Z)V

    goto :goto_1

    .line 613
    :cond_1
    invoke-interface {v2}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    goto :goto_0

    .line 616
    :cond_2
    sget-object v1, Lde/telekom/epub/ui/activities/PDFViewerActivity;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Dogear has empty bookmark!"

    invoke-static {v1, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method protected closeDocument()V
    .locals 1

    .line 628
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->mTilesProvider:Lde/telekom/epub/provider/BitmapTilesProvider;

    if-eqz v0, :cond_1

    if-eqz v0, :cond_0

    .line 630
    invoke-virtual {v0}, Lde/telekom/epub/provider/BitmapTilesProvider;->stopAllRequests()V

    .line 632
    :cond_0
    invoke-static {}, Lde/telekom/epub/provider/cache/BitmapCache;->getInstance()Lde/telekom/epub/provider/cache/BitmapCache;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/provider/cache/BitmapCache;->clear()V

    .line 633
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz v0, :cond_1

    .line 634
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->close()V

    :cond_1
    return-void
.end method

.method public getControllerSearch()Lde/telekom/epub/search/ControllerSearch;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getCurrentPageNumber()I
    .locals 2

    .line 644
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    if-eqz v0, :cond_0

    .line 645
    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PageView;->getCurrentPageNum()D

    move-result-wide v0

    double-to-int v0, v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getPageCount()D
    .locals 2

    .line 653
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 656
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->getPageCount()D

    move-result-wide v0

    return-wide v0
.end method

.method protected getReaderType()I
    .locals 1

    .line 664
    sget v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->READER_TYPE_PDF:I

    return v0
.end method

.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f080477

    return v0
.end method

.method protected isOnDocumentEndPosition()Z
    .locals 4

    .line 1233
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_0

    .line 1234
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PageView;->getCurrentPageNum()D

    move-result-wide v2

    .line 1235
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    double-to-int v2, v2

    add-int/2addr v2, v1

    invoke-virtual {v0, v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->setCurrentDisplayedPageNumber(I)V

    .line 1236
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v2}, Lde/telekom/epub/dom/interfaces/Document;->getPageCount()D

    move-result-wide v2

    double-to-int v2, v2

    invoke-virtual {v0, v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPageCount(I)V

    .line 1237
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getCurrentDisplayedPageNumber()I

    move-result v0

    iget-object v2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPageCount()I

    move-result v2

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public navigateToLocation(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 777
    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->navigateToLocation(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method public navigateToLocation(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 1

    const/4 v0, 0x1

    .line 794
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->isNavigating:Z

    .line 795
    iput-object p2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->navigateToLocationRunnable:Ljava/lang/Runnable;

    .line 796
    invoke-static {p1}, Lde/telekom/epub/dom/LocationFactory;->getPageNumberFromBookmark(Ljava/lang/String;)D

    move-result-wide p1

    .line 798
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->navigateToPage(D)V

    .line 799
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->makeMenuInvisible()V

    .line 801
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->navigateToLocationRunnable:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 802
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->navigateToLocationRunnable:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    const/4 p1, 0x0

    .line 803
    iput-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->navigateToLocationRunnable:Ljava/lang/Runnable;

    :cond_0
    const/4 p1, 0x0

    .line 805
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->isNavigating:Z

    return-void
.end method

.method public navigateToLocation(Ljava/lang/String;Z)V
    .locals 0

    .line 786
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->navigateToLocation(Ljava/lang/String;)V

    return-void
.end method

.method public navigateToPage(D)V
    .locals 3

    const-wide/16 v0, 0x0

    cmpl-double v2, p1, v0

    if-ltz v2, :cond_0

    .line 814
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1}, Lde/telekom/epub/ui/views/PageView;->setCurrentPageNum(DZ)Z

    :cond_0
    return-void
.end method

.method public navigateToPage(DZ)V
    .locals 0

    .line 1206
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->navigateToPage(D)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    .line 1067
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 1068
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PageView;->getCurrentPageNum()D

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->startPage:D

    .line 1070
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->initCommonViews()V

    .line 1071
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    if-eqz p1, :cond_1

    .line 1073
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->isLandscapeMode()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 1074
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/views/PageView;->setLandscapeMode(Z)V

    goto :goto_0

    .line 1076
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/PageView;->setLandscapeMode(Z)V

    .line 1079
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    iget-wide v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->startPage:D

    invoke-virtual {p1, v1, v2, v0}, Lde/telekom/epub/ui/views/PageView;->setCurrentPageNum(DZ)Z

    .line 1080
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->broadFormat:Z

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/PageView;->setBroadFormat(Z)V

    .line 1081
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->switchPageViewMode()V

    :cond_1
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    const v0, 0x7f0b00f8

    .line 829
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->setContentView(I)V

    .line 830
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onCreate(Landroid/os/Bundle;)V

    .line 831
    invoke-static {}, Lde/telekom/epub/provider/cache/BitmapCache;->getInstance()Lde/telekom/epub/provider/cache/BitmapCache;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/provider/cache/BitmapCache;->clear()V

    .line 833
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz p1, :cond_0

    .line 834
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v0

    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getDocumentSettingsPdf(J)Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->documentsSettingsPdf:Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;

    goto :goto_0

    .line 836
    :cond_0
    new-instance p1, Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;

    invoke-direct {p1}, Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->documentsSettingsPdf:Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;

    .line 838
    :goto_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->initCommonViews()V

    .line 839
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/application/Globals$ReaderEngines;->RMSDK:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v0, v0, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    invoke-virtual {p1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setLastUsedRenderingEngine(I)V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 848
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onDestroy()V

    .line 849
    invoke-static {p0}, Lde/telekom/epub/utils/UtilsCorruptContent;->clearAsync(Landroid/content/Context;)V

    return-void
.end method

.method protected onDocumentLoadingComplete()V
    .locals 5

    .line 856
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const-string v1, "RMSDK"

    invoke-static {p0, v0, v1}, Lde/telekom/epub/utils/UtilsCorruptContent;->setLastOpenedDeliverableAsync(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;)V

    .line 859
    invoke-static {}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->getInstance()Lde/telekom/epub/utils/QuicklyOpenedBookFaker;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->deactivate()V

    .line 862
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Lde/telekom/epub/ui/views/PageView;->setTilesPerPage(II)V

    .line 863
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->mTilesProvider:Lde/telekom/epub/provider/BitmapTilesProvider;

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/PageView;->setTilesProvider(Lde/telekom/epub/provider/BitmapTilesProvider;)V

    .line 864
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/PageView;->setDocument(Lde/telekom/epub/dom/interfaces/Document;)V

    .line 865
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    new-instance v2, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/PageView;->setOnPageChangedListener(Lde/telekom/epub/ui/interfaces/OnPageChangedListener;)V

    .line 868
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->isLandscapeMode()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 869
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PageView;->setLandscapeMode(Z)V

    goto :goto_0

    .line 871
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/PageView;->setLandscapeMode(Z)V

    .line 874
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    iget-wide v3, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->startPage:D

    invoke-virtual {v0, v3, v4, v2}, Lde/telekom/epub/ui/views/PageView;->setCurrentPageNum(DZ)Z

    .line 875
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->broadFormat:Z

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PageView;->setBroadFormat(Z)V

    .line 876
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->switchPageViewMode()V

    .line 878
    new-instance v0, Lde/telekom/epub/ui/controller/ControllerSelection;

    invoke-direct {v0}, Lde/telekom/epub/ui/controller/ControllerSelection;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->selectionController:Lde/telekom/epub/ui/controller/ControllerSelection;

    .line 880
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onDocumentLoadingComplete()V

    .line 881
    sget-object v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "finished loading of the eBook"

    invoke-static {v0, v1}, Lde/telekom/epub/utils/wifi/PerformanceLoggerUtil;->logEnd(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onPageSelectedFromSeekbar(D)V
    .locals 7

    .line 890
    sget-object v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPageSelectedFromSeekbar(page="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 891
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PageView;->getPagesPerView(I)I

    move-result v0

    .line 892
    iget-object v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/PageView;->getCurrentPageNum()D

    move-result-wide v1

    cmpg-double v3, p1, v1

    if-ltz v3, :cond_0

    int-to-double v3, v0

    .line 893
    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v1

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v3, v5

    cmpl-double v0, p1, v3

    if-gtz v0, :cond_0

    const-wide/16 v3, 0x0

    cmpl-double v0, v1, v3

    if-nez v0, :cond_1

    .line 894
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/ui/views/PageView;->onPageSelectedFromSeekbar(D)V

    :cond_1
    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 905
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->viewerGestureListener:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    invoke-virtual {v0}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->stopFastPageTurnAsyncTask()V

    .line 906
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 907
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PageView;->setCancelRefreshTimer(Z)V

    .line 909
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->mTilesProvider:Lde/telekom/epub/provider/BitmapTilesProvider;

    if-eqz v0, :cond_0

    .line 910
    invoke-virtual {v0}, Lde/telekom/epub/provider/BitmapTilesProvider;->stopAllRequests()V

    .line 912
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deregisterRmsdkErrorEventListener()V

    .line 913
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PageView;->getZoomFactor()F

    move-result v0

    .line 914
    iget-object v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->documentsSettingsPdf:Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;

    invoke-virtual {v1, v0}, Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;->setLastZoomFactor(F)V

    .line 916
    iget-object v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v1, :cond_1

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1

    .line 917
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->documentsSettingsPdf:Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->storeDocumentsSettingsPdf(Lde/telekom/epub/business/beans/BeanDocumentSettingsPdf;)V

    .line 919
    :cond_1
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onPause()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    .line 930
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onProgressDialogCancel()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 939
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onResume()V

    .line 940
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-nez v0, :cond_0

    .line 941
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->openDocumentAsync()V

    .line 943
    :cond_0
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/PageView;->getPageButtonViewListener()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 944
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/PageView;->setCancelRefreshTimer(Z)V

    return-void
.end method

.method public onSearchCanceled(Z)V
    .locals 5

    .line 952
    iget-wide v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->searchStartPage:D

    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    cmpl-double v4, v0, v2

    if-eqz v4, :cond_1

    if-eqz p1, :cond_0

    .line 954
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    const/4 v4, 0x0

    invoke-virtual {p1, v0, v1, v4}, Lde/telekom/epub/ui/views/PageView;->setCurrentPageNum(DZ)Z

    .line 956
    :cond_0
    iput-wide v2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->searchStartPage:D

    :cond_1
    return-void
.end method

.method public onSearchStart(Ljava/lang/String;)Z
    .locals 2

    .line 966
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PageView;->getCurrentPageNum()D

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->searchStartPage:D

    const/4 p1, 0x1

    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 679
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->hideBackToInternalLinkLocationButton()V

    .line 680
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->hideForwardToInternalLinkLocationButton()V

    .line 682
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->detectLightGesture(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 686
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 687
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->viewerGestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 689
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->scaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 690
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->viewerGestureListener:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/PageView;->isInFastMode()Z

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->setInFastTurnMode(Z)V

    .line 691
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->viewerGestureListener:Lde/telekom/epub/ui/listeners/ViewerGestureListener;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/listeners/ViewerGestureListener;->onTouchEvent(Landroid/view/MotionEvent;)V

    .line 692
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method protected onTriggeredPageTurn(Z)V
    .locals 1

    .line 1246
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->isTapEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pdfViewerListener:Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;

    if-eqz v0, :cond_1

    .line 1247
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->hideBackToInternalLinkLocationButton()V

    .line 1248
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->hideForwardToInternalLinkLocationButton()V

    if-eqz p1, :cond_0

    .line 1250
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->isRecommendationScreenShown:Z

    if-nez p1, :cond_1

    .line 1251
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pdfViewerListener:Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;

    sget-object v0, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;->TAP:Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->nextPartOfPageBottom(Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V

    goto :goto_0

    .line 1254
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pdfViewerListener:Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;

    sget-object v0, Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;->TAP:Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/PDFViewerActivity$PdfViewerGestureListener;->previousPartOfPageTop(Lde/telekom/epub/ui/interfaces/ViewerGestureAction$EventType;)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected openDocument(Ljava/lang/String;Lde/telekom/epub/business/beans/BeanDeliverable;)Z
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    if-eqz p1, :cond_b

    .line 983
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_b

    .line 987
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentKoboEncrypted()Z

    move-result v0

    if-nez v0, :cond_a

    const-wide/16 v0, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz p2, :cond_3

    .line 995
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getBookmarkPosition()Ljava/lang/String;

    move-result-object v0

    .line 996
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v4

    .line 997
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentTolinoEncrypted()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 998
    new-instance p2, Lde/telekom/epub/utils/DecryptHelper;

    invoke-static {}, Lde/telekom/epub/business/TokenManager;->getInstance()Lde/telekom/epub/business/TokenManager;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/business/TokenManager;->getDeviceKey()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p2, v1}, Lde/telekom/epub/utils/DecryptHelper;-><init>(Ljava/lang/String;)V

    .line 999
    invoke-static {}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getInstance()Lde/telekom/epub/persistence/db/RoomDbHelper;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/RoomDbHelper;->getDownloadInfoDao()Lde/telekom/epub/persistence/db/DownloadInfoDao;

    move-result-object v1

    invoke-interface {v1, v4, v5}, Lde/telekom/epub/persistence/db/DownloadInfoDao;->getDownloadInfoForDeliverable(J)Lde/telekom/epub/persistence/db/DownloadInfo;

    move-result-object v1

    if-nez v1, :cond_0

    return v3

    .line 1004
    :cond_0
    invoke-virtual {v1}, Lde/telekom/epub/persistence/db/DownloadInfo;->getEncryptionKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lde/telekom/epub/utils/DecryptHelper;->decryptPublicationKeyFromB64ToHexString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1005
    sget-boolean p2, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p2, :cond_2

    .line 1006
    sget-object p2, Lde/telekom/epub/ui/activities/PDFViewerActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "password="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " password byte len="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    array-length v6, v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1009
    :cond_1
    sget-boolean p2, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p2, :cond_2

    .line 1010
    sget-object p2, Lde/telekom/epub/ui/activities/PDFViewerActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "deliverable encryption flag set to false"

    invoke-static {p2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    move-object v6, v2

    move-object v2, v0

    move-wide v0, v4

    goto :goto_1

    :cond_3
    move-object v6, v2

    .line 1014
    :goto_1
    new-instance p2, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;

    invoke-direct {p2, p1, v0, v1}, Lde/telekom/epub/dom/rmsdk/RMStaticDocument;-><init>(Ljava/lang/String;J)V

    iput-object p2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    .line 1016
    :try_start_0
    iget-object v4, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v5, p1

    invoke-interface/range {v4 .. v9}, Lde/telekom/epub/dom/interfaces/Document;->open(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_8

    .line 1017
    iget-object p2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->updateCoverIfNecessary(Lde/telekom/epub/dom/interfaces/Document;)V

    .line 1018
    iget-object p2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {p2, p1}, Lde/telekom/epub/dom/interfaces/Document;->setName(Ljava/lang/String;)V

    const/4 p1, 0x1

    if-eqz v2, :cond_6

    .line 1021
    iget-object p2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {p2, v2}, Lde/telekom/epub/dom/interfaces/Document;->getLocationFromBookmark(Ljava/lang/String;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p2

    if-eqz p2, :cond_7

    .line 1023
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->getEndOfDocumentLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    invoke-interface {p2, v0}, Lde/telekom/epub/dom/interfaces/Location;->compare(Lde/telekom/epub/dom/interfaces/Location;)I

    move-result v0

    if-eqz v0, :cond_5

    if-ne v0, p1, :cond_4

    goto :goto_2

    .line 1027
    :cond_4
    invoke-interface {p2}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->startPage:D

    goto :goto_3

    .line 1025
    :cond_5
    :goto_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->getPageCount()D

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->startPage:D

    .line 1029
    :goto_3
    invoke-interface {p2}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    goto :goto_4

    :cond_6
    const-wide/16 v0, 0x0

    .line 1032
    iput-wide v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->startPage:D
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1046
    :cond_7
    :goto_4
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->initDogearController()V

    .line 1049
    new-instance p2, Lde/telekom/epub/dom/rmsdk/RMRenderer;

    invoke-direct {p2}, Lde/telekom/epub/dom/rmsdk/RMRenderer;-><init>()V

    .line 1050
    new-instance v0, Lde/telekom/epub/provider/BitmapTilesProvider;

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-direct {v0, v1, p2, v2}, Lde/telekom/epub/provider/BitmapTilesProvider;-><init>(Landroid/content/Context;Lde/telekom/epub/dom/interfaces/Renderer;Lde/telekom/epub/dom/interfaces/Document;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->mTilesProvider:Lde/telekom/epub/provider/BitmapTilesProvider;

    return p1

    .line 1035
    :cond_8
    :try_start_1
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->closingDueToAdobeDrmError:Z

    if-nez p1, :cond_9

    .line 1036
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deleteDocument()Z
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :cond_9
    return v3

    :catch_0
    move-exception p1

    .line 1041
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 1042
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deleteDocument()Z

    return v3

    .line 988
    :cond_a
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Kobo encryption not implememted yet!"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 984
    :cond_b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "File URI must not be null or empty!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected postHideMenu()V
    .locals 0

    return-void
.end method

.method protected preShowMenu()V
    .locals 0

    return-void
.end method

.method public preparation_finished(Z)V
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 211
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PageView;->refresh()V

    goto :goto_0

    .line 213
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    sget-object v1, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->A2_MODE_WAIT_MONOCHROME:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v1, v1, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-static {p1, v0, v1}, Lde/telekom/epub/utils/ScreenHelper;->refreshPartial(Landroid/view/View;ZI)V

    .line 215
    :goto_0
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->isMenuVisible:Z

    if-eqz p1, :cond_1

    .line 216
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomInButton:Landroid/view/View;

    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomInButtonStatus:Z

    invoke-virtual {p1, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 217
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomOutButton:Landroid/view/View;

    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomOutButtonStatus:Z

    invoke-virtual {p1, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 218
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomResetButton:Landroid/view/View;

    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->zoomResetButtonStatus:Z

    invoke-virtual {p1, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 220
    :cond_1
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->resetZoomWasCalled:Z

    if-eqz p1, :cond_2

    .line 221
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->resetZoomWasCalled:Z

    .line 222
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->makeMenuInvisible()V

    .line 224
    :cond_2
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pagingInProgress:Z

    return-void
.end method

.method public removeHighlight(IZ)V
    .locals 2

    .line 1095
    iget-object p2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->selectionController:Lde/telekom/epub/ui/controller/ControllerSelection;

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/controller/ControllerSelection;->removeSelection(I)V

    .line 1096
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->selectionRect:Landroid/graphics/RectF;

    if-eqz p1, :cond_0

    .line 1097
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PageView;->getCurrentPageNum()D

    move-result-wide p1

    .line 1098
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->mTilesProvider:Lde/telekom/epub/provider/BitmapTilesProvider;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->selectionRect:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2, v1}, Lde/telekom/epub/provider/BitmapTilesProvider;->removeTilesThatIntersectRect(DLandroid/graphics/RectF;)V

    const/4 p1, 0x0

    .line 1099
    iput-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->selectionRect:Landroid/graphics/RectF;

    .line 1100
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/PageView;->invalidate()V

    :cond_0
    return-void
.end method

.method public removeHighlight(Lde/telekom/epub/business/beans/BeanComment;Z)V
    .locals 0

    return-void
.end method

.method protected setBookmarkForDeliverable()V
    .locals 5

    .line 1114
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_2

    .line 1115
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PageView;->getCurrentPageNum()D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-ltz v4, :cond_1

    .line 1117
    sget-object v2, Lde/telekom/epub/ui/activities/PDFViewerActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "current pageview startpage>>"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v4, "<<"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1119
    iget-object v2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v2}, Lde/telekom/epub/dom/interfaces/Document;->getPageCount()D

    move-result-wide v2

    cmpl-double v4, v0, v2

    if-nez v4, :cond_0

    .line 1120
    iget-object v2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v2}, Lde/telekom/epub/dom/interfaces/Document;->getEndOfDocumentLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v2

    goto :goto_0

    .line 1122
    :cond_0
    iget-object v2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v2, v0, v1}, Lde/telekom/epub/dom/interfaces/Document;->getLocationFromPagePosition(D)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v2

    :goto_0
    if-eqz v2, :cond_1

    .line 1125
    iget-object v3, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->setBookmarkPosition(Ljava/lang/String;)V

    .line 1126
    invoke-interface {v2}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    .line 1129
    :cond_1
    iget-object v2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    double-to-int v0, v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v2, v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setCurrentDisplayedPageNumber(I)V

    .line 1130
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v1}, Lde/telekom/epub/dom/interfaces/Document;->getPageCount()D

    move-result-wide v1

    double-to-int v1, v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPageCount(I)V

    :cond_2
    return-void
.end method

.method public setLastTimeSurfaceFlingerActive(J)V
    .locals 0

    return-void
.end method

.method public updateDogearVisibility(Lde/telekom/epub/business/beans/BeanDogear;Z)V
    .locals 4

    .line 1182
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDogear;->getPosition()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/dom/LocationFactory;->getPageNumberFromBookmark(Ljava/lang/String;)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpl-double p1, v0, v2

    if-ltz p1, :cond_1

    if-eqz p2, :cond_0

    .line 1184
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/ui/views/PageView;->isDogearVisible(D)Z

    move-result p1

    if-nez p1, :cond_0

    .line 1185
    new-instance p1, Lde/telekom/epub/ui/activities/PDFViewerActivity$4;

    invoke-direct {p1, p0, v0, v1}, Lde/telekom/epub/ui/activities/PDFViewerActivity$4;-><init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;D)V

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    if-nez p2, :cond_1

    .line 1192
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/ui/views/PageView;->isDogearVisible(D)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1193
    iget-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->pageView:Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/ui/views/PageView;->hideDogear(D)V

    :cond_1
    :goto_0
    return-void
.end method
