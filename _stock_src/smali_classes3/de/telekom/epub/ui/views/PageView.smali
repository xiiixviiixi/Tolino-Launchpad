.class public Lde/telekom/epub/ui/views/PageView;
.super Landroid/view/View;
.source "PageView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/views/PageView$RefreshTimer;,
        Lde/telekom/epub/ui/views/PageView$TilesListener;,
        Lde/telekom/epub/ui/views/PageView$PageDrawableFunction;,
        Lde/telekom/epub/ui/views/PageView$OnDogearClickedListener;
    }
.end annotation


# static fields
.field public static final ALIGN_AROUND_ZOOMED_AREA:I = 0x3

.field public static final ALIGN_FILL:I = 0x2

.field public static final ALIGN_FIT:I = 0x1

.field public static final ALIGN_UNKNOWN:I = 0x0

.field public static final DIRECTION_BOTH:I = -0x1

.field public static final DIRECTION_HORIZONTAL:I = 0x0

.field public static final DIRECTION_VERTICAL:I = 0x1

.field private static final DRAG_BOUNDARY:I = 0xa

.field private static final FASTTURN_REFRESH_DELAY:I = 0x5dc

.field private static final FASTTURN_THRESHOLD:J = 0x5dcL

.field private static final LOG_TAG:Ljava/lang/String;

.field public static final MSG_LINK_TAPPED:I = 0x0

.field public static final PAGEOVERLAPPING:I

.field public static final PINCHZOOM_FACTOR:F = 1.25f

.field private static final TOUCH_DIRECTION_LEFT:I = 0x1

.field private static final TOUCH_DIRECTION_RIGHT:I = 0x2

.field public static final ZOOM_BASE:I = 0x3e8

.field public static final ZOOM_BOARDER:I

.field public static ZOOM_DOUBLE_TAP:F = 0.0f

.field private static final ZOOM_DOUBLE_TAP_FACTOR:I = 0x2

.field public static ZOOM_MAX:F = 0.0f

.field private static final ZOOM_MAX_FACTOR:F = 5.0f

.field private static ZOOM_STEP:F


# instance fields
.field private alignMode:I

.field private bLandscape:Z

.field private bottomEndReached:Z

.field private broadFormat:Z

.field private cancelRefreshTimer:Z

.field private context:Landroid/content/Context;

.field private counterFastTurnedPagesBeforeEnteringMode:I

.field private currentOverallHeight:D

.field private currentOverallWidth:D

.field private currentPageLocation:Ljava/lang/String;

.field private currentPageNumber:I

.field private currentPageX:I

.field private currentPageY:I

.field private currentStartPageNum:D

.field private document:Lde/telekom/epub/dom/interfaces/Document;

.field private dogearClickedListener:Lde/telekom/epub/ui/views/PageView$OnDogearClickedListener;

.field private dogearsEnabled:Z

.field private inFastTurnMode:Z

.field private isLayouted:Z

.field private isStarted:Z

.field private lastRefreshTimestamp:J

.field private leftEndReached:Z

.field private final onLayoutViewPort:Landroid/graphics/Rect;

.field private onPageChangedListener:Lde/telekom/epub/ui/interfaces/OnPageChangedListener;

.field private pageCount:D

.field private pageCountHorizontal:I

.field private pageCountVertical:I

.field private pageDrawables:[Lde/telekom/epub/ui/drawable/PageDrawable;

.field private pageNumberPaint:Landroid/graphics/Paint;

.field private pageOverlapping:I

.field private pageRenderingFinished:Lde/telekom/epub/ui/listeners/PageRenderingFinished;

.field private pageRowHeight:[D

.field private ratioFill:D

.field private ratioFit:D

.field private refreshCounter:I

.field private final refreshRate:I

.field final refreshTimer:Lde/telekom/epub/ui/views/PageView$RefreshTimer;

.field private rightEndReached:Z

.field private setStartPosition:Z

.field private setStartingPageHandler:Landroid/os/Handler;

.field private setStartingPageRunnable:Ljava/lang/Runnable;

.field private tileCountHorizontal:I

.field private tileCountVertical:I

.field private tilesProvider:Lde/telekom/epub/provider/BitmapTilesProvider;

.field private topEndReached:Z

.field private zoomFactor:F

.field private zoomLevel:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 151
    const-class v0, Lde/telekom/epub/ui/views/PageView;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/views/PageView;->LOG_TAG:Ljava/lang/String;

    const/high16 v0, 0x447a0000    # 1000.0f

    .line 153
    sput v0, Lde/telekom/epub/ui/views/PageView;->ZOOM_STEP:F

    const/high16 v0, 0x44fa0000    # 2000.0f

    .line 157
    sput v0, Lde/telekom/epub/ui/views/PageView;->ZOOM_DOUBLE_TAP:F

    const v0, 0x45dac000    # 7000.0f

    .line 160
    sput v0, Lde/telekom/epub/ui/views/PageView;->ZOOM_MAX:F

    .line 171
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 172
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f06024b

    .line 173
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    sput v0, Lde/telekom/epub/ui/views/PageView;->ZOOM_BOARDER:I

    .line 178
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 179
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f06024a

    .line 180
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    sput v0, Lde/telekom/epub/ui/views/PageView;->PAGEOVERLAPPING:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 347
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 184
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/PageView;->onLayoutViewPort:Landroid/graphics/Rect;

    const/4 v0, 0x1

    .line 190
    iput v0, p0, Lde/telekom/epub/ui/views/PageView;->tileCountVertical:I

    .line 192
    iput v0, p0, Lde/telekom/epub/ui/views/PageView;->tileCountHorizontal:I

    const-wide/high16 v1, -0x4010000000000000L    # -1.0

    .line 194
    iput-wide v1, p0, Lde/telekom/epub/ui/views/PageView;->pageCount:D

    .line 196
    iput v0, p0, Lde/telekom/epub/ui/views/PageView;->pageCountVertical:I

    .line 198
    iput v0, p0, Lde/telekom/epub/ui/views/PageView;->pageCountHorizontal:I

    const/16 v3, 0x3e8

    .line 200
    iput v3, p0, Lde/telekom/epub/ui/views/PageView;->zoomLevel:I

    .line 202
    iput-wide v1, p0, Lde/telekom/epub/ui/views/PageView;->currentStartPageNum:D

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    .line 208
    iput-wide v1, p0, Lde/telekom/epub/ui/views/PageView;->ratioFit:D

    .line 210
    iput-wide v1, p0, Lde/telekom/epub/ui/views/PageView;->ratioFill:D

    const/4 v1, 0x0

    .line 212
    iput v1, p0, Lde/telekom/epub/ui/views/PageView;->alignMode:I

    new-array v2, v0, [D

    .line 213
    iput-object v2, p0, Lde/telekom/epub/ui/views/PageView;->pageRowHeight:[D

    .line 214
    iput v1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    .line 215
    iput v1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    const/high16 v2, 0x3f800000    # 1.0f

    .line 216
    iput v2, p0, Lde/telekom/epub/ui/views/PageView;->zoomFactor:F

    .line 218
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lde/telekom/epub/ui/views/PageView;->pageNumberPaint:Landroid/graphics/Paint;

    .line 219
    iget v2, p0, Lde/telekom/epub/ui/views/PageView;->pageCountVertical:I

    iget v3, p0, Lde/telekom/epub/ui/views/PageView;->pageCountHorizontal:I

    mul-int v2, v2, v3

    new-array v2, v2, [Lde/telekom/epub/ui/drawable/PageDrawable;

    iput-object v2, p0, Lde/telekom/epub/ui/views/PageView;->pageDrawables:[Lde/telekom/epub/ui/drawable/PageDrawable;

    .line 224
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/PageView;->dogearsEnabled:Z

    .line 228
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/PageView;->isLayouted:Z

    .line 230
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/PageView;->bLandscape:Z

    .line 231
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/PageView;->isStarted:Z

    .line 237
    sget v2, Lde/telekom/epub/ui/views/PageView;->PAGEOVERLAPPING:I

    iput v2, p0, Lde/telekom/epub/ui/views/PageView;->pageOverlapping:I

    .line 238
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->leftEndReached:Z

    .line 239
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/PageView;->rightEndReached:Z

    .line 240
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->topEndReached:Z

    .line 241
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/PageView;->bottomEndReached:Z

    const-wide/16 v2, 0x0

    .line 247
    iput-wide v2, p0, Lde/telekom/epub/ui/views/PageView;->lastRefreshTimestamp:J

    .line 248
    new-instance v0, Lde/telekom/epub/ui/views/PageView$RefreshTimer;

    const/16 v2, 0x5dc

    invoke-direct {v0, p0, p0, v2}, Lde/telekom/epub/ui/views/PageView$RefreshTimer;-><init>(Lde/telekom/epub/ui/views/PageView;Landroid/view/View;I)V

    iput-object v0, p0, Lde/telekom/epub/ui/views/PageView;->refreshTimer:Lde/telekom/epub/ui/views/PageView$RefreshTimer;

    .line 250
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/PageView;->inFastTurnMode:Z

    .line 251
    iput v1, p0, Lde/telekom/epub/ui/views/PageView;->refreshCounter:I

    .line 252
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    .line 253
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefsRefreshrate()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/PageView;->refreshRate:I

    .line 254
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/PageView;->cancelRefreshTimer:Z

    .line 256
    iput v1, p0, Lde/telekom/epub/ui/views/PageView;->counterFastTurnedPagesBeforeEnteringMode:I

    .line 1189
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/PageView;->setStartingPageHandler:Landroid/os/Handler;

    .line 1190
    new-instance v0, Lde/telekom/epub/ui/views/PageView$6;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/views/PageView$6;-><init>(Lde/telekom/epub/ui/views/PageView;)V

    iput-object v0, p0, Lde/telekom/epub/ui/views/PageView;->setStartingPageRunnable:Ljava/lang/Runnable;

    .line 1211
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/PageView;->setStartPosition:Z

    .line 348
    iput-object p1, p0, Lde/telekom/epub/ui/views/PageView;->context:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    .line 362
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 184
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/ui/views/PageView;->onLayoutViewPort:Landroid/graphics/Rect;

    const/4 p2, 0x1

    .line 190
    iput p2, p0, Lde/telekom/epub/ui/views/PageView;->tileCountVertical:I

    .line 192
    iput p2, p0, Lde/telekom/epub/ui/views/PageView;->tileCountHorizontal:I

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    .line 194
    iput-wide v0, p0, Lde/telekom/epub/ui/views/PageView;->pageCount:D

    .line 196
    iput p2, p0, Lde/telekom/epub/ui/views/PageView;->pageCountVertical:I

    .line 198
    iput p2, p0, Lde/telekom/epub/ui/views/PageView;->pageCountHorizontal:I

    const/16 v2, 0x3e8

    .line 200
    iput v2, p0, Lde/telekom/epub/ui/views/PageView;->zoomLevel:I

    .line 202
    iput-wide v0, p0, Lde/telekom/epub/ui/views/PageView;->currentStartPageNum:D

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 208
    iput-wide v0, p0, Lde/telekom/epub/ui/views/PageView;->ratioFit:D

    .line 210
    iput-wide v0, p0, Lde/telekom/epub/ui/views/PageView;->ratioFill:D

    const/4 v0, 0x0

    .line 212
    iput v0, p0, Lde/telekom/epub/ui/views/PageView;->alignMode:I

    new-array v1, p2, [D

    .line 213
    iput-object v1, p0, Lde/telekom/epub/ui/views/PageView;->pageRowHeight:[D

    .line 214
    iput v0, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    .line 215
    iput v0, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    const/high16 v1, 0x3f800000    # 1.0f

    .line 216
    iput v1, p0, Lde/telekom/epub/ui/views/PageView;->zoomFactor:F

    .line 218
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lde/telekom/epub/ui/views/PageView;->pageNumberPaint:Landroid/graphics/Paint;

    .line 219
    iget v1, p0, Lde/telekom/epub/ui/views/PageView;->pageCountVertical:I

    iget v2, p0, Lde/telekom/epub/ui/views/PageView;->pageCountHorizontal:I

    mul-int v1, v1, v2

    new-array v1, v1, [Lde/telekom/epub/ui/drawable/PageDrawable;

    iput-object v1, p0, Lde/telekom/epub/ui/views/PageView;->pageDrawables:[Lde/telekom/epub/ui/drawable/PageDrawable;

    .line 224
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->dogearsEnabled:Z

    .line 228
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->isLayouted:Z

    .line 230
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->bLandscape:Z

    .line 231
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->isStarted:Z

    .line 237
    sget v1, Lde/telekom/epub/ui/views/PageView;->PAGEOVERLAPPING:I

    iput v1, p0, Lde/telekom/epub/ui/views/PageView;->pageOverlapping:I

    .line 238
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/PageView;->leftEndReached:Z

    .line 239
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->rightEndReached:Z

    .line 240
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/PageView;->topEndReached:Z

    .line 241
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->bottomEndReached:Z

    const-wide/16 v1, 0x0

    .line 247
    iput-wide v1, p0, Lde/telekom/epub/ui/views/PageView;->lastRefreshTimestamp:J

    .line 248
    new-instance p2, Lde/telekom/epub/ui/views/PageView$RefreshTimer;

    const/16 v1, 0x5dc

    invoke-direct {p2, p0, p0, v1}, Lde/telekom/epub/ui/views/PageView$RefreshTimer;-><init>(Lde/telekom/epub/ui/views/PageView;Landroid/view/View;I)V

    iput-object p2, p0, Lde/telekom/epub/ui/views/PageView;->refreshTimer:Lde/telekom/epub/ui/views/PageView$RefreshTimer;

    .line 250
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->inFastTurnMode:Z

    .line 251
    iput v0, p0, Lde/telekom/epub/ui/views/PageView;->refreshCounter:I

    .line 252
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p2

    .line 253
    invoke-virtual {p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefsRefreshrate()I

    move-result p2

    iput p2, p0, Lde/telekom/epub/ui/views/PageView;->refreshRate:I

    .line 254
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->cancelRefreshTimer:Z

    .line 256
    iput v0, p0, Lde/telekom/epub/ui/views/PageView;->counterFastTurnedPagesBeforeEnteringMode:I

    .line 1189
    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2}, Landroid/os/Handler;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/ui/views/PageView;->setStartingPageHandler:Landroid/os/Handler;

    .line 1190
    new-instance p2, Lde/telekom/epub/ui/views/PageView$6;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/views/PageView$6;-><init>(Lde/telekom/epub/ui/views/PageView;)V

    iput-object p2, p0, Lde/telekom/epub/ui/views/PageView;->setStartingPageRunnable:Ljava/lang/Runnable;

    .line 1211
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->setStartPosition:Z

    .line 363
    iput-object p1, p0, Lde/telekom/epub/ui/views/PageView;->context:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 379
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 184
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/views/PageView;->onLayoutViewPort:Landroid/graphics/Rect;

    const/4 p1, 0x1

    .line 190
    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->tileCountVertical:I

    .line 192
    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->tileCountHorizontal:I

    const-wide/high16 p2, -0x4010000000000000L    # -1.0

    .line 194
    iput-wide p2, p0, Lde/telekom/epub/ui/views/PageView;->pageCount:D

    .line 196
    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->pageCountVertical:I

    .line 198
    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->pageCountHorizontal:I

    const/16 v0, 0x3e8

    .line 200
    iput v0, p0, Lde/telekom/epub/ui/views/PageView;->zoomLevel:I

    .line 202
    iput-wide p2, p0, Lde/telekom/epub/ui/views/PageView;->currentStartPageNum:D

    const-wide/high16 p2, 0x3ff0000000000000L    # 1.0

    .line 208
    iput-wide p2, p0, Lde/telekom/epub/ui/views/PageView;->ratioFit:D

    .line 210
    iput-wide p2, p0, Lde/telekom/epub/ui/views/PageView;->ratioFill:D

    const/4 p2, 0x0

    .line 212
    iput p2, p0, Lde/telekom/epub/ui/views/PageView;->alignMode:I

    new-array p3, p1, [D

    .line 213
    iput-object p3, p0, Lde/telekom/epub/ui/views/PageView;->pageRowHeight:[D

    .line 214
    iput p2, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    .line 215
    iput p2, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    const/high16 p3, 0x3f800000    # 1.0f

    .line 216
    iput p3, p0, Lde/telekom/epub/ui/views/PageView;->zoomFactor:F

    .line 218
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3, p1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p3, p0, Lde/telekom/epub/ui/views/PageView;->pageNumberPaint:Landroid/graphics/Paint;

    .line 219
    iget p3, p0, Lde/telekom/epub/ui/views/PageView;->pageCountVertical:I

    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->pageCountHorizontal:I

    mul-int p3, p3, v0

    new-array p3, p3, [Lde/telekom/epub/ui/drawable/PageDrawable;

    iput-object p3, p0, Lde/telekom/epub/ui/views/PageView;->pageDrawables:[Lde/telekom/epub/ui/drawable/PageDrawable;

    .line 224
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/PageView;->dogearsEnabled:Z

    .line 228
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/PageView;->isLayouted:Z

    .line 230
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/PageView;->bLandscape:Z

    .line 231
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/PageView;->isStarted:Z

    .line 237
    sget p3, Lde/telekom/epub/ui/views/PageView;->PAGEOVERLAPPING:I

    iput p3, p0, Lde/telekom/epub/ui/views/PageView;->pageOverlapping:I

    .line 238
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/PageView;->leftEndReached:Z

    .line 239
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/PageView;->rightEndReached:Z

    .line 240
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/PageView;->topEndReached:Z

    .line 241
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/PageView;->bottomEndReached:Z

    const-wide/16 v0, 0x0

    .line 247
    iput-wide v0, p0, Lde/telekom/epub/ui/views/PageView;->lastRefreshTimestamp:J

    .line 248
    new-instance p1, Lde/telekom/epub/ui/views/PageView$RefreshTimer;

    const/16 p3, 0x5dc

    invoke-direct {p1, p0, p0, p3}, Lde/telekom/epub/ui/views/PageView$RefreshTimer;-><init>(Lde/telekom/epub/ui/views/PageView;Landroid/view/View;I)V

    iput-object p1, p0, Lde/telekom/epub/ui/views/PageView;->refreshTimer:Lde/telekom/epub/ui/views/PageView$RefreshTimer;

    .line 250
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/PageView;->inFastTurnMode:Z

    .line 251
    iput p2, p0, Lde/telekom/epub/ui/views/PageView;->refreshCounter:I

    .line 252
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    .line 253
    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefsRefreshrate()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->refreshRate:I

    .line 254
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/PageView;->cancelRefreshTimer:Z

    .line 256
    iput p2, p0, Lde/telekom/epub/ui/views/PageView;->counterFastTurnedPagesBeforeEnteringMode:I

    .line 1189
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/views/PageView;->setStartingPageHandler:Landroid/os/Handler;

    .line 1190
    new-instance p1, Lde/telekom/epub/ui/views/PageView$6;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/views/PageView$6;-><init>(Lde/telekom/epub/ui/views/PageView;)V

    iput-object p1, p0, Lde/telekom/epub/ui/views/PageView;->setStartingPageRunnable:Ljava/lang/Runnable;

    .line 1211
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/PageView;->setStartPosition:Z

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/views/PageView;)D
    .locals 2

    .line 58
    iget-wide v0, p0, Lde/telekom/epub/ui/views/PageView;->currentStartPageNum:D

    return-wide v0
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/views/PageView;)I
    .locals 0

    .line 58
    iget p0, p0, Lde/telekom/epub/ui/views/PageView;->pageCountHorizontal:I

    return p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/views/PageView;)I
    .locals 0

    .line 58
    iget p0, p0, Lde/telekom/epub/ui/views/PageView;->pageCountVertical:I

    return p0
.end method

.method static synthetic access$300()Ljava/lang/String;
    .locals 1

    .line 58
    sget-object v0, Lde/telekom/epub/ui/views/PageView;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/views/PageView;)Lde/telekom/epub/provider/BitmapTilesProvider;
    .locals 0

    .line 58
    iget-object p0, p0, Lde/telekom/epub/ui/views/PageView;->tilesProvider:Lde/telekom/epub/provider/BitmapTilesProvider;

    return-object p0
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/views/PageView;)Z
    .locals 0

    .line 58
    iget-boolean p0, p0, Lde/telekom/epub/ui/views/PageView;->inFastTurnMode:Z

    return p0
.end method

.method static synthetic access$502(Lde/telekom/epub/ui/views/PageView;Z)Z
    .locals 0

    .line 58
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/PageView;->inFastTurnMode:Z

    return p1
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/views/PageView;)Z
    .locals 0

    .line 58
    iget-boolean p0, p0, Lde/telekom/epub/ui/views/PageView;->cancelRefreshTimer:Z

    return p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/views/PageView;)Lde/telekom/epub/ui/listeners/PageRenderingFinished;
    .locals 0

    .line 58
    iget-object p0, p0, Lde/telekom/epub/ui/views/PageView;->pageRenderingFinished:Lde/telekom/epub/ui/listeners/PageRenderingFinished;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/views/PageView;)Ljava/lang/String;
    .locals 0

    .line 58
    iget-object p0, p0, Lde/telekom/epub/ui/views/PageView;->currentPageLocation:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/views/PageView;)I
    .locals 0

    .line 58
    iget p0, p0, Lde/telekom/epub/ui/views/PageView;->currentPageNumber:I

    return p0
.end method

.method private createPageDrawable()Lde/telekom/epub/ui/drawable/PageDrawable;
    .locals 4

    .line 435
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView;->tilesProvider:Lde/telekom/epub/provider/BitmapTilesProvider;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 439
    :cond_0
    new-instance v0, Lde/telekom/epub/ui/drawable/PageDrawable;

    iget-object v1, p0, Lde/telekom/epub/ui/views/PageView;->tilesProvider:Lde/telekom/epub/provider/BitmapTilesProvider;

    iget-object v2, p0, Lde/telekom/epub/ui/views/PageView;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f050081

    .line 440
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    iget-object v3, p0, Lde/telekom/epub/ui/views/PageView;->pageRenderingFinished:Lde/telekom/epub/ui/listeners/PageRenderingFinished;

    invoke-direct {v0, p0, v1, v2, v3}, Lde/telekom/epub/ui/drawable/PageDrawable;-><init>(Landroid/view/View;Lde/telekom/epub/provider/BitmapTilesProvider;ILde/telekom/epub/ui/listeners/PageRenderingFinished;)V

    .line 442
    iget v1, p0, Lde/telekom/epub/ui/views/PageView;->tileCountHorizontal:I

    iget v2, p0, Lde/telekom/epub/ui/views/PageView;->tileCountVertical:I

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/drawable/PageDrawable;->setTilesPerPage(II)V

    .line 443
    iget-object v1, p0, Lde/telekom/epub/ui/views/PageView;->pageNumberPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/drawable/PageDrawable;->setPageNumberPaint(Landroid/graphics/Paint;)V

    return-object v0
.end method

.method private drawPages(Landroid/graphics/Canvas;)V
    .locals 1

    .line 472
    new-instance v0, Lde/telekom/epub/ui/views/PageView$2;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/views/PageView$2;-><init>(Lde/telekom/epub/ui/views/PageView;Landroid/graphics/Canvas;)V

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/views/PageView;->iterateOverPageDrawables(Lde/telekom/epub/ui/views/PageView$PageDrawableFunction;)V

    return-void
.end method

.method private getStatusbarHeight()I
    .locals 2

    .line 1765
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView;->context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    .line 1766
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 1767
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 1768
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 1769
    iget v0, v1, Landroid/graphics/Rect;->top:I

    return v0
.end method

.method private getTouchDirection(Landroid/view/MotionEvent;Landroid/view/MotionEvent;)I
    .locals 0

    .line 582
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x2

    return p1
.end method

.method private invalidate_dragBy()V
    .locals 2

    .line 542
    sget-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->A2_MODE_WAIT_MONOCHROME:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v0, v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    const/4 v1, 0x0

    invoke-static {p0, v1, v0}, Lde/telekom/epub/utils/ScreenHelper;->refreshPartial(Landroid/view/View;ZI)V

    return-void
.end method

.method private isNearLeftBoundary()Z
    .locals 3

    const/4 v0, 0x0

    .line 716
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/ui/views/PageView;->pageDrawables:[Lde/telekom/epub/ui/drawable/PageDrawable;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    .line 718
    invoke-virtual {v1}, Lde/telekom/epub/ui/drawable/PageDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->left:I
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v2, 0xa

    if-ge v1, v2, :cond_0

    const/16 v2, -0xa

    if-le v1, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :catch_0
    move-exception v1

    .line 725
    invoke-static {v1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return v0
.end method

.method private isNearRightBoundary()Z
    .locals 5

    .line 736
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getWidth()I

    move-result v0

    const/4 v1, 0x0

    .line 739
    :try_start_0
    iget-object v2, p0, Lde/telekom/epub/ui/views/PageView;->pageDrawables:[Lde/telekom/epub/ui/drawable/PageDrawable;

    array-length v2, v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    .line 740
    iget v4, p0, Lde/telekom/epub/ui/views/PageView;->pageCountHorizontal:I

    if-ge v2, v4, :cond_0

    goto :goto_0

    :cond_0
    iget v2, p0, Lde/telekom/epub/ui/views/PageView;->pageCountHorizontal:I

    .line 743
    :goto_0
    iget-object v4, p0, Lde/telekom/epub/ui/views/PageView;->pageDrawables:[Lde/telekom/epub/ui/drawable/PageDrawable;

    aget-object v2, v4, v2

    if-eqz v2, :cond_1

    .line 745
    invoke-virtual {v2}, Lde/telekom/epub/ui/drawable/PageDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->right:I
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v4, v0, -0xa

    if-le v2, v4, :cond_1

    add-int/lit8 v0, v0, 0xa

    if-ge v2, v0, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :catch_0
    move-exception v0

    .line 752
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    :cond_1
    :goto_1
    return v1
.end method

.method private iterateOverPageDrawables(Lde/telekom/epub/ui/views/PageView$PageDrawableFunction;)V
    .locals 3

    .line 773
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView;->pageDrawables:[Lde/telekom/epub/ui/drawable/PageDrawable;

    if-eqz v0, :cond_1

    array-length v0, v0

    if-lez v0, :cond_1

    const/4 v0, 0x0

    .line 775
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/views/PageView;->pageDrawables:[Lde/telekom/epub/ui/drawable/PageDrawable;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 776
    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    .line 778
    invoke-interface {p1, v1}, Lde/telekom/epub/ui/views/PageView$PageDrawableFunction;->execute(Lde/telekom/epub/ui/drawable/PageDrawable;)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private mapDragPoint(Landroid/graphics/Point;)V
    .locals 4

    .line 786
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 787
    iget v1, p0, Lde/telekom/epub/ui/views/PageView;->zoomFactor:F

    iget v2, p1, Landroid/graphics/Point;->x:I

    int-to-float v2, v2

    iget p1, p1, Landroid/graphics/Point;->y:I

    int-to-float p1, p1

    invoke-virtual {v0, v1, v1, v2, p1}, Landroid/graphics/Matrix;->setScale(FFFF)V

    const/4 p1, 0x2

    new-array p1, p1, [F

    .line 788
    iget v1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    int-to-float v1, v1

    const/4 v2, 0x0

    aput v1, p1, v2

    iget v1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    int-to-float v1, v1

    const/4 v3, 0x1

    aput v1, p1, v3

    .line 791
    invoke-virtual {v0, p1}, Landroid/graphics/Matrix;->mapPoints([F)V

    .line 792
    aget v0, p1, v2

    float-to-int v0, v0

    iput v0, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    .line 793
    aget p1, p1, v3

    float-to-int p1, p1

    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    return-void
.end method

.method private prerender(Landroid/graphics/Rect;D)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 1064
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->isLayouted:Z

    if-eqz v0, :cond_3

    const-wide/16 v0, 0x0

    cmpg-double v2, p2, v0

    if-ltz v2, :cond_3

    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->getPageCount()D

    move-result-wide v0

    cmpl-double v2, p2, v0

    if-ltz v2, :cond_0

    goto :goto_0

    .line 1068
    :cond_0
    iput-wide p2, p0, Lde/telekom/epub/ui/views/PageView;->currentStartPageNum:D

    .line 1070
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PageView;->updateOverallPageSizes()V

    .line 1071
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PageView;->updateZoomRatio()V

    .line 1072
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->resetTranslation()V

    .line 1073
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PageView;->updatePages()V

    if-eqz p1, :cond_2

    .line 1075
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p2

    if-eqz p2, :cond_2

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p2

    if-eqz p2, :cond_2

    .line 1079
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 1080
    sget-object p2, Lde/telekom/epub/ui/views/PageView;->LOG_TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Pre-rendering page view "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Lde/telekom/epub/ui/views/PageView;->currentStartPageNum:D

    invoke-virtual {p3, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v0, " for "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1083
    :cond_1
    new-instance p2, Lde/telekom/epub/ui/views/PageView$4;

    invoke-direct {p2, p0, p1}, Lde/telekom/epub/ui/views/PageView$4;-><init>(Lde/telekom/epub/ui/views/PageView;Landroid/graphics/Rect;)V

    invoke-direct {p0, p2}, Lde/telekom/epub/ui/views/PageView;->iterateOverPageDrawables(Lde/telekom/epub/ui/views/PageView$PageDrawableFunction;)V

    return-void

    .line 1076
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "View port must not be null or of zero size!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_0
    return-void
.end method

.method private resetDogears()V
    .locals 1

    .line 1106
    new-instance v0, Lde/telekom/epub/ui/views/PageView$5;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/views/PageView$5;-><init>(Lde/telekom/epub/ui/views/PageView;)V

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/views/PageView;->iterateOverPageDrawables(Lde/telekom/epub/ui/views/PageView$PageDrawableFunction;)V

    return-void
.end method

.method private updateOverallPageSizes()V
    .locals 15

    .line 1436
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz v0, :cond_2

    const-wide/16 v0, 0x0

    .line 1439
    iput-wide v0, p0, Lde/telekom/epub/ui/views/PageView;->currentOverallWidth:D

    .line 1440
    iput-wide v0, p0, Lde/telekom/epub/ui/views/PageView;->currentOverallHeight:D

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 1447
    :goto_0
    iget v5, p0, Lde/telekom/epub/ui/views/PageView;->pageCountVertical:I

    if-ge v3, v5, :cond_2

    move-wide v6, v0

    move-wide v8, v6

    const/4 v5, 0x0

    .line 1452
    :goto_1
    iget v10, p0, Lde/telekom/epub/ui/views/PageView;->pageCountHorizontal:I

    if-ge v5, v10, :cond_1

    .line 1454
    iget-wide v10, p0, Lde/telekom/epub/ui/views/PageView;->currentStartPageNum:D

    int-to-double v12, v4

    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v10, v12

    .line 1456
    iget-wide v12, p0, Lde/telekom/epub/ui/views/PageView;->pageCount:D

    cmpg-double v14, v10, v12

    if-gez v14, :cond_0

    .line 1458
    iget-object v12, p0, Lde/telekom/epub/ui/views/PageView;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v12, v10, v11}, Lde/telekom/epub/dom/interfaces/Document;->getPageDimension(D)Lde/telekom/epub/dom/PageDimension;

    move-result-object v10

    if-eqz v10, :cond_0

    .line 1461
    invoke-virtual {v10}, Lde/telekom/epub/dom/PageDimension;->getWidth()D

    move-result-wide v11

    add-double/2addr v8, v11

    .line 1462
    invoke-virtual {v10}, Lde/telekom/epub/dom/PageDimension;->getHeight()D

    move-result-wide v10

    invoke-static {v6, v7, v10, v11}, Ljava/lang/Math;->max(DD)D

    move-result-wide v6

    :cond_0
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 1468
    :cond_1
    iget-object v5, p0, Lde/telekom/epub/ui/views/PageView;->pageRowHeight:[D

    aput-wide v6, v5, v3

    .line 1470
    iget-wide v10, p0, Lde/telekom/epub/ui/views/PageView;->currentOverallWidth:D

    invoke-static {v10, v11, v8, v9}, Ljava/lang/Math;->max(DD)D

    move-result-wide v8

    iput-wide v8, p0, Lde/telekom/epub/ui/views/PageView;->currentOverallWidth:D

    .line 1471
    iget-wide v8, p0, Lde/telekom/epub/ui/views/PageView;->currentOverallHeight:D

    add-double/2addr v8, v6

    iput-wide v8, p0, Lde/telekom/epub/ui/views/PageView;->currentOverallHeight:D

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private updatePages()V
    .locals 14

    .line 1478
    iget-wide v0, p0, Lde/telekom/epub/ui/views/PageView;->currentStartPageNum:D

    const-wide/16 v2, 0x0

    cmpg-double v4, v0, v2

    if-gez v4, :cond_1

    .line 1480
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1481
    sget-object v0, Lde/telekom/epub/ui/views/PageView;->LOG_TAG:Ljava/lang/String;

    const-string v1, "::updatePages() resetting pageNum to 0 as it was invalid(<0)"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    move-wide v0, v2

    .line 1489
    :cond_1
    iget v2, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 1490
    :goto_0
    iget v5, p0, Lde/telekom/epub/ui/views/PageView;->pageCountVertical:I

    if-ge v4, v5, :cond_d

    if-eqz v4, :cond_2

    .line 1493
    iget-object v5, p0, Lde/telekom/epub/ui/views/PageView;->pageRowHeight:[D

    add-int/lit8 v6, v4, -0x1

    aget-wide v6, v5, v6

    invoke-virtual {p0, v6, v7}, Lde/telekom/epub/ui/views/PageView;->scaleDimension(D)I

    move-result v5

    add-int/2addr v2, v5

    .line 1495
    :cond_2
    iget v5, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    const/4 v6, 0x0

    .line 1497
    :goto_1
    iget v7, p0, Lde/telekom/epub/ui/views/PageView;->pageCountHorizontal:I

    if-ge v6, v7, :cond_c

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    if-eqz v6, :cond_3

    .line 1500
    iget-object v9, p0, Lde/telekom/epub/ui/views/PageView;->document:Lde/telekom/epub/dom/interfaces/Document;

    sub-double v10, v0, v7

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v10

    invoke-interface {v9, v10, v11}, Lde/telekom/epub/dom/interfaces/Document;->getPageDimension(D)Lde/telekom/epub/dom/PageDimension;

    move-result-object v9

    if-eqz v9, :cond_3

    .line 1502
    invoke-virtual {v9}, Lde/telekom/epub/dom/PageDimension;->getWidth()D

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Math;->floor(D)D

    move-result-wide v9

    invoke-virtual {p0, v9, v10}, Lde/telekom/epub/ui/views/PageView;->scaleDimension(D)I

    move-result v9

    add-int/2addr v5, v9

    .line 1506
    :cond_3
    iget v9, p0, Lde/telekom/epub/ui/views/PageView;->pageCountHorizontal:I

    mul-int v9, v9, v4

    add-int/2addr v9, v6

    .line 1508
    iget-wide v10, p0, Lde/telekom/epub/ui/views/PageView;->pageCount:D

    cmpg-double v12, v0, v10

    if-gez v12, :cond_a

    .line 1510
    iget-object v10, p0, Lde/telekom/epub/ui/views/PageView;->pageDrawables:[Lde/telekom/epub/ui/drawable/PageDrawable;

    aget-object v11, v10, v9

    if-nez v11, :cond_4

    .line 1512
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PageView;->createPageDrawable()Lde/telekom/epub/ui/drawable/PageDrawable;

    move-result-object v11

    aput-object v11, v10, v9

    .line 1513
    iget-object v10, p0, Lde/telekom/epub/ui/views/PageView;->pageDrawables:[Lde/telekom/epub/ui/drawable/PageDrawable;

    aget-object v11, v10, v9

    .line 1515
    :cond_4
    invoke-virtual {v11, v0, v1}, Lde/telekom/epub/ui/drawable/PageDrawable;->setPageNumber(D)V

    .line 1516
    iget v9, p0, Lde/telekom/epub/ui/views/PageView;->zoomLevel:I

    invoke-virtual {v11, v9}, Lde/telekom/epub/ui/drawable/PageDrawable;->setZoomLevel(I)V

    .line 1517
    iget-object v9, p0, Lde/telekom/epub/ui/views/PageView;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v9, v0, v1}, Lde/telekom/epub/dom/interfaces/Document;->getPageDimension(D)Lde/telekom/epub/dom/PageDimension;

    move-result-object v9

    if-eqz v9, :cond_9

    .line 1524
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->isZoomed()Z

    move-result v10

    if-eqz v10, :cond_8

    .line 1526
    iget-boolean v10, p0, Lde/telekom/epub/ui/views/PageView;->leftEndReached:Z

    if-eqz v10, :cond_5

    .line 1527
    sget v10, Lde/telekom/epub/ui/views/PageView;->ZOOM_BOARDER:I

    add-int/2addr v5, v10

    .line 1530
    :cond_5
    iget-boolean v10, p0, Lde/telekom/epub/ui/views/PageView;->rightEndReached:Z

    if-eqz v10, :cond_6

    .line 1531
    sget v10, Lde/telekom/epub/ui/views/PageView;->ZOOM_BOARDER:I

    sub-int/2addr v5, v10

    .line 1535
    :cond_6
    iget-boolean v10, p0, Lde/telekom/epub/ui/views/PageView;->topEndReached:Z

    if-eqz v10, :cond_7

    .line 1536
    sget v10, Lde/telekom/epub/ui/views/PageView;->ZOOM_BOARDER:I

    add-int/2addr v2, v10

    .line 1539
    :cond_7
    iget-boolean v10, p0, Lde/telekom/epub/ui/views/PageView;->bottomEndReached:Z

    if-eqz v10, :cond_8

    .line 1540
    sget v10, Lde/telekom/epub/ui/views/PageView;->ZOOM_BOARDER:I

    sub-int/2addr v2, v10

    .line 1545
    :cond_8
    invoke-virtual {v9}, Lde/telekom/epub/dom/PageDimension;->getWidth()D

    move-result-wide v12

    invoke-virtual {p0, v12, v13}, Lde/telekom/epub/ui/views/PageView;->scaleDimension(D)I

    move-result v10

    add-int/2addr v10, v5

    .line 1546
    invoke-virtual {v9}, Lde/telekom/epub/dom/PageDimension;->getHeight()D

    move-result-wide v12

    invoke-virtual {p0, v12, v13}, Lde/telekom/epub/ui/views/PageView;->scaleDimension(D)I

    move-result v12

    add-int/2addr v12, v2

    .line 1545
    invoke-virtual {v11, v5, v2, v10, v12}, Lde/telekom/epub/ui/drawable/PageDrawable;->setBounds(IIII)V

    .line 1547
    invoke-virtual {v9}, Lde/telekom/epub/dom/PageDimension;->getHeight()D

    move-result-wide v12

    double-to-int v10, v12

    invoke-virtual {v11, v10}, Lde/telekom/epub/ui/drawable/PageDrawable;->setIntrinsicHeight(I)V

    .line 1548
    invoke-virtual {v9}, Lde/telekom/epub/dom/PageDimension;->getWidth()D

    move-result-wide v9

    double-to-int v9, v9

    invoke-virtual {v11, v9}, Lde/telekom/epub/ui/drawable/PageDrawable;->setIntrinsicWidth(I)V

    .line 1555
    :cond_9
    iget-boolean v9, p0, Lde/telekom/epub/ui/views/PageView;->dogearsEnabled:Z

    if-eqz v9, :cond_b

    .line 1556
    invoke-virtual {v11}, Lde/telekom/epub/ui/drawable/PageDrawable;->setDogearRegion()V

    goto :goto_2

    .line 1559
    :cond_a
    iget-object v10, p0, Lde/telekom/epub/ui/views/PageView;->pageDrawables:[Lde/telekom/epub/ui/drawable/PageDrawable;

    const/4 v11, 0x0

    aput-object v11, v10, v9

    :cond_b
    :goto_2
    add-double/2addr v0, v7

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_1

    :cond_c
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :cond_d
    return-void
.end method

.method private updateZoom(Landroid/graphics/PointF;F)V
    .locals 4

    .line 1713
    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    mul-int/lit8 v0, v0, -0x1

    iget v1, p1, Landroid/graphics/PointF;->x:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    add-int/2addr v0, v1

    .line 1714
    iget v1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    mul-int/lit8 v1, v1, -0x1

    iget v2, p1, Landroid/graphics/PointF;->y:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/2addr v1, v2

    .line 1717
    iget v2, p0, Lde/telekom/epub/ui/views/PageView;->zoomFactor:F

    const/4 v3, 0x0

    cmpl-float v2, p2, v2

    if-lez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 1723
    :goto_0
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/views/PageView;->setZoomFactor(F)V

    .line 1725
    iput-boolean v3, p0, Lde/telekom/epub/ui/views/PageView;->leftEndReached:Z

    .line 1726
    iput-boolean v3, p0, Lde/telekom/epub/ui/views/PageView;->rightEndReached:Z

    .line 1727
    iput-boolean v3, p0, Lde/telekom/epub/ui/views/PageView;->topEndReached:Z

    .line 1728
    iput-boolean v3, p0, Lde/telekom/epub/ui/views/PageView;->bottomEndReached:Z

    .line 1730
    iget p2, p0, Lde/telekom/epub/ui/views/PageView;->zoomFactor:F

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float p2, p2, v3

    if-nez p2, :cond_1

    .line 1731
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->resetTranslation()V

    goto :goto_2

    :cond_1
    const/high16 p2, 0x3fa00000    # 1.25f

    if-eqz v2, :cond_2

    int-to-float v0, v0

    mul-float v0, v0, p2

    int-to-float v1, v1

    mul-float v1, v1, p2

    goto :goto_1

    :cond_2
    int-to-float v0, v0

    div-float/2addr v0, p2

    int-to-float v1, v1

    div-float/2addr v1, p2

    .line 1743
    :goto_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getHeight()I

    move-result p2

    int-to-float p2, p2

    iget v2, p1, Landroid/graphics/PointF;->y:F

    div-float/2addr p2, v2

    .line 1744
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    iget p1, p1, Landroid/graphics/PointF;->x:F

    div-float/2addr v2, p1

    .line 1746
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getWidth()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    float-to-int v0, v0

    sub-int/2addr p1, v0

    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    .line 1747
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getHeight()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    float-to-int p2, v1

    sub-int/2addr p1, p2

    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    .line 1751
    :goto_2
    sget p1, Lde/telekom/epub/ui/views/PageView;->PAGEOVERLAPPING:I

    iget p2, p0, Lde/telekom/epub/ui/views/PageView;->zoomFactor:F

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    mul-int p1, p1, p2

    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->pageOverlapping:I

    .line 1754
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PageView;->updatePages()V

    return-void
.end method

.method private updateZoomRatio()V
    .locals 11

    .line 1775
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getWidth()I

    move-result v0

    .line 1776
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getHeight()I

    move-result v1

    .line 1778
    iget-wide v2, p0, Lde/telekom/epub/ui/views/PageView;->currentOverallHeight:D

    const-wide/16 v4, 0x0

    cmpl-double v6, v2, v4

    if-eqz v6, :cond_3

    iget-wide v6, p0, Lde/telekom/epub/ui/views/PageView;->currentOverallWidth:D

    cmpl-double v8, v6, v4

    if-eqz v8, :cond_3

    if-eqz v0, :cond_3

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    int-to-double v4, v0

    .line 1786
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    div-double v8, v4, v6

    int-to-double v0, v1

    .line 1787
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double v2, v0, v2

    mul-double v6, v6, v2

    cmpl-double v10, v6, v4

    if-ltz v10, :cond_1

    .line 1790
    iput-wide v2, p0, Lde/telekom/epub/ui/views/PageView;->ratioFill:D

    .line 1791
    iput-wide v8, p0, Lde/telekom/epub/ui/views/PageView;->ratioFit:D

    goto :goto_0

    .line 1793
    :cond_1
    iput-wide v8, p0, Lde/telekom/epub/ui/views/PageView;->ratioFill:D

    .line 1794
    iput-wide v2, p0, Lde/telekom/epub/ui/views/PageView;->ratioFit:D

    .line 1796
    :goto_0
    iget-boolean v2, p0, Lde/telekom/epub/ui/views/PageView;->bLandscape:Z

    if-eqz v2, :cond_2

    .line 1797
    iput-wide v8, p0, Lde/telekom/epub/ui/views/PageView;->ratioFit:D

    .line 1801
    iget-wide v2, p0, Lde/telekom/epub/ui/views/PageView;->currentOverallHeight:D

    mul-double v2, v2, v8

    cmpg-double v4, v2, v0

    if-gtz v4, :cond_2

    const/4 v0, 0x1

    .line 1802
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->bottomEndReached:Z

    .line 1806
    :cond_2
    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->zoomFactor:F

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/PageView;->setZoomFactor(F)V

    .line 1808
    iget-wide v0, p0, Lde/telekom/epub/ui/views/PageView;->ratioFit:D

    double-to-float v2, v0

    const/high16 v3, 0x447a0000    # 1000.0f

    mul-float v2, v2, v3

    const/high16 v4, 0x40a00000    # 5.0f

    mul-float v2, v2, v4

    sput v2, Lde/telekom/epub/ui/views/PageView;->ZOOM_MAX:F

    double-to-float v2, v0

    mul-float v2, v2, v3

    const/high16 v4, 0x40000000    # 2.0f

    mul-float v2, v2, v4

    .line 1809
    sput v2, Lde/telekom/epub/ui/views/PageView;->ZOOM_DOUBLE_TAP:F

    double-to-float v0, v0

    mul-float v0, v0, v3

    .line 1810
    sput v0, Lde/telekom/epub/ui/views/PageView;->ZOOM_STEP:F

    return-void

    .line 1779
    :cond_3
    :goto_1
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1780
    sget-object v0, Lde/telekom/epub/ui/views/PageView;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Current page ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lde/telekom/epub/ui/views/PageView;->currentStartPageNum:D

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v2, ") and/or view width and/or height is 0!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    return-void
.end method


# virtual methods
.method public clearCache()V
    .locals 1

    .line 418
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView;->tilesProvider:Lde/telekom/epub/provider/BitmapTilesProvider;

    invoke-virtual {v0}, Lde/telekom/epub/provider/BitmapTilesProvider;->clearCache()V

    return-void
.end method

.method public enableDogears(Z)V
    .locals 1

    .line 486
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->dogearsEnabled:Z

    if-eq v0, p1, :cond_0

    .line 487
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/PageView;->dogearsEnabled:Z

    .line 489
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PageView;->updatePages()V

    .line 490
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->invalidate()V

    :cond_0
    return-void
.end method

.method public enableRecommendations(Z)V
    .locals 0

    return-void
.end method

.method public finalize()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 506
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void
.end method

.method public getCurrentPageNum()D
    .locals 2

    .line 511
    iget-wide v0, p0, Lde/telekom/epub/ui/views/PageView;->currentStartPageNum:D

    return-wide v0
.end method

.method public getCurrentPageX()I
    .locals 1

    .line 516
    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    return v0
.end method

.method public getCurrentPageY()I
    .locals 1

    .line 521
    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    return v0
.end method

.method public getDocument()Lde/telekom/epub/dom/interfaces/Document;
    .locals 2

    .line 526
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-nez v0, :cond_0

    .line 527
    sget-object v0, Lde/telekom/epub/ui/views/PageView;->LOG_TAG:Ljava/lang/String;

    const-string v1, "::getDocument - DOCUMENT IS NULL: YOU WILL CRASH SOON!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 529
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView;->document:Lde/telekom/epub/dom/interfaces/Document;

    return-object v0
.end method

.method public getLandscapeMode()Z
    .locals 1

    .line 591
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->bLandscape:Z

    return v0
.end method

.method public getLinkTargetLocationIfItIsALink(Landroid/graphics/PointF;)Lde/telekom/epub/dom/interfaces/Location;
    .locals 5

    if-eqz p1, :cond_1

    .line 1888
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1889
    sget-object v0, Lde/telekom/epub/ui/views/PageView;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getLinkTargetLocationIfItIsALink({"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/graphics/PointF;->x:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, "})"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1891
    :cond_0
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    iget v1, p1, Landroid/graphics/PointF;->x:F

    float-to-double v1, v1

    iget p1, p1, Landroid/graphics/PointF;->y:F

    float-to-double v3, p1

    invoke-virtual {v0, v1, v2, v3, v4}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getLinkTargetLocation(DD)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_1

    .line 1893
    new-instance p1, Lde/telekom/epub/dom/rmsdk/RMLocation;

    invoke-direct {p1, v0, v1}, Lde/telekom/epub/dom/rmsdk/RMLocation;-><init>(J)V

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getMaxZoom()F
    .locals 1

    const/high16 v0, 0x40a00000    # 5.0f

    return v0
.end method

.method public getOnDogearClickedListener()Lde/telekom/epub/ui/views/PageView$OnDogearClickedListener;
    .locals 1

    .line 537
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView;->dogearClickedListener:Lde/telekom/epub/ui/views/PageView$OnDogearClickedListener;

    return-object v0
.end method

.method public getPageAlignment()I
    .locals 1

    .line 547
    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->alignMode:I

    return v0
.end method

.method public getPageButtonViewListener()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;
    .locals 1

    .line 1942
    new-instance v0, Lde/telekom/epub/ui/views/PageView$8;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/views/PageView$8;-><init>(Lde/telekom/epub/ui/views/PageView;)V

    return-object v0
.end method

.method public getPagesPerView(I)I
    .locals 3

    .line 553
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->isBroadFormat()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 554
    iget p1, p0, Lde/telekom/epub/ui/views/PageView;->pageCountHorizontal:I

    return p1

    :cond_0
    const/4 v0, -0x1

    if-eq p1, v0, :cond_3

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 560
    iget p1, p0, Lde/telekom/epub/ui/views/PageView;->pageCountVertical:I

    return p1

    .line 564
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid direction: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 562
    :cond_2
    iget p1, p0, Lde/telekom/epub/ui/views/PageView;->pageCountHorizontal:I

    return p1

    .line 558
    :cond_3
    iget p1, p0, Lde/telekom/epub/ui/views/PageView;->pageCountVertical:I

    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->pageCountHorizontal:I

    mul-int p1, p1, v0

    return p1
.end method

.method public getPinchZoomFactor()F
    .locals 1

    const/high16 v0, 0x3fa00000    # 1.25f

    return v0
.end method

.method public getTilesPerPage(I)I
    .locals 3

    const/4 v0, -0x1

    if-eq p1, v0, :cond_2

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 573
    iget p1, p0, Lde/telekom/epub/ui/views/PageView;->tileCountVertical:I

    return p1

    .line 577
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid direction: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 575
    :cond_1
    iget p1, p0, Lde/telekom/epub/ui/views/PageView;->tileCountHorizontal:I

    return p1

    .line 571
    :cond_2
    iget p1, p0, Lde/telekom/epub/ui/views/PageView;->tileCountVertical:I

    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->tileCountHorizontal:I

    mul-int p1, p1, v0

    return p1
.end method

.method public getZoomFactor()F
    .locals 1

    .line 1399
    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->zoomFactor:F

    return v0
.end method

.method public handleTap(IILde/telekom/epub/dom/rmsdk/RMEventHandler$RMRenderEventListener;)Z
    .locals 0

    const/4 p1, 0x1

    .line 608
    invoke-interface {p3, p1}, Lde/telekom/epub/dom/rmsdk/RMEventHandler$RMRenderEventListener;->setNotify(Z)V

    return p1
.end method

.method public hideDogear(D)V
    .locals 1

    .line 618
    new-instance v0, Lde/telekom/epub/ui/views/PageView$3;

    invoke-direct {v0, p0, p1, p2}, Lde/telekom/epub/ui/views/PageView$3;-><init>(Lde/telekom/epub/ui/views/PageView;D)V

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/views/PageView;->iterateOverPageDrawables(Lde/telekom/epub/ui/views/PageView$PageDrawableFunction;)V

    .line 627
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->invalidate()V

    return-void
.end method

.method public isBottomEndReached()Z
    .locals 1

    .line 798
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->bottomEndReached:Z

    return v0
.end method

.method public isBroadFormat()Z
    .locals 1

    .line 639
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->broadFormat:Z

    return v0
.end method

.method public isDogearVisible(D)Z
    .locals 6

    .line 644
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView;->pageDrawables:[Lde/telekom/epub/ui/drawable/PageDrawable;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    array-length v0, v0

    if-lez v0, :cond_2

    const/4 v0, 0x0

    .line 646
    :goto_0
    iget-object v2, p0, Lde/telekom/epub/ui/views/PageView;->pageDrawables:[Lde/telekom/epub/ui/drawable/PageDrawable;

    array-length v3, v2

    if-ge v0, v3, :cond_2

    .line 647
    aget-object v2, v2, v0

    if-eqz v2, :cond_1

    .line 649
    invoke-virtual {v2}, Lde/telekom/epub/ui/drawable/PageDrawable;->getPageNumber()D

    move-result-wide v3

    cmpl-double v5, v3, p1

    if-nez v5, :cond_1

    .line 650
    invoke-virtual {v2}, Lde/telekom/epub/ui/drawable/PageDrawable;->isDogearShown()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method public isEndReached()Z
    .locals 2

    .line 806
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->bLandscape:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 807
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->bottomEndReached:Z

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    return v1
.end method

.method public isInFastMode()Z
    .locals 1

    .line 259
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->inFastTurnMode:Z

    return v0
.end method

.method public isNearHorizontalBoundary()Z
    .locals 7

    .line 672
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getWidth()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 677
    :try_start_0
    iget-object v3, p0, Lde/telekom/epub/ui/views/PageView;->pageDrawables:[Lde/telekom/epub/ui/drawable/PageDrawable;

    array-length v3, v3

    sub-int/2addr v3, v1

    .line 678
    iget v4, p0, Lde/telekom/epub/ui/views/PageView;->pageCountHorizontal:I

    if-ge v3, v4, :cond_0

    goto :goto_0

    :cond_0
    iget v3, p0, Lde/telekom/epub/ui/views/PageView;->pageCountHorizontal:I

    .line 681
    :goto_0
    iget-object v4, p0, Lde/telekom/epub/ui/views/PageView;->pageDrawables:[Lde/telekom/epub/ui/drawable/PageDrawable;

    aget-object v3, v4, v3

    const/16 v4, 0xa

    if-eqz v3, :cond_1

    .line 683
    invoke-virtual {v3}, Lde/telekom/epub/ui/drawable/PageDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->right:I
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1

    add-int/lit8 v5, v0, -0xa

    if-le v3, v5, :cond_1

    add-int/2addr v0, v4

    if-ge v3, v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 690
    :goto_1
    :try_start_1
    iget-object v3, p0, Lde/telekom/epub/ui/views/PageView;->pageDrawables:[Lde/telekom/epub/ui/drawable/PageDrawable;

    aget-object v3, v3, v2

    if-eqz v3, :cond_2

    .line 692
    invoke-virtual {v3}, Lde/telekom/epub/ui/drawable/PageDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->left:I
    :try_end_1
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_1 .. :try_end_1} :catch_0

    if-ge v3, v4, :cond_2

    const/16 v4, -0xa

    if-le v3, v4, :cond_2

    const/4 v3, 0x1

    goto :goto_3

    :catch_0
    move-exception v3

    move-object v6, v3

    move v3, v0

    move-object v0, v6

    goto :goto_2

    :catch_1
    move-exception v0

    const/4 v3, 0x0

    .line 699
    :goto_2
    invoke-static {v0}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    move v0, v3

    :cond_2
    const/4 v3, 0x0

    :goto_3
    if-nez v3, :cond_4

    if-eqz v0, :cond_3

    goto :goto_4

    :cond_3
    const/4 v1, 0x0

    :cond_4
    :goto_4
    return v1
.end method

.method public isRightEndReached()Z
    .locals 1

    .line 801
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->rightEndReached:Z

    return v0
.end method

.method public isZoomed()Z
    .locals 4

    .line 765
    iget-wide v0, p0, Lde/telekom/epub/ui/views/PageView;->ratioFit:D

    const-wide v2, 0x408f400000000000L    # 1000.0

    mul-double v0, v0, v2

    double-to-int v0, v0

    .line 767
    iget v1, p0, Lde/telekom/epub/ui/views/PageView;->zoomLevel:I

    if-eq v1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public nextPage(Z)Z
    .locals 6

    .line 843
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->setStartPosition:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 845
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView;->refreshTimer:Lde/telekom/epub/ui/views/PageView$RefreshTimer;

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getContext()Landroid/content/Context;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-virtual {v2}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->getCurrentPageLocation()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->setStartPageLocation(Ljava/lang/String;)V

    .line 846
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView;->refreshTimer:Lde/telekom/epub/ui/views/PageView$RefreshTimer;

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getContext()Landroid/content/Context;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-virtual {v2}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->getCurrentPageNumber()I

    move-result v2

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->setStartPageNumber(I)V

    .line 847
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/PageView;->setStartPosition:Z

    .line 850
    :cond_0
    iget-wide v2, p0, Lde/telekom/epub/ui/views/PageView;->currentStartPageNum:D

    const-wide/16 v4, 0x0

    cmpl-double v0, v2, v4

    if-nez v0, :cond_1

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 851
    invoke-virtual {p0, v0, v1, p1}, Lde/telekom/epub/ui/views/PageView;->setCurrentPageNum(DZ)Z

    move-result p1

    return p1

    .line 853
    :cond_1
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/PageView;->bottomEndReached:Z

    const/4 v0, 0x1

    .line 854
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->topEndReached:Z

    .line 855
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/PageView;->rightEndReached:Z

    .line 856
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->leftEndReached:Z

    .line 858
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->inFastTurnMode:Z

    if-nez v0, :cond_2

    .line 860
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView;->setStartingPageHandler:Landroid/os/Handler;

    iget-object v1, p0, Lde/telekom/epub/ui/views/PageView;->setStartingPageRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 863
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView;->setStartingPageHandler:Landroid/os/Handler;

    iget-object v1, p0, Lde/telekom/epub/ui/views/PageView;->setStartingPageRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 865
    :goto_0
    iget-wide v0, p0, Lde/telekom/epub/ui/views/PageView;->currentStartPageNum:D

    iget v2, p0, Lde/telekom/epub/ui/views/PageView;->pageCountVertical:I

    iget v3, p0, Lde/telekom/epub/ui/views/PageView;->pageCountHorizontal:I

    mul-int v2, v2, v3

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v0, v2

    invoke-virtual {p0, v0, v1, p1}, Lde/telekom/epub/ui/views/PageView;->setCurrentPageNum(DZ)Z

    move-result p1

    return p1
.end method

.method public nextPartOfPage()Z
    .locals 4

    .line 870
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->bLandscape:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 871
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->bottomEndReached:Z

    if-eqz v0, :cond_0

    .line 872
    iput-boolean v2, p0, Lde/telekom/epub/ui/views/PageView;->bottomEndReached:Z

    .line 873
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/PageView;->topEndReached:Z

    .line 874
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/views/PageView;->nextPage(Z)Z

    goto :goto_0

    .line 876
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getHeight()I

    move-result v0

    iget v3, p0, Lde/telekom/epub/ui/views/PageView;->pageOverlapping:I

    sub-int/2addr v0, v3

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/PageView;->scrollDistanceY(F)V

    .line 877
    invoke-virtual {p0, v2, v2}, Lde/telekom/epub/ui/views/PageView;->preparePage(ZZ)V

    goto :goto_0

    .line 880
    :cond_1
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/views/PageView;->nextPage(Z)Z

    :goto_0
    return v1
.end method

.method public nextPartOfPageBottom()V
    .locals 3

    .line 908
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->isZoomed()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 909
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->bottomEndReached:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 913
    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    .line 914
    iget-boolean v2, p0, Lde/telekom/epub/ui/views/PageView;->rightEndReached:Z

    if-eqz v2, :cond_0

    .line 916
    sget v2, Lde/telekom/epub/ui/views/PageView;->ZOOM_BOARDER:I

    add-int/2addr v0, v2

    .line 918
    :cond_0
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/views/PageView;->nextPage(Z)Z

    int-to-float v0, v0

    .line 919
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/PageView;->scrollDistanceX(F)V

    goto :goto_0

    .line 921
    :cond_1
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->topEndReached:Z

    if-eqz v0, :cond_2

    .line 922
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getHeight()I

    move-result v0

    iget v2, p0, Lde/telekom/epub/ui/views/PageView;->pageOverlapping:I

    sub-int/2addr v0, v2

    sget v2, Lde/telekom/epub/ui/views/PageView;->ZOOM_BOARDER:I

    sub-int/2addr v0, v2

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/PageView;->scrollDistanceY(F)V

    goto :goto_0

    .line 924
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getHeight()I

    move-result v0

    iget v2, p0, Lde/telekom/epub/ui/views/PageView;->pageOverlapping:I

    sub-int/2addr v0, v2

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/PageView;->scrollDistanceY(F)V

    .line 927
    :goto_0
    invoke-virtual {p0, v1, v1}, Lde/telekom/epub/ui/views/PageView;->preparePage(ZZ)V

    goto :goto_1

    .line 929
    :cond_3
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->nextPartOfPage()Z

    :goto_1
    return-void
.end method

.method public nextPartOfPageRight(Z)V
    .locals 2

    .line 888
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->isZoomed()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 889
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->rightEndReached:Z

    if-eqz v0, :cond_0

    .line 890
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/PageView;->nextPage(Z)Z

    goto :goto_1

    .line 892
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->leftEndReached:Z

    if-eqz v0, :cond_1

    .line 893
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getWidth()I

    move-result v0

    iget v1, p0, Lde/telekom/epub/ui/views/PageView;->pageOverlapping:I

    sub-int/2addr v0, v1

    sget v1, Lde/telekom/epub/ui/views/PageView;->ZOOM_BOARDER:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/PageView;->scrollDistanceX(F)V

    goto :goto_0

    .line 895
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getWidth()I

    move-result v0

    iget v1, p0, Lde/telekom/epub/ui/views/PageView;->pageOverlapping:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/PageView;->scrollDistanceX(F)V

    :goto_0
    const/4 v0, 0x0

    .line 898
    invoke-virtual {p0, v0, p1}, Lde/telekom/epub/ui/views/PageView;->preparePage(ZZ)V

    goto :goto_1

    .line 901
    :cond_2
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/PageView;->nextPage(Z)Z

    :goto_1
    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 1026
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView;->tilesProvider:Lde/telekom/epub/provider/BitmapTilesProvider;

    if-eqz v0, :cond_1

    iget-wide v0, p0, Lde/telekom/epub/ui/views/PageView;->currentStartPageNum:D

    const-wide/16 v2, 0x0

    cmpg-double v4, v0, v2

    if-gez v4, :cond_0

    goto :goto_0

    .line 1029
    :cond_0
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/PageView;->drawPages(Landroid/graphics/Canvas;)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 1036
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    if-eqz p1, :cond_1

    sub-int/2addr p2, p4

    .line 1037
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-lez p1, :cond_1

    sub-int/2addr p3, p5

    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-lez p1, :cond_1

    const/4 p1, 0x1

    .line 1038
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/PageView;->isLayouted:Z

    .line 1040
    iget-boolean p1, p0, Lde/telekom/epub/ui/views/PageView;->isStarted:Z

    const/4 p4, 0x0

    if-eqz p1, :cond_0

    .line 1041
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PageView;->updateZoomRatio()V

    .line 1042
    iget p1, p0, Lde/telekom/epub/ui/views/PageView;->alignMode:I

    const/4 p5, 0x0

    invoke-virtual {p0, p1, p5}, Lde/telekom/epub/ui/views/PageView;->setPageAlignment(ILandroid/view/MotionEvent;)V

    .line 1043
    iput-boolean p4, p0, Lde/telekom/epub/ui/views/PageView;->isStarted:Z

    goto :goto_0

    .line 1046
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PageView;->updatePages()V

    .line 1049
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/views/PageView;->onLayoutViewPort:Landroid/graphics/Rect;

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p3

    invoke-virtual {p1, p4, p4, p2, p3}, Landroid/graphics/Rect;->set(IIII)V

    :cond_1
    return-void
.end method

.method public onPageSelectedFromSeekbar(D)V
    .locals 4

    .line 820
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->isZoomed()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 821
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getCurrentPageX()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    .line 822
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getCurrentPageY()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    .line 823
    iget-boolean v3, p0, Lde/telekom/epub/ui/views/PageView;->rightEndReached:Z

    if-eqz v3, :cond_0

    .line 824
    sget v3, Lde/telekom/epub/ui/views/PageView;->ZOOM_BOARDER:I

    add-int/2addr v0, v3

    .line 826
    :cond_0
    iget-boolean v3, p0, Lde/telekom/epub/ui/views/PageView;->bottomEndReached:Z

    if-eqz v3, :cond_1

    .line 827
    sget v3, Lde/telekom/epub/ui/views/PageView;->ZOOM_BOARDER:I

    add-int/2addr v2, v3

    .line 829
    :cond_1
    invoke-virtual {p0, p1, p2, v1}, Lde/telekom/epub/ui/views/PageView;->setCurrentPageNum(DZ)Z

    int-to-float p1, v0

    .line 830
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/PageView;->scrollDistanceX(F)V

    int-to-float p1, v2

    .line 831
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/PageView;->scrollDistanceY(F)V

    goto :goto_0

    .line 833
    :cond_2
    invoke-virtual {p0, p1, p2, v1}, Lde/telekom/epub/ui/views/PageView;->setCurrentPageNum(DZ)Z

    .line 836
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/views/PageView;->refreshTimer:Lde/telekom/epub/ui/views/PageView$RefreshTimer;

    iget-object p2, p0, Lde/telekom/epub/ui/views/PageView;->currentPageLocation:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->setStartPageLocation(Ljava/lang/String;)V

    .line 837
    iget-object p1, p0, Lde/telekom/epub/ui/views/PageView;->refreshTimer:Lde/telekom/epub/ui/views/PageView$RefreshTimer;

    iget p2, p0, Lde/telekom/epub/ui/views/PageView;->currentPageNumber:I

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->setStartPageNumber(I)V

    return-void
.end method

.method public preparePage(ZZ)V
    .locals 1

    .line 454
    new-instance v0, Lde/telekom/epub/ui/views/PageView$1;

    invoke-direct {v0, p0, p2, p1}, Lde/telekom/epub/ui/views/PageView$1;-><init>(Lde/telekom/epub/ui/views/PageView;ZZ)V

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/views/PageView;->iterateOverPageDrawables(Lde/telekom/epub/ui/views/PageView$PageDrawableFunction;)V

    return-void
.end method

.method public previousPage(Z)Z
    .locals 6

    .line 935
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->setStartPosition:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 937
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView;->refreshTimer:Lde/telekom/epub/ui/views/PageView$RefreshTimer;

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getContext()Landroid/content/Context;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-virtual {v2}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->getCurrentPageLocation()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->setStartPageLocation(Ljava/lang/String;)V

    .line 938
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView;->refreshTimer:Lde/telekom/epub/ui/views/PageView$RefreshTimer;

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getContext()Landroid/content/Context;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-virtual {v2}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->getCurrentPageNumber()I

    move-result v2

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->setStartPageNumber(I)V

    .line 939
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/PageView;->setStartPosition:Z

    .line 942
    :cond_0
    iget-wide v2, p0, Lde/telekom/epub/ui/views/PageView;->currentStartPageNum:D

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, v2, v4

    if-nez v0, :cond_1

    const-wide/16 v0, 0x0

    .line 943
    invoke-virtual {p0, v0, v1, p1}, Lde/telekom/epub/ui/views/PageView;->setCurrentPageNum(DZ)Z

    move-result p1

    return p1

    :cond_1
    const/4 v0, 0x1

    .line 945
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->topEndReached:Z

    .line 946
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/PageView;->bottomEndReached:Z

    .line 947
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/PageView;->rightEndReached:Z

    .line 948
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->leftEndReached:Z

    .line 950
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->inFastTurnMode:Z

    if-nez v0, :cond_2

    .line 952
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView;->setStartingPageHandler:Landroid/os/Handler;

    iget-object v1, p0, Lde/telekom/epub/ui/views/PageView;->setStartingPageRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 955
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView;->setStartingPageHandler:Landroid/os/Handler;

    iget-object v1, p0, Lde/telekom/epub/ui/views/PageView;->setStartingPageRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 957
    :goto_0
    iget-wide v0, p0, Lde/telekom/epub/ui/views/PageView;->currentStartPageNum:D

    iget v2, p0, Lde/telekom/epub/ui/views/PageView;->pageCountVertical:I

    iget v3, p0, Lde/telekom/epub/ui/views/PageView;->pageCountHorizontal:I

    mul-int v2, v2, v3

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v0, v2

    invoke-virtual {p0, v0, v1, p1}, Lde/telekom/epub/ui/views/PageView;->setCurrentPageNum(DZ)Z

    move-result p1

    return p1
.end method

.method public previousPartOfPage()Z
    .locals 4

    .line 962
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->bLandscape:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 963
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->topEndReached:Z

    if-nez v0, :cond_0

    .line 964
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getHeight()I

    move-result v0

    neg-int v0, v0

    iget v2, p0, Lde/telekom/epub/ui/views/PageView;->pageOverlapping:I

    add-int/2addr v0, v2

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/PageView;->scrollDistanceY(F)V

    goto :goto_0

    .line 966
    :cond_0
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/views/PageView;->previousPage(Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 967
    iget-wide v2, p0, Lde/telekom/epub/ui/views/PageView;->currentOverallHeight:D

    invoke-virtual {p0, v2, v3}, Lde/telekom/epub/ui/views/PageView;->scaleDimension(D)I

    move-result v0

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getHeight()I

    move-result v2

    sub-int/2addr v0, v2

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/PageView;->scrollDistanceY(F)V

    .line 970
    :cond_1
    :goto_0
    invoke-virtual {p0, v1, v1}, Lde/telekom/epub/ui/views/PageView;->preparePage(ZZ)V

    goto :goto_1

    .line 972
    :cond_2
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/views/PageView;->previousPage(Z)Z

    :goto_1
    const/4 v0, 0x1

    return v0
.end method

.method public previousPartOfPageLeft(Z)V
    .locals 2

    .line 979
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->isZoomed()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 980
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->leftEndReached:Z

    if-eqz v0, :cond_0

    .line 981
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/PageView;->previousPage(Z)Z

    goto :goto_1

    .line 983
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->rightEndReached:Z

    if-eqz v0, :cond_1

    .line 984
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getWidth()I

    move-result v0

    neg-int v0, v0

    iget v1, p0, Lde/telekom/epub/ui/views/PageView;->pageOverlapping:I

    add-int/2addr v0, v1

    sget v1, Lde/telekom/epub/ui/views/PageView;->ZOOM_BOARDER:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/PageView;->scrollDistanceX(F)V

    goto :goto_0

    .line 986
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getWidth()I

    move-result v0

    neg-int v0, v0

    iget v1, p0, Lde/telekom/epub/ui/views/PageView;->pageOverlapping:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/PageView;->scrollDistanceX(F)V

    :goto_0
    const/4 v0, 0x0

    .line 988
    invoke-virtual {p0, v0, p1}, Lde/telekom/epub/ui/views/PageView;->preparePage(ZZ)V

    goto :goto_1

    .line 991
    :cond_2
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/PageView;->previousPage(Z)Z

    :goto_1
    return-void
.end method

.method public previousPartOfPageTop()V
    .locals 3

    .line 998
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->isZoomed()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 999
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->topEndReached:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 1000
    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    .line 1001
    iget-boolean v2, p0, Lde/telekom/epub/ui/views/PageView;->rightEndReached:Z

    if-eqz v2, :cond_0

    .line 1003
    sget v2, Lde/telekom/epub/ui/views/PageView;->ZOOM_BOARDER:I

    add-int/2addr v0, v2

    .line 1005
    :cond_0
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/views/PageView;->previousPage(Z)Z

    int-to-float v0, v0

    .line 1006
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/PageView;->scrollDistanceX(F)V

    goto :goto_0

    .line 1008
    :cond_1
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->bottomEndReached:Z

    if-eqz v0, :cond_2

    .line 1009
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getHeight()I

    move-result v0

    neg-int v0, v0

    iget v2, p0, Lde/telekom/epub/ui/views/PageView;->pageOverlapping:I

    add-int/2addr v0, v2

    sget v2, Lde/telekom/epub/ui/views/PageView;->ZOOM_BOARDER:I

    add-int/2addr v0, v2

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/PageView;->scrollDistanceY(F)V

    goto :goto_0

    .line 1011
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getHeight()I

    move-result v0

    neg-int v0, v0

    iget v2, p0, Lde/telekom/epub/ui/views/PageView;->pageOverlapping:I

    add-int/2addr v0, v2

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/PageView;->scrollDistanceY(F)V

    .line 1014
    :goto_0
    invoke-virtual {p0, v1, v1}, Lde/telekom/epub/ui/views/PageView;->preparePage(ZZ)V

    goto :goto_1

    .line 1017
    :cond_3
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->previousPartOfPage()Z

    :goto_1
    return-void
.end method

.method public refresh()V
    .locals 7

    .line 1907
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1908
    iget-wide v2, p0, Lde/telekom/epub/ui/views/PageView;->lastRefreshTimestamp:J

    sub-long/2addr v0, v2

    .line 1909
    iget-boolean v2, p0, Lde/telekom/epub/ui/views/PageView;->inFastTurnMode:Z

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_1

    const-wide/16 v5, 0x5dc

    cmp-long v2, v0, v5

    if-gez v2, :cond_0

    goto :goto_0

    .line 1923
    :cond_0
    iput v3, p0, Lde/telekom/epub/ui/views/PageView;->counterFastTurnedPagesBeforeEnteringMode:I

    goto :goto_1

    .line 1910
    :cond_1
    :goto_0
    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->counterFastTurnedPagesBeforeEnteringMode:I

    add-int/2addr v0, v4

    iput v0, p0, Lde/telekom/epub/ui/views/PageView;->counterFastTurnedPagesBeforeEnteringMode:I

    if-nez v0, :cond_2

    .line 1912
    iput-boolean v4, p0, Lde/telekom/epub/ui/views/PageView;->setStartPosition:Z

    .line 1914
    :cond_2
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/PageView;->inFastTurnMode:Z

    if-nez v0, :cond_4

    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->counterFastTurnedPagesBeforeEnteringMode:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    const/4 v0, 0x0

    goto :goto_3

    .line 1915
    :cond_4
    :goto_2
    iput-boolean v4, p0, Lde/telekom/epub/ui/views/PageView;->inFastTurnMode:Z

    .line 1916
    sget-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->A2_MODE_WAIT_MONOCHROME:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v0, v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-static {p0, v4, v0}, Lde/telekom/epub/utils/ScreenHelper;->refreshPartial(Landroid/view/View;ZI)V

    .line 1917
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView;->refreshTimer:Lde/telekom/epub/ui/views/PageView$RefreshTimer;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->cancel()V

    .line 1918
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView;->refreshTimer:Lde/telekom/epub/ui/views/PageView$RefreshTimer;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->start()Landroid/os/CountDownTimer;

    .line 1919
    iput v3, p0, Lde/telekom/epub/ui/views/PageView;->refreshCounter:I

    const/4 v0, 0x1

    :goto_3
    if-nez v0, :cond_6

    .line 1926
    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->counterFastTurnedPagesBeforeEnteringMode:I

    if-nez v0, :cond_5

    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->refreshCounter:I

    add-int/2addr v0, v4

    iput v0, p0, Lde/telekom/epub/ui/views/PageView;->refreshCounter:I

    iget v1, p0, Lde/telekom/epub/ui/views/PageView;->refreshRate:I

    if-lt v0, v1, :cond_5

    .line 1927
    iput v3, p0, Lde/telekom/epub/ui/views/PageView;->refreshCounter:I

    .line 1928
    invoke-static {p0, v4}, Lde/telekom/epub/utils/ScreenHelper;->fullRefreshPartial(Landroid/view/View;Z)V

    goto :goto_4

    .line 1930
    :cond_5
    sget-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->DEFAULT_UI_MODE:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v0, v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-static {p0, v4, v0}, Lde/telekom/epub/utils/ScreenHelper;->refreshPartial(Landroid/view/View;ZI)V

    .line 1933
    :cond_6
    :goto_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/ui/views/PageView;->lastRefreshTimestamp:J

    return-void
.end method

.method public resetTranslation()V
    .locals 6

    const/4 v0, 0x0

    .line 1121
    iput v0, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    .line 1122
    iput v0, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    .line 1125
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getWidth()I

    move-result v1

    .line 1126
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getHeight()I

    move-result v2

    .line 1128
    iget-wide v3, p0, Lde/telekom/epub/ui/views/PageView;->currentOverallWidth:D

    invoke-virtual {p0, v3, v4}, Lde/telekom/epub/ui/views/PageView;->scaleDimension(D)I

    move-result v3

    .line 1129
    iget-wide v4, p0, Lde/telekom/epub/ui/views/PageView;->currentOverallHeight:D

    invoke-virtual {p0, v4, v5}, Lde/telekom/epub/ui/views/PageView;->scaleDimension(D)I

    move-result v4

    if-le v2, v4, :cond_0

    sub-int/2addr v2, v4

    .line 1131
    div-int/lit8 v2, v2, 0x2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-le v1, v3, :cond_1

    sub-int/2addr v1, v3

    .line 1132
    div-int/lit8 v0, v1, 0x2

    .line 1134
    :cond_1
    iget v1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    .line 1135
    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    add-int/2addr v0, v2

    iput v0, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    return-void
.end method

.method public resetTranslationX()V
    .locals 4

    const/4 v0, 0x0

    .line 1144
    iput v0, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    .line 1147
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getWidth()I

    move-result v1

    .line 1149
    iget-wide v2, p0, Lde/telekom/epub/ui/views/PageView;->currentOverallWidth:D

    invoke-virtual {p0, v2, v3}, Lde/telekom/epub/ui/views/PageView;->scaleDimension(D)I

    move-result v2

    if-le v1, v2, :cond_0

    sub-int/2addr v1, v2

    .line 1151
    div-int/lit8 v0, v1, 0x2

    .line 1153
    :cond_0
    iget v1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    add-int/2addr v1, v0

    iput v1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    return-void
.end method

.method public resetZoom()V
    .locals 4

    .line 1161
    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    invoke-direct {v0, v1, v3}, Landroid/graphics/PointF;-><init>(FF)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1162
    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/views/PageView;->updateZoom(Landroid/graphics/PointF;F)V

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 1163
    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/views/PageView;->preparePage(ZZ)V

    return-void
.end method

.method protected final scaleDimension(D)I
    .locals 2

    .line 1180
    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->zoomLevel:I

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double p1, p1, v0

    const-wide v0, 0x408f400000000000L    # 1000.0

    div-double/2addr p1, v0

    double-to-int p1, p1

    return p1
.end method

.method public scrollDistanceX(F)V
    .locals 7

    const/4 v0, 0x0

    .line 1606
    invoke-static {p1, v0}, Lde/telekom/epub/utils/MathUtils;->equals(FF)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1610
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    int-to-float v0, v0

    sub-float/2addr v0, p1

    float-to-int p1, v0

    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    .line 1612
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getWidth()I

    move-result p1

    .line 1613
    iget-wide v0, p0, Lde/telekom/epub/ui/views/PageView;->currentOverallWidth:D

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/views/PageView;->scaleDimension(D)I

    move-result v0

    const/4 v1, 0x0

    if-le p1, v0, :cond_1

    sub-int v2, p1, v0

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 1615
    :goto_0
    iget v3, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    div-int/lit8 v4, v2, 0x2

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    add-int/2addr v3, v0

    sub-int v5, p1, v4

    const/4 v6, 0x1

    if-gt v3, v5, :cond_2

    sub-int v2, p1, v2

    if-le v0, v2, :cond_3

    sub-int/2addr p1, v0

    sub-int/2addr p1, v4

    .line 1618
    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    .line 1619
    iput-boolean v6, p0, Lde/telekom/epub/ui/views/PageView;->rightEndReached:Z

    goto :goto_1

    .line 1622
    :cond_2
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/PageView;->rightEndReached:Z

    .line 1625
    :cond_3
    :goto_1
    iget p1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    if-nez p1, :cond_4

    const/4 v1, 0x1

    :cond_4
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/PageView;->leftEndReached:Z

    .line 1628
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PageView;->updatePages()V

    return-void
.end method

.method public scrollDistanceY(F)V
    .locals 7

    const/4 v0, 0x0

    .line 1573
    invoke-static {p1, v0}, Lde/telekom/epub/utils/MathUtils;->equals(FF)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1577
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    int-to-float v0, v0

    sub-float/2addr v0, p1

    float-to-int p1, v0

    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    .line 1579
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getHeight()I

    move-result p1

    .line 1580
    iget-wide v0, p0, Lde/telekom/epub/ui/views/PageView;->currentOverallHeight:D

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/ui/views/PageView;->scaleDimension(D)I

    move-result v0

    const/4 v1, 0x0

    if-le p1, v0, :cond_1

    sub-int v2, p1, v0

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 1582
    :goto_0
    iget v3, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    div-int/lit8 v4, v2, 0x2

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iput v3, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    add-int/2addr v3, v0

    sub-int v5, p1, v4

    const/4 v6, 0x1

    if-gt v3, v5, :cond_2

    sub-int v2, p1, v2

    if-le v0, v2, :cond_3

    sub-int/2addr p1, v0

    sub-int/2addr p1, v4

    .line 1585
    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    .line 1586
    iput-boolean v6, p0, Lde/telekom/epub/ui/views/PageView;->bottomEndReached:Z

    goto :goto_1

    .line 1590
    :cond_2
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/PageView;->bottomEndReached:Z

    .line 1593
    :cond_3
    :goto_1
    iget p1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    if-nez p1, :cond_4

    const/4 v1, 0x1

    :cond_4
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/PageView;->topEndReached:Z

    .line 1596
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PageView;->updatePages()V

    return-void
.end method

.method public setBroadFormat(Z)V
    .locals 0

    .line 1185
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/PageView;->broadFormat:Z

    return-void
.end method

.method public setCancelRefreshTimer(Z)V
    .locals 0

    .line 264
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/PageView;->cancelRefreshTimer:Z

    return-void
.end method

.method public setCurrentPageNum(DZ)Z
    .locals 4

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    cmpg-double v3, p1, v1

    if-ltz v3, :cond_2

    .line 1215
    iget-object v1, p0, Lde/telekom/epub/ui/views/PageView;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz v1, :cond_2

    invoke-interface {v1}, Lde/telekom/epub/dom/interfaces/Document;->getPageCount()D

    move-result-wide v1

    cmpl-double v3, p1, v1

    if-gez v3, :cond_2

    iget-wide v1, p0, Lde/telekom/epub/ui/views/PageView;->currentStartPageNum:D

    cmpl-double v3, v1, p1

    if-nez v3, :cond_0

    goto :goto_0

    .line 1220
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/views/PageView;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v1, p1, p2}, Lde/telekom/epub/dom/interfaces/Document;->navigateToPage(D)Z

    .line 1240
    iput-wide p1, p0, Lde/telekom/epub/ui/views/PageView;->currentStartPageNum:D

    .line 1242
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PageView;->resetDogears()V

    .line 1243
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PageView;->updateOverallPageSizes()V

    .line 1244
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PageView;->updateZoomRatio()V

    .line 1246
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->resetTranslation()V

    .line 1247
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PageView;->updatePages()V

    .line 1248
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->getCurrentPageLocation()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageLocation:Ljava/lang/String;

    .line 1249
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->getCurrentPageNumber()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageNumber:I

    .line 1251
    sget p1, Lde/telekom/epub/ui/views/PageView;->PAGEOVERLAPPING:I

    iget p2, p0, Lde/telekom/epub/ui/views/PageView;->zoomFactor:F

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    mul-int p1, p1, p2

    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->pageOverlapping:I

    .line 1260
    iget-object p1, p0, Lde/telekom/epub/ui/views/PageView;->tilesProvider:Lde/telekom/epub/provider/BitmapTilesProvider;

    iget p2, p0, Lde/telekom/epub/ui/views/PageView;->tileCountHorizontal:I

    iget v1, p0, Lde/telekom/epub/ui/views/PageView;->tileCountVertical:I

    mul-int p2, p2, v1

    invoke-virtual {p1, p2}, Lde/telekom/epub/provider/BitmapTilesProvider;->removeLruFromCacheIfNecessary(I)V

    .line 1262
    iget-object p1, p0, Lde/telekom/epub/ui/views/PageView;->onPageChangedListener:Lde/telekom/epub/ui/interfaces/OnPageChangedListener;

    if-eqz p1, :cond_1

    .line 1263
    iget-wide v1, p0, Lde/telekom/epub/ui/views/PageView;->currentStartPageNum:D

    invoke-interface {p1, v1, v2, v0}, Lde/telekom/epub/ui/interfaces/OnPageChangedListener;->onPageChanged(DZ)V

    .line 1266
    :cond_1
    invoke-virtual {p0, v0, p3}, Lde/telekom/epub/ui/views/PageView;->preparePage(ZZ)V

    const/4 p1, 0x1

    return p1

    :cond_2
    :goto_0
    return v0
.end method

.method public setDocument(Lde/telekom/epub/dom/interfaces/Document;)V
    .locals 2

    .line 1273
    iput-object p1, p0, Lde/telekom/epub/ui/views/PageView;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz p1, :cond_0

    .line 1277
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Document;->getPageCount()D

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/ui/views/PageView;->pageCount:D

    return-void

    .line 1275
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "document must not be null!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setIsStarted(Z)V
    .locals 0

    .line 326
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/PageView;->isStarted:Z

    return-void
.end method

.method public setLandscapeMode(Z)V
    .locals 0

    .line 1168
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/PageView;->bLandscape:Z

    return-void
.end method

.method public setOnDogearClickedListener(Lde/telekom/epub/ui/views/PageView$OnDogearClickedListener;)V
    .locals 0

    .line 1282
    iput-object p1, p0, Lde/telekom/epub/ui/views/PageView;->dogearClickedListener:Lde/telekom/epub/ui/views/PageView$OnDogearClickedListener;

    return-void
.end method

.method public setOnPageChangedListener(Lde/telekom/epub/ui/interfaces/OnPageChangedListener;)V
    .locals 0

    .line 1287
    iput-object p1, p0, Lde/telekom/epub/ui/views/PageView;->onPageChangedListener:Lde/telekom/epub/ui/interfaces/OnPageChangedListener;

    return-void
.end method

.method public setPageAlignment(ILandroid/view/MotionEvent;)V
    .locals 6

    .line 1293
    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->zoomFactor:F

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/PageView;->setZoomFactor(F)V

    .line 1295
    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->alignMode:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2

    const/4 v1, 0x3

    if-eq p1, v1, :cond_1

    .line 1325
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1326
    sget-object v1, Lde/telekom/epub/ui/views/PageView;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid alignment: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1328
    :cond_0
    invoke-virtual {p0, v0, p2}, Lde/telekom/epub/ui/views/PageView;->setPageAlignment(ILandroid/view/MotionEvent;)V

    goto :goto_0

    .line 1322
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->resetTranslation()V

    goto :goto_0

    .line 1298
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->resetTranslationX()V

    if-eqz p2, :cond_5

    .line 1301
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getHeight()I

    move-result p1

    .line 1302
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    int-to-float v0, p1

    div-float/2addr p2, v0

    float-to-double v2, p2

    iget-wide v4, p0, Lde/telekom/epub/ui/views/PageView;->currentOverallHeight:D

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v4

    double-to-float p2, v2

    .line 1306
    invoke-virtual {p0, v4, v5}, Lde/telekom/epub/ui/views/PageView;->scaleDimension(D)I

    move-result v0

    mul-int/lit8 v0, v0, -0x1

    add-int/2addr v0, p1

    float-to-double v2, p2

    .line 1308
    invoke-virtual {p0, v2, v3}, Lde/telekom/epub/ui/views/PageView;->scaleDimension(D)I

    move-result p2

    mul-int/lit8 p2, p2, -0x1

    div-int/2addr p1, v1

    add-int/2addr p2, p1

    iput p2, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    if-lez p2, :cond_3

    const/4 p1, 0x0

    .line 1311
    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    goto :goto_0

    :cond_3
    if-ge p2, v0, :cond_5

    .line 1314
    iput v0, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    goto :goto_0

    .line 1319
    :cond_4
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->resetTranslation()V

    .line 1330
    :cond_5
    :goto_0
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PageView;->updatePages()V

    return-void
.end method

.method public setPageNumberPaint(Landroid/graphics/Paint;)V
    .locals 1

    .line 1339
    iput-object p1, p0, Lde/telekom/epub/ui/views/PageView;->pageNumberPaint:Landroid/graphics/Paint;

    .line 1340
    iget p1, p0, Lde/telekom/epub/ui/views/PageView;->pageCountHorizontal:I

    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->pageCountVertical:I

    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/views/PageView;->setPagesPerView(II)V

    return-void
.end method

.method public setPageRenderingFinished(Lde/telekom/epub/ui/listeners/PageRenderingFinished;)V
    .locals 0

    .line 448
    iput-object p1, p0, Lde/telekom/epub/ui/views/PageView;->pageRenderingFinished:Lde/telekom/epub/ui/listeners/PageRenderingFinished;

    return-void
.end method

.method public setPagesPerView(II)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 1345
    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->pageCountHorizontal:I

    if-ne p1, v0, :cond_0

    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->pageCountVertical:I

    if-ne p2, v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    if-lt p1, v0, :cond_2

    if-lt p2, v0, :cond_2

    .line 1351
    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->pageCountHorizontal:I

    .line 1352
    iput p2, p0, Lde/telekom/epub/ui/views/PageView;->pageCountVertical:I

    .line 1354
    new-array v0, p2, [D

    iput-object v0, p0, Lde/telekom/epub/ui/views/PageView;->pageRowHeight:[D

    mul-int p2, p2, p1

    .line 1356
    new-array p1, p2, [Lde/telekom/epub/ui/drawable/PageDrawable;

    iput-object p1, p0, Lde/telekom/epub/ui/views/PageView;->pageDrawables:[Lde/telekom/epub/ui/drawable/PageDrawable;

    const/4 p1, 0x0

    .line 1358
    :goto_0
    iget-object p2, p0, Lde/telekom/epub/ui/views/PageView;->pageDrawables:[Lde/telekom/epub/ui/drawable/PageDrawable;

    array-length v0, p2

    if-ge p1, v0, :cond_1

    .line 1359
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PageView;->createPageDrawable()Lde/telekom/epub/ui/drawable/PageDrawable;

    move-result-object v0

    aput-object v0, p2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 1363
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->resetTranslation()V

    .line 1364
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PageView;->updateOverallPageSizes()V

    .line 1365
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PageView;->updateZoomRatio()V

    .line 1366
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PageView;->updatePages()V

    return-void

    .line 1349
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Illegal page count: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "x"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method public setStartLocationAndPage(Ljava/lang/String;I)V
    .locals 1

    .line 1205
    iget-object v0, p0, Lde/telekom/epub/ui/views/PageView;->refreshTimer:Lde/telekom/epub/ui/views/PageView$RefreshTimer;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->setStartPageLocation(Ljava/lang/String;)V

    .line 1206
    iget-object p1, p0, Lde/telekom/epub/ui/views/PageView;->refreshTimer:Lde/telekom/epub/ui/views/PageView$RefreshTimer;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/views/PageView$RefreshTimer;->setStartPageNumber(I)V

    return-void
.end method

.method public setStartPageForGesture(Z)V
    .locals 0

    .line 1902
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/PageView;->inFastTurnMode:Z

    return-void
.end method

.method public setStartPagePosition(Z)V
    .locals 0

    .line 1201
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/PageView;->setStartPosition:Z

    return-void
.end method

.method public setTilesPerPage(II)V
    .locals 0

    .line 1371
    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->tileCountHorizontal:I

    .line 1372
    iput p2, p0, Lde/telekom/epub/ui/views/PageView;->tileCountVertical:I

    return-void
.end method

.method public setTilesProvider(Lde/telekom/epub/provider/BitmapTilesProvider;)V
    .locals 2

    .line 1377
    iput-object p1, p0, Lde/telekom/epub/ui/views/PageView;->tilesProvider:Lde/telekom/epub/provider/BitmapTilesProvider;

    .line 1378
    new-instance v0, Lde/telekom/epub/ui/views/PageView$TilesListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/views/PageView$TilesListener;-><init>(Lde/telekom/epub/ui/views/PageView;Lde/telekom/epub/ui/views/PageView$1;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/provider/BitmapTilesProvider;->setTilesProviderListener(Lde/telekom/epub/provider/interfaces/TilesProviderListener;)V

    return-void
.end method

.method public setZoomFactor(F)V
    .locals 4

    .line 1383
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1384
    sget-object v0, Lde/telekom/epub/ui/views/PageView;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setZoomFactor("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1386
    :cond_0
    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->zoomFactor:F

    .line 1387
    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->alignMode:I

    const/4 v1, 0x1

    const-wide v2, 0x408f400000000000L    # 1000.0

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 1389
    :cond_1
    iget-wide v0, p0, Lde/telekom/epub/ui/views/PageView;->ratioFill:D

    mul-double v0, v0, v2

    float-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    double-to-int p1, v0

    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->zoomLevel:I

    goto :goto_0

    .line 1392
    :cond_2
    iget-wide v0, p0, Lde/telekom/epub/ui/views/PageView;->ratioFit:D

    mul-double v0, v0, v2

    float-to-double v2, p1

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    double-to-int p1, v0

    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->zoomLevel:I

    :goto_0
    return-void
.end method

.method public showDogear(D)V
    .locals 1

    .line 1405
    new-instance v0, Lde/telekom/epub/ui/views/PageView$7;

    invoke-direct {v0, p0, p1, p2}, Lde/telekom/epub/ui/views/PageView$7;-><init>(Lde/telekom/epub/ui/views/PageView;D)V

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/views/PageView;->iterateOverPageDrawables(Lde/telekom/epub/ui/views/PageView$PageDrawableFunction;)V

    .line 1414
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->invalidate()V

    return-void
.end method

.method public touchDogear(Landroid/graphics/PointF;)I
    .locals 4

    const/4 v0, 0x0

    .line 1420
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/views/PageView;->pageDrawables:[Lde/telekom/epub/ui/drawable/PageDrawable;

    array-length v2, v1

    if-ge v0, v2, :cond_2

    .line 1421
    aget-object v1, v1, v0

    if-eqz v1, :cond_1

    .line 1423
    iget v2, p1, Landroid/graphics/PointF;->x:F

    float-to-int v2, v2

    iget v3, p1, Landroid/graphics/PointF;->y:F

    float-to-int v3, v3

    invoke-virtual {v1, v2, v3}, Lde/telekom/epub/ui/drawable/PageDrawable;->wasDogearRegionTouched(II)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1425
    iget-object p1, p0, Lde/telekom/epub/ui/views/PageView;->dogearClickedListener:Lde/telekom/epub/ui/views/PageView$OnDogearClickedListener;

    if-eqz p1, :cond_0

    .line 1426
    invoke-virtual {v1}, Lde/telekom/epub/ui/drawable/PageDrawable;->getPageNumber()D

    move-result-wide v2

    invoke-virtual {v1}, Lde/telekom/epub/ui/drawable/PageDrawable;->isDogearShown()Z

    move-result v0

    invoke-interface {p1, v2, v3, v0}, Lde/telekom/epub/ui/views/PageView$OnDogearClickedListener;->onClick(DZ)V

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, -0x1

    return p1
.end method

.method public updateTouchDragBy(FF)Z
    .locals 8

    const/4 v0, 0x0

    .line 1644
    invoke-static {p1, v0}, Lde/telekom/epub/utils/MathUtils;->equals(FF)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-static {p2, v0}, Lde/telekom/epub/utils/MathUtils;->equals(FF)Z

    move-result v0

    if-eqz v0, :cond_0

    return v2

    .line 1648
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    .line 1649
    iget v1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    int-to-float v3, v0

    sub-float/2addr v3, p1

    float-to-int p1, v3

    .line 1651
    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    int-to-float p1, v1

    sub-float/2addr p1, p2

    float-to-int p1, p1

    .line 1652
    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    .line 1655
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getWidth()I

    move-result p1

    .line 1656
    iget-wide v3, p0, Lde/telekom/epub/ui/views/PageView;->currentOverallWidth:D

    invoke-virtual {p0, v3, v4}, Lde/telekom/epub/ui/views/PageView;->scaleDimension(D)I

    move-result p2

    if-le p1, p2, :cond_1

    sub-int v3, p1, p2

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 1658
    :goto_0
    iget v4, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    div-int/lit8 v5, v3, 0x2

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    iput v4, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    add-int/2addr v4, p2

    sub-int v6, p1, v5

    const/4 v7, 0x1

    if-ge v4, v6, :cond_3

    sub-int v3, p1, v3

    if-le p2, v3, :cond_2

    sub-int/2addr p1, p2

    sub-int/2addr p1, v5

    .line 1661
    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    .line 1662
    iput-boolean v7, p0, Lde/telekom/epub/ui/views/PageView;->rightEndReached:Z

    goto :goto_1

    .line 1664
    :cond_2
    iput v5, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    .line 1665
    iput-boolean v2, p0, Lde/telekom/epub/ui/views/PageView;->rightEndReached:Z

    .line 1666
    iput-boolean v2, p0, Lde/telekom/epub/ui/views/PageView;->leftEndReached:Z

    goto :goto_1

    .line 1669
    :cond_3
    iput-boolean v2, p0, Lde/telekom/epub/ui/views/PageView;->rightEndReached:Z

    .line 1672
    :goto_1
    iget p1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    if-nez p1, :cond_4

    const/4 p1, 0x1

    goto :goto_2

    :cond_4
    const/4 p1, 0x0

    :goto_2
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/PageView;->leftEndReached:Z

    .line 1675
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getHeight()I

    move-result p1

    .line 1676
    iget-wide v3, p0, Lde/telekom/epub/ui/views/PageView;->currentOverallHeight:D

    invoke-virtual {p0, v3, v4}, Lde/telekom/epub/ui/views/PageView;->scaleDimension(D)I

    move-result p2

    if-le p1, p2, :cond_5

    sub-int v3, p1, p2

    goto :goto_3

    :cond_5
    const/4 v3, 0x0

    .line 1678
    :goto_3
    iget v4, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    div-int/lit8 v5, v3, 0x2

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    iput v4, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    add-int/2addr v4, p2

    sub-int v6, p1, v5

    if-ge v4, v6, :cond_7

    sub-int v3, p1, v3

    if-le p2, v3, :cond_6

    sub-int/2addr p1, p2

    sub-int/2addr p1, v5

    .line 1681
    iput p1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    .line 1682
    iput-boolean v7, p0, Lde/telekom/epub/ui/views/PageView;->bottomEndReached:Z

    goto :goto_4

    .line 1684
    :cond_6
    iput v5, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    .line 1685
    iput-boolean v2, p0, Lde/telekom/epub/ui/views/PageView;->bottomEndReached:Z

    .line 1686
    iput-boolean v2, p0, Lde/telekom/epub/ui/views/PageView;->topEndReached:Z

    goto :goto_4

    .line 1689
    :cond_7
    iput-boolean v2, p0, Lde/telekom/epub/ui/views/PageView;->bottomEndReached:Z

    .line 1692
    :goto_4
    iget p1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    if-nez p1, :cond_8

    const/4 p1, 0x1

    goto :goto_5

    :cond_8
    const/4 p1, 0x0

    :goto_5
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/PageView;->topEndReached:Z

    .line 1695
    iget p1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageX:I

    if-ne v0, p1, :cond_a

    iget p1, p0, Lde/telekom/epub/ui/views/PageView;->currentPageY:I

    if-eq v1, p1, :cond_9

    goto :goto_6

    :cond_9
    return v2

    .line 1697
    :cond_a
    :goto_6
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PageView;->updatePages()V

    .line 1698
    invoke-direct {p0}, Lde/telekom/epub/ui/views/PageView;->invalidate_dragBy()V

    return v7
.end method

.method public zoomIn()Z
    .locals 4

    .line 1815
    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    invoke-direct {v0, v1, v3}, Landroid/graphics/PointF;-><init>(FF)V

    .line 1816
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/PageView;->zoomIn(Landroid/graphics/PointF;)Z

    move-result v0

    return v0
.end method

.method public zoomIn(Landroid/graphics/PointF;)Z
    .locals 5

    .line 1821
    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->zoomFactor:F

    const/high16 v1, 0x3fa00000    # 1.25f

    mul-float v2, v0, v1

    const/high16 v3, 0x40a00000    # 5.0f

    const/4 v4, 0x0

    cmpl-float v2, v2, v3

    if-gez v2, :cond_0

    mul-float v0, v0, v1

    .line 1822
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/views/PageView;->updateZoom(Landroid/graphics/PointF;F)V

    .line 1823
    invoke-virtual {p0, v4, v4}, Lde/telekom/epub/ui/views/PageView;->preparePage(ZZ)V

    .line 1826
    :cond_0
    iget p1, p0, Lde/telekom/epub/ui/views/PageView;->zoomFactor:F

    mul-float p1, p1, v1

    cmpg-float p1, p1, v3

    if-gtz p1, :cond_1

    const/4 v4, 0x1

    :cond_1
    return v4
.end method

.method public zoomInPinch(FFF)Z
    .locals 4

    .line 1832
    iget p1, p0, Lde/telekom/epub/ui/views/PageView;->zoomFactor:F

    const/high16 v0, 0x3fa00000    # 1.25f

    mul-float p1, p1, v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/high16 v3, 0x40a00000    # 5.0f

    cmpl-float p1, p1, v3

    if-gez p1, :cond_0

    .line 1833
    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1, p2, p3}, Landroid/graphics/PointF;-><init>(FF)V

    .line 1834
    iget p2, p0, Lde/telekom/epub/ui/views/PageView;->zoomFactor:F

    mul-float p2, p2, v0

    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/views/PageView;->updateZoom(Landroid/graphics/PointF;F)V

    .line 1835
    invoke-virtual {p0, v2, v1}, Lde/telekom/epub/ui/views/PageView;->preparePage(ZZ)V

    .line 1838
    :cond_0
    iget p1, p0, Lde/telekom/epub/ui/views/PageView;->zoomFactor:F

    mul-float p1, p1, v0

    cmpg-float p1, p1, v3

    if-gtz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public zoomOut()Z
    .locals 4

    .line 1860
    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lde/telekom/epub/ui/views/PageView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    invoke-direct {v0, v1, v3}, Landroid/graphics/PointF;-><init>(FF)V

    .line 1861
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/PageView;->zoomOut(Landroid/graphics/PointF;)Z

    move-result v0

    return v0
.end method

.method public zoomOut(Landroid/graphics/PointF;)Z
    .locals 4

    .line 1866
    iget v0, p0, Lde/telekom/epub/ui/views/PageView;->zoomFactor:F

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v3, v0, v2

    if-gtz v3, :cond_0

    return v1

    :cond_0
    const/high16 v3, 0x3fa00000    # 1.25f

    div-float/2addr v0, v3

    cmpg-float v3, v0, v2

    if-gez v3, :cond_1

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1874
    :cond_1
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/views/PageView;->updateZoom(Landroid/graphics/PointF;F)V

    .line 1875
    invoke-virtual {p0, v1, v1}, Lde/telekom/epub/ui/views/PageView;->preparePage(ZZ)V

    .line 1877
    iget p1, p0, Lde/telekom/epub/ui/views/PageView;->zoomFactor:F

    cmpl-float p1, p1, v2

    if-lez p1, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method public zoomOutPinch(FFF)Z
    .locals 4

    .line 1845
    iget p1, p0, Lde/telekom/epub/ui/views/PageView;->zoomFactor:F

    const/high16 v0, 0x3fa00000    # 1.25f

    div-float/2addr p1, v0

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    const/4 v3, 0x1

    cmpg-float p1, p1, v1

    if-lez p1, :cond_0

    .line 1846
    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1, p2, p3}, Landroid/graphics/PointF;-><init>(FF)V

    .line 1847
    iget p2, p0, Lde/telekom/epub/ui/views/PageView;->zoomFactor:F

    div-float/2addr p2, v0

    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/views/PageView;->updateZoom(Landroid/graphics/PointF;F)V

    .line 1848
    invoke-virtual {p0, v3, v2}, Lde/telekom/epub/ui/views/PageView;->preparePage(ZZ)V

    return v3

    .line 1851
    :cond_0
    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1, p2, p3}, Landroid/graphics/PointF;-><init>(FF)V

    .line 1852
    invoke-direct {p0, p1, v1}, Lde/telekom/epub/ui/views/PageView;->updateZoom(Landroid/graphics/PointF;F)V

    .line 1853
    invoke-virtual {p0, v3, v2}, Lde/telekom/epub/ui/views/PageView;->preparePage(ZZ)V

    return v2
.end method
