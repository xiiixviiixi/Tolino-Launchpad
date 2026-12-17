.class Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "EpubViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/EpubViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FontScaleListener"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;
    }
.end annotation


# instance fields
.field private final PINCH_ZOOM_MINIMAL_START_DISTANCE:I

.field private initFontSize:I

.field private lastCalculatedFontSize:F

.field private mNewCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

.field private mOldCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

.field private mScaleFactor:F

.field private mlastScreenUpdateCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

.field private final updateFontSizeHandler:Landroid/os/Handler;

.field private final updateFontSizeTask:Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V
    .locals 1

    .line 791
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    const/high16 p1, 0x3f800000    # 1.0f

    .line 793
    iput p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->mScaleFactor:F

    const/4 p1, 0x0

    .line 798
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->mOldCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    .line 804
    new-instance v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;Lde/telekom/epub/ui/activities/EpubViewerActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->updateFontSizeTask:Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;

    .line 805
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->updateFontSizeHandler:Landroid/os/Handler;

    .line 808
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 809
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f060112

    .line 810
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->PINCH_ZOOM_MINIMAL_START_DISTANCE:I

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;Lde/telekom/epub/ui/activities/EpubViewerActivity$1;)V
    .locals 0

    .line 791
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V

    return-void
.end method

.method static synthetic access$1900(Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;)Lde/telekom/epub/ui/types/FontSizeCategory;
    .locals 0

    .line 791
    iget-object p0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->mNewCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    return-object p0
.end method

.method static synthetic access$2002(Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;Lde/telekom/epub/ui/types/FontSizeCategory;)Lde/telekom/epub/ui/types/FontSizeCategory;
    .locals 0

    .line 791
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->mlastScreenUpdateCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    return-object p1
.end method

.method private showPinchZoomWindow()V
    .locals 2

    .line 901
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$1200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 902
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$1202(Lde/telekom/epub/ui/activities/EpubViewerActivity;Z)Z

    .line 903
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$1100(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/FontScalingView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/FontScalingView;->setVisibility(I)V

    .line 904
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$1100(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/FontScalingView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->mOldCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/FontScalingView;->setCurrentHighlightedActive(Lde/telekom/epub/ui/types/FontSizeCategory;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 10

    .line 835
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView;->isInFastMode()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_6

    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$900(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 838
    :cond_0
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v0

    .line 839
    iget-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$1200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Z

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    if-nez v2, :cond_2

    .line 842
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getCurrentSpan()F

    move-result p1

    iget v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->PINCH_ZOOM_MINIMAL_START_DISTANCE:I

    int-to-float v2, v2

    cmpl-float p1, p1, v2

    if-lez p1, :cond_1

    sub-float p1, v0, v3

    .line 843
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    float-to-double v4, p1

    const-wide v6, 0x3fa1eb851eb851ecL    # 0.035

    cmpl-double p1, v4, v6

    if-lez p1, :cond_1

    .line 844
    sget-object p1, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->GC4_WAIT_MONOCHROME:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget p1, p1, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-static {p1}, Lde/telekom/epub/utils/ScreenHelper;->enableMandatoryMode(I)V

    .line 845
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->showPinchZoomWindow()V

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    const p1, 0x3f733333    # 0.95f

    const v2, 0x3f866666    # 1.05f

    .line 852
    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 853
    iget v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->mScaleFactor:F

    mul-float v2, v0, p1

    .line 854
    iput v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->mScaleFactor:F

    .line 857
    iget v4, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->initFontSize:I

    int-to-float v4, v4

    mul-float v4, v4, v2

    .line 859
    iget v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->lastCalculatedFontSize:F

    sub-float v2, v4, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    float-to-double v5, v2

    const-wide v7, 0x3fb999999999999aL    # 0.1

    const/4 v2, 0x1

    cmpl-double v9, v5, v7

    if-lez v9, :cond_3

    .line 860
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 861
    invoke-static {v5}, Lde/telekom/epub/ui/types/FontSizeCategory;->getFontSizeCategoryFromElementsPosition(I)Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v5

    iput-object v5, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->mNewCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    .line 862
    iget-object v6, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->mOldCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    if-eq v6, v5, :cond_3

    .line 864
    iput v4, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->lastCalculatedFontSize:F

    .line 865
    iput-object v5, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->mOldCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    .line 868
    iget-object v4, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v4}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$1100(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/FontScalingView;

    move-result-object v4

    iget-object v5, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->mNewCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    invoke-virtual {v4, v5}, Lde/telekom/epub/ui/views/FontScalingView;->setCurrentHighlightedActive(Lde/telekom/epub/ui/types/FontSizeCategory;)V

    .line 870
    iget-object v4, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->updateFontSizeHandler:Landroid/os/Handler;

    iget-object v5, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->updateFontSizeTask:Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;

    invoke-virtual {v4, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 873
    iget-object v4, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->updateFontSizeHandler:Landroid/os/Handler;

    iget-object v5, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->updateFontSizeTask:Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;

    const-wide/16 v6, 0x3e8

    invoke-virtual {v4, v5, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    :cond_3
    const/4 v1, 0x1

    :goto_1
    if-eqz v1, :cond_5

    .line 880
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->mNewCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    sget-object v4, Lde/telekom/epub/ui/types/FontSizeCategory;->XXS:Lde/telekom/epub/ui/types/FontSizeCategory;

    if-ne v1, v4, :cond_4

    cmpg-float v1, p1, v3

    if-gez v1, :cond_4

    .line 881
    sget-object p1, Lde/telekom/epub/ui/types/FontSizeCategory;->XXS:Lde/telekom/epub/ui/types/FontSizeCategory;

    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontSizeCategory;->ordinal()I

    move-result p1

    add-int/2addr p1, v2

    .line 882
    iget v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->mScaleFactor:F

    iget v3, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->initFontSize:I

    div-int/2addr p1, v3

    int-to-float p1, p1

    cmpg-float p1, v1, p1

    if-gez p1, :cond_5

    .line 884
    iput v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->mScaleFactor:F

    goto :goto_2

    .line 887
    :cond_4
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->mNewCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    invoke-static {}, Lde/telekom/epub/ui/types/FontSizeCategory;->getMaximumFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v4

    if-ne v1, v4, :cond_5

    cmpl-float p1, p1, v3

    if-lez p1, :cond_5

    .line 888
    invoke-static {}, Lde/telekom/epub/ui/types/FontSizeCategory;->getMaximumFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontSizeCategory;->ordinal()I

    move-result p1

    add-int/2addr p1, v2

    .line 889
    iget v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->mScaleFactor:F

    iget v3, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->initFontSize:I

    div-int/2addr p1, v3

    int-to-float p1, p1

    cmpl-float p1, v1, p1

    if-lez p1, :cond_5

    .line 891
    iput v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->mScaleFactor:F

    :cond_5
    :goto_2
    return v2

    :cond_6
    :goto_3
    return v1
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
    .locals 1

    .line 911
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView;->isInFastMode()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isMenuVisible:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    .line 912
    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->isEditNoteScreenShown()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 915
    :cond_0
    invoke-super {p0, p1}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;->onScaleBegin(Landroid/view/ScaleGestureDetector;)Z

    move-result p1

    .line 917
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$2100(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 918
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$2100(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/controller/EpubTouchSelectionController;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/controller/EpubTouchSelectionController;->abortContextMenu()V

    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    .line 920
    iput v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->mScaleFactor:F

    .line 921
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->mNewCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->mlastScreenUpdateCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->mOldCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    .line 922
    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontSizeCategory;->ordinal()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->initFontSize:I

    int-to-float v0, v0

    .line 923
    iput v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->lastCalculatedFontSize:F

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .locals 2

    .line 931
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->mlastScreenUpdateCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->mNewCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    if-eq v0, v1, :cond_0

    .line 932
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->updateFontSizeHandler:Landroid/os/Handler;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->updateFontSizeTask:Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 933
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FontScaleListener;->mNewCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->onFontSizeChanged(Lde/telekom/epub/ui/types/FontSizeCategory;)V

    .line 935
    :cond_0
    invoke-super {p0, p1}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;->onScaleEnd(Landroid/view/ScaleGestureDetector;)V

    return-void
.end method
