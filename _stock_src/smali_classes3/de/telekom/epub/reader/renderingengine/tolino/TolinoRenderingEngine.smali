.class public Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;
.super Ljava/lang/Object;
.source "TolinoRenderingEngine.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/IRenderingEngine;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$TengChapter;,
        Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;
    }
.end annotation


# static fields
.field private static final RENDERING_SCREEN_MAX_DELAY:I = 0xfa0


# instance fields
.field private final SKOTI_CHAPTER_HANDLING_ACTIVE:Ljava/lang/Boolean;

.field private bookPath:Ljava/lang/String;

.field private chapterData:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private chapters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$TengChapter;",
            ">;"
        }
    .end annotation
.end field

.field private context:Landroid/content/Context;

.field private crypto:Lde/telekom/epub/reader/model/Crypto;

.field private currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

.field private displayedPageView:Landroid/widget/TextView;

.field private dogearCfis:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private dogearHandler:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;

.field private dogearWasSet:Z

.field private engineApi:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

.field private finishedInit:Z

.field private hasReceivedBookmark:Z

.field private hasReceivedPageInfo:Z

.field private hasReceivedWordCount:Z

.field public isDebugMode:Z

.field private isSkotContent:Ljava/lang/Boolean;

.field private isViewingSettingsChange:Z

.field private jSInterface:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;

.field koboDrmDecryptionHandler:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$KoboDrmDecryptionHandler;

.field private lastReceivedPageNumber:I

.field private lastReceivedReadingProgress:D

.field private lastReceivedWordcountEnd:I

.field private lastReceivedWordcountStart:I

.field private lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

.field private lastRenderedPaginationChapterInfo:Ljava/lang/String;

.field private lastRenderedRMSDKPos:Ljava/lang/String;

.field lcpDecrypt:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$LcpDecryptionHandler;

.field private onInitCompleteListener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;

.field private onPageRendered:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;

.field private pageDirection:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;

.field private pagecount:I

.field private realRmsdkCfis:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private renderingWebView:Landroid/webkit/WebView;

.field private renderingWebViewContainer:Landroid/widget/FrameLayout;

.field private rmsdkOpenPosition:Ljava/lang/String;

.field private server:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;

.field private startedCheck:J

.field private viewerSettingsChangeRunnable:Ljava/lang/Runnable;

.field private viewerSettingsChangeTimeout:Landroid/os/Handler;

.field private viewportFromJumpo:I

.field private waitForDogear:Z

.field private webviewHeight:I

.field private webviewWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 5

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 60
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->SKOTI_CHAPTER_HANDLING_ACTIVE:Ljava/lang/Boolean;

    const/4 v0, 0x0

    .line 63
    iput-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->isDebugMode:Z

    .line 69
    iput-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->finishedInit:Z

    const/4 v1, -0x1

    .line 70
    iput v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->pagecount:I

    const-string v2, ""

    .line 71
    iput-object v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastRenderedRMSDKPos:Ljava/lang/String;

    const-wide/high16 v3, -0x4010000000000000L    # -1.0

    .line 72
    iput-wide v3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastReceivedReadingProgress:D

    .line 73
    iput v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastReceivedWordcountStart:I

    .line 74
    iput v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastReceivedWordcountEnd:I

    .line 75
    iput v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastReceivedPageNumber:I

    const-wide/16 v3, -0x1

    .line 89
    iput-wide v3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->startedCheck:J

    .line 93
    iput-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->isViewingSettingsChange:Z

    .line 97
    sget-object v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;->NONE:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;

    iput-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->pageDirection:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;

    .line 98
    iput-object v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastRenderedPaginationChapterInfo:Ljava/lang/String;

    .line 101
    iput-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->hasReceivedWordCount:Z

    .line 102
    iput-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->hasReceivedBookmark:Z

    .line 103
    iput-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->hasReceivedPageInfo:Z

    .line 105
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->isSkotContent:Ljava/lang/Boolean;

    .line 106
    iput v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->viewportFromJumpo:I

    .line 107
    iput-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->waitForDogear:Z

    .line 108
    iput-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->dogearWasSet:Z

    .line 118
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->initEngine()V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Ljava/lang/String;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->handlePageInfo(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)I
    .locals 0

    .line 57
    iget p0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->pagecount:I

    return p0
.end method

.method static synthetic access$1100(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;
    .locals 0

    .line 57
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->onInitCompleteListener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;

    return-object p0
.end method

.method static synthetic access$1200(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->getDefaultPageRenderCallback(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1300(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;
    .locals 0

    .line 57
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->jSInterface:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;

    return-object p0
.end method

.method static synthetic access$1400(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Landroid/webkit/WebView;
    .locals 0

    .line 57
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$1500(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Landroid/content/Context;
    .locals 0

    .line 57
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$1600(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Lde/telekom/epub/reader/model/ViewingConfig;
    .locals 0

    .line 57
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    return-object p0
.end method

.method static synthetic access$1602(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Lde/telekom/epub/reader/model/ViewingConfig;)Lde/telekom/epub/reader/model/ViewingConfig;
    .locals 0

    .line 57
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    return-object p1
.end method

.method static synthetic access$1700(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;
    .locals 0

    .line 57
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->engineApi:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

    return-object p0
.end method

.method static synthetic access$1800(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Ljava/util/List;
    .locals 0

    .line 57
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->getFontUris()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1900(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Landroid/webkit/ValueCallback;
    .locals 0

    .line 57
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->getChapterJsCallback()Landroid/webkit/ValueCallback;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Z
    .locals 0

    .line 57
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->allInfosCollected()Z

    move-result p0

    return p0
.end method

.method static synthetic access$2002(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Z)Z
    .locals 0

    .line 57
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->isViewingSettingsChange:Z

    return p1
.end method

.method static synthetic access$2102(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Z)Z
    .locals 0

    .line 57
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->hasReceivedWordCount:Z

    return p1
.end method

.method static synthetic access$2202(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Z)Z
    .locals 0

    .line 57
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->hasReceivedBookmark:Z

    return p1
.end method

.method static synthetic access$2300(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Ljava/util/List;
    .locals 0

    .line 57
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->chapters:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2302(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 57
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->chapters:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$2400(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)Z
    .locals 0

    .line 57
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->handleOrientation(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$2500(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->handleDisplayedPageNumber()V

    return-void
.end method

.method static synthetic access$2600(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Lde/telekom/epub/reader/model/ViewingConfig;
    .locals 0

    .line 57
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->getViewingConfig()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2700(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)I
    .locals 0

    .line 57
    iget p0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webviewWidth:I

    return p0
.end method

.method static synthetic access$2800(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)I
    .locals 0

    .line 57
    iget p0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webviewHeight:I

    return p0
.end method

.method static synthetic access$2900(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Landroid/widget/FrameLayout;
    .locals 0

    .line 57
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebViewContainer:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->onFinishedWaitingForEngineInfo(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    return-void
.end method

.method static synthetic access$3000(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->doTheDogearToggle(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    return-void
.end method

.method static synthetic access$3102(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Z)Z
    .locals 0

    .line 57
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->waitForDogear:Z

    return p1
.end method

.method static synthetic access$3200(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Ljava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 57
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->updateDogear(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$3302(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Z)Z
    .locals 0

    .line 57
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->dogearWasSet:Z

    return p1
.end method

.method static synthetic access$400(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Ljava/lang/String;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->handleBookmarkRMSDKPos(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Ljava/lang/String;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->handleWordCountInfo(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->benchmarkEndPageturn()V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Ljava/lang/Runnable;
    .locals 0

    .line 57
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->viewerSettingsChangeRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$702(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .locals 0

    .line 57
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->viewerSettingsChangeRunnable:Ljava/lang/Runnable;

    return-object p1
.end method

.method static synthetic access$800(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)Landroid/os/Handler;
    .locals 0

    .line 57
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->viewerSettingsChangeTimeout:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$802(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Landroid/os/Handler;)Landroid/os/Handler;
    .locals 0

    .line 57
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->viewerSettingsChangeTimeout:Landroid/os/Handler;

    return-object p1
.end method

.method static synthetic access$902(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Z)Z
    .locals 0

    .line 57
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->finishedInit:Z

    return p1
.end method

.method private allInfosCollected()Z
    .locals 3

    .line 390
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->isSkotContent:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 391
    iget-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->hasReceivedBookmark:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->hasReceivedWordCount:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->hasReceivedPageInfo:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1

    .line 393
    :cond_1
    iget-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->hasReceivedBookmark:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->hasReceivedPageInfo:Z

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    return v1
.end method

.method private benchmarkEndPageturn()V
    .locals 3

    .line 474
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v1

    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastRenderedPaginationChapterInfo:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lde/telekom/epub/utils/Benchmarker;->endPageTurn(IILjava/lang/String;)V

    return-void
.end method

.method private checkForChapterPos(I)Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$TengChapter;
    .locals 3

    .line 594
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->chapters:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 595
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$TengChapter;

    .line 596
    invoke-virtual {v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$TengChapter;->getStartPage()I

    move-result v2

    if-ne v2, p1, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private doTheDogearToggle(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 2

    const/4 v0, 0x1

    .line 865
    iput-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->waitForDogear:Z

    .line 866
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->jSInterface:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;

    invoke-direct {p0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->getDogearCallback(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$DogearUpdateCallback;

    move-result-object p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->setDogearUpdateCallback(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$DogearUpdateCallback;)V

    .line 867
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->engineApi:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->context:Landroid/content/Context;

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;->toggleDogear(Landroid/webkit/WebView;Landroid/content/Context;)V

    return-void
.end method

.method private dogearAddedJsonToDogear(Ljava/lang/String;)Lde/telekom/epub/reader/model/Dogear;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 903
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "data"

    .line 904
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "rmsdkPosition"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 905
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "displayName"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 907
    new-instance p1, Lde/telekom/epub/reader/model/Dogear;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const-wide/16 v8, 0x1

    move-object v3, p1

    invoke-direct/range {v3 .. v9}, Lde/telekom/epub/reader/model/Dogear;-><init>(Ljava/lang/String;Ljava/lang/String;JJ)V

    return-object p1
.end method

.method private getChapterJsCallback()Landroid/webkit/ValueCallback;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/webkit/ValueCallback<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 609
    new-instance v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$8;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$8;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)V

    return-object v0
.end method

.method private getDecryptor()Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;
    .locals 1

    .line 324
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lcpDecrypt:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$LcpDecryptionHandler;

    if-eqz v0, :cond_0

    .line 325
    new-instance v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$3;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)V

    goto :goto_0

    .line 333
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->koboDrmDecryptionHandler:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$KoboDrmDecryptionHandler;

    if-eqz v0, :cond_1

    .line 334
    new-instance v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$4;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$4;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private getDefaultPageRenderCallback(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;
    .locals 1

    .line 357
    new-instance v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$5;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$5;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    return-object v0
.end method

.method private getDogearCallback(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$DogearUpdateCallback;
    .locals 1

    .line 871
    new-instance v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$14;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    return-object v0
.end method

.method private getFontUris()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 605
    sget-object v0, Lde/telekom/epub/ui/types/FontType;->preInstalledArray:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private getJsInterface(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;
    .locals 2

    .line 736
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->jSInterface:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;

    if-nez v0, :cond_0

    .line 737
    new-instance v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;

    new-instance v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$10;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$10;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)V

    invoke-direct {v0, v1, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$InjectionCallback;Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;)V

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->jSInterface:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;

    .line 751
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->jSInterface:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;

    return-object p1
.end method

.method private getViewHeightForDisplayedPageNumber()I
    .locals 2

    .line 655
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->getViewingConfig()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontSize()F

    move-result v0

    .line 656
    sget-object v1, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->O:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    iget v1, v1, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->value:F

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_0

    float-to-int v0, v0

    add-int/lit8 v0, v0, 0x46

    return v0

    .line 659
    :cond_0
    sget-object v1, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->K:Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;

    iget v1, v1, Lde/telekom/epub/reader/menu/FontSettings$FontSizeOptions;->value:F

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_1

    float-to-int v0, v0

    add-int/lit8 v0, v0, 0x32

    return v0

    :cond_1
    float-to-int v0, v0

    add-int/lit8 v0, v0, 0x1e

    return v0
.end method

.method private getViewPort(III)I
    .locals 1

    if-ne p2, p3, :cond_2

    .line 479
    sget-object p2, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$15;->$SwitchMap$de$telekom$epub$reader$renderingengine$tolino$TolinoRenderingEngine$PageDirection:[I

    iget-object p3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->pageDirection:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;

    invoke-virtual {p3}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;->ordinal()I

    move-result p3

    aget p2, p2, p3

    const/4 p3, 0x1

    if-eq p2, p3, :cond_1

    const/4 v0, 0x2

    if-eq p2, v0, :cond_0

    return p1

    :cond_0
    sub-int/2addr p1, p3

    return p1

    :cond_1
    add-int/2addr p1, p3

    return p1

    .line 488
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->pageDirection:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;

    sget-object p2, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;->NONE:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;

    if-ne p1, p2, :cond_3

    .line 489
    iget p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->viewportFromJumpo:I

    return p1

    :cond_3
    const/4 p1, 0x0

    return p1
.end method

.method private getViewingConfig()Lde/telekom/epub/reader/model/ViewingConfig;
    .locals 1

    .line 794
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    if-nez v0, :cond_0

    .line 795
    invoke-static {}, Lde/telekom/epub/reader/menu/FontSettings;->getCurrentDefaultSettings()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    .line 797
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    return-object v0
.end method

.method private handleBookmarkRMSDKPos(Ljava/lang/String;)V
    .locals 2

    .line 250
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "data"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "bookmark"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "rmsdkPosition"

    .line 251
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastRenderedRMSDKPos:Ljava/lang/String;

    .line 252
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->isSkotContent:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 253
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastRenderedRMSDKPos:Ljava/lang/String;

    const-string v1, "rmsdkPositionEPD"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->updateRealRmsdkCfiMap(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 256
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_0
    :goto_0
    const/4 p1, 0x1

    .line 258
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->hasReceivedBookmark:Z

    .line 259
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->allInfosCollected()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 260
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->updateLastRenderedPagination()V

    :cond_1
    return-void
.end method

.method private handleDisplayedPageNumber()V
    .locals 6

    .line 667
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->getViewHeightForDisplayedPageNumber()I

    move-result v0

    .line 668
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->getViewingConfig()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/ViewingConfig;->getPageMargin()I

    move-result v1

    .line 669
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 670
    iget-object v3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    iget v4, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webviewWidth:I

    sub-int/2addr v4, v1

    iget v5, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webviewHeight:I

    sub-int/2addr v5, v2

    invoke-virtual {v3, v1, v1, v4, v5}, Landroid/webkit/WebView;->layout(IIII)V

    .line 672
    iget v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webviewWidth:I

    div-int/lit8 v1, v1, 0x2

    add-int/lit16 v2, v1, -0x12c

    add-int/lit16 v1, v1, 0x12c

    .line 675
    iget-object v3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->displayedPageView:Landroid/widget/TextView;

    iget v4, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webviewHeight:I

    sub-int v0, v4, v0

    invoke-virtual {v3, v2, v0, v1, v4}, Landroid/widget/TextView;->layout(IIII)V

    return-void
.end method

.method private handleOrientation(Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)Z
    .locals 4

    .line 801
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->getViewingConfig()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/ViewingConfig;->getOrientation()I

    move-result v0

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 804
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getOrientation()I

    move-result v2

    if-eq v0, v2, :cond_2

    .line 805
    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->context:Landroid/content/Context;

    invoke-static {v2}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v2

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getOrientation()I

    move-result v3

    invoke-virtual {v2, v0, v3}, Lde/telekom/epub/rotation/SensorOrientationManager;->isNot180Rotation(II)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 806
    iget p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webviewWidth:I

    .line 807
    iget v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webviewHeight:I

    iput v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webviewWidth:I

    .line 808
    iput p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webviewHeight:I

    goto :goto_0

    .line 810
    :cond_0
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getOrientation()I

    move-result v2

    if-eq v0, v2, :cond_1

    .line 811
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webViewToBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-interface {p2, v0, v2}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;->pageRendered(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    const/4 p2, 0x1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p2, 0x0

    .line 815
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v2, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$12;

    invoke-direct {v2, p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$12;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_2

    :cond_2
    const/4 p2, 0x0

    :goto_2
    if-nez p1, :cond_3

    new-array p1, v1, [Ljava/lang/Object;

    const-string v0, "ViewingConfig is NULL!"

    .line 824
    invoke-static {v0, p1}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3
    return p2
.end method

.method private handlePageInfo(Ljava/lang/String;)V
    .locals 4

    const/4 v0, 0x1

    .line 266
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 267
    iget p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->pagecount:I
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, -0x1

    const-string v3, "data"

    if-ne p1, v2, :cond_0

    .line 268
    :try_start_1
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v2, "numPagesTotal"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->pagecount:I

    .line 273
    :cond_0
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "firstPageInViewport"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    sub-int/2addr p1, v0

    iput p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastReceivedPageNumber:I
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 275
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    const/4 p1, 0x0

    .line 277
    iput p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->viewportFromJumpo:I

    .line 278
    iput-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->hasReceivedPageInfo:Z

    .line 279
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->allInfosCollected()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 280
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->updateLastRenderedPagination()V

    :cond_1
    return-void
.end method

.method private handleWordCountInfo(Ljava/lang/String;)V
    .locals 3

    const-string v0, "data"

    .line 235
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 236
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v2, "wordStart"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastReceivedWordcountStart:I

    .line 237
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v2, "wordEnd"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastReceivedWordcountEnd:I

    .line 238
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "progress"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastReceivedReadingProgress:D
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 240
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    const/4 p1, 0x1

    .line 242
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->hasReceivedWordCount:Z

    .line 243
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->allInfosCollected()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 244
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->updateLastRenderedPagination()V

    :cond_0
    return-void
.end method

.method private initEngine()V
    .locals 7

    .line 398
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->server:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;

    if-nez v0, :cond_0

    .line 399
    new-instance v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;

    const/16 v3, 0x1f90

    iget-object v4, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->bookPath:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->context:Landroid/content/Context;

    .line 403
    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    .line 404
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->getDecryptor()Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;

    move-result-object v6

    const-string v2, "127.0.0.1"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;-><init>(Ljava/lang/String;ILjava/lang/String;Landroid/content/res/AssetManager;Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer$LcpDecrypt;)V

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->server:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;

    .line 406
    invoke-virtual {v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->start()V

    .line 411
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://127.0.0.1:8080/reader/index.html#/epub?epuburl=http%3A//127.0.0.1%3A8080"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->bookPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&theme=tolinode"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->initWebView(Ljava/lang/String;)V

    .line 412
    new-instance v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

    invoke-direct {v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->engineApi:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

    .line 414
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->jSInterface:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;

    if-eqz v0, :cond_1

    .line 415
    new-instance v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$6;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)V

    invoke-direct {p0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->getDefaultPageRenderCallback(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->setPageInfoCallback(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;)V

    :cond_1
    return-void
.end method

.method private initWebView(Ljava/lang/String;)V
    .locals 10

    .line 628
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebViewContainer:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    .line 629
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebViewContainer:Landroid/widget/FrameLayout;

    .line 630
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    iget v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webviewWidth:I

    iget v3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webviewHeight:I

    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 632
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    if-nez v0, :cond_1

    .line 633
    new-instance v0, Landroid/webkit/WebView;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    .line 635
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->displayedPageView:Landroid/widget/TextView;

    if-nez v0, :cond_2

    .line 636
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->displayedPageView:Landroid/widget/TextView;

    const/high16 v1, -0x1000000

    .line 637
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 638
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->displayedPageView:Landroid/widget/TextView;

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 640
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/webkit/WebView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 641
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget v3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webviewWidth:I

    iget v4, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webviewHeight:I

    invoke-direct {v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 642
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 643
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 644
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->clearCache(Z)V

    .line 645
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    new-instance v8, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;

    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->bookPath:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->crypto:Lde/telekom/epub/reader/model/Crypto;

    const-string v3, ""

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Crypto;->getCf1()Ljava/lang/String;

    move-result-object v1

    move-object v4, v1

    goto :goto_0

    :cond_3
    move-object v4, v3

    :goto_0
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->crypto:Lde/telekom/epub/reader/model/Crypto;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Crypto;->getCf2()Ljava/lang/String;

    move-result-object v1

    move-object v5, v1

    goto :goto_1

    :cond_4
    move-object v5, v3

    :goto_1
    iget-object v6, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->rmsdkOpenPosition:Ljava/lang/String;

    iget-object v7, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->chapterData:Ljava/util/Map;

    iget-object v9, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->dogearCfis:Ljava/util/List;

    move-object v1, v8

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v9

    invoke-direct/range {v1 .. v7}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)V

    invoke-direct {p0, v8}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->getJsInterface(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineEntitlement;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;

    move-result-object v1

    const-string v2, "WebreaderJsInterface"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 646
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->handleDisplayedPageNumber()V

    .line 648
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 649
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebViewContainer:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 650
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebViewContainer:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->displayedPageView:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private killWebView()V
    .locals 3

    .line 923
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 925
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebViewContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 928
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 929
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 930
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    const-string v2, "WebreaderJsInterface"

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V

    .line 931
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 932
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 933
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearHistory()V

    .line 934
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->clearCache(Z)V

    .line 936
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->onPause()V

    .line 937
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->removeAllViews()V

    .line 938
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroyDrawingCache()V

    .line 940
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    :cond_0
    return-void
.end method

.method private onFinishedWaitingForEngineInfo(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 4

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "onFinishedWaitingForEngineInfo, now rendering image from webview"

    .line 302
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 303
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->viewerSettingsChangeTimeout:Landroid/os/Handler;

    if-eqz v1, :cond_0

    .line 304
    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->viewerSettingsChangeRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 306
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->jSInterface:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->setPageInfoCallback(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;)V

    .line 307
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->jSInterface:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;

    invoke-virtual {v1, v2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->setDogearUpdateCallback(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$DogearUpdateCallback;)V

    .line 308
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->onPageRendered:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;

    .line 309
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$2;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)V

    iget-boolean v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->isViewingSettingsChange:Z

    if-nez v2, :cond_2

    iget-boolean v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->dogearWasSet:Z

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    const-wide/16 v2, 0x96

    goto :goto_1

    :cond_2
    :goto_0
    const-wide/16 v2, 0x15e

    :goto_1
    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 315
    iput-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->dogearWasSet:Z

    .line 316
    iput-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->isViewingSettingsChange:Z

    .line 317
    iput-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->hasReceivedWordCount:Z

    .line 318
    iput-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->hasReceivedBookmark:Z

    .line 319
    iput-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->hasReceivedPageInfo:Z

    return-void
.end method

.method private updateDogear(Ljava/lang/String;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    new-array p2, v0, [Ljava/lang/Object;

    const-string v0, "updateDbWithDeletedDogear"

    .line 894
    invoke-static {v0, p2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 895
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->dogearHandler:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "data"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "dogEar"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "rmsdkPosition"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;->dogearDeletion(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    new-array p2, v0, [Ljava/lang/Object;

    const-string v0, "updateDbWithNewDogear"

    .line 897
    invoke-static {v0, p2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 898
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->dogearHandler:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;

    invoke-direct {p0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->dogearAddedJsonToDogear(Ljava/lang/String;)Lde/telekom/epub/reader/model/Dogear;

    move-result-object p1

    invoke-interface {p2, p1}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;->dogearAdd(Lde/telekom/epub/reader/model/Dogear;)V

    :goto_0
    return-void
.end method

.method private updateLastRenderedPagination()V
    .locals 5

    .line 285
    new-instance v0, Lde/telekom/epub/reader/model/Pagination;

    invoke-direct {v0}, Lde/telekom/epub/reader/model/Pagination;-><init>()V

    .line 286
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 287
    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v1

    iget-object v3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v3}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v3

    iget v4, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastReceivedPageNumber:I

    invoke-direct {p0, v1, v3, v4}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->getViewPort(III)I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->setViewPort(I)V

    goto :goto_0

    .line 289
    :cond_0
    invoke-virtual {v0, v2}, Lde/telekom/epub/reader/model/Pagination;->setViewPort(I)V

    .line 291
    :goto_0
    iget-wide v3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastReceivedReadingProgress:D

    double-to-float v1, v3

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->setProgress(F)V

    .line 292
    iget v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastReceivedPageNumber:I

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->setCurrentPageNumber(I)V

    .line 293
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastRenderedRMSDKPos:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->setRmsdkCfi(Ljava/lang/String;)V

    .line 294
    iget v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastReceivedWordcountEnd:I

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->setWordCountEnd(I)V

    .line 295
    iget v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastReceivedWordcountStart:I

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/Pagination;->setWordCountStart(I)V

    .line 297
    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    .line 298
    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Pagination;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v2

    const-string v0, "updated lastRenderedPagination: \n%s"

    invoke-static {v0, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private updateRealRmsdkCfiMap(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 224
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->realRmsdkCfis:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 225
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->realRmsdkCfis:Ljava/util/Map;

    .line 227
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->realRmsdkCfis:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->realRmsdkCfis:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 v1, 0x1

    .line 229
    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->realRmsdkCfis:Ljava/util/Map;

    invoke-interface {v2, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    aput-object p2, v0, v1

    const-string p2, "%s - %s"

    invoke-static {p2, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private webViewToBitmap()Landroid/graphics/Bitmap;
    .locals 8

    .line 717
    iget v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webviewWidth:I

    iget v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webviewHeight:I

    sget-object v2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 718
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v2, -0x1

    .line 719
    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 721
    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    if-eqz v2, :cond_2

    .line 722
    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    .line 723
    iget-object v3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->displayedPageView:Landroid/widget/TextView;

    const/4 v4, 0x2

    iget-boolean v5, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->isDebugMode:Z

    if-eqz v5, :cond_0

    const/high16 v5, 0x41200000    # 10.0f

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->getViewingConfig()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v5

    invoke-virtual {v5}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontSize()F

    move-result v5

    const v6, 0x3fb33333    # 1.4f

    div-float/2addr v5, v6

    :goto_0
    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 724
    iget-object v3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->displayedPageView:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v5, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->isDebugMode:Z

    const-string v6, ""

    if-eqz v5, :cond_1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "TENG@"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v7}, Lde/telekom/epub/reader/model/Pagination;->getCfi()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_1
    move-object v5, v6

    :goto_1
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " / "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->pagecount:I

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 725
    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->displayedPageView:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->invalidate()V

    .line 729
    :cond_2
    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->invalidate()V

    .line 731
    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebViewContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->draw(Landroid/graphics/Canvas;)V

    return-object v0
.end method


# virtual methods
.method public destroy()V
    .locals 1

    .line 912
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->killWebView()V

    .line 913
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->server:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;

    if-eqz v0, :cond_0

    .line 914
    invoke-virtual {v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineServer;->stop()V

    :cond_0
    const/4 v0, 0x0

    .line 917
    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->displayedPageView:Landroid/widget/TextView;

    .line 918
    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->onInitCompleteListener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;

    .line 919
    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->context:Landroid/content/Context;

    return-void
.end method

.method public enableDebugMode()V
    .locals 1

    const/4 v0, 0x1

    .line 200
    iput-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->isDebugMode:Z

    return-void
.end method

.method public getChapterList()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/menu/ChapterItem;",
            ">;"
        }
    .end annotation

    .line 837
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->chapters:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 838
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 839
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->chapters:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getCurrentPagination()Lde/telekom/epub/reader/model/Pagination;
    .locals 1

    .line 846
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    return-object v0
.end method

.method public getNextPageAsBitmap(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 2

    .line 205
    sget-object v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;->FORWARDS:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->pageDirection:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;

    .line 206
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->jSInterface:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;

    if-eqz v0, :cond_0

    .line 207
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->getDefaultPageRenderCallback(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;

    move-result-object p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->setPageInfoCallback(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;)V

    .line 209
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->engineApi:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->context:Landroid/content/Context;

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;->nextPage(Landroid/webkit/WebView;Landroid/content/Context;)V

    .line 210
    sget-object p1, Lde/telekom/epub/utils/Benchmarker;->PAGE_TURN_TYPE_NEXT:Ljava/lang/String;

    invoke-static {p1}, Lde/telekom/epub/utils/Benchmarker;->startPageTurn(Ljava/lang/String;)V

    return-void
.end method

.method public getPageAsBitmap(IILde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 3

    .line 496
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getPageAsBitmap: pagination-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 497
    sget-object v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;->NONE:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->pageDirection:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;

    .line 498
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->jSInterface:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;

    invoke-direct {p0, p3}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->getDefaultPageRenderCallback(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;

    move-result-object p3

    invoke-virtual {v0, p3}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->setPageInfoCallback(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;)V

    .line 499
    iput p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->viewportFromJumpo:I

    if-nez p2, :cond_0

    .line 501
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->checkForChapterPos(I)Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$TengChapter;

    move-result-object p3

    if-eqz p3, :cond_0

    .line 503
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->engineApi:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->context:Landroid/content/Context;

    invoke-virtual {p3}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$TengChapter;->getAnchor1()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$TengChapter;->getAnchor2()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, v0, v1, p3}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;->openChapterAtAnchorId(Landroid/webkit/WebView;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 507
    :cond_0
    iget-object p3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->engineApi:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->context:Landroid/content/Context;

    const/4 v2, 0x1

    if-gtz p1, :cond_1

    goto :goto_0

    :cond_1
    add-int/2addr v2, p1

    :goto_0
    invoke-virtual {p3, v0, v1, v2, p2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;->openPage(Landroid/webkit/WebView;Landroid/content/Context;II)V

    return-void
.end method

.method public getPageAsBitmap(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 3

    .line 512
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getPageAsBitmap: pagination-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCfi()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 513
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastRenderedRMSDKPos:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 514
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webViewToBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-interface {p2, p1, v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;->pageRendered(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    return-void

    .line 517
    :cond_0
    sget-object v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;->NONE:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->pageDirection:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;

    .line 518
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->viewportFromJumpo:I

    .line 519
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->jSInterface:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;

    invoke-direct {p0, p2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->getDefaultPageRenderCallback(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;

    move-result-object p2

    invoke-virtual {v0, p2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->setPageInfoCallback(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;)V

    const/4 p2, 0x1

    .line 520
    iput-boolean p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->dogearWasSet:Z

    .line 521
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->isSkotContent:Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 522
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->realRmsdkCfis:Ljava/util/Map;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCfi()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_1

    .line 524
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->engineApi:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->context:Landroid/content/Context;

    invoke-virtual {p1, v0, v1, p2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;->openRmsdkPos(Landroid/webkit/WebView;Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 526
    :cond_1
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->engineApi:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->context:Landroid/content/Context;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, v1, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;->openRmsdkPos(Landroid/webkit/WebView;Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 529
    :cond_2
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->engineApi:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->context:Landroid/content/Context;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, v1, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;->openRmsdkPos(Landroid/webkit/WebView;Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public getPreviousPageAsBitmap(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 2

    .line 215
    sget-object v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;->BACKWARDS:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->pageDirection:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;

    .line 216
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->jSInterface:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;

    if-eqz v0, :cond_0

    .line 217
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->getDefaultPageRenderCallback(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;

    move-result-object p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->setPageInfoCallback(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;)V

    .line 219
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->engineApi:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->context:Landroid/content/Context;

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;->prevPage(Landroid/webkit/WebView;Landroid/content/Context;)V

    .line 220
    sget-object p1, Lde/telekom/epub/utils/Benchmarker;->PAGE_TURN_TYPE_PREV:Ljava/lang/String;

    invoke-static {p1}, Lde/telekom/epub/utils/Benchmarker;->startPageTurn(Ljava/lang/String;)V

    return-void
.end method

.method public getViewingSettingsHandler()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$ViewingSettingsHandler;
    .locals 1

    .line 761
    new-instance v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$11;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)V

    return-object v0
.end method

.method public handleWebviewToBitmap()V
    .locals 11

    .line 679
    iget-wide v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->startedCheck:J

    const-wide/16 v2, -0x1

    const-string v4, "tolinoEngine"

    cmp-long v5, v0, v2

    if-nez v5, :cond_0

    .line 680
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->startedCheck:J

    .line 681
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "started checking bitmap at: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->startedCheck:J

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 684
    :cond_0
    iget-wide v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->startedCheck:J

    const-wide/16 v5, 0xfa0

    add-long/2addr v0, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-string v7, " "

    const-string v8, "pageRenderd: "

    const/4 v9, 0x0

    cmp-long v10, v0, v5

    if-lez v10, :cond_3

    .line 685
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webViewToBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v1, 0x0

    .line 686
    :goto_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    if-ge v1, v5, :cond_2

    .line 687
    invoke-virtual {v0, v1, v1}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_1

    .line 688
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "finished checking bitmap at:"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 689
    iput-wide v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->startedCheck:J

    .line 690
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->onPageRendered:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;

    .line 691
    iput-object v9, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->onPageRendered:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;

    .line 692
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v3}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v3}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 693
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->benchmarkEndPageturn()V

    .line 694
    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-interface {v1, v2, v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;->pageRendered(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    return-void

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 698
    :cond_2
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$9;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$9;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)V

    const-wide/16 v2, 0x28

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    :cond_3
    const-string v0, "delta time passed, ignore check X_X, letz hope for the best"

    .line 705
    invoke-static {v4, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 706
    iput-wide v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->startedCheck:J

    .line 707
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->onPageRendered:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;

    .line 708
    iput-object v9, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->onPageRendered:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;

    .line 709
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 710
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->benchmarkEndPageturn()V

    .line 711
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lastRenderedPagination:Lde/telekom/epub/reader/model/Pagination;

    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webViewToBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;->pageRendered(Lde/telekom/epub/reader/model/Pagination;Landroid/graphics/Bitmap;)V

    :goto_1
    return-void
.end method

.method public hasExpireDate()Ljava/lang/Long;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public initialize(IILjava/lang/String;Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/model/EncryptionType;Lde/telekom/epub/reader/model/Crypto;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;Ljava/util/List;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/lang/String;",
            "Lde/telekom/epub/reader/model/Pagination;",
            "Lde/telekom/epub/reader/model/EncryptionType;",
            "Lde/telekom/epub/reader/model/Crypto;",
            "Lde/telekom/epub/reader/model/ViewingConfig;",
            "Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;",
            ")V"
        }
    .end annotation

    .line 124
    iput-object p3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->bookPath:Ljava/lang/String;

    .line 125
    iput-object p8, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->onInitCompleteListener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;

    .line 126
    iput-object p6, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->crypto:Lde/telekom/epub/reader/model/Crypto;

    .line 127
    invoke-virtual {p4}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->rmsdkOpenPosition:Ljava/lang/String;

    .line 128
    iput-object p7, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    .line 129
    iput p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webviewWidth:I

    .line 130
    iput p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webviewHeight:I

    .line 131
    iput-object p9, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->dogearCfis:Ljava/util/List;

    .line 132
    iput-object p10, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->dogearHandler:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;

    .line 133
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->initEngine()V

    return-void
.end method

.method public initialize(IILjava/lang/String;Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/model/EncryptionType;Lde/telekom/epub/reader/model/Crypto;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;Ljava/util/Map;Ljava/util/List;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/lang/String;",
            "Lde/telekom/epub/reader/model/Pagination;",
            "Lde/telekom/epub/reader/model/EncryptionType;",
            "Lde/telekom/epub/reader/model/Crypto;",
            "Lde/telekom/epub/reader/model/ViewingConfig;",
            "Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;",
            ")V"
        }
    .end annotation

    .line 138
    iput-object p3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->bookPath:Ljava/lang/String;

    .line 139
    iput-object p8, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->onInitCompleteListener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;

    .line 140
    iput-object p6, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->crypto:Lde/telekom/epub/reader/model/Crypto;

    .line 141
    invoke-virtual {p4}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->rmsdkOpenPosition:Ljava/lang/String;

    .line 142
    iput-object p7, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    .line 143
    iput p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webviewWidth:I

    .line 144
    iput p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webviewHeight:I

    .line 145
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->SKOTI_CHAPTER_HANDLING_ACTIVE:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 146
    iput-object p9, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->chapterData:Ljava/util/Map;

    const/4 p1, 0x1

    .line 147
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->isSkotContent:Ljava/lang/Boolean;

    .line 149
    :cond_0
    iput-object p10, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->dogearCfis:Ljava/util/List;

    .line 150
    iput-object p11, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->dogearHandler:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;

    .line 151
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->initEngine()V

    return-void
.end method

.method public initialize(IILjava/lang/String;Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$KoboDrmDecryptionHandler;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;)V
    .locals 0

    .line 156
    iput-object p3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->bookPath:Ljava/lang/String;

    .line 157
    iput-object p7, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->onInitCompleteListener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;

    .line 158
    invoke-virtual {p4}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->rmsdkOpenPosition:Ljava/lang/String;

    .line 159
    iput-object p6, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    .line 160
    iput p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webviewWidth:I

    .line 161
    iput p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webviewHeight:I

    .line 162
    iput-object p5, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->koboDrmDecryptionHandler:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$KoboDrmDecryptionHandler;

    .line 163
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->initEngine()V

    return-void
.end method

.method public initialize(IILjava/lang/String;Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$LcpDecryptionHandler;Lde/telekom/epub/reader/model/Crypto;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;Ljava/util/List;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/lang/String;",
            "Lde/telekom/epub/reader/model/Pagination;",
            "Lde/telekom/epub/reader/renderingengine/IRenderingEngine$LcpDecryptionHandler;",
            "Lde/telekom/epub/reader/model/Crypto;",
            "Lde/telekom/epub/reader/model/ViewingConfig;",
            "Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;",
            ")V"
        }
    .end annotation

    .line 168
    iput-object p3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->bookPath:Ljava/lang/String;

    .line 169
    iput-object p8, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->onInitCompleteListener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;

    .line 170
    iput-object p6, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->crypto:Lde/telekom/epub/reader/model/Crypto;

    .line 171
    invoke-virtual {p4}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->rmsdkOpenPosition:Ljava/lang/String;

    .line 172
    iput-object p7, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    .line 173
    iput p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webviewWidth:I

    .line 174
    iput p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->webviewHeight:I

    .line 175
    iput-object p9, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->dogearCfis:Ljava/util/List;

    .line 176
    iput-object p10, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->dogearHandler:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;

    .line 177
    iput-object p5, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lcpDecrypt:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$LcpDecryptionHandler;

    .line 178
    invoke-interface {p5}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$LcpDecryptionHandler;->isReady()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 179
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->initEngine()V

    goto :goto_0

    .line 181
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->lcpDecrypt:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$LcpDecryptionHandler;

    new-instance p2, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$1;

    invoke-direct {p2, p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$1;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;)V

    invoke-interface {p1, p2}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$LcpDecryptionHandler;->getEncryptionKey(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEncryptionKeyAcquired;)V

    :goto_0
    return-void
.end method

.method public isFinishedInitialzing()Z
    .locals 1

    .line 756
    iget-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->finishedInit:Z

    return v0
.end method

.method public repositionEngine(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;)V
    .locals 3

    .line 535
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "reposition engine to: pagination-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCfi()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 536
    sget-object v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;->NONE:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->pageDirection:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$PageDirection;

    .line 537
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->viewportFromJumpo:I

    .line 538
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->jSInterface:Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;

    new-instance v1, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;

    invoke-direct {v1, p0, p2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$7;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface;->setPageInfoCallback(Lde/telekom/epub/reader/renderingengine/tolino/TolinoEngineJsInterface$PageRenderedCallback;)V

    .line 581
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->isSkotContent:Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 582
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->realRmsdkCfis:Ljava/util/Map;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCfi()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_0

    .line 584
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->engineApi:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->context:Landroid/content/Context;

    invoke-virtual {p1, v0, v1, p2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;->openRmsdkPos(Landroid/webkit/WebView;Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 586
    :cond_0
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->engineApi:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->context:Landroid/content/Context;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, v1, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;->openRmsdkPos(Landroid/webkit/WebView;Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 589
    :cond_1
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->engineApi:Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->renderingWebView:Landroid/webkit/WebView;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->context:Landroid/content/Context;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, v1, p1}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngineApi;->openRmsdkPos(Landroid/webkit/WebView;Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public toggleDogear(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "toggleDogear"

    .line 851
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 852
    invoke-virtual {p0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->getCurrentPagination()Lde/telekom/epub/reader/model/Pagination;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Pagination;->getCfi()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCfi()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 853
    new-instance v0, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$13;

    invoke-direct {v0, p0, p2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine$13;-><init>(Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->repositionEngine(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;)V

    goto :goto_0

    .line 860
    :cond_0
    invoke-direct {p0, p2}, Lde/telekom/epub/reader/renderingengine/tolino/TolinoRenderingEngine;->doTheDogearToggle(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    :goto_0
    return-void
.end method
