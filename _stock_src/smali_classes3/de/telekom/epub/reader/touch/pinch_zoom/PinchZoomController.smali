.class public Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;
.super Ljava/lang/Object;
.source "PinchZoomController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;
    }
.end annotation


# instance fields
.field private currentCategory:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

.field private currentFontSize:F

.field private final fontScalingView:Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;

.field private final iMenuPresenter:Lde/telekom/epub/reader/menu/IMenuPresenter;

.field private final scaleGestureDetector:Landroid/view/ScaleGestureDetector;

.field private scaleSum:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Lde/telekom/epub/reader/menu/IMenuPresenter;)V
    .locals 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p2, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->iMenuPresenter:Lde/telekom/epub/reader/menu/IMenuPresenter;

    .line 26
    new-instance p2, Landroid/view/ScaleGestureDetector;

    new-instance v0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController$ScaleHandler;-><init>(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;Landroid/content/Context;)V

    invoke-direct {p2, p1, v0}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object p2, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->scaleGestureDetector:Landroid/view/ScaleGestureDetector;

    .line 27
    check-cast p1, Landroid/app/Activity;

    const p2, 0x7f080511

    invoke-virtual {p1, p2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;

    iput-object p1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->fontScalingView:Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;

    const/4 p2, 0x0

    .line 28
    iput p2, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->scaleSum:F

    const/16 p2, 0x8

    .line 29
    invoke-virtual {p1, p2}, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->setVisibility(I)V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;)F
    .locals 0

    .line 15
    iget p0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->scaleSum:F

    return p0
.end method

.method static synthetic access$008(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;)F
    .locals 2

    .line 15
    iget v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->scaleSum:F

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->scaleSum:F

    return v0
.end method

.method static synthetic access$010(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;)F
    .locals 2

    .line 15
    iget v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->scaleSum:F

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float v1, v0, v1

    iput v1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->scaleSum:F

    return v0
.end method

.method static synthetic access$100(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;)Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;
    .locals 0

    .line 15
    iget-object p0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->fontScalingView:Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->resetScaleSum()V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->showPinchZoomUI()V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;)Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;
    .locals 0

    .line 15
    iget-object p0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->currentCategory:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    return-object p0
.end method

.method static synthetic access$402(Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;)Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;
    .locals 0

    .line 15
    iput-object p1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->currentCategory:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    return-object p1
.end method

.method private resetScaleSum()V
    .locals 1

    const/4 v0, 0x0

    .line 62
    iput v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->scaleSum:F

    return-void
.end method

.method private showPinchZoomUI()V
    .locals 2

    .line 42
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    .line 43
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->fontScalingView:Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->setVisibility(I)V

    .line 44
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->fontScalingView:Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;

    iget-object v1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->currentCategory:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->setCurrentHighlightedActive(Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;)V

    return-void
.end method

.method private updateEngineFontSize()V
    .locals 2

    .line 56
    iget v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->currentFontSize:F

    iget-object v1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->currentCategory:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    iget v1, v1, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->value:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_0

    .line 57
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->iMenuPresenter:Lde/telekom/epub/reader/menu/IMenuPresenter;

    iget-object v1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->currentCategory:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    iget v1, v1, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->value:F

    invoke-interface {v0, v1}, Lde/telekom/epub/reader/menu/IMenuPresenter;->onFontSizeChanged(F)V

    :cond_0
    return-void
.end method


# virtual methods
.method public handleScaleEnd()V
    .locals 2

    .line 48
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->fontScalingView:Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;

    invoke-virtual {v0}, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 49
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->fontScalingView:Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/touch/pinch_zoom/FontScalingView;->setVisibility(I)V

    .line 50
    invoke-direct {p0}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->resetScaleSum()V

    .line 51
    invoke-direct {p0}, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->updateEngineFontSize()V

    :cond_0
    return-void
.end method

.method public handleScaleMove(Landroid/view/MotionEvent;)V
    .locals 1

    .line 38
    iget-object v0, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->scaleGestureDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    return-void
.end method

.method public setCurrentFontSize(F)V
    .locals 0

    .line 33
    iput p1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->currentFontSize:F

    .line 34
    invoke-static {p1}, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->getOptionFromFloat(F)Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/reader/touch/pinch_zoom/PinchZoomController;->currentCategory:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    return-void
.end method
