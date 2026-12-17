.class public Lde/telekom/epub/ui/views/EpubView;
.super Landroid/view/View;
.source "EpubView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/views/EpubView$OnFastPageTurnFinishedListener;,
        Lde/telekom/epub/ui/views/EpubView$RefreshTimer;,
        Lde/telekom/epub/ui/views/EpubView$OnUnrecoverableErrorListener;,
        Lde/telekom/epub/ui/views/EpubView$OnRedrawEpubView;,
        Lde/telekom/epub/ui/views/EpubView$OnDogearClickedListener;
    }
.end annotation


# static fields
.field private static final FASTTURN_THRESHOLD:J = 0x5dcL


# instance fields
.field private alreadyPreparedNextPage:Z

.field private bBuyButtonExtract:Landroid/graphics/Bitmap;

.field private cancelRefreshTimer:Z

.field private counterFastTurnedPagesBeforeEnteringMode:I

.field private counterPagesUntilFullRefresh:I

.field private document:Lde/telekom/epub/dom/interfaces/Document;

.field private dogearClickedListener:Lde/telekom/epub/ui/views/EpubView$OnDogearClickedListener;

.field private dogearsEnabled:Z

.field drawing_finished:Z

.field private errorListener:Lde/telekom/epub/ui/views/EpubView$OnUnrecoverableErrorListener;

.field private fontsize:I

.field private frameSize:Lde/telekom/epub/ui/types/FrameSizeType;

.field private volatile inFastTurnGestureRunning:Z

.field private volatile inFastTurnGestureShoudStop:Z

.field private volatile inFastTurnMode:Z

.field private isExtract:Z

.field private isInitialized:Z

.field private isLayouted:Z

.field private isRenderPageAsync:Z

.field private lastRefreshTimestamp:J

.field private mAfterLastPage:Z

.field private mControllerDogears:Lde/telekom/epub/ui/controller/ControllerDogears;

.field private nextPageNotForPreloading:Z

.field private onFastPageTurnFinishedListener:Lde/telekom/epub/ui/views/EpubView$OnFastPageTurnFinishedListener;

.field private onPageChangedListener:Lde/telekom/epub/ui/interfaces/OnPageChangedListener;

.field private onRedrawEpubView:Lde/telekom/epub/ui/views/EpubView$OnRedrawEpubView;

.field private pageCount:D

.field private pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

.field private final pagesUntilFullRefresh:I

.field pagingInProgress:Z

.field final refreshTimer:Lde/telekom/epub/ui/views/EpubView$RefreshTimer;

.field private renderNextTime:Z

.field private renderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

.field private final setStartingPageHandler:Landroid/os/Handler;

.field private final setStartingPageRunnable:Ljava/lang/Runnable;

.field private tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

.field private touchListener:Landroid/view/View$OnTouchListener;

.field private final viewPort:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 284
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 54
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->alreadyPreparedNextPage:Z

    const/4 v0, 0x0

    .line 55
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->mAfterLastPage:Z

    .line 231
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lde/telekom/epub/ui/views/EpubView;->viewPort:Landroid/graphics/Rect;

    .line 244
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->isLayouted:Z

    .line 245
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->isInitialized:Z

    .line 249
    sget-object v1, Lde/telekom/epub/application/Constants;->EPUB_FONTSIZE_ARRAY:[I

    const/4 v2, 0x6

    aget v1, v1, v2

    iput v1, p0, Lde/telekom/epub/ui/views/EpubView;->fontsize:I

    .line 250
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->dogearsEnabled:Z

    const/4 v1, 0x0

    .line 252
    iput-object v1, p0, Lde/telekom/epub/ui/views/EpubView;->bBuyButtonExtract:Landroid/graphics/Bitmap;

    .line 253
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->isRenderPageAsync:Z

    .line 256
    iput v0, p0, Lde/telekom/epub/ui/views/EpubView;->counterPagesUntilFullRefresh:I

    .line 258
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->renderNextTime:Z

    .line 259
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lde/telekom/epub/ui/views/EpubView;->lastRefreshTimestamp:J

    .line 261
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->inFastTurnMode:Z

    .line 262
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->inFastTurnGestureShoudStop:Z

    .line 263
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->inFastTurnGestureRunning:Z

    .line 264
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->nextPageNotForPreloading:Z

    .line 265
    new-instance v2, Lde/telekom/epub/ui/views/EpubView$RefreshTimer;

    const/16 v3, 0x7d0

    invoke-direct {v2, p0, v3}, Lde/telekom/epub/ui/views/EpubView$RefreshTimer;-><init>(Lde/telekom/epub/ui/views/EpubView;I)V

    iput-object v2, p0, Lde/telekom/epub/ui/views/EpubView;->refreshTimer:Lde/telekom/epub/ui/views/EpubView$RefreshTimer;

    .line 266
    iput-object v1, p0, Lde/telekom/epub/ui/views/EpubView;->mControllerDogears:Lde/telekom/epub/ui/controller/ControllerDogears;

    .line 268
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v1

    .line 269
    invoke-virtual {v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefsRefreshrate()I

    move-result v1

    iput v1, p0, Lde/telekom/epub/ui/views/EpubView;->pagesUntilFullRefresh:I

    .line 270
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->cancelRefreshTimer:Z

    .line 271
    iput v0, p0, Lde/telekom/epub/ui/views/EpubView;->counterFastTurnedPagesBeforeEnteringMode:I

    .line 710
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->drawing_finished:Z

    .line 711
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->pagingInProgress:Z

    .line 791
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->setStartingPageHandler:Landroid/os/Handler;

    .line 792
    new-instance p1, Lde/telekom/epub/ui/views/EpubView$1;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/views/EpubView$1;-><init>(Lde/telekom/epub/ui/views/EpubView;)V

    iput-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->setStartingPageRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    .line 295
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x1

    .line 54
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->alreadyPreparedNextPage:Z

    const/4 p2, 0x0

    .line 55
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/EpubView;->mAfterLastPage:Z

    .line 231
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->viewPort:Landroid/graphics/Rect;

    .line 244
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/EpubView;->isLayouted:Z

    .line 245
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/EpubView;->isInitialized:Z

    .line 249
    sget-object v0, Lde/telekom/epub/application/Constants;->EPUB_FONTSIZE_ARRAY:[I

    const/4 v1, 0x6

    aget v0, v0, v1

    iput v0, p0, Lde/telekom/epub/ui/views/EpubView;->fontsize:I

    .line 250
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->dogearsEnabled:Z

    const/4 v0, 0x0

    .line 252
    iput-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->bBuyButtonExtract:Landroid/graphics/Bitmap;

    .line 253
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->isRenderPageAsync:Z

    .line 256
    iput p2, p0, Lde/telekom/epub/ui/views/EpubView;->counterPagesUntilFullRefresh:I

    .line 258
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->renderNextTime:Z

    .line 259
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lde/telekom/epub/ui/views/EpubView;->lastRefreshTimestamp:J

    .line 261
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/EpubView;->inFastTurnMode:Z

    .line 262
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/EpubView;->inFastTurnGestureShoudStop:Z

    .line 263
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/EpubView;->inFastTurnGestureRunning:Z

    .line 264
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/EpubView;->nextPageNotForPreloading:Z

    .line 265
    new-instance v1, Lde/telekom/epub/ui/views/EpubView$RefreshTimer;

    const/16 v2, 0x7d0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/views/EpubView$RefreshTimer;-><init>(Lde/telekom/epub/ui/views/EpubView;I)V

    iput-object v1, p0, Lde/telekom/epub/ui/views/EpubView;->refreshTimer:Lde/telekom/epub/ui/views/EpubView$RefreshTimer;

    .line 266
    iput-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->mControllerDogears:Lde/telekom/epub/ui/controller/ControllerDogears;

    .line 268
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    .line 269
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefsRefreshrate()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/EpubView;->pagesUntilFullRefresh:I

    .line 270
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/EpubView;->cancelRefreshTimer:Z

    .line 271
    iput p2, p0, Lde/telekom/epub/ui/views/EpubView;->counterFastTurnedPagesBeforeEnteringMode:I

    .line 710
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->drawing_finished:Z

    .line 711
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/EpubView;->pagingInProgress:Z

    .line 791
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->setStartingPageHandler:Landroid/os/Handler;

    .line 792
    new-instance p1, Lde/telekom/epub/ui/views/EpubView$1;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/views/EpubView$1;-><init>(Lde/telekom/epub/ui/views/EpubView;)V

    iput-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->setStartingPageRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 307
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x1

    .line 54
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->alreadyPreparedNextPage:Z

    const/4 p2, 0x0

    .line 55
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/EpubView;->mAfterLastPage:Z

    .line 231
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    iput-object p3, p0, Lde/telekom/epub/ui/views/EpubView;->viewPort:Landroid/graphics/Rect;

    .line 244
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/EpubView;->isLayouted:Z

    .line 245
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/EpubView;->isInitialized:Z

    .line 249
    sget-object p3, Lde/telekom/epub/application/Constants;->EPUB_FONTSIZE_ARRAY:[I

    const/4 v0, 0x6

    aget p3, p3, v0

    iput p3, p0, Lde/telekom/epub/ui/views/EpubView;->fontsize:I

    .line 250
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->dogearsEnabled:Z

    const/4 p3, 0x0

    .line 252
    iput-object p3, p0, Lde/telekom/epub/ui/views/EpubView;->bBuyButtonExtract:Landroid/graphics/Bitmap;

    .line 253
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->isRenderPageAsync:Z

    .line 256
    iput p2, p0, Lde/telekom/epub/ui/views/EpubView;->counterPagesUntilFullRefresh:I

    .line 258
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->renderNextTime:Z

    .line 259
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/ui/views/EpubView;->lastRefreshTimestamp:J

    .line 261
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/EpubView;->inFastTurnMode:Z

    .line 262
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/EpubView;->inFastTurnGestureShoudStop:Z

    .line 263
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/EpubView;->inFastTurnGestureRunning:Z

    .line 264
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/EpubView;->nextPageNotForPreloading:Z

    .line 265
    new-instance v0, Lde/telekom/epub/ui/views/EpubView$RefreshTimer;

    const/16 v1, 0x7d0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/views/EpubView$RefreshTimer;-><init>(Lde/telekom/epub/ui/views/EpubView;I)V

    iput-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->refreshTimer:Lde/telekom/epub/ui/views/EpubView$RefreshTimer;

    .line 266
    iput-object p3, p0, Lde/telekom/epub/ui/views/EpubView;->mControllerDogears:Lde/telekom/epub/ui/controller/ControllerDogears;

    .line 268
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p3

    .line 269
    invoke-virtual {p3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefsRefreshrate()I

    move-result p3

    iput p3, p0, Lde/telekom/epub/ui/views/EpubView;->pagesUntilFullRefresh:I

    .line 270
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/EpubView;->cancelRefreshTimer:Z

    .line 271
    iput p2, p0, Lde/telekom/epub/ui/views/EpubView;->counterFastTurnedPagesBeforeEnteringMode:I

    .line 710
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->drawing_finished:Z

    .line 711
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/EpubView;->pagingInProgress:Z

    .line 791
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->setStartingPageHandler:Landroid/os/Handler;

    .line 792
    new-instance p1, Lde/telekom/epub/ui/views/EpubView$1;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/views/EpubView$1;-><init>(Lde/telekom/epub/ui/views/EpubView;)V

    iput-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->setStartingPageRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/views/EpubView;)Z
    .locals 0

    .line 49
    iget-boolean p0, p0, Lde/telekom/epub/ui/views/EpubView;->inFastTurnMode:Z

    return p0
.end method

.method static synthetic access$002(Lde/telekom/epub/ui/views/EpubView;Z)Z
    .locals 0

    .line 49
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->inFastTurnMode:Z

    return p1
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/views/EpubView;)Z
    .locals 0

    .line 49
    iget-boolean p0, p0, Lde/telekom/epub/ui/views/EpubView;->cancelRefreshTimer:Z

    return p0
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/views/EpubView;)Lde/telekom/epub/ui/views/EpubView$OnFastPageTurnFinishedListener;
    .locals 0

    .line 49
    iget-object p0, p0, Lde/telekom/epub/ui/views/EpubView;->onFastPageTurnFinishedListener:Lde/telekom/epub/ui/views/EpubView$OnFastPageTurnFinishedListener;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/views/EpubView;)Lde/telekom/epub/dom/interfaces/Document;
    .locals 0

    .line 49
    iget-object p0, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    return-object p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/views/EpubView;)Lde/telekom/epub/dom/interfaces/Location;
    .locals 0

    .line 49
    invoke-direct {p0}, Lde/telekom/epub/ui/views/EpubView;->calculatePageLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p0

    return-object p0
.end method

.method private calculatePageLocation()Lde/telekom/epub/dom/interfaces/Location;
    .locals 7

    .line 670
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->getScreenBeginningLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 672
    iget-object v1, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v1}, Lde/telekom/epub/dom/interfaces/Document;->getScreenEndLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 674
    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v2

    .line 675
    invoke-interface {v1}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v4

    sub-double/2addr v4, v2

    const-wide/16 v2, 0x0

    cmpl-double v6, v4, v2

    if-lez v6, :cond_1

    move-object v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return-object v0
.end method

.method private drawPage(Landroid/graphics/Canvas;)V
    .locals 1

    .line 695
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->intersects(Landroid/graphics/Canvas;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 696
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 698
    iget-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->inFastTurnMode:Z

    if-nez p1, :cond_0

    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 699
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/EpubView;->prepareNextPage()V

    :cond_0
    return-void
.end method

.method private updateDogear()V
    .locals 2

    .line 1054
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->mControllerDogears:Lde/telekom/epub/ui/controller/ControllerDogears;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-nez v1, :cond_0

    goto :goto_0

    .line 1058
    :cond_0
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/controller/ControllerDogears;->existsDogearOnCurrentPage(Lde/telekom/epub/dom/interfaces/Document;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 1060
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/views/EpubView;->showDogear(Z)V

    goto :goto_0

    .line 1062
    :cond_1
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/views/EpubView;->hideDogear(Z)V

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public calculatePointF(Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 6

    .line 373
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 377
    :cond_0
    invoke-virtual {v0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->getEpubPageBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 378
    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    .line 379
    iget v3, v0, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    .line 380
    iget v4, v0, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    .line 381
    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    .line 382
    iget v5, p1, Landroid/graphics/PointF;->x:F

    cmpl-float v5, v5, v2

    if-ltz v5, :cond_1

    iget v5, p1, Landroid/graphics/PointF;->x:F

    cmpg-float v3, v5, v3

    if-gtz v3, :cond_1

    iget v3, p1, Landroid/graphics/PointF;->y:F

    cmpg-float v0, v3, v0

    if-gtz v0, :cond_1

    iget v0, p1, Landroid/graphics/PointF;->y:F

    cmpl-float v0, v0, v4

    if-ltz v0, :cond_1

    .line 384
    iget v0, p1, Landroid/graphics/PointF;->y:F

    sub-float/2addr v0, v4

    .line 385
    iget p1, p1, Landroid/graphics/PointF;->x:F

    sub-float/2addr p1, v2

    .line 386
    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, p1, v0}, Landroid/graphics/PointF;-><init>(FF)V

    :cond_1
    :goto_0
    return-object v1
.end method

.method public clearCachedZoom()V
    .locals 1

    .line 1076
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    if-eqz v0, :cond_0

    .line 1077
    invoke-virtual {v0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->clearCachedZoom()V

    :cond_0
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 318
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->touchListener:Landroid/view/View$OnTouchListener;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 319
    invoke-interface {v0, p0, p1}, Landroid/view/View$OnTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 325
    :try_start_0
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/EpubView;->onTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    new-array v0, v2, [Ljava/lang/Object;

    const-string v2, "Unable to show this page"

    .line 327
    invoke-static {p1, v2, v0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 328
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->errorListener:Lde/telekom/epub/ui/views/EpubView$OnUnrecoverableErrorListener;

    invoke-interface {v0, p1}, Lde/telekom/epub/ui/views/EpubView$OnUnrecoverableErrorListener;->onUnrecoverableError(Ljava/lang/Exception;)V

    :cond_1
    :goto_1
    return v1
.end method

.method public getControllerDogears()Lde/telekom/epub/ui/controller/ControllerDogears;
    .locals 1

    .line 341
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->mControllerDogears:Lde/telekom/epub/ui/controller/ControllerDogears;

    return-object v0
.end method

.method public getDocument()Lde/telekom/epub/dom/interfaces/Document;
    .locals 2

    .line 351
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-nez v0, :cond_0

    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result v0

    if-ltz v0, :cond_0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "::getDocument - DOCUMENT IS NULL: YOU WILL CRASH SOON!"

    .line 352
    invoke-static {v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 354
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    return-object v0
.end method

.method public getDrawingStatus()Z
    .locals 1

    .line 718
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->drawing_finished:Z

    return v0
.end method

.method public getExternalLinkIfItIsALink(Landroid/graphics/PointF;)Ljava/lang/String;
    .locals 5

    .line 405
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/EpubView;->calculatePointF(Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 407
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    iget v1, p1, Landroid/graphics/PointF;->x:F

    float-to-double v1, v1

    iget p1, p1, Landroid/graphics/PointF;->y:F

    float-to-double v3, p1

    invoke-virtual {v0, v1, v2, v3, v4}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getExternalLinkTarget(DD)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getFontsize()I
    .locals 1

    .line 364
    iget v0, p0, Lde/telekom/epub/ui/views/EpubView;->fontsize:I

    return v0
.end method

.method public getLinkTargetLocationIfItIsALink(Landroid/graphics/PointF;)Lde/telekom/epub/dom/interfaces/Location;
    .locals 5

    .line 393
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/EpubView;->calculatePointF(Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 395
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    iget v1, p1, Landroid/graphics/PointF;->x:F

    float-to-double v1, v1

    iget p1, p1, Landroid/graphics/PointF;->y:F

    float-to-double v3, p1

    invoke-virtual {v0, v1, v2, v3, v4}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getLinkTargetLocation(DD)J

    move-result-wide v0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 396
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, p1, v2

    const-string v2, "getLinkTargetLocationIfItIsALink.l=%s"

    invoke-static {v2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_0

    .line 398
    new-instance p1, Lde/telekom/epub/dom/rmsdk/RMLocation;

    invoke-direct {p1, v0, v1}, Lde/telekom/epub/dom/rmsdk/RMLocation;-><init>(J)V

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getOnTouchLister()Landroid/view/View$OnTouchListener;
    .locals 1

    .line 989
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->touchListener:Landroid/view/View$OnTouchListener;

    return-object v0
.end method

.method public getPageBounds()Landroid/graphics/Rect;
    .locals 1

    .line 1083
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    if-eqz v0, :cond_0

    .line 1084
    invoke-virtual {v0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->getEpubPageBounds()Landroid/graphics/Rect;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getPageCount()D
    .locals 2

    .line 432
    iget-wide v0, p0, Lde/telekom/epub/ui/views/EpubView;->pageCount:D

    return-wide v0
.end method

.method public getPageDrawable()Lde/telekom/epub/ui/drawable/EpubPageDrawable;
    .locals 1

    .line 336
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    return-object v0
.end method

.method public getRenderer()Lde/telekom/epub/dom/rmsdk/RMRenderer;
    .locals 1

    .line 442
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->renderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    return-object v0
.end method

.method public handleStatusbarIsShowing(Z)V
    .locals 1

    const/4 v0, 0x0

    .line 447
    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/views/EpubView;->handleStatusbarIsShowing(ZZ)V

    return-void
.end method

.method public handleStatusbarIsShowing(ZZ)V
    .locals 0

    .line 452
    iput-boolean p2, p0, Lde/telekom/epub/ui/views/EpubView;->renderNextTime:Z

    .line 453
    iget-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 454
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->renderNextTime:Z

    :cond_0
    return-void
.end method

.method public hideDogear(Z)V
    .locals 1

    .line 463
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    if-eqz v0, :cond_0

    .line 464
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->hideDogear(Z)V

    :cond_0
    return-void
.end method

.method public initEpubView(Z)Z
    .locals 25

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 474
    iput-boolean v1, v0, Lde/telekom/epub/ui/views/EpubView;->isExtract:Z

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    .line 475
    iget-boolean v4, v0, Lde/telekom/epub/ui/views/EpubView;->isInitialized:Z

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "initEpubView.isInitialized=%s"

    invoke-static {v4, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 476
    iget-boolean v3, v0, Lde/telekom/epub/ui/views/EpubView;->isInitialized:Z

    if-eqz v3, :cond_0

    return v2

    .line 479
    :cond_0
    iget-boolean v3, v0, Lde/telekom/epub/ui/views/EpubView;->isLayouted:Z

    if-eqz v3, :cond_8

    iget-object v3, v0, Lde/telekom/epub/ui/views/EpubView;->renderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    if-eqz v3, :cond_8

    iget-object v3, v0, Lde/telekom/epub/ui/views/EpubView;->viewPort:Landroid/graphics/Rect;

    if-eqz v3, :cond_8

    iget-object v3, v0, Lde/telekom/epub/ui/views/EpubView;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    if-eqz v3, :cond_8

    iget-object v3, v0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-nez v3, :cond_1

    goto/16 :goto_4

    .line 482
    :cond_1
    invoke-interface {v3}, Lde/telekom/epub/dom/interfaces/Document;->getPageCount()D

    move-result-wide v3

    iput-wide v3, v0, Lde/telekom/epub/ui/views/EpubView;->pageCount:D

    .line 485
    new-instance v3, Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    iget-object v4, v0, Lde/telekom/epub/ui/views/EpubView;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    iget-boolean v6, v0, Lde/telekom/epub/ui/views/EpubView;->isExtract:Z

    invoke-direct {v3, v0, v4, v6}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;-><init>(Lde/telekom/epub/ui/views/EpubView;Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;Z)V

    iput-object v3, v0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    .line 486
    iget-boolean v4, v0, Lde/telekom/epub/ui/views/EpubView;->dogearsEnabled:Z

    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->setDogearsEnabled(Z)V

    .line 487
    iget-object v3, v0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    iget-object v4, v0, Lde/telekom/epub/ui/views/EpubView;->viewPort:Landroid/graphics/Rect;

    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->setBounds(Landroid/graphics/Rect;)V

    .line 488
    iget-object v3, v0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    invoke-virtual {v3}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->getEpubPageBounds()Landroid/graphics/Rect;

    move-result-object v3

    const-wide/16 v6, 0x0

    .line 492
    iget-object v4, v0, Lde/telekom/epub/ui/views/EpubView;->frameSize:Lde/telekom/epub/ui/types/FrameSizeType;

    if-eqz v4, :cond_2

    .line 493
    invoke-virtual {v4}, Lde/telekom/epub/ui/types/FrameSizeType;->toPixel()I

    move-result v4

    int-to-double v6, v4

    :cond_2
    move-wide/from16 v16, v6

    .line 498
    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v4

    if-lez v4, :cond_4

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v4

    if-gtz v4, :cond_3

    goto :goto_0

    .line 512
    :cond_3
    iget-object v8, v0, Lde/telekom/epub/ui/views/EpubView;->renderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-double v9, v1

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-double v11, v1

    const/4 v13, 0x0

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    iget v1, v0, Lde/telekom/epub/ui/views/EpubView;->fontsize:I

    int-to-double v3, v1

    move-wide/from16 v22, v3

    const/16 v24, 0x0

    move-wide/from16 v14, v16

    invoke-virtual/range {v8 .. v24}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->setParams(DDZDDDDDZ)V

    goto :goto_2

    .line 500
    :cond_4
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/views/EpubView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    .line 501
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v4

    const v6, 0x7f060164

    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v6

    sub-int/2addr v4, v6

    const v6, 0x7f060165

    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v6

    sub-int/2addr v4, v6

    if-eqz v1, :cond_5

    const v1, 0x7f060167

    .line 504
    invoke-virtual {v3, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    goto :goto_1

    :cond_5
    const v1, 0x7f060166

    .line 506
    invoke-virtual {v3, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 508
    :goto_1
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v6

    sub-int/2addr v6, v1

    const v1, 0x7f060163

    invoke-virtual {v3, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    sub-int/2addr v6, v1

    .line 509
    iget-object v8, v0, Lde/telekom/epub/ui/views/EpubView;->renderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    int-to-double v9, v4

    int-to-double v11, v6

    const/4 v13, 0x0

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    iget v1, v0, Lde/telekom/epub/ui/views/EpubView;->fontsize:I

    int-to-double v3, v1

    move-wide/from16 v22, v3

    const/16 v24, 0x0

    move-wide/from16 v14, v16

    invoke-virtual/range {v8 .. v24}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->setParams(DDZDDDDDZ)V

    .line 516
    :goto_2
    iget-object v1, v0, Lde/telekom/epub/ui/views/EpubView;->onRedrawEpubView:Lde/telekom/epub/ui/views/EpubView$OnRedrawEpubView;

    invoke-interface {v1}, Lde/telekom/epub/ui/views/EpubView$OnRedrawEpubView;->onRedrawFinished()V

    .line 520
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/views/EpubView;->getContext()Landroid/content/Context;

    move-result-object v1

    instance-of v1, v1, Lde/telekom/epub/ui/activities/EpubViewerActivity;

    if-eqz v1, :cond_6

    .line 521
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/views/EpubView;->getContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-boolean v1, v1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->changingFontsInProgress:Z

    xor-int/2addr v1, v2

    new-array v3, v2, [Ljava/lang/Object;

    .line 522
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v3, v5

    const-string v4, "doPrepareTiles=%s"

    invoke-static {v4, v3}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_3

    :cond_6
    const/4 v1, 0x1

    :goto_3
    if-eqz v1, :cond_7

    .line 525
    invoke-virtual/range {p0 .. p0}, Lde/telekom/epub/ui/views/EpubView;->prepareTiles()V

    .line 527
    :cond_7
    iput-boolean v2, v0, Lde/telekom/epub/ui/views/EpubView;->isInitialized:Z

    .line 529
    invoke-direct/range {p0 .. p0}, Lde/telekom/epub/ui/views/EpubView;->updateDogear()V

    return v2

    :cond_8
    :goto_4
    return v5
.end method

.method public isDogearsEnabled()Z
    .locals 1

    .line 536
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->dogearsEnabled:Z

    return v0
.end method

.method public isInFastMode()Z
    .locals 1

    .line 541
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->inFastTurnMode:Z

    return v0
.end method

.method public isInFastTurnGestureRunning()Z
    .locals 1

    .line 553
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->inFastTurnGestureRunning:Z

    return v0
.end method

.method public isNextPageNotForPreloading()Z
    .locals 1

    .line 417
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->nextPageNotForPreloading:Z

    return v0
.end method

.method public navigateToLocation(Lde/telekom/epub/dom/interfaces/Location;Z)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 567
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0, p1}, Lde/telekom/epub/dom/interfaces/Document;->navigateToLocation(Lde/telekom/epub/dom/interfaces/Location;)V

    if-eqz p2, :cond_1

    .line 569
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/EpubView;->refresh()V

    .line 571
    :cond_1
    invoke-direct {p0}, Lde/telekom/epub/ui/views/EpubView;->updateDogear()V

    .line 572
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/EpubView;->prepareTiles()V

    const/4 p1, 0x0

    .line 573
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/EpubView;->notifyPageChanged(Z)V

    return-void
.end method

.method public navigateToPage(ZD)Z
    .locals 9

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 591
    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "navigateToPage(): page = %s"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 593
    iget-wide v1, p0, Lde/telekom/epub/ui/views/EpubView;->pageCount:D

    cmpg-double v4, p2, v1

    if-gez v4, :cond_4

    const-wide/16 v1, 0x0

    cmpl-double v4, p2, v1

    if-ltz v4, :cond_4

    const-wide/high16 v4, -0x4010000000000000L    # -1.0

    if-eqz p1, :cond_0

    .line 596
    iget-object v6, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v6}, Lde/telekom/epub/dom/interfaces/Document;->getScreenBeginningLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v6

    if-eqz v6, :cond_0

    .line 598
    invoke-interface {v6}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v6

    goto :goto_0

    :cond_0
    move-wide v6, v4

    .line 601
    :goto_0
    iget-object v8, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v8, p2, p3}, Lde/telekom/epub/dom/interfaces/Document;->navigateToPage(D)Z

    move-result v8

    if-eqz p1, :cond_3

    cmpl-double p1, v6, v4

    if-eqz p1, :cond_3

    cmpl-double p1, p2, v6

    if-eqz p1, :cond_3

    .line 604
    iget-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Document;->getScreenBeginningLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 606
    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v4

    .line 607
    invoke-static {v6, v7, v4, v5}, Ljava/lang/Double;->compare(DD)I

    move-result p1

    if-nez p1, :cond_3

    cmpl-double p1, p2, v6

    if-lez p1, :cond_1

    const/4 v3, 0x1

    :cond_1
    if-eqz v3, :cond_2

    .line 610
    iget-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {p1, p2, p3}, Lde/telekom/epub/dom/interfaces/Document;->getTocPageNextRelativeTo(D)D

    move-result-wide p1

    .line 611
    iget-wide v3, p0, Lde/telekom/epub/ui/views/EpubView;->pageCount:D

    cmpg-double p3, p1, v3

    if-gtz p3, :cond_3

    cmpl-double p3, p1, v1

    if-ltz p3, :cond_3

    .line 612
    iget-object p3, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {p3, p1, p2}, Lde/telekom/epub/dom/interfaces/Document;->navigateToPage(D)Z

    move-result p1

    goto :goto_1

    .line 615
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {p1, p2, p3}, Lde/telekom/epub/dom/interfaces/Document;->getTocPagePreviousRelativeTo(D)D

    move-result-wide p1

    .line 616
    iget-wide v3, p0, Lde/telekom/epub/ui/views/EpubView;->pageCount:D

    cmpg-double p3, p1, v3

    if-gez p3, :cond_3

    cmpl-double p3, p1, v1

    if-ltz p3, :cond_3

    .line 617
    iget-object p3, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {p3, p1, p2}, Lde/telekom/epub/dom/interfaces/Document;->navigateToPage(D)Z

    move-result p1

    :goto_1
    move v3, p1

    goto :goto_2

    :cond_3
    move v3, v8

    .line 624
    :goto_2
    invoke-direct {p0}, Lde/telekom/epub/ui/views/EpubView;->updateDogear()V

    if-eqz v3, :cond_4

    .line 626
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/EpubView;->prepareTiles()V

    .line 627
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/EpubView;->notifyPageChanged(Z)V

    :cond_4
    return v3
.end method

.method public nextDocument()V
    .locals 1

    .line 658
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->nextScreen()V

    return-void
.end method

.method public nextPage()Z
    .locals 2

    .line 640
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->inFastTurnGestureShoudStop:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 644
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->nextScreen()V

    .line 645
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    if-eqz v0, :cond_1

    .line 646
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/EpubView;->isRenderPageAsync:Z

    .line 648
    :cond_1
    invoke-direct {p0}, Lde/telekom/epub/ui/views/EpubView;->updateDogear()V

    .line 649
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/EpubView;->prepareTiles()V

    const/4 v0, 0x1

    return v0
.end method

.method public notifyPageChanged(Z)V
    .locals 5

    .line 684
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->onPageChangedListener:Lde/telekom/epub/ui/interfaces/OnPageChangedListener;

    if-eqz v0, :cond_0

    .line 685
    invoke-direct {p0}, Lde/telekom/epub/ui/views/EpubView;->calculatePageLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 687
    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    aput-object v3, v1, v2

    const-string v2, "notifyPageChanged(): page position = %s"

    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 688
    iget-object v1, p0, Lde/telekom/epub/ui/views/EpubView;->onPageChangedListener:Lde/telekom/epub/ui/interfaces/OnPageChangedListener;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Location;->getPagePosition()D

    move-result-wide v2

    invoke-interface {v1, v2, v3, p1}, Lde/telekom/epub/ui/interfaces/OnPageChangedListener;->onPageChanged(DZ)V

    :cond_0
    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 730
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    if-nez v0, :cond_0

    return-void

    .line 733
    :cond_0
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/views/EpubView;->drawPage(Landroid/graphics/Canvas;)V

    .line 735
    iget-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->pagingInProgress:Z

    if-nez p1, :cond_1

    const/4 p1, 0x1

    .line 736
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->drawing_finished:Z

    :cond_1
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 1

    .line 745
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->renderNextTime:Z

    if-eqz v0, :cond_0

    .line 746
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    if-eqz p1, :cond_0

    sub-int/2addr p2, p4

    .line 747
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-lez p1, :cond_0

    sub-int/2addr p3, p5

    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-lez p1, :cond_0

    const/4 p1, 0x1

    .line 748
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->isLayouted:Z

    const/4 p1, 0x0

    .line 749
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->isInitialized:Z

    .line 750
    iget-object p4, p0, Lde/telekom/epub/ui/views/EpubView;->viewPort:Landroid/graphics/Rect;

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p3

    invoke-virtual {p4, p1, p1, p2, p3}, Landroid/graphics/Rect;->set(IIII)V

    .line 752
    :try_start_0
    iget-boolean p2, p0, Lde/telekom/epub/ui/views/EpubView;->isExtract:Z

    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/views/EpubView;->initEpubView(Z)Z
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    new-array p1, p1, [Ljava/lang/Object;

    const-string p3, "There was an Error while initializing the Epubview, this means RMSDK was not able to open the document"

    .line 755
    invoke-static {p2, p3, p1}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 756
    iget-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->errorListener:Lde/telekom/epub/ui/views/EpubView$OnUnrecoverableErrorListener;

    invoke-interface {p1, p2}, Lde/telekom/epub/ui/views/EpubView$OnUnrecoverableErrorListener;->onUnrecoverableError(Ljava/lang/Exception;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public preloadNextPage()Z
    .locals 4

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "preloadNextPage()  pageDrawable"

    .line 58
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 60
    iget-object v1, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    if-eqz v1, :cond_4

    iget-boolean v1, p0, Lde/telekom/epub/ui/views/EpubView;->inFastTurnMode:Z

    if-eqz v1, :cond_0

    goto :goto_1

    .line 63
    :cond_0
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->isRenderPageAsync:Z

    .line 66
    iget v0, p0, Lde/telekom/epub/ui/views/EpubView;->counterPagesUntilFullRefresh:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iget v2, p0, Lde/telekom/epub/ui/views/EpubView;->pagesUntilFullRefresh:I

    if-lt v0, v2, :cond_1

    .line 67
    sget-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->FULL_REFRESH:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v0, v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    goto :goto_0

    .line 69
    :cond_1
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 71
    sget-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->GLR16_PARTIAL:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v0, v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    goto :goto_0

    .line 74
    :cond_2
    sget-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->DEFAULT_UI_MODE:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v0, v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    .line 79
    :goto_0
    iget-boolean v2, p0, Lde/telekom/epub/ui/views/EpubView;->isExtract:Z

    if-eqz v2, :cond_3

    iget-object v2, p0, Lde/telekom/epub/ui/views/EpubView;->bBuyButtonExtract:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_3

    .line 80
    iget-object v3, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    invoke-virtual {v3, v2}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->setCachedBuyButton(Landroid/graphics/Bitmap;)V

    .line 83
    :cond_3
    iget-object v2, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    invoke-static {v2, p0, v0}, Lde/telekom/epub/utils/ScreenHelper;->postFB(Lde/telekom/epub/ui/drawable/EpubPageDrawable;Lde/telekom/epub/ui/views/EpubView;I)Z

    .line 86
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->nextScreen()V

    .line 88
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->drawToFramebuffer(Lde/telekom/epub/ui/drawable/EpubPageDrawable;)Z

    .line 90
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->previousScreen()V

    .line 92
    invoke-direct {p0}, Lde/telekom/epub/ui/views/EpubView;->updateDogear()V

    .line 93
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/EpubView;->prepareTiles()V

    return v1

    :cond_4
    :goto_1
    return v0
.end method

.method public prepareNextPage()V
    .locals 3

    .line 105
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->alreadyPreparedNextPage:Z

    if-nez v0, :cond_3

    .line 107
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->nextScreen()V

    .line 110
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/EpubView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->isAfterLastPage()Z

    move-result v0

    .line 111
    iget-boolean v1, p0, Lde/telekom/epub/ui/views/EpubView;->mAfterLastPage:Z

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    return-void

    .line 114
    :cond_0
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->mAfterLastPage:Z

    .line 117
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getLinkCount()I

    move-result v0

    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getExternalLinkCount()I

    move-result v1

    add-int/2addr v0, v1

    const/4 v1, 0x1

    if-lez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 118
    :goto_0
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->nextPageNotForPreloading:Z

    if-nez v0, :cond_2

    .line 122
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/EpubView;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/EpubViewerActivity;

    .line 123
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getDocumentController()Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    move-result-object v0

    .line 124
    iget-object v2, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->isCurrentScreenWithHighlight(Lde/telekom/epub/dom/interfaces/Document;)Z

    move-result v0

    iput-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->nextPageNotForPreloading:Z

    .line 127
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->previousScreen()V

    .line 128
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/EpubView;->alreadyPreparedNextPage:Z

    :cond_3
    return-void
.end method

.method public prepareTiles()V
    .locals 1

    .line 662
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->inFastTurnMode:Z

    if-nez v0, :cond_0

    .line 663
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    invoke-virtual {v0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->prepareTiles()V

    :cond_0
    return-void
.end method

.method public previousDocument()V
    .locals 1

    .line 787
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->previousScreen()V

    return-void
.end method

.method public previousPage()Z
    .locals 2

    .line 769
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->inFastTurnGestureShoudStop:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 772
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Document;->previousScreen()V

    .line 773
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    if-eqz v0, :cond_1

    .line 774
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/EpubView;->isRenderPageAsync:Z

    .line 776
    :cond_1
    invoke-direct {p0}, Lde/telekom/epub/ui/views/EpubView;->updateDogear()V

    .line 777
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/EpubView;->prepareTiles()V

    .line 778
    iput-boolean v1, p0, Lde/telekom/epub/ui/views/EpubView;->mAfterLastPage:Z

    const/4 v0, 0x1

    return v0
.end method

.method public recycleCachedMergedBitmapOfPreloading()V
    .locals 1

    .line 1067
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    if-eqz v0, :cond_0

    .line 1068
    invoke-virtual {v0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->recycleCachedMergedBitmap()V

    :cond_0
    return-void
.end method

.method public refresh()V
    .locals 7

    .line 809
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lde/telekom/epub/ui/views/EpubView;->lastRefreshTimestamp:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x5dc

    const/4 v4, 0x0

    const/4 v5, 0x1

    cmp-long v6, v0, v2

    if-gez v6, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 811
    :goto_0
    iget-boolean v1, p0, Lde/telekom/epub/ui/views/EpubView;->inFastTurnGestureRunning:Z

    if-nez v1, :cond_3

    if-eqz v0, :cond_1

    goto :goto_1

    .line 832
    :cond_1
    iget v0, p0, Lde/telekom/epub/ui/views/EpubView;->counterFastTurnedPagesBeforeEnteringMode:I

    if-lez v0, :cond_2

    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 834
    invoke-static {v4}, Lde/telekom/epub/utils/ScreenHelper;->setEpubDialogOpened(Z)V

    .line 835
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/EpubView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->enable2Stepssuspend(Landroid/content/Context;)V

    .line 837
    :cond_2
    iput v4, p0, Lde/telekom/epub/ui/views/EpubView;->counterFastTurnedPagesBeforeEnteringMode:I

    goto :goto_2

    .line 812
    :cond_3
    :goto_1
    iget v0, p0, Lde/telekom/epub/ui/views/EpubView;->counterFastTurnedPagesBeforeEnteringMode:I

    add-int/2addr v0, v5

    iput v0, p0, Lde/telekom/epub/ui/views/EpubView;->counterFastTurnedPagesBeforeEnteringMode:I

    .line 813
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->setStartingPageHandler:Landroid/os/Handler;

    iget-object v1, p0, Lde/telekom/epub/ui/views/EpubView;->setStartingPageRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 816
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->inFastTurnGestureRunning:Z

    if-nez v0, :cond_5

    iget v0, p0, Lde/telekom/epub/ui/views/EpubView;->counterFastTurnedPagesBeforeEnteringMode:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_4

    goto :goto_3

    :cond_4
    :goto_2
    const/4 v0, 0x0

    goto :goto_4

    .line 817
    :cond_5
    :goto_3
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 818
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->isPreloading()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 819
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/EpubView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->disable2Stepssuspend(Landroid/content/Context;)V

    .line 820
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    .line 824
    :cond_6
    iput-boolean v5, p0, Lde/telekom/epub/ui/views/EpubView;->inFastTurnMode:Z

    .line 825
    sget-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->A2_MODE_WAIT_MONOCHROME:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v0, v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-static {p0, v5, v0}, Lde/telekom/epub/utils/ScreenHelper;->refreshPartial(Landroid/view/View;ZI)V

    .line 826
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->refreshTimer:Lde/telekom/epub/ui/views/EpubView$RefreshTimer;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView$RefreshTimer;->cancel()V

    .line 827
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->refreshTimer:Lde/telekom/epub/ui/views/EpubView$RefreshTimer;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView$RefreshTimer;->start()Landroid/os/CountDownTimer;

    .line 828
    iput v4, p0, Lde/telekom/epub/ui/views/EpubView;->counterPagesUntilFullRefresh:I

    const/4 v0, 0x1

    :goto_4
    if-nez v0, :cond_9

    .line 840
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->setStartingPageHandler:Landroid/os/Handler;

    iget-object v1, p0, Lde/telekom/epub/ui/views/EpubView;->setStartingPageRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 841
    iget v0, p0, Lde/telekom/epub/ui/views/EpubView;->counterFastTurnedPagesBeforeEnteringMode:I

    if-nez v0, :cond_7

    iget v0, p0, Lde/telekom/epub/ui/views/EpubView;->counterPagesUntilFullRefresh:I

    add-int/2addr v0, v5

    iput v0, p0, Lde/telekom/epub/ui/views/EpubView;->counterPagesUntilFullRefresh:I

    iget v1, p0, Lde/telekom/epub/ui/views/EpubView;->pagesUntilFullRefresh:I

    if-lt v0, v1, :cond_7

    .line 842
    iput v4, p0, Lde/telekom/epub/ui/views/EpubView;->counterPagesUntilFullRefresh:I

    new-array v0, v4, [Ljava/lang/Object;

    const-string v1, "paging refresh: threshold (reading settings) reached -> perform full refresh."

    .line 843
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 844
    invoke-static {p0, v5}, Lde/telekom/epub/utils/ScreenHelper;->fullRefreshPartial(Landroid/view/View;Z)V

    goto :goto_6

    .line 847
    :cond_7
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-eqz v0, :cond_8

    sget-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->GLR16_PARTIAL:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    goto :goto_5

    :cond_8
    sget-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->DEFAULT_UI_MODE:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    :goto_5
    new-array v1, v5, [Ljava/lang/Object;

    aput-object v0, v1, v4

    const-string v2, "paging refresh: default refresh with mode: %s"

    .line 848
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 849
    iget v0, v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-static {p0, v5, v0}, Lde/telekom/epub/utils/ScreenHelper;->refreshPartial(Landroid/view/View;ZI)V

    .line 852
    :cond_9
    :goto_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/ui/views/EpubView;->lastRefreshTimestamp:J

    return-void
.end method

.method public renderPageAsync()Z
    .locals 1

    .line 856
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->isRenderPageAsync:Z

    return v0
.end method

.method public requestRedraw(Z)V
    .locals 1

    .line 861
    sget-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->FULL_REFRESH_PARTIAL_WAIT:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v0, v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/views/EpubView;->requestRedraw(ZI)V

    return-void
.end method

.method public requestRedraw(ZI)V
    .locals 1

    .line 866
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    .line 868
    invoke-virtual {v0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->disableCacheNextDraw()V

    .line 869
    iget-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->drawScreenPart(Lde/telekom/epub/dom/Tile;)V

    .line 871
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    invoke-virtual {p1}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->prepareTiles()V

    const/4 p1, 0x0

    .line 872
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->isRenderPageAsync:Z

    .line 873
    invoke-static {p0, p2}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->view_postInvalidate(Landroid/view/View;I)V

    :cond_1
    return-void
.end method

.method public requestRedrawTile(Lde/telekom/epub/dom/Tile;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 878
    iget-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 880
    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->drawScreenPart(Lde/telekom/epub/dom/Tile;)V

    .line 881
    iget-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    invoke-virtual {p1}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->prepareTiles()V

    const/4 p1, 0x0

    .line 882
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->isRenderPageAsync:Z

    .line 883
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/EpubView;->postInvalidate()V

    :cond_0
    return-void
.end method

.method public setAlreadyPreparedNextPage(Z)V
    .locals 0

    .line 98
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->alreadyPreparedNextPage:Z

    return-void
.end method

.method public setButtonDrawable(Landroid/graphics/Bitmap;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 706
    iput-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->bBuyButtonExtract:Landroid/graphics/Bitmap;

    :cond_0
    return-void
.end method

.method public setCancelRefreshTimer(Z)V
    .locals 0

    .line 275
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->cancelRefreshTimer:Z

    return-void
.end method

.method public setControllerDogears(Lde/telekom/epub/ui/controller/ControllerDogears;)V
    .locals 0

    .line 889
    iput-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->mControllerDogears:Lde/telekom/epub/ui/controller/ControllerDogears;

    return-void
.end method

.method public setDocument(Lde/telekom/epub/dom/interfaces/Document;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 902
    iput-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    return-void

    .line 900
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "document must not be null!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setDogearsEnabled(Z)V
    .locals 0

    .line 907
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->dogearsEnabled:Z

    return-void
.end method

.method public setDrawingStatus(Z)V
    .locals 0

    .line 714
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->drawing_finished:Z

    return-void
.end method

.method public setErrorListener(Lde/telekom/epub/ui/views/EpubView$OnUnrecoverableErrorListener;)V
    .locals 0

    .line 148
    iput-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->errorListener:Lde/telekom/epub/ui/views/EpubView$OnUnrecoverableErrorListener;

    return-void
.end method

.method public setFontsize(I)V
    .locals 3

    .line 917
    iget v0, p0, Lde/telekom/epub/ui/views/EpubView;->fontsize:I

    if-eq p1, v0, :cond_0

    .line 918
    iput p1, p0, Lde/telekom/epub/ui/views/EpubView;->fontsize:I

    .line 919
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->renderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    if-eqz v0, :cond_0

    int-to-double v1, p1

    .line 920
    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->setFontsize(D)V

    :cond_0
    return-void
.end method

.method public setFrameSize(Lde/telekom/epub/ui/types/FrameSizeType;)V
    .locals 10

    .line 932
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->frameSize:Lde/telekom/epub/ui/types/FrameSizeType;

    if-eq p1, v0, :cond_0

    .line 933
    iput-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->frameSize:Lde/telekom/epub/ui/types/FrameSizeType;

    .line 934
    iget-object v1, p0, Lde/telekom/epub/ui/views/EpubView;->renderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    if-eqz v1, :cond_0

    .line 935
    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FrameSizeType;->toPixel()I

    move-result v0

    int-to-double v2, v0

    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FrameSizeType;->toPixel()I

    move-result p1

    int-to-double v4, p1

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    invoke-virtual/range {v1 .. v9}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->setMargins(DDDD)V

    .line 936
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/EpubView;->postInvalidate()V

    :cond_0
    return-void
.end method

.method public setInFastTurnGestureRunning(Z)V
    .locals 0

    .line 549
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->inFastTurnGestureRunning:Z

    return-void
.end method

.method public setInFastTurnModeShouldStop(Z)V
    .locals 0

    .line 545
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->inFastTurnGestureShoudStop:Z

    return-void
.end method

.method public setInitialized(Z)V
    .locals 0

    .line 948
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->isInitialized:Z

    return-void
.end method

.method public setNextPageNotForPreloading(Z)V
    .locals 0

    .line 422
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->nextPageNotForPreloading:Z

    return-void
.end method

.method public setOnDogearClickedListener(Lde/telekom/epub/ui/views/EpubView$OnDogearClickedListener;)V
    .locals 0

    .line 958
    iput-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->dogearClickedListener:Lde/telekom/epub/ui/views/EpubView$OnDogearClickedListener;

    return-void
.end method

.method public setOnFastPageTurnFinishedListener(Lde/telekom/epub/ui/views/EpubView$OnFastPageTurnFinishedListener;)V
    .locals 0

    .line 972
    iput-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->onFastPageTurnFinishedListener:Lde/telekom/epub/ui/views/EpubView$OnFastPageTurnFinishedListener;

    return-void
.end method

.method public setOnPageChangedListener(Lde/telekom/epub/ui/interfaces/OnPageChangedListener;)V
    .locals 0

    .line 968
    iput-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->onPageChangedListener:Lde/telekom/epub/ui/interfaces/OnPageChangedListener;

    return-void
.end method

.method public setOnRedrawEpubView(Lde/telekom/epub/ui/views/EpubView$OnRedrawEpubView;)V
    .locals 0

    .line 976
    iput-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->onRedrawEpubView:Lde/telekom/epub/ui/views/EpubView$OnRedrawEpubView;

    return-void
.end method

.method public setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    .locals 0

    .line 985
    iput-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->touchListener:Landroid/view/View$OnTouchListener;

    return-void
.end method

.method public setPagingInProgress(Z)V
    .locals 0

    .line 722
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->pagingInProgress:Z

    return-void
.end method

.method public setRenderNextTime(Z)V
    .locals 0

    .line 943
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->renderNextTime:Z

    return-void
.end method

.method public setRenderPageAsync(Z)V
    .locals 0

    .line 1004
    iput-boolean p1, p0, Lde/telekom/epub/ui/views/EpubView;->isRenderPageAsync:Z

    return-void
.end method

.method public setRenderer(Lde/telekom/epub/dom/rmsdk/RMRenderer;)V
    .locals 0

    .line 999
    iput-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->renderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    return-void
.end method

.method public setStartLocationAndPage(Ljava/lang/String;I)V
    .locals 1

    .line 143
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->refreshTimer:Lde/telekom/epub/ui/views/EpubView$RefreshTimer;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/EpubView$RefreshTimer;->setStartPageLocation(Ljava/lang/String;)V

    .line 144
    iget-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->refreshTimer:Lde/telekom/epub/ui/views/EpubView$RefreshTimer;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/views/EpubView$RefreshTimer;->setStartPageNumber(I)V

    return-void
.end method

.method public setTilesProvider(Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;Lde/telekom/epub/provider/interfaces/TilesProviderListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;",
            "Lde/telekom/epub/provider/interfaces/TilesProviderListener<",
            "Lde/telekom/epub/provider/beans/BitmapIntegerArray;",
            ">;)V"
        }
    .end annotation

    .line 1016
    iput-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->tilesProvider:Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    .line 1017
    invoke-virtual {p1, p2}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->setTilesProviderListener(Lde/telekom/epub/provider/interfaces/TilesProviderListener;)V

    return-void
.end method

.method public showDogear(Z)V
    .locals 1

    .line 1024
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    if-eqz v0, :cond_0

    .line 1025
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->showDogear(Z)V

    :cond_0
    return-void
.end method

.method public startFastPageTurn()V
    .locals 1

    .line 134
    invoke-virtual {p0}, Lde/telekom/epub/ui/views/EpubView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->disable2Stepssuspend(Landroid/content/Context;)V

    .line 135
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    const/4 v0, 0x1

    .line 136
    iput-boolean v0, p0, Lde/telekom/epub/ui/views/EpubView;->inFastTurnMode:Z

    .line 137
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->refreshTimer:Lde/telekom/epub/ui/views/EpubView$RefreshTimer;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView$RefreshTimer;->cancel()V

    .line 138
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->refreshTimer:Lde/telekom/epub/ui/views/EpubView$RefreshTimer;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/EpubView$RefreshTimer;->start()Landroid/os/CountDownTimer;

    const/4 v0, 0x0

    .line 139
    iput v0, p0, Lde/telekom/epub/ui/views/EpubView;->counterPagesUntilFullRefresh:I

    return-void
.end method

.method public touchDogear(Landroid/graphics/PointF;)Z
    .locals 3

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "touchDogear("

    .line 1037
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1039
    iget-object v1, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    if-eqz v1, :cond_1

    iget v2, p1, Landroid/graphics/PointF;->x:F

    float-to-int v2, v2

    iget p1, p1, Landroid/graphics/PointF;->y:F

    float-to-int p1, p1

    invoke-virtual {v1, v2, p1}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->wasDogearRegionTouched(II)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1041
    iget-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->dogearClickedListener:Lde/telekom/epub/ui/views/EpubView$OnDogearClickedListener;

    if-eqz p1, :cond_0

    .line 1042
    iget-object p1, p0, Lde/telekom/epub/ui/views/EpubView;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {p1}, Lde/telekom/epub/dom/interfaces/Document;->getCurrentLocation()Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1044
    iget-object v0, p0, Lde/telekom/epub/ui/views/EpubView;->dogearClickedListener:Lde/telekom/epub/ui/views/EpubView$OnDogearClickedListener;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lde/telekom/epub/ui/views/EpubView;->pageDrawable:Lde/telekom/epub/ui/drawable/EpubPageDrawable;

    invoke-virtual {v1}, Lde/telekom/epub/ui/drawable/EpubPageDrawable;->isDogearShown()Z

    move-result v1

    invoke-interface {v0, p1, v1}, Lde/telekom/epub/ui/views/EpubView$OnDogearClickedListener;->onClick(Ljava/lang/String;Z)V

    :cond_0
    const/4 p1, 0x1

    return p1

    :cond_1
    return v0
.end method
