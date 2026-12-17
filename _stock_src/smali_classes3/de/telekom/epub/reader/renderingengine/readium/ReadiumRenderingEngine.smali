.class public Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;
.super Ljava/lang/Object;
.source "ReadiumRenderingEngine.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/IRenderingEngine;
.implements Lorg/readium/sdk/android/launcher/model/ReadiumJSApi$JSLoader;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;,
        Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;
    }
.end annotation


# static fields
.field public static final READIUM_CONVERT_FONT_TO_SP_SIZE:F = 1.4f

.field private static final RENDERING_SCREEN_MAX_DELAY:I = 0xdac


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private bookPath:Ljava/lang/String;

.field private container:Lorg/readium/sdk/android/Container;

.field private context:Landroid/content/Context;

.field private crypto:Lde/telekom/epub/reader/model/Crypto;

.field private currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

.field private decryptionStarted:Z

.field private defaultPackage:Lorg/readium/sdk/android/Package;

.field private delayCounter:I

.field private displayedPageView:Landroid/widget/TextView;

.field private height:I

.field public isDebugMode:Z

.field private lastReadingPosition:Ljava/lang/String;

.field private licenseWasInjected:Z

.field private mEpubRsoInjectCounter:I

.field private onInitCompleteListener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;

.field private pageCount:I

.field private readiumJsApi:Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

.field private readiumJsInterface:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;

.field private renderedPage:Landroid/graphics/Bitmap;

.field private rendererWebView:Landroid/webkit/WebView;

.field private rendererWebViewContainer:Landroid/widget/FrameLayout;

.field private renderingEngineReady:Z

.field private rmsdkOpenPosition:Ljava/lang/String;

.field private server:Lorg/readium/sdk/android/launcher/util/EpubServer;

.field private webViewContainerHeight:I

.field private webViewContainerWidth:I

.field private width:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 73
    iput-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->isDebugMode:Z

    .line 89
    iput v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->mEpubRsoInjectCounter:I

    .line 102
    iput-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->renderingEngineReady:Z

    .line 103
    iput-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->decryptionStarted:Z

    .line 104
    iput-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->licenseWasInjected:Z

    .line 226
    iput v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->delayCounter:I

    .line 109
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;Lde/telekom/epub/reader/model/ViewingConfig;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->handleOrientation(Lde/telekom/epub/reader/model/ViewingConfig;)V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lde/telekom/epub/reader/model/ViewingConfig;
    .locals 0

    .line 67
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    return-object p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Landroid/webkit/WebView;
    .locals 0

    .line 67
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$102(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;Lde/telekom/epub/reader/model/ViewingConfig;)Lde/telekom/epub/reader/model/ViewingConfig;
    .locals 0

    .line 67
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    return-object p1
.end method

.method static synthetic access$1108(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)I
    .locals 2

    .line 67
    iget v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->delayCounter:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->delayCounter:I

    return v0
.end method

.method static synthetic access$1200(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;II)V
    .locals 0

    .line 67
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->initEngine(II)V

    return-void
.end method

.method static synthetic access$1300(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;
    .locals 0

    .line 67
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->onInitCompleteListener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;

    return-object p0
.end method

.method static synthetic access$1302(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;)Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;
    .locals 0

    .line 67
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->onInitCompleteListener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;

    return-object p1
.end method

.method static synthetic access$1400(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Z
    .locals 0

    .line 67
    iget-boolean p0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->decryptionStarted:Z

    return p0
.end method

.method static synthetic access$1402(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;Z)Z
    .locals 0

    .line 67
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->decryptionStarted:Z

    return p1
.end method

.method static synthetic access$1500(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)I
    .locals 0

    .line 67
    iget p0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->width:I

    return p0
.end method

.method static synthetic access$1600(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)I
    .locals 0

    .line 67
    iget p0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->height:I

    return p0
.end method

.method static synthetic access$1700(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Z
    .locals 0

    .line 67
    iget-boolean p0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->licenseWasInjected:Z

    return p0
.end method

.method static synthetic access$1800(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Ljava/lang/String;
    .locals 0

    .line 67
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->bookPath:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1900(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Landroid/content/Context;
    .locals 0

    .line 67
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;
    .locals 0

    .line 67
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->readiumJsInterface:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;

    return-object p0
.end method

.method static synthetic access$2100(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lorg/readium/sdk/android/Package;
    .locals 0

    .line 67
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->defaultPackage:Lorg/readium/sdk/android/Package;

    return-object p0
.end method

.method static synthetic access$2204(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)I
    .locals 1

    .line 67
    iget v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->mEpubRsoInjectCounter:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->mEpubRsoInjectCounter:I

    return v0
.end method

.method static synthetic access$2300(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lde/telekom/epub/reader/model/ViewingConfig;
    .locals 0

    .line 67
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->getViewingConfig()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2400(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Ljava/lang/String;
    .locals 0

    .line 67
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->lastReadingPosition:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2402(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 67
    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->lastReadingPosition:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2500(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Ljava/lang/String;
    .locals 0

    .line 67
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rmsdkOpenPosition:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2600(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lde/telekom/epub/reader/model/Crypto;
    .locals 0

    .line 67
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->crypto:Lde/telekom/epub/reader/model/Crypto;

    return-object p0
.end method

.method static synthetic access$2700(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;Ljava/lang/String;Ljava/lang/String;[B[B)Ljava/lang/String;
    .locals 0

    .line 67
    invoke-direct {p0, p1, p2, p3, p4}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->handleLastReadingPosition(Ljava/lang/String;Ljava/lang/String;[B[B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2802(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;Z)Z
    .locals 0

    .line 67
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->renderingEngineReady:Z

    return p1
.end method

.method static synthetic access$2900(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Landroid/graphics/Bitmap;
    .locals 0

    .line 67
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->webViewToBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->updateMarginsAndPageNumberView()V

    return-void
.end method

.method static synthetic access$400(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->resetTextAlignHackFix()V

    return-void
.end method

.method static synthetic access$500(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;Lde/telekom/epub/reader/model/ViewingConfig;)Lorg/readium/sdk/android/launcher/model/ViewerSettings;
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->getViewerSettings(Lde/telekom/epub/reader/model/ViewingConfig;)Lorg/readium/sdk/android/launcher/model/ViewerSettings;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;
    .locals 0

    .line 67
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->readiumJsApi:Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)I
    .locals 0

    .line 67
    iget p0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->webViewContainerWidth:I

    return p0
.end method

.method static synthetic access$800(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)I
    .locals 0

    .line 67
    iget p0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->webViewContainerHeight:I

    return p0
.end method

.method static synthetic access$900(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)Landroid/widget/FrameLayout;
    .locals 0

    .line 67
    iget-object p0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebViewContainer:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method private getDataPreProcessor()Lorg/readium/sdk/android/launcher/util/EpubServer$DataPreProcessor;
    .locals 1

    .line 539
    new-instance v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$8;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$8;-><init>(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)V

    return-object v0
.end method

.method private getReadiumWebViewClient()Landroid/webkit/WebViewClient;
    .locals 4

    .line 680
    new-instance v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;

    new-instance v1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$10;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$10;-><init>(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)V

    new-instance v2, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$11;

    invoke-direct {v2, p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$11;-><init>(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)V

    new-instance v3, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$12;

    invoke-direct {v3, p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$12;-><init>(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)V

    invoke-direct {v0, v1, v2, v3}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient;-><init>(Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$PackageInfo;Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$AssetCallback;Lde/telekom/epub/reader/renderingengine/readium/ReadiumWebViewClient$WebViewCallback;)V

    return-object v0
.end method

.method private getViewerSettings(Lde/telekom/epub/reader/model/ViewingConfig;)Lorg/readium/sdk/android/launcher/model/ViewerSettings;
    .locals 12

    .line 531
    new-instance v11, Lorg/readium/sdk/android/launcher/model/ViewerSettings;

    sget-object v1, Lorg/readium/sdk/android/launcher/model/ViewerSettings$SyntheticSpreadMode;->SINGLE:Lorg/readium/sdk/android/launcher/model/ViewerSettings$SyntheticSpreadMode;

    sget-object v2, Lorg/readium/sdk/android/launcher/model/ViewerSettings$ScrollMode;->AUTO:Lorg/readium/sdk/android/launcher/model/ViewerSettings$ScrollMode;

    .line 533
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontSize()F

    move-result v0

    const v3, 0x3fb33333    # 1.4f

    mul-float v3, v3, v0

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getColumnGap()I

    move-result v4

    .line 534
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getLineHeight()F

    move-result v5

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontWeight()I

    move-result v6

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getLetterSpace()I

    move-result v7

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getWordSpace()I

    move-result v8

    .line 535
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontType()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getTextAlign()Ljava/lang/String;

    move-result-object v10

    move-object v0, v11

    invoke-direct/range {v0 .. v10}, Lorg/readium/sdk/android/launcher/model/ViewerSettings;-><init>(Lorg/readium/sdk/android/launcher/model/ViewerSettings$SyntheticSpreadMode;Lorg/readium/sdk/android/launcher/model/ViewerSettings$ScrollMode;FIFIIILjava/lang/String;Ljava/lang/String;)V

    return-object v11
.end method

.method private getViewingConfig()Lde/telekom/epub/reader/model/ViewingConfig;
    .locals 1

    .line 524
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    if-nez v0, :cond_0

    .line 525
    invoke-static {}, Lde/telekom/epub/reader/menu/FontSettings;->getCurrentDefaultSettings()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    .line 527
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    return-object v0
.end method

.method private handleLastReadingPosition(Ljava/lang/String;Ljava/lang/String;[B[B)Ljava/lang/String;
    .locals 1

    .line 151
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->container:Lorg/readium/sdk/android/Container;

    if-nez v0, :cond_0

    .line 152
    invoke-static {p2, p3, p4}, Lorg/readium/sdk/android/EPub3;->openBook(Ljava/lang/String;[B[B)Lorg/readium/sdk/android/Container;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->container:Lorg/readium/sdk/android/Container;

    .line 154
    :cond_0
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->container:Lorg/readium/sdk/android/Container;

    if-eqz p2, :cond_2

    .line 155
    iget-object p3, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->defaultPackage:Lorg/readium/sdk/android/Package;

    if-nez p3, :cond_1

    .line 156
    invoke-virtual {p2}, Lorg/readium/sdk/android/Container;->getDefaultPackage()Lorg/readium/sdk/android/Package;

    move-result-object p2

    iput-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->defaultPackage:Lorg/readium/sdk/android/Package;

    .line 158
    :cond_1
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->defaultPackage:Lorg/readium/sdk/android/Package;

    if-eqz p2, :cond_2

    .line 159
    invoke-static {p1, p2}, Lde/telekom/epub/reader/model/Pagination;->getFromRmsdkCfi(Ljava/lang/String;Lorg/readium/sdk/android/Package;)Lde/telekom/epub/reader/model/Pagination;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCfi()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->lastReadingPosition:Ljava/lang/String;

    .line 162
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->lastReadingPosition:Ljava/lang/String;

    return-object p1
.end method

.method private handleLicenseInjection(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 274
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->bookPath:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->isLcpEpubWithoutLicence(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 275
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->LOG_TAG:Ljava/lang/String;

    const-string v1, "injecting license now"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 276
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->bookPath:Ljava/lang/String;

    const-string v1, ".epub"

    const-string v2, ".lcpl"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->getLcpLicense(Ljava/lang/String;)Lorg/readium/sdk/lcp/License;

    move-result-object v0

    if-nez v0, :cond_0

    .line 278
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->context:Landroid/content/Context;

    const/4 v0, 0x0

    const-string v1, "License issue !"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 279
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->context:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    goto :goto_0

    .line 281
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->bookPath:Ljava/lang/String;

    invoke-virtual {p1, v1, v0}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;->setDownloadedBookInfromation(Ljava/lang/String;Lorg/readium/sdk/lcp/License;)V

    const/4 p1, 0x1

    .line 282
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->licenseWasInjected:Z

    :cond_1
    :goto_0
    return-void
.end method

.method private handleOrientation(Lde/telekom/epub/reader/model/ViewingConfig;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    .line 204
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->getViewingConfig()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/ViewingConfig;->getOrientation()I

    move-result v0

    if-eqz p1, :cond_2

    .line 206
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getOrientation()I

    move-result v1

    if-eq v0, v1, :cond_2

    .line 207
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->context:Landroid/content/Context;

    invoke-static {v1}, Lde/telekom/epub/rotation/SensorOrientationManager;->getInstance(Landroid/content/Context;)Lde/telekom/epub/rotation/SensorOrientationManager;

    move-result-object v1

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/ViewingConfig;->getOrientation()I

    move-result v2

    invoke-virtual {v1, v0, v2}, Lde/telekom/epub/rotation/SensorOrientationManager;->isNot180Rotation(II)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 208
    iget v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->webViewContainerWidth:I

    .line 209
    iget v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->webViewContainerHeight:I

    iput v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->webViewContainerWidth:I

    .line 210
    iput v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->webViewContainerHeight:I

    .line 213
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$2;-><init>(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_2
    if-nez p1, :cond_3

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "ViewingConfig is NULL!"

    .line 222
    invoke-static {v0, p1}, Ltimber/log/Timber;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3
    return-void
.end method

.method private initEncryptionHandling(Lde/telekom/epub/reader/model/EncryptionType;)V
    .locals 2

    .line 250
    sget-object v0, Lde/telekom/epub/reader/model/EncryptionType;->LCP:Lde/telekom/epub/reader/model/EncryptionType;

    if-ne p1, v0, :cond_0

    .line 251
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Encryption type is lcp"

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 252
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->initLcpService()Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;

    move-result-object p1

    .line 254
    :try_start_0
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->handleLicenseInjection(Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 256
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 259
    :goto_0
    new-instance p1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$4;

    invoke-direct {p1, p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$4;-><init>(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)V

    invoke-static {p1}, Lorg/readium/sdk/android/EPub3;->setSdkErrorHandler(Lorg/readium/sdk/android/SdkErrorHandler;)V

    const/4 p1, 0x1

    .line 267
    iput-boolean p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->decryptionStarted:Z

    .line 268
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->bookPath:Ljava/lang/String;

    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->crypto:Lde/telekom/epub/reader/model/Crypto;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Crypto;->getPw()[B

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->crypto:Lde/telekom/epub/reader/model/Crypto;

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Crypto;->getIv()[B

    move-result-object v1

    invoke-static {p1, v0, v1}, Lorg/readium/sdk/android/EPub3;->openBook(Ljava/lang/String;[B[B)Lorg/readium/sdk/android/Container;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->container:Lorg/readium/sdk/android/Container;

    const/4 p1, 0x0

    .line 269
    invoke-static {p1}, Lorg/readium/sdk/android/EPub3;->setSdkErrorHandler(Lorg/readium/sdk/android/SdkErrorHandler;)V

    :cond_0
    return-void
.end method

.method private initEngine(II)V
    .locals 2

    .line 228
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->bookPath:Ljava/lang/String;

    invoke-direct {p0, v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->initPackage(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 229
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->initRenderingServer()V

    .line 230
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->context:Landroid/content/Context;

    invoke-direct {p0, v0, p1, p2}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->initRenderWebView(Landroid/content/Context;II)V

    .line 231
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->initRenderingEngine()V

    goto :goto_0

    .line 233
    :cond_0
    iget v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->delayCounter:I

    const/4 v1, 0x5

    if-ge v0, v1, :cond_1

    .line 234
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$3;

    invoke-direct {v1, p0, p1, p2}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$3;-><init>(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;II)V

    const-wide/16 p1, 0x7d0

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 242
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->context:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :goto_0
    return-void
.end method

.method private initLcpService()Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;
    .locals 4

    .line 288
    new-instance v0, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;

    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->context:Landroid/content/Context;

    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->bookPath:Ljava/lang/String;

    new-instance v3, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$5;

    invoke-direct {v3, p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$5;-><init>(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)V

    invoke-direct {v0, v1, v2, v3}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler;-><init>(Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpHandler$LcpDecryptionListener;)V

    return-object v0
.end method

.method private initPackage(Ljava/lang/String;)Z
    .locals 3

    .line 454
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "initPackage() called with bookPath: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 455
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->container:Lorg/readium/sdk/android/Container;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 456
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->LOG_TAG:Ljava/lang/String;

    const-string v2, "initPackage() called init of container"

    invoke-static {v0, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 457
    new-instance v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$7;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$7;-><init>(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)V

    invoke-static {v0}, Lorg/readium/sdk/android/EPub3;->setSdkErrorHandler(Lorg/readium/sdk/android/SdkErrorHandler;)V

    .line 464
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->crypto:Lde/telekom/epub/reader/model/Crypto;

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Crypto;->getPw()[B

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->crypto:Lde/telekom/epub/reader/model/Crypto;

    invoke-virtual {v2}, Lde/telekom/epub/reader/model/Crypto;->getIv()[B

    move-result-object v2

    invoke-static {p1, v0, v2}, Lorg/readium/sdk/android/EPub3;->openBook(Ljava/lang/String;[B[B)Lorg/readium/sdk/android/Container;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->container:Lorg/readium/sdk/android/Container;

    .line 465
    invoke-static {v1}, Lorg/readium/sdk/android/EPub3;->setSdkErrorHandler(Lorg/readium/sdk/android/SdkErrorHandler;)V

    .line 467
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->container:Lorg/readium/sdk/android/Container;

    if-eqz p1, :cond_1

    .line 468
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Container not null, init package"

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 469
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->container:Lorg/readium/sdk/android/Container;

    invoke-virtual {p1}, Lorg/readium/sdk/android/Container;->getDefaultPackage()Lorg/readium/sdk/android/Package;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->defaultPackage:Lorg/readium/sdk/android/Package;

    const-string v0, "http://127.0.0.1:8080/"

    .line 470
    invoke-virtual {p1, v0, v1}, Lorg/readium/sdk/android/Package;->setRootUrls(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method private initRenderWebView(Landroid/content/Context;II)V
    .locals 4

    .line 490
    iput p2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->webViewContainerWidth:I

    .line 491
    iput p3, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->webViewContainerHeight:I

    .line 492
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebViewContainer:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    .line 493
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebViewContainer:Landroid/widget/FrameLayout;

    .line 494
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    iget v2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->webViewContainerWidth:I

    iget v3, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->webViewContainerHeight:I

    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 496
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    if-nez v0, :cond_1

    .line 497
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    .line 499
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->displayedPageView:Landroid/widget/TextView;

    if-nez v0, :cond_2

    .line 500
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->displayedPageView:Landroid/widget/TextView;

    const/high16 p1, -0x1000000

    .line 501
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 502
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->displayedPageView:Landroid/widget/TextView;

    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 503
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->defaultPackage:Lorg/readium/sdk/android/Package;

    invoke-virtual {p1}, Lorg/readium/sdk/android/Package;->getPageCount()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->pageCount:I

    .line 505
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, Landroid/webkit/WebView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 506
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 507
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 508
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 509
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->clearCache(Z)V

    .line 510
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->getReadiumWebViewClient()Landroid/webkit/WebViewClient;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 512
    new-instance p1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;

    invoke-direct {p1, p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;-><init>(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)V

    iput-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->readiumJsInterface:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;

    .line 513
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    const-string p3, "LauncherUI"

    invoke-virtual {p2, p1, p3}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 515
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->updateMarginsAndPageNumberView()V

    .line 516
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    const-string p2, "http://127.0.0.1:8080/reader.html"

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 518
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebViewContainer:Landroid/widget/FrameLayout;

    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 520
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebViewContainer:Landroid/widget/FrameLayout;

    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->displayedPageView:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private initRenderingEngine()V
    .locals 1

    .line 486
    new-instance v0, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    invoke-direct {v0, p0}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;-><init>(Lorg/readium/sdk/android/launcher/model/ReadiumJSApi$JSLoader;)V

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->readiumJsApi:Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    return-void
.end method

.method private initRenderingServer()V
    .locals 7

    .line 478
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->server:Lorg/readium/sdk/android/launcher/util/EpubServer;

    if-eqz v0, :cond_0

    .line 479
    invoke-virtual {v0}, Lorg/readium/sdk/android/launcher/util/EpubServer;->stop()V

    .line 481
    :cond_0
    new-instance v0, Lorg/readium/sdk/android/launcher/util/EpubServer;

    const/16 v3, 0x1f90

    iget-object v4, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->defaultPackage:Lorg/readium/sdk/android/Package;

    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v1

    xor-int/lit8 v5, v1, 0x1

    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->getDataPreProcessor()Lorg/readium/sdk/android/launcher/util/EpubServer$DataPreProcessor;

    move-result-object v6

    const-string v2, "127.0.0.1"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/readium/sdk/android/launcher/util/EpubServer;-><init>(Ljava/lang/String;ILorg/readium/sdk/android/Package;ZLorg/readium/sdk/android/launcher/util/EpubServer$DataPreProcessor;)V

    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->server:Lorg/readium/sdk/android/launcher/util/EpubServer;

    .line 482
    invoke-virtual {v0}, Lorg/readium/sdk/android/launcher/util/EpubServer;->startServer()V

    return-void
.end method

.method private killWebView()V
    .locals 3

    .line 583
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 585
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebViewContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    const/4 v0, 0x0

    .line 586
    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebViewContainer:Landroid/widget/FrameLayout;

    .line 588
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 589
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 590
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    const-string v2, "LauncherUI"

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V

    .line 591
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 592
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 593
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->clearHistory()V

    .line 594
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->clearCache(Z)V

    .line 595
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    const-string v2, "about:blank"

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 596
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->onPause()V

    .line 597
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->removeAllViews()V

    .line 598
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->destroyDrawingCache()V

    .line 600
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->destroy()V

    .line 601
    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    :cond_0
    return-void
.end method

.method private resetTextAlignHackFix()V
    .locals 2

    .line 195
    new-instance v0, Lde/telekom/epub/reader/model/ViewingConfig;

    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->getViewingConfig()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v1

    invoke-direct {v0, v1}, Lde/telekom/epub/reader/model/ViewingConfig;-><init>(Lde/telekom/epub/reader/model/ViewingConfig;)V

    .line 196
    sget-object v1, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->LEFT:Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;

    iget-object v1, v1, Lde/telekom/epub/reader/menu/FontSettings$TextAlignOptions;->value:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lde/telekom/epub/reader/model/ViewingConfig;->setTextAlign(Ljava/lang/String;)V

    .line 197
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->readiumJsApi:Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    invoke-direct {p0, v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->getViewerSettings(Lde/telekom/epub/reader/model/ViewingConfig;)Lorg/readium/sdk/android/launcher/model/ViewerSettings;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->updateSettings(Lorg/readium/sdk/android/launcher/model/ViewerSettings;)V

    return-void
.end method

.method private searchSpineItem(Ljava/util/List;II)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/readium/sdk/android/SpineItem;",
            ">;II)I"
        }
    .end annotation

    add-int/lit8 p2, p2, -0x1

    const/4 v0, 0x0

    :cond_0
    :goto_0
    if-lt p2, v0, :cond_3

    add-int v1, v0, p2

    .line 720
    div-int/lit8 v1, v1, 0x2

    .line 721
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/readium/sdk/android/SpineItem;

    invoke-virtual {v2}, Lorg/readium/sdk/android/SpineItem;->getStartPage()I

    move-result v2

    if-lt p3, v2, :cond_1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/readium/sdk/android/SpineItem;

    invoke-virtual {v2}, Lorg/readium/sdk/android/SpineItem;->getEndPage()I

    move-result v2

    if-gt p3, v2, :cond_1

    return v1

    .line 724
    :cond_1
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/readium/sdk/android/SpineItem;

    invoke-virtual {v2}, Lorg/readium/sdk/android/SpineItem;->getEndPage()I

    move-result v2

    if-ge v2, p3, :cond_2

    add-int/lit8 v0, v1, 0x1

    .line 727
    :cond_2
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/readium/sdk/android/SpineItem;

    invoke-virtual {v2}, Lorg/readium/sdk/android/SpineItem;->getStartPage()I

    move-result v2

    if-le v2, p3, :cond_0

    add-int/lit8 v1, v1, -0x1

    move p2, v1

    goto :goto_0

    :cond_3
    const/4 p1, -0x1

    return p1
.end method

.method private updateDisplayedPageContent()V
    .locals 6

    .line 636
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->readiumJsInterface:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->access$2000(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;)Lde/telekom/epub/reader/model/Pagination;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 637
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->readiumJsInterface:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->access$2000(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;)Lde/telekom/epub/reader/model/Pagination;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 638
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->displayedPageView:Landroid/widget/TextView;

    const/4 v2, 0x2

    iget-boolean v3, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->isDebugMode:Z

    if-eqz v3, :cond_0

    const/high16 v3, 0x41200000    # 10.0f

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->getViewingConfig()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontSize()F

    move-result v3

    const v4, 0x3fb33333    # 1.4f

    div-float/2addr v3, v4

    :goto_0
    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 639
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->displayedPageView:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v3, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->isDebugMode:Z

    const-string v4, ""

    if-eqz v3, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "READIUM@"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->readiumJsInterface:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;

    invoke-static {v5}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->access$2000(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;)Lde/telekom/epub/reader/model/Pagination;

    move-result-object v5

    invoke-virtual {v5}, Lde/telekom/epub/reader/model/Pagination;->getCfi()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\n"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_1
    move-object v3, v4

    :goto_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " / "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->pageCount:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 640
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->displayedPageView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->invalidate()V

    :cond_2
    return-void
.end method

.method private updateMarginsAndPageNumberView()V
    .locals 2

    .line 646
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->getViewingConfig()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/ViewingConfig;->getFontSize()F

    move-result v0

    const/high16 v1, 0x42480000    # 50.0f

    add-float/2addr v0, v1

    float-to-int v0, v0

    .line 648
    invoke-direct {p0, v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->updatePageMargins(I)V

    .line 650
    invoke-direct {p0, v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->updatePageNumberViewSize(I)V

    return-void
.end method

.method private updatePageMargins(I)V
    .locals 4

    .line 654
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->getViewingConfig()Lde/telekom/epub/reader/model/ViewingConfig;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/ViewingConfig;->getPageMargin()I

    move-result v0

    .line 655
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 656
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    iget v2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->webViewContainerWidth:I

    sub-int/2addr v2, v0

    iget v3, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->webViewContainerHeight:I

    sub-int/2addr v3, p1

    invoke-virtual {v1, v0, v0, v2, v3}, Landroid/webkit/WebView;->layout(IIII)V

    return-void
.end method

.method private updatePageNumberViewSize(I)V
    .locals 4

    .line 661
    iget v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->webViewContainerWidth:I

    div-int/lit8 v0, v0, 0x2

    add-int/lit16 v1, v0, -0x12c

    add-int/lit16 v0, v0, 0x12c

    .line 664
    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->displayedPageView:Landroid/widget/TextView;

    iget v3, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->webViewContainerHeight:I

    sub-int p1, v3, p1

    invoke-virtual {v2, v1, p1, v0, v3}, Landroid/widget/TextView;->layout(IIII)V

    return-void
.end method

.method private webViewToBitmap()Landroid/graphics/Bitmap;
    .locals 4

    const/4 v0, 0x0

    .line 609
    :try_start_0
    iget v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->webViewContainerWidth:I

    iget v2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->webViewContainerHeight:I

    sget-object v3, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->renderedPage:Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "OutOfMemory while creating bitmap, trying to free some space"

    .line 611
    invoke-static {v2, v1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 612
    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->renderedPage:Landroid/graphics/Bitmap;

    .line 613
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 614
    iget v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->webViewContainerWidth:I

    iget v2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->webViewContainerHeight:I

    sget-object v3, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->renderedPage:Landroid/graphics/Bitmap;

    .line 616
    :goto_0
    new-instance v1, Landroid/graphics/Canvas;

    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->renderedPage:Landroid/graphics/Bitmap;

    invoke-direct {v1, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v2, -0x1

    .line 617
    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 619
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->updateDisplayedPageContent()V

    .line 621
    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebView:Landroid/webkit/WebView;

    if-nez v2, :cond_0

    return-object v0

    .line 624
    :cond_0
    invoke-virtual {v2}, Landroid/webkit/WebView;->invalidate()V

    .line 626
    iget-object v2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebViewContainer:Landroid/widget/FrameLayout;

    if-nez v2, :cond_1

    return-object v0

    .line 629
    :cond_1
    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->draw(Landroid/graphics/Canvas;)V

    .line 631
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->renderedPage:Landroid/graphics/Bitmap;

    return-object v0
.end method


# virtual methods
.method public destroy()V
    .locals 1

    .line 569
    invoke-direct {p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->killWebView()V

    .line 570
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->container:Lorg/readium/sdk/android/Container;

    if-eqz v0, :cond_0

    .line 571
    invoke-static {v0}, Lorg/readium/sdk/android/EPub3;->closeBook(Lorg/readium/sdk/android/Container;)V

    .line 573
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->server:Lorg/readium/sdk/android/launcher/util/EpubServer;

    if-eqz v0, :cond_1

    .line 574
    invoke-virtual {v0}, Lorg/readium/sdk/android/launcher/util/EpubServer;->stop()V

    :cond_1
    const/4 v0, 0x0

    .line 576
    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rendererWebViewContainer:Landroid/widget/FrameLayout;

    .line 577
    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->displayedPageView:Landroid/widget/TextView;

    .line 578
    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->onInitCompleteListener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;

    .line 579
    iput-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->context:Landroid/content/Context;

    return-void
.end method

.method public enableDebugMode()V
    .locals 0

    return-void
.end method

.method public getChapterList()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/reader/menu/ChapterItem;",
            ">;"
        }
    .end annotation

    .line 748
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 749
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->defaultPackage:Lorg/readium/sdk/android/Package;

    if-eqz v1, :cond_0

    .line 750
    invoke-virtual {v1}, Lorg/readium/sdk/android/Package;->getSpineItems()Ljava/util/List;

    move-result-object v1

    .line 751
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/readium/sdk/android/SpineItem;

    .line 752
    new-instance v3, Lde/telekom/epub/reader/menu/ChapterItem;

    invoke-virtual {v2}, Lorg/readium/sdk/android/SpineItem;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Lorg/readium/sdk/android/SpineItem;->getStartPage()I

    move-result v5

    invoke-virtual {v2}, Lorg/readium/sdk/android/SpineItem;->getEndPage()I

    move-result v2

    invoke-direct {v3, v4, v5, v2}, Lde/telekom/epub/reader/menu/ChapterItem;-><init>(Ljava/lang/String;II)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public getCurrentPagination()Lde/telekom/epub/reader/model/Pagination;
    .locals 1

    .line 444
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->readiumJsInterface:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->access$2000(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;)Lde/telekom/epub/reader/model/Pagination;

    move-result-object v0

    return-object v0
.end method

.method public getNextPageAsBitmap(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 2

    .line 337
    invoke-virtual {p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->isFinishedInitialzing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 338
    invoke-virtual {p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->isLastPage()Z

    move-result v0

    if-nez v0, :cond_0

    .line 339
    sget-object v0, Lde/telekom/epub/utils/Benchmarker;->PAGE_TURN_TYPE_NEXT:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/utils/Benchmarker;->startPageTurn(Ljava/lang/String;)V

    .line 340
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getNextPageAsBitmap called !"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 341
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->readiumJsInterface:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->setOnPageRendered(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    .line 342
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->readiumJsInterface:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;

    sget-object v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;->FORWARDS:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->setLastPageDirection(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;)V

    .line 343
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->readiumJsApi:Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->openPageRight()V

    goto :goto_0

    .line 345
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "AlreadyLastPageException"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;->renderingFailed(Ljava/lang/Exception;)V

    goto :goto_0

    .line 348
    :cond_1
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "EngineNotReady"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;->renderingFailed(Ljava/lang/Exception;)V

    :goto_0
    return-void
.end method

.method public getPageAsBitmap(IILde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 3

    .line 367
    invoke-virtual {p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->isFinishedInitialzing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 368
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getPageAsBitmap ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ") called"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 369
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->readiumJsInterface:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;

    invoke-virtual {v0, p3}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->setOnPageRendered(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    .line 370
    iget-object p3, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->readiumJsInterface:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;

    sget-object v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;->NONE:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    invoke-virtual {p3, v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->setLastPageDirection(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;)V

    .line 371
    iget-object p3, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->defaultPackage:Lorg/readium/sdk/android/Package;

    invoke-virtual {p3}, Lorg/readium/sdk/android/Package;->getSpineItems()Ljava/util/List;

    move-result-object p3

    .line 372
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    int-to-double v1, p1

    .line 373
    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-int p1, v1

    .line 374
    invoke-direct {p0, p3, v0, p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->searchSpineItem(Ljava/util/List;II)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    .line 377
    invoke-interface {p3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/readium/sdk/android/SpineItem;

    add-int/2addr p1, p2

    .line 379
    invoke-virtual {p3}, Lorg/readium/sdk/android/SpineItem;->getStartPage()I

    move-result p2

    sub-int/2addr p1, p2

    int-to-double p1, p1

    invoke-virtual {p3}, Lorg/readium/sdk/android/SpineItem;->getEndPage()I

    move-result v0

    invoke-virtual {p3}, Lorg/readium/sdk/android/SpineItem;->getStartPage()I

    move-result v1

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1

    int-to-double v0, v0

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p1, v0

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    cmpl-double v2, p1, v0

    if-ltz v2, :cond_0

    const-wide/16 p1, 0x0

    .line 382
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->readiumJsApi:Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    invoke-virtual {p3}, Lorg/readium/sdk/android/SpineItem;->getIdRef()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3, p1, p2}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->openSpineItemWithPageQuotient(Ljava/lang/String;D)V

    goto :goto_0

    .line 385
    :cond_1
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "EngineNotReady"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-interface {p3, p1}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;->renderingFailed(Ljava/lang/Exception;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public getPageAsBitmap(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 3

    .line 391
    invoke-virtual {p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->isFinishedInitialzing()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 397
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v1, "getPageAsBitmap() page: %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 398
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getIdRef()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getPageIndex()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 399
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getPageAsBitmap() - getting page with page cfi"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 400
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->readiumJsInterface:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;

    invoke-virtual {v0, p2}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->setOnPageRendered(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    .line 401
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->readiumJsInterface:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;

    sget-object v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;->NONE:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    invoke-virtual {p2, v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->setLastPageDirection(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;)V

    .line 402
    iget-object p2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->readiumJsApi:Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getIdRef()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getPageIndex()I

    move-result p1

    invoke-virtual {p2, v0, p1}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->openSpineItemPage(Ljava/lang/String;I)V

    goto :goto_0

    .line 404
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getPageAsBitmap() - getting page with page number and viewport"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 405
    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getCurrentPageNumber()I

    move-result v0

    invoke-virtual {p1}, Lde/telekom/epub/reader/model/Pagination;->getViewPort()I

    move-result p1

    invoke-virtual {p0, v0, p1, p2}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->getPageAsBitmap(IILde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    goto :goto_0

    .line 409
    :cond_1
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "EngineNotReady"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-interface {p2, p1}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;->renderingFailed(Ljava/lang/Exception;)V

    :goto_0
    return-void
.end method

.method public getPreviousPageAsBitmap(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 2

    .line 354
    invoke-virtual {p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->isFinishedInitialzing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 355
    sget-object v0, Lde/telekom/epub/utils/Benchmarker;->PAGE_TURN_TYPE_PREV:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/utils/Benchmarker;->startPageTurn(Ljava/lang/String;)V

    .line 356
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getPreviousPageAsBitmap called !"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 357
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->readiumJsInterface:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->setOnPageRendered(Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    .line 358
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->readiumJsInterface:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;

    sget-object v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;->BACKWARDS:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;

    invoke-virtual {p1, v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->setLastPageDirection(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$PageDirection;)V

    .line 359
    iget-object p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->readiumJsApi:Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->openPageLeft()V

    goto :goto_0

    .line 361
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "EngineNotReady"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;->renderingFailed(Ljava/lang/Exception;)V

    :goto_0
    return-void
.end method

.method public getViewingSettingsHandler()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$ViewingSettingsHandler;
    .locals 1

    .line 172
    new-instance v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$1;-><init>(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;)V

    return-object v0
.end method

.method public hasExpireDate()Ljava/lang/Long;
    .locals 3

    const/4 v0, 0x0

    .line 432
    :try_start_0
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->bookPath:Ljava/lang/String;

    invoke-static {v1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->isLcpContent(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 433
    iget-object v1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->bookPath:Ljava/lang/String;

    invoke-static {v1}, Lde/telekom/epub/reader/renderingengine/readium/encryption/lcp/LcpUtil;->getExpireDateAsLongFromLcpEpub(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-object v0

    :catch_0
    move-exception v1

    .line 436
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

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

    .line 114
    iput-object p3, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->bookPath:Ljava/lang/String;

    .line 115
    iput-object p8, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->onInitCompleteListener:Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;

    .line 116
    iput-object p6, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->crypto:Lde/telekom/epub/reader/model/Crypto;

    .line 117
    invoke-virtual {p4}, Lde/telekom/epub/reader/model/Pagination;->getRmsdkCfi()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->rmsdkOpenPosition:Ljava/lang/String;

    .line 118
    iput-object p7, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->currentViewingConfig:Lde/telekom/epub/reader/model/ViewingConfig;

    .line 119
    iput p1, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->width:I

    .line 120
    iput p2, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->height:I

    .line 122
    sget-object p3, Lde/telekom/epub/reader/model/EncryptionType;->UNPROTECTED:Lde/telekom/epub/reader/model/EncryptionType;

    if-eq p5, p3, :cond_0

    sget-object p3, Lde/telekom/epub/reader/model/EncryptionType;->WATERMARK:Lde/telekom/epub/reader/model/EncryptionType;

    if-eq p5, p3, :cond_0

    .line 123
    invoke-direct {p0, p5}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->initEncryptionHandling(Lde/telekom/epub/reader/model/EncryptionType;)V

    goto :goto_0

    .line 125
    :cond_0
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->initEngine(II)V

    :goto_0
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

    .line 142
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "CantHandleSkotiContentException"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public initialize(IILjava/lang/String;Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$KoboDrmDecryptionHandler;Lde/telekom/epub/reader/model/ViewingConfig;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnInitComplete;)V
    .locals 0

    .line 132
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "RustKoboDrmHandlingNotImplementedYetForThisEngine"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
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

    .line 137
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "RustLcpHandlingNotImplementedYetForThisEngine"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public isFinishedInitialzing()Z
    .locals 1

    .line 167
    iget-boolean v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->renderingEngineReady:Z

    return v0
.end method

.method public isLastPage()Z
    .locals 1

    .line 735
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->readiumJsInterface:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->access$2000(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;)Lde/telekom/epub/reader/model/Pagination;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 736
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->readiumJsInterface:Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;

    invoke-static {v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;->access$2000(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$ReadiumJsInterface;)Lde/telekom/epub/reader/model/Pagination;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/Pagination;->isLastPageOfBook()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public loadJS(Ljava/lang/String;)V
    .locals 2

    .line 669
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->context:Landroid/content/Context;

    if-eqz v0, :cond_0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 670
    iget-object v0, p0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$9;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$9;-><init>(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public repositionEngine(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;)V
    .locals 1

    .line 415
    new-instance v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$6;

    invoke-direct {v0, p0, p2}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine$6;-><init>(Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnEngineRepositioning;)V

    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/reader/renderingengine/readium/ReadiumRenderingEngine;->getPageAsBitmap(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V

    return-void
.end method

.method public toggleDogear(Lde/telekom/epub/reader/model/Pagination;Lde/telekom/epub/reader/renderingengine/IRenderingEngine$OnPageRendered;)V
    .locals 0

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const-string p2, "DOGEAR_NOT_IMPLEMENTED"

    .line 449
    invoke-static {p2, p1}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 450
    invoke-static {}, Ljava/lang/Thread;->dumpStack()V

    return-void
.end method
