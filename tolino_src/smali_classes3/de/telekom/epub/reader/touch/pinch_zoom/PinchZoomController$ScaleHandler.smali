.class Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;
.super Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;
.source "PinchZoomController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ScaleHandler"
.end annotation


# instance fields
.field private SCALE_SUM_THRESHOLD:I

.field private final SPAN_NOISE_THRESHOLD:I

.field private lastSpan:D

.field final synthetic this$0:Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;


# direct methods
.method public constructor <init>(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;Landroid/content/Context;)V
    .locals 2

    .line 71
    iput-object p1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->this$0:Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;

    invoke-direct {p0}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;-><init>()V

    const/4 p1, 0x5

    .line 67
    iput p1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->SPAN_NOISE_THRESHOLD:I

    const-wide/16 v0, 0x0

    .line 69
    iput-wide v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->lastSpan:D

    .line 72
    invoke-virtual {p0, p2}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->setScaleSumThreshold(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 6

    .line 89
    invoke-super {p0, p1}, Landroid/view/ScaleGestureDetector$SimpleOnScaleGestureListener;->onScale(Landroid/view/ScaleGestureDetector;)Z

    .line 90
    iget-wide v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->lastSpan:D

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getCurrentSpan()F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const/4 v2, 0x1

    const-wide/high16 v3, 0x4014000000000000L    # 5.0

    cmpg-double v5, v0, v3

    if-gez v5, :cond_0

    return v2

    .line 95
    :cond_0
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 97
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->this$0:Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;

    invoke-static {v0}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->access$008(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;)F

    goto :goto_0

    .line 99
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->this$0:Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;

    invoke-static {v0}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->access$010(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;)F

    .line 103
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->this$0:Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;

    invoke-static {v0}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->access$000(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;)F

    move-result v0

    iget v1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->SCALE_SUM_THRESHOLD:I

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->this$0:Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;

    invoke-static {v0}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->access$000(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;)F

    move-result v0

    iget v1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->SCALE_SUM_THRESHOLD:I

    neg-int v1, v1

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_3

    :cond_2
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->this$0:Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;

    invoke-static {v0}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->access$100(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;)Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_3

    .line 104
    iget-object p1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->this$0:Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;

    invoke-static {p1}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->access$200(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;)V

    .line 105
    iget-object p1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->this$0:Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;

    invoke-static {p1}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->access$300(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;)V

    return v2

    .line 110
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->this$0:Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;

    invoke-static {v0}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->access$000(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;)F

    move-result v0

    iget v1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->SCALE_SUM_THRESHOLD:I

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_4

    .line 111
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->this$0:Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;

    invoke-static {v0}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->access$200(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;)V

    .line 112
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->this$0:Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;

    invoke-static {v0}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->access$400(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;)Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    move-result-object v1

    iget v1, v1, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->value:F

    invoke-static {v2, v1}, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->getNextNextSizeOption(ZF)Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->access$402(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;)Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    goto :goto_1

    .line 113
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->this$0:Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;

    invoke-static {v0}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->access$000(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;)F

    move-result v0

    iget v1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->SCALE_SUM_THRESHOLD:I

    neg-int v1, v1

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_5

    .line 114
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->this$0:Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;

    invoke-static {v0}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->access$200(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;)V

    .line 115
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->this$0:Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;

    const/4 v1, 0x0

    invoke-static {v0}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->access$400(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;)Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    move-result-object v3

    iget v3, v3, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->value:F

    invoke-static {v1, v3}, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->getNextNextSizeOption(ZF)Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->access$402(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;)Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    .line 118
    :cond_5
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->this$0:Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;

    invoke-static {v0}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->access$100(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;)Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->this$0:Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;

    invoke-static {v1}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->access$400(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;)Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->setCurrentHighlightedActive(Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;)V

    .line 120
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getCurrentSpan()F

    move-result p1

    float-to-double v0, p1

    iput-wide v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->lastSpan:D

    return v2
.end method

.method public setScaleSumThreshold(Landroid/content/Context;)V
    .locals 1

    .line 84
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float p1, p1

    const/high16 v0, 0x43200000    # 160.0f

    div-float/2addr p1, v0

    const/high16 v0, 0x40800000    # 4.0f

    mul-float p1, p1, v0

    float-to-int p1, p1

    iput p1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;->SCALE_SUM_THRESHOLD:I

    return-void
.end method
