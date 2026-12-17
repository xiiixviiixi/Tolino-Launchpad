.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "ReadiumViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FontScaleListener"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;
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

.field final synthetic this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

.field private final updateFontSizeDelay:I

.field private updateFontSizeHandler:Landroid/os/Handler;

.field private updateFontSizeTask:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 1

    .line 3093
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    const/high16 p1, 0x3f800000    # 1.0f

    .line 3095
    iput p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->mScaleFactor:F

    const/4 p1, 0x0

    .line 3100
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->mOldCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    const/16 v0, 0x3e8

    .line 3109
    iput v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->updateFontSizeDelay:I

    .line 3110
    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->updateFontSizeTask:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;

    .line 3111
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->updateFontSizeHandler:Landroid/os/Handler;

    .line 3114
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 3115
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f060112

    .line 3116
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->PINCH_ZOOM_MINIMAL_START_DISTANCE:I

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;)V
    .locals 0

    .line 3093
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    return-void
.end method

.method static synthetic access$7100(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;)Lde/telekom/epub/ui/types/FontSizeCategory;
    .locals 0

    .line 3093
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->mNewCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    return-object p0
.end method

.method static synthetic access$7202(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;Lde/telekom/epub/ui/types/FontSizeCategory;)Lde/telekom/epub/ui/types/FontSizeCategory;
    .locals 0

    .line 3093
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->mlastScreenUpdateCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    return-object p1
.end method

.method private showPinchZoomWindow()V
    .locals 2

    .line 3194
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3000(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 3195
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3002(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z

    .line 3196
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$6800(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/ui/views/FontScalingView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/FontScalingView;->setVisibility(I)V

    .line 3197
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$6800(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/ui/views/FontScalingView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->mOldCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/FontScalingView;->setCurrentHighlightedActive(Lde/telekom/epub/ui/types/FontSizeCategory;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 10

    .line 3134
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v0

    const-string v1, "readium2ss onScale"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3135
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2300(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_6

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2900(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 3138
    :cond_0
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v0

    .line 3139
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$3000(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    if-nez v2, :cond_2

    .line 3140
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getCurrentSpan()F

    move-result p1

    iget v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->PINCH_ZOOM_MINIMAL_START_DISTANCE:I

    int-to-float v2, v2

    cmpl-float p1, p1, v2

    if-lez p1, :cond_1

    sub-float p1, v0, v3

    .line 3141
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    float-to-double v4, p1

    const-wide v6, 0x3fa1eb851eb851ecL    # 0.035

    cmpl-double p1, v4, v6

    if-lez p1, :cond_1

    .line 3142
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object p1

    const-string v2, "readium2ss show Pinchzoom dialog"

    invoke-static {p1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3143
    sget-object p1, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->GC4_WAIT_MONOCHROME:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget p1, p1, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-static {p1}, Lde/telekom/epub/utils/ScreenHelper;->enableMandatoryMode(I)V

    .line 3144
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->showPinchZoomWindow()V

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    const p1, 0x3f733333    # 0.95f

    const v2, 0x3f866666    # 1.05f

    .line 3151
    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 3152
    iget v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->mScaleFactor:F

    mul-float v2, v0, p1

    .line 3153
    iput v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->mScaleFactor:F

    .line 3155
    iget v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->initFontSize:I

    int-to-float v4, v4

    mul-float v4, v4, v2

    .line 3157
    iget v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->lastCalculatedFontSize:F

    sub-float v2, v4, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    float-to-double v5, v2

    const-wide v7, 0x3fb999999999999aL    # 0.1

    const/4 v2, 0x1

    cmpl-double v9, v5, v7

    if-lez v9, :cond_3

    .line 3158
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 3159
    invoke-static {v5}, Lde/telekom/epub/ui/types/FontSizeCategory;->getFontSizeCategoryFromElementsPosition(I)Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v5

    iput-object v5, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->mNewCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    .line 3160
    iget-object v6, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->mOldCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    if-eq v6, v5, :cond_3

    .line 3162
    iput v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->lastCalculatedFontSize:F

    .line 3164
    iput-object v5, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->mOldCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    .line 3167
    iget-object v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v4}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$6800(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/ui/views/FontScalingView;

    move-result-object v4

    iget-object v5, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->mNewCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    invoke-virtual {v4, v5}, Lde/telekom/epub/ui/views/FontScalingView;->setCurrentHighlightedActive(Lde/telekom/epub/ui/types/FontSizeCategory;)V

    .line 3169
    iget-object v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->updateFontSizeHandler:Landroid/os/Handler;

    iget-object v5, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->updateFontSizeTask:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;

    invoke-virtual {v4, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 3170
    iget-object v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->updateFontSizeHandler:Landroid/os/Handler;

    iget-object v5, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->updateFontSizeTask:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;

    const-wide/16 v6, 0x3e8

    invoke-virtual {v4, v5, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    :cond_3
    const/4 v1, 0x1

    :goto_1
    if-eqz v1, :cond_5

    .line 3177
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->mNewCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    sget-object v4, Lde/telekom/epub/ui/types/FontSizeCategory;->XXS:Lde/telekom/epub/ui/types/FontSizeCategory;

    if-ne v1, v4, :cond_4

    cmpg-float v1, p1, v3

    if-gez v1, :cond_4

    .line 3178
    sget-object p1, Lde/telekom/epub/ui/types/FontSizeCategory;->XXS:Lde/telekom/epub/ui/types/FontSizeCategory;

    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontSizeCategory;->ordinal()I

    move-result p1

    add-int/2addr p1, v2

    .line 3179
    iget v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->mScaleFactor:F

    iget v3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->initFontSize:I

    div-int/2addr p1, v3

    int-to-float p1, p1

    cmpg-float p1, v1, p1

    if-gez p1, :cond_5

    .line 3181
    iput v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->mScaleFactor:F

    goto :goto_2

    .line 3183
    :cond_4
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->mNewCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    invoke-static {}, Lde/telekom/epub/ui/types/FontSizeCategory;->getMaximumFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v4

    if-ne v1, v4, :cond_5

    cmpl-float p1, p1, v3

    if-lez p1, :cond_5

    .line 3184
    invoke-static {}, Lde/telekom/epub/ui/types/FontSizeCategory;->getMaximumFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontSizeCategory;->ordinal()I

    move-result p1

    add-int/2addr p1, v2

    .line 3185
    iget v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->mScaleFactor:F

    iget v3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->initFontSize:I

    div-int/2addr p1, v3

    int-to-float p1, p1

    cmpl-float p1, v1, p1

    if-lez p1, :cond_5

    .line 3186
    iput v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->mScaleFactor:F

    :cond_5
    :goto_2
    return v2

    :cond_6
    :goto_3
    return v1
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
    .locals 2

    .line 3204
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v0

    const-string v1, "readium2ss onScaleBegin"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3205
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-boolean v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isMenuVisible:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->isEditNoteScreenShown()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 3208
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->enableMultiTouchMode()V

    .line 3209
    invoke-super {p0, p1}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;->onScaleBegin(Landroid/view/ScaleGestureDetector;)Z

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    .line 3211
    iput v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->mScaleFactor:F

    .line 3212
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->mNewCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->mlastScreenUpdateCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->mOldCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    .line 3213
    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontSizeCategory;->ordinal()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->initFontSize:I

    int-to-float v0, v0

    .line 3214
    iput v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->lastCalculatedFontSize:F

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .locals 2

    .line 3221
    invoke-static {}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$2200()Ljava/lang/String;

    move-result-object v0

    const-string v1, "readium2ss onScaleEnd"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3222
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->mlastScreenUpdateCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->mNewCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    if-eq v0, v1, :cond_0

    .line 3223
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->updateFontSizeHandler:Landroid/os/Handler;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->updateFontSizeTask:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener$UpdateDocumentFontSizeTask;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 3224
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;->mNewCategory:Lde/telekom/epub/ui/types/FontSizeCategory;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->onFontSizeChanged(Lde/telekom/epub/ui/types/FontSizeCategory;)V

    .line 3226
    :cond_0
    invoke-super {p0, p1}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;->onScaleEnd(Landroid/view/ScaleGestureDetector;)V

    return-void
.end method
