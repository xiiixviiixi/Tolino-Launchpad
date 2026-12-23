.class public Lde/telekom/epub/ui/activities/ReadiumViewerActivity;
.super Lde/telekom/epub/ui/activities/BasicViewerActivity;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Lorg/readium/sdk/android/launcher/ViewerSettingsDialog$OnViewerSettingsChange;
.implements Lorg/readium/sdk/android/SdkErrorHandler;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/ReadiumViewerActivity$SelectionHandleAdapterCallback;,
        Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebViewSelectionJSInterface;,
        Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;,
        Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;,
        Lde/telekom/epub/ui/activities/ReadiumViewerActivity$LeavePinchZoomModeTask;,
        Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NullSearchListener;,
        Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;,
        Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;,
        Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;,
        Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubWebChromeClient;,
        Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubWebViewClient;,
        Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;
    }
.end annotation


# static fields
.field private static final ASSET_PREFIX:Ljava/lang/String; = "file:///android_asset/readium-shared-js/"

.field private static final CUSTOM_FONT_DIR:Ljava/lang/String; = "customFont/"

.field public static final FILE_HYPHENATORPATTERNDIR:Ljava/io/File;

.field public static final HYPHENATORPATTERNDIR:Ljava/lang/String; = "hyphenator/patterns/"

.field private static final INJECT_EPUB_RSO_SCRIPT_1:Ljava/lang/String; = "window.readium_set_epubReadingSystem = function (obj/*, obj2*/) {\nwindow.navigator.epubReadingSystem = obj;\nwindow.readium_set_epubReadingSystem = undefined;\nvar el1 = document.getElementById(\"readium_epubReadingSystem_inject1\");\nif (el1 && el1.parentNode) { el1.parentNode.removeChild(el1); }\nvar el2 = document.getElementById(\"readium_epubReadingSystem_inject2\");\nif (el2 && el2.parentNode) { el2.parentNode.removeChild(el2); }\n};"

.field private static final INJECT_EPUB_RSO_SCRIPT_2:Ljava/lang/String; = "var epubRSInject =\nfunction(win) {\nvar ret = \'\';\nret += win.location.href;\nret += \' ---- \';\nif (win.frames)\n{\nfor (var i = 0; i < win.frames.length; i++)\n{\nvar iframe = win.frames[i];\nret += \' IFRAME \';\nif (iframe.readium_set_epubReadingSystem)\n{\nret += \' EPBRS \';\niframe.readium_set_epubReadingSystem(window.navigator.epubReadingSystem/*, window.TextSelection*/);\n}\nret += epubRSInject(iframe);\n}\n}\nreturn ret;\n};\nepubRSInject(window);"

.field private static final INJECT_HEAD_EPUB_RSO_1:Ljava/lang/String; = "<script id=\"readium_epubReadingSystem_inject1\" type=\"text/javascript\">\n//<![CDATA[\nwindow.readium_set_epubReadingSystem = function (obj/*, obj2*/) {\nwindow.navigator.epubReadingSystem = obj;\nwindow.readium_set_epubReadingSystem = undefined;\nvar el1 = document.getElementById(\"readium_epubReadingSystem_inject1\");\nif (el1 && el1.parentNode) { el1.parentNode.removeChild(el1); }\nvar el2 = document.getElementById(\"readium_epubReadingSystem_inject2\");\nif (el2 && el2.parentNode) { el2.parentNode.removeChild(el2); }\n};\n//]]>\n</script>"

.field private static final INJECT_HEAD_EPUB_RSO_2:Ljava/lang/String; = "<script id=\"readium_epubReadingSystem_inject2\" type=\"text/javascript\" src=\"/%d/readium_epubReadingSystem_inject.js\"> </script>"

.field private static final INJECT_HEAD_EPUB_RSO_WEB_VIEW_MARKER:Ljava/lang/String; = "<script src=\'customHyphenator.js\'></script>\n"

.field private static final INJECT_HEAD_MATHJAX:Ljava/lang/String; = "<script type=\"text/javascript\" src=\"/readium_MathJax.js\"> </script>"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final PAYLOAD_ANNOTATIONS_CSS_ASSET:Ljava/lang/String; = "reader-payloads/annotations.css"

.field private static final PAYLOAD_FONT_JAVASCRIPT:Ljava/lang/String; = "reader-payloads/fonts.js"

.field private static final PAYLOAD_MATHJAX_ASSET:Ljava/lang/String; = "reader-payloads/MathJax.js"

.field private static final READER_PAYLOADS_FOLDER:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final READER_SKELETON:Ljava/lang/String; = "http://127.0.0.1:8080/reader.html"

.field private static final READIUM_SHARED_JS_FOLDER:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final SEARCH_HIGHLIGHT_ID:I = 0x539

.field public static volatile mDirection:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

.field public static volatile mState:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;


# instance fields
.field private contentArea:Landroid/view/View;

.field private contextMenuIsShown:Z

.field currentBeanComment:Lde/telekom/epub/business/beans/BeanComment;

.field private currentChapterTocListIndex:I

.field private currentPageOfSpineItem:I

.field private currentReferenceablePage:I

.field private currentSelectedText:Ljava/lang/String;

.field private currentSpineHref:Ljava/lang/String;

.field private currentSpineIdref:Ljava/lang/String;

.field private currentSpineItemPageCount:I

.field private debugTouch:Z

.field private disableNotStarted:Z

.field dogearHidden:Landroid/graphics/drawable/Drawable;

.field dogearShown:Landroid/graphics/drawable/Drawable;

.field private dogearView:Landroid/widget/ImageView;

.field private downX:I

.field private downY:I

.field final errorHandlerView:Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;

.field private firstPage:Z

.field private firstVisibleCfi:Ljava/lang/String;

.field private fontScalingView:Lde/telekom/epub/ui/views/FontScalingView;

.field private handledErrorDialogShown:Z

.field private inMultiTouchMode:Z

.field private isBookOpened:Z

.field private isInSelectionMode:Z

.field private isPinchZoomWindowShown:Z

.field lastComment:Ljava/lang/String;

.field private lastTouchEventCoordinates:Landroid/graphics/Point;

.field private lastVisibleCfi:Ljava/lang/String;

.field private lcpContentProtection:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

.field private lcplRequest:Lcom/koushikdutta/async/future/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/koushikdutta/async/future/Future<",
            "Lcom/koushikdutta/ion/Response<",
            "Ljava/io/InputStream;",
            ">;>;"
        }
    .end annotation
.end field

.field private leavePinchZoomModeHandler:Landroid/os/Handler;

.field private leavePinchZoomModeTask:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$LeavePinchZoomModeTask;

.field private mActionMode:Landroid/view/ActionMode;

.field private mBookPath:Ljava/lang/String;

.field private mContainer:Lorg/readium/sdk/android/Container;

.field private mEpubRsoInjectCounter:I

.field private mOpenPageRequestData:Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

.field private mPackage:Lorg/readium/sdk/android/Package;

.field private mReadiumJSApi:Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

.field private mScaleDetector:Landroid/view/ScaleGestureDetector;

.field private mServer:Lorg/readium/sdk/android/launcher/util/EpubServer;

.field private mViewerSettings:Lorg/readium/sdk/android/launcher/model/ViewerSettings;

.field private mWebViewPreloaded:Z
.field private mReaderReady:Z
.field private mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

.field private needsLoanUpdate:Z

.field private oldSpineIdref:Ljava/lang/String;

.field pageChangeListener:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

.field private pageCount:I

.field private pageNumberView:Lde/telekom/epub/ui/views/TelekomTextView;

.field private previousFirstVisibleCfi:Ljava/lang/String;

.field private previousIdref:Ljava/lang/String;

.field private previousLastVisibleCfi:Ljava/lang/String;

.field private previousReferencablePage:I

.field private previousTocListIndex:I

.field private final quiet:Z

.field private refreshCounter:I

.field private refreshRate:I

.field private remainingPages:I

.field private searchListener:Lde/telekom/epub/search/readium/SearchListener;

.field private searchStartPage:Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

.field private settingsChanged:Z

.field private shownDidYouKnowDialog:Z

.field private textSelectionListener:Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight$GetSelectedTextAsyncListener;

.field timestamp:J

.field private tocIndexToCfi:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private tocList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanTocEntry;",
            ">;"
        }
    .end annotation
.end field

.field wasHandled:Z

.field wasStartpointForLight:Z

.field private webViewSelectionJSInterface:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebViewSelectionJSInterface;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 202
    new-instance v0, Ljava/util/ArrayList;

    const-string v1, "reader.html"

    const-string v2, "builds/single-bundle/readium-shared-js_all.js"

    const-string v3, "epubReadingSystem.js"

    const-string v4, "host_app_feedback.js"

    const-string v5, "builds/css/sdk.css"

    filled-new-array {v1, v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v1

    .line 203
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->READIUM_SHARED_JS_FOLDER:Ljava/util/List;

    .line 207
    new-instance v0, Ljava/util/ArrayList;

    const-string v1, "readium_MathJax.js"

    const-string v2, "Text/reader-payloads/fonts.js"

    const-string v3, "readium_Annotations.css"

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->READER_PAYLOADS_FOLDER:Ljava/util/List;

    .line 214
    const-class v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    .line 221
    new-instance v0, Ljava/io/File;

    sget-object v1, Lde/telekom/epub/application/SDCardHelper;->FILE_APPDIR:Ljava/io/File;

    const-string v2, "hyphenator/patterns/"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->FILE_HYPHENATORPATTERNDIR:Ljava/io/File;

    .line 2931
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;->non:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mDirection:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    .line 2935
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->non:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mState:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 148
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;-><init>()V

    .line 223
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->quiet:Z

    const/4 v0, 0x0

    .line 225
    iput-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mScaleDetector:Landroid/view/ScaleGestureDetector;

    .line 228
    iput-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->searchStartPage:Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    const-string v2, ""

    .line 251
    iput-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->oldSpineIdref:Ljava/lang/String;

    const/4 v2, 0x0

    .line 256
    iput v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mEpubRsoInjectCounter:I

    .line 258
    iput v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentReferenceablePage:I

    iput v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->remainingPages:I

    iput v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentSpineItemPageCount:I

    .line 261
    iput v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->refreshCounter:I

    .line 262
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefsRefreshrate()I

    move-result v3

    iput v3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->refreshRate:I

    .line 263
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isInSelectionMode:Z

    .line 264
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->settingsChanged:Z

    .line 265
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->firstPage:Z

    .line 266
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isPinchZoomWindowShown:Z

    .line 267
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->inMultiTouchMode:Z

    .line 268
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->disableNotStarted:Z

    .line 269
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->debugTouch:Z

    .line 270
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contextMenuIsShown:Z

    .line 271
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->shownDidYouKnowDialog:Z

    .line 272
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handledErrorDialogShown:Z

    .line 274
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->needsLoanUpdate:Z

    const/4 v3, -0x1

    .line 276
    iput v3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->pageCount:I

    .line 278
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocIndexToCfi:Ljava/util/HashMap;

    .line 279
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isBookOpened:Z

    .line 287
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->wasStartpointForLight:Z

    .line 289
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->wasHandled:Z

    .line 291
    iput-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mActionMode:Landroid/view/ActionMode;

    .line 370
    new-instance v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$2;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->errorHandlerView:Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;

    .line 2864
    iput-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentBeanComment:Lde/telekom/epub/business/beans/BeanComment;

    .line 3007
    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NullSearchListener;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NullSearchListener;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->searchListener:Lde/telekom/epub/search/readium/SearchListener;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;[B[B)Z
    .locals 0

    .line 148
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->openBook([B[B)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)V
    .locals 0

    .line 148
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleDownloadedBook(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;
    .locals 0

    .line 148
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    return-object p0
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/Package;
    .locals 0

    .line 148
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;

    return-object p0
.end method

.method static synthetic access$1300(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/launcher/model/ViewerSettings;
    .locals 0

    .line 148
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mViewerSettings:Lorg/readium/sdk/android/launcher/model/ViewerSettings;

    return-object p0
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest;
    .locals 0

    .line 148
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mOpenPageRequestData:Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    return-object p0
.end method

.method static synthetic access$1500(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;
    .locals 0

    .line 148
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mReadiumJSApi:Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    return-object p0
.end method

.method static synthetic access$1600(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    .line 148
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->checkDogearClicked()V

    return-void
.end method

.method static synthetic access$1700(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z
    .locals 0

    .line 148
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->firstPage:Z

    return p0
.end method

.method static synthetic access$1702(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z
    .locals 0

    .line 148
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->firstPage:Z

    return p1
.end method

.method static synthetic access$1800(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Landroid/widget/ImageView;
    .locals 0

    .line 148
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->dogearView:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$1900(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    .line 148
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->setWebViewFrameSize()V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;ZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 148
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleLicenseStateUpdate(ZZ)V

    return-void
.end method

.method static synthetic access$2000(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    .line 148
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->initViewerSettings()V

    return-void
.end method

.method static synthetic access$2200()Ljava/lang/String;
    .locals 1

    .line 148
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2300(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z
    .locals 0

    .line 148
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isInSelectionMode:Z

    return p0
.end method

.method static synthetic access$2302(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z
    .locals 0

    .line 148
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isInSelectionMode:Z

    return p1
.end method

.method static synthetic access$2400(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z
    .locals 0

    .line 148
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->debugTouch:Z

    return p0
.end method

.method static synthetic access$2500(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Landroid/graphics/Point;
    .locals 0

    .line 148
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lastTouchEventCoordinates:Landroid/graphics/Point;

    return-object p0
.end method

.method static synthetic access$2502(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/graphics/Point;)Landroid/graphics/Point;
    .locals 0

    .line 148
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lastTouchEventCoordinates:Landroid/graphics/Point;

    return-object p1
.end method

.method static synthetic access$2600(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Landroid/view/ScaleGestureDetector;
    .locals 0

    .line 148
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mScaleDetector:Landroid/view/ScaleGestureDetector;

    return-object p0
.end method

.method static synthetic access$2700(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)I
    .locals 0

    .line 148
    iget p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->downX:I

    return p0
.end method

.method static synthetic access$2702(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;I)I
    .locals 0

    .line 148
    iput p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->downX:I

    return p1
.end method

.method static synthetic access$2802(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;I)I
    .locals 0

    .line 148
    iput p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->downY:I

    return p1
.end method

.method static synthetic access$2900(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z
    .locals 0

    .line 148
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->inMultiTouchMode:Z

    return p0
.end method

.method static synthetic access$2902(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z
    .locals 0

    .line 148
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->inMultiTouchMode:Z

    return p1
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)V
    .locals 0

    .line 148
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleOtherLcpErrors(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3000(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z
    .locals 0

    .line 148
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isPinchZoomWindowShown:Z

    return p0
.end method

.method static synthetic access$3002(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z
    .locals 0

    .line 148
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isPinchZoomWindowShown:Z

    return p1
.end method

.method static synthetic access$3102(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 148
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->previousFirstVisibleCfi:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$3200(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;
    .locals 0

    .line 148
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->firstVisibleCfi:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3202(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 148
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->firstVisibleCfi:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$3302(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 148
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->previousLastVisibleCfi:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$3400(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;
    .locals 0

    .line 148
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lastVisibleCfi:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3402(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 148
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lastVisibleCfi:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$3500(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;
    .locals 0

    .line 148
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->previousIdref:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3502(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 148
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->previousIdref:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$3600(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;
    .locals 0

    .line 148
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentSpineIdref:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3602(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 148
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentSpineIdref:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$3700(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)I
    .locals 0

    .line 148
    iget p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->previousReferencablePage:I

    return p0
.end method

.method static synthetic access$3702(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;I)I
    .locals 0

    .line 148
    iput p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->previousReferencablePage:I

    return p1
.end method

.method static synthetic access$3800(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)I
    .locals 0

    .line 148
    iget p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentReferenceablePage:I

    return p0
.end method

.method static synthetic access$3802(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;I)I
    .locals 0

    .line 148
    iput p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentReferenceablePage:I

    return p1
.end method

.method static synthetic access$3902(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;I)I
    .locals 0

    .line 148
    iput p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->previousTocListIndex:I

    return p1
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    .line 148
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleSuccessfulLicenseRenewing()V

    return-void
.end method

.method static synthetic access$4000(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z
    .locals 0

    .line 148
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->disableNotStarted:Z

    return p0
.end method

.method static synthetic access$4002(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z
    .locals 0

    .line 148
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->disableNotStarted:Z

    return p1
.end method

.method static synthetic access$4204(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)I
    .locals 1

    .line 148
    iget v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mEpubRsoInjectCounter:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mEpubRsoInjectCounter:I

    return v0
.end method

.method static synthetic access$4300(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 0

    .line 148
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->cleanResourceUrl(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$4400()Ljava/util/List;
    .locals 1

    .line 148
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->READER_PAYLOADS_FOLDER:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$4500()Ljava/util/List;
    .locals 1

    .line 148
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->READIUM_SHARED_JS_FOLDER:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$4600(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/search/readium/SearchListener;
    .locals 0

    .line 148
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->searchListener:Lde/telekom/epub/search/readium/SearchListener;

    return-object p0
.end method

.method static synthetic access$4700(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;
    .locals 0

    .line 148
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleLinkClicked(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$4800(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z
    .locals 0

    .line 148
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contextMenuIsShown:Z

    return p0
.end method

.method static synthetic access$4802(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z
    .locals 0

    .line 148
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contextMenuIsShown:Z

    return p1
.end method

.method static synthetic access$4900(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;
    .locals 0

    .line 148
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentSpineHref:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$4902(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 148
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentSpineHref:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    .line 148
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleSuccessfulLicenseReturning()V

    return-void
.end method

.method static synthetic access$5002(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;I)I
    .locals 0

    .line 148
    iput p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentPageOfSpineItem:I

    return p1
.end method

.method static synthetic access$5102(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;I)I
    .locals 0

    .line 148
    iput p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentSpineItemPageCount:I

    return p1
.end method

.method static synthetic access$5202(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;I)I
    .locals 0

    .line 148
    iput p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->remainingPages:I

    return p1
.end method

.method static synthetic access$5300(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/ui/views/TelekomTextView;
    .locals 0

    .line 148
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->pageNumberView:Lde/telekom/epub/ui/views/TelekomTextView;

    return-object p0
.end method

.method static synthetic access$5400(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z
    .locals 0

    .line 148
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->settingsChanged:Z

    return p0
.end method

.method static synthetic access$5402(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z
    .locals 0

    .line 148
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->settingsChanged:Z

    return p1
.end method

.method static synthetic access$5500(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    .line 148
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->removeHighlights()V

    return-void
.end method

.method static synthetic access$5600(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;
    .locals 0

    .line 148
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->oldSpineIdref:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$5602(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 148
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->oldSpineIdref:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$5700(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z
    .locals 0

    .line 148
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->shownDidYouKnowDialog:Z

    return p0
.end method

.method static synthetic access$5702(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z
    .locals 0

    .line 148
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->shownDidYouKnowDialog:Z

    return p1
.end method

.method static synthetic access$5800(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z
    .locals 0

    .line 148
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isBookOpened:Z

    return p0
.end method

.method static synthetic access$5802(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z
    .locals 0

    .line 148
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isBookOpened:Z

    return p1
.end method

.method static synthetic access$5900(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z
    .locals 0

    .line 148
    iget-boolean p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->needsLoanUpdate:Z

    return p0
.end method

.method static synthetic access$5902(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z
    .locals 0

    .line 148
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->needsLoanUpdate:Z

    return p1
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;
    .locals 0

    .line 148
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mBookPath:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$6000(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    .line 148
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleLcpLoanTimeUpdate()V

    return-void
.end method

.method static synthetic access$602(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 148
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mBookPath:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$6100(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    .line 148
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->setWebViewOnTouchListener()V

    return-void
.end method

.method static synthetic access$6200(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    .line 148
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->initContextMenuFunctionality()V

    return-void
.end method

.method static synthetic access$6302(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;I)I
    .locals 0

    .line 148
    iput p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->refreshRate:I

    return p1
.end method

.method static synthetic access$6400(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/lang/String;
    .locals 0

    .line 148
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentSelectedText:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$6402(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 148
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentSelectedText:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$6500(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Ljava/util/HashMap;
    .locals 0

    .line 148
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocIndexToCfi:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$6600(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight$GetSelectedTextAsyncListener;
    .locals 0

    .line 148
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->textSelectionListener:Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight$GetSelectedTextAsyncListener;

    return-object p0
.end method

.method static synthetic access$6602(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight$GetSelectedTextAsyncListener;)Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight$GetSelectedTextAsyncListener;
    .locals 0

    .line 148
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->textSelectionListener:Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight$GetSelectedTextAsyncListener;

    return-object p1
.end method

.method static synthetic access$6700(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Lde/telekom/epub/business/beans/BeanComment;Z)V
    .locals 0

    .line 148
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->updateHighlight(Lde/telekom/epub/business/beans/BeanComment;Z)V

    return-void
.end method

.method static synthetic access$6800(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/ui/views/FontScalingView;
    .locals 0

    .line 148
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->fontScalingView:Lde/telekom/epub/ui/views/FontScalingView;

    return-object p0
.end method

.method static synthetic access$6900(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Landroid/view/View;
    .locals 0

    .line 148
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contentArea:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;
    .locals 0

    .line 148
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lcpContentProtection:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    return-object p0
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    .line 148
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deleteDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lcom/koushikdutta/async/future/Future;
    .locals 0

    .line 148
    iget-object p0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lcplRequest:Lcom/koushikdutta/async/future/Future;

    return-object p0
.end method

.method private checkDogearClicked()V
    .locals 5

    .line 989
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_PRELOADING_READIUM()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 990
    invoke-static {p0}, Lde/telekom/epub/utils/ScreenHelper;->disable2Stepssuspend(Landroid/content/Context;)V

    .line 991
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    .line 992
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mState:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    sget-object v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->non:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    if-eq v0, v1, :cond_0

    .line 993
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "readium2ss - release preloading lock"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 994
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->non:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mState:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    .line 998
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->firstVisibleCfi:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lastVisibleCfi:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 1000
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentSpineHref:Ljava/lang/String;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->firstVisibleCfi:Ljava/lang/String;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lastVisibleCfi:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, v4}, Lde/telekom/epub/ui/controller/ControllerDogears;->existsDogearBetween(Lorg/readium/sdk/android/Package;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/business/beans/BeanDogear;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1003
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentSpineHref:Ljava/lang/String;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->firstVisibleCfi:Ljava/lang/String;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lastVisibleCfi:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, v4}, Lde/telekom/epub/ui/controller/ControllerDogears;->getAllDogearsBetween(Lorg/readium/sdk/android/Package;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1005
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanDogear;

    .line 1006
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDogear;->isDeleted()Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, v1, v3}, Lde/telekom/epub/ui/controller/ControllerDogears;->updateIsDeleted(Lde/telekom/epub/business/beans/BeanDogear;Z)V

    goto :goto_0

    .line 1011
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->firstVisibleCfi:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentSpineHref:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lde/telekom/epub/dom/LocationFactory;->convertCfiToRMSDK(Lorg/readium/sdk/android/Package;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1012
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mReadiumJSApi:Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    const/4 v2, 0x0

    aget-object v0, v0, v2

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentSpineIdref:Ljava/lang/String;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->firstVisibleCfi:Ljava/lang/String;

    invoke-virtual {v1, v0, v2, v3}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->getTextOfNode(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method private cleanResourceUrl(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 5

    const-string v0, "http://127.0.0.1:8080"

    .line 2110
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_0

    .line 2111
    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string v0, "file:///android_asset/readium-shared-js/"

    .line 2113
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    const-string v0, "file://"

    .line 2114
    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2117
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;
    if-nez v0, :cond_2
    # Serve only the reader skeleton assets before the package is ready.
    const-string v0, "/"
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :pkg_null_no_slash
    const/4 v0, 0x1
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p1
    :pkg_null_no_slash
    const/16 v0, 0x3f
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I
    move-result v0
    if-ltz v0, :pkg_null_q_done
    const/4 v1, 0x0
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    :pkg_null_q_done
    const/16 v0, 0x23
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I
    move-result v0
    if-ltz v0, :pkg_null_f_done
    const/4 v1, 0x0
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    :pkg_null_f_done
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->READIUM_SHARED_JS_FOLDER:Ljava/util/List;
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :pkg_null_serve
    const/4 v0, 0x0
    return-object v0
    :pkg_null_serve
    return-object p1

    .line 2120
    :cond_2
    invoke-virtual {v0}, Lorg/readium/sdk/android/Package;->getBasePath()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 2121
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x2f

    if-eq v3, v4, :cond_3

    .line 2122
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2124
    :cond_3
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v3, v4, :cond_4

    .line 2125
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2127
    :cond_4
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2130
    :cond_5
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v4, :cond_6

    const/4 v0, 0x1

    .line 2131
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :cond_6
    if-nez p2, :cond_8

    const/16 p2, 0x3f

    .line 2135
    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(I)I

    move-result p2

    if-ltz p2, :cond_7

    .line 2137
    invoke-virtual {p1, v1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_7
    const/16 p2, 0x23

    .line 2140
    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(I)I

    move-result p2

    if-ltz p2, :cond_8

    .line 2142
    invoke-virtual {p1, v1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_8
    return-object p1
.end method

.method private createBeanTocEntryList(Lorg/readium/sdk/android/components/navigation/NavigationElement;Ljava/util/List;I)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/readium/sdk/android/components/navigation/NavigationElement;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanTocEntry;",
            ">;I)",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanTocEntry;",
            ">;"
        }
    .end annotation

    add-int/lit8 v0, p3, 0x1

    .line 1812
    invoke-virtual {p1}, Lorg/readium/sdk/android/components/navigation/NavigationElement;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/readium/sdk/android/components/navigation/NavigationElement;

    .line 1814
    new-instance v2, Lde/telekom/epub/business/beans/BeanTocEntry;

    invoke-virtual {v1}, Lorg/readium/sdk/android/components/navigation/NavigationElement;->getTitle()Ljava/lang/String;

    move-result-object v3

    const-string v4, ""

    invoke-direct {v2, p3, v3, v4}, Lde/telekom/epub/business/beans/BeanTocEntry;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1815
    invoke-direct {p0, v1, p2, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->createBeanTocEntryList(Lorg/readium/sdk/android/components/navigation/NavigationElement;Ljava/util/List;I)Ljava/util/List;

    goto :goto_0

    :cond_0
    return-object p2
.end method

.method private createTocEntries()Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanTocEntry;",
            ">;"
        }
    .end annotation

    .line 1778
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;

    invoke-virtual {v0}, Lorg/readium/sdk/android/Package;->getTableOfContents()Lorg/readium/sdk/android/components/navigation/NavigationTable;

    move-result-object v0

    .line 1779
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->createBeanTocEntryList(Lorg/readium/sdk/android/components/navigation/NavigationElement;Ljava/util/List;I)Ljava/util/List;

    move-result-object v1

    .line 1780
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, v0, v3}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->flatNavigationTable(Lorg/readium/sdk/android/components/navigation/NavigationElement;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 1783
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    if-ge v4, v6, :cond_3

    .line 1784
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/readium/sdk/android/components/navigation/NavigationElement;

    .line 1785
    instance-of v7, v6, Lorg/readium/sdk/android/components/navigation/NavigationPoint;

    if-eqz v7, :cond_2

    .line 1786
    check-cast v6, Lorg/readium/sdk/android/components/navigation/NavigationPoint;

    .line 1787
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lde/telekom/epub/business/beans/BeanTocEntry;

    invoke-virtual {v6}, Lorg/readium/sdk/android/components/navigation/NavigationPoint;->getContent()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lde/telekom/epub/business/beans/BeanTocEntry;->setTocUrl(Ljava/lang/String;)V

    .line 1789
    invoke-virtual {v6}, Lorg/readium/sdk/android/components/navigation/NavigationPoint;->getContent()Ljava/lang/String;

    move-result-object v7

    const-string v8, "#"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 1790
    invoke-virtual {v6}, Lorg/readium/sdk/android/components/navigation/NavigationPoint;->getContent()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 1791
    iget-object v8, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;

    aget-object v7, v7, v3

    invoke-virtual {v8, v7}, Lorg/readium/sdk/android/Package;->getSpineItemByContentUrl(Ljava/lang/String;)Lorg/readium/sdk/android/SpineItem;

    move-result-object v7

    goto :goto_1

    .line 1793
    :cond_0
    iget-object v7, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;

    invoke-virtual {v6}, Lorg/readium/sdk/android/components/navigation/NavigationPoint;->getContent()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lorg/readium/sdk/android/Package;->getSpineItemByContentUrl(Ljava/lang/String;)Lorg/readium/sdk/android/SpineItem;

    move-result-object v7

    :goto_1
    if-eqz v7, :cond_1

    .line 1796
    invoke-virtual {v7}, Lorg/readium/sdk/android/SpineItem;->getEndPage()I

    move-result v8

    invoke-virtual {v7}, Lorg/readium/sdk/android/SpineItem;->getStartPage()I

    move-result v9

    sub-int/2addr v8, v9

    int-to-double v8, v8

    invoke-virtual {v6}, Lorg/readium/sdk/android/components/navigation/NavigationPoint;->getRelativePosition()D

    move-result-wide v10

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v8, v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->floor(D)D

    move-result-wide v8

    double-to-int v6, v8

    .line 1797
    invoke-virtual {v7}, Lorg/readium/sdk/android/SpineItem;->getStartPage()I

    move-result v7

    add-int/2addr v7, v6

    .line 1798
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lde/telekom/epub/business/beans/BeanTocEntry;

    int-to-double v7, v7

    invoke-virtual {v6, v7, v8}, Lde/telekom/epub/business/beans/BeanTocEntry;->setTocPage(D)V

    goto :goto_2

    .line 1801
    :cond_1
    invoke-interface {v1, v5}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    add-int/lit8 v5, v5, -0x1

    :cond_2
    :goto_2
    add-int/2addr v5, v2

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    return-object v1
.end method

.method private deleteDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 3

    .line 696
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    .line 697
    new-instance v1, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;

    const/4 v2, 0x1

    invoke-direct {v1, p1, v2}, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;-><init>(Lde/telekom/epub/business/beans/BeanDeliverable;Z)V

    .line 699
    :try_start_0
    invoke-virtual {v1}, Lde/telekom/epub/business/commands/CommandDeleteDeliverable;->execute()V
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 701
    sget-object v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Deletion of lcpl file failed"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 702
    invoke-virtual {p1}, Lde/telekom/epub/business/exceptions/BackendException;->printStackTrace()V

    .line 704
    :goto_0
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    return-void
.end method

.method private destroyWebView()V
    .locals 3

    .line 1043
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    if-eqz v0, :fast_destroy_done

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 1044
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 1045
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    const-string v2, "LauncherUI"

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->removeJavascriptInterface(Ljava/lang/String;)V

    .line 1046
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    const-string v2, "ReadiumWebViewSelectionJSInterface"

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->removeJavascriptInterface(Ljava/lang/String;)V

    .line 1047
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1048
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const v0, 0x7f080714

    .line 1050
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 1051
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->clearHistory()V

    .line 1052
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->clearCache(Z)V

    .line 1053
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    const-string v2, "about:blank"

    invoke-virtual {v0, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->loadUrl(Ljava/lang/String;)V

    .line 1055
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->onPause()V

    .line 1056
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->removeAllViews()V

    .line 1057
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->destroyDrawingCache()V

    .line 1059
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->destroy()V

    .line 1060
    iput-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    return-void

    :fast_destroy_done
    return-void
.end method

.method private downloadLcpBook(Ljava/lang/String;)V
    .locals 5

    .line 602
    invoke-static {p0}, Lcom/koushikdutta/ion/Ion;->getDefault(Landroid/content/Context;)Lcom/koushikdutta/ion/Ion;

    move-result-object v0

    invoke-virtual {v0}, Lcom/koushikdutta/ion/Ion;->getConscryptMiddleware()Lcom/koushikdutta/ion/conscrypt/ConscryptMiddleware;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/koushikdutta/ion/conscrypt/ConscryptMiddleware;->enable(Z)V

    .line 603
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 604
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    .line 606
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lcpContentProtection:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    invoke-virtual {v1, p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getLcpLicense(Ljava/lang/String;)Lorg/readium/sdk/lcp/License;

    move-result-object p1

    .line 607
    invoke-virtual {p1}, Lorg/readium/sdk/lcp/License;->getLink_Publication()Ljava/lang/String;

    move-result-object v1

    .line 612
    invoke-static {p0}, Lcom/koushikdutta/ion/Ion;->with(Landroid/content/Context;)Lcom/koushikdutta/ion/builder/LoadBuilder;

    move-result-object v2

    const-string v3, "GET"

    .line 613
    invoke-interface {v2, v3, v1}, Lcom/koushikdutta/ion/builder/LoadBuilder;->load(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const-string v2, "wingwing"

    const/4 v3, 0x2

    .line 614
    invoke-interface {v1, v2, v3}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setLogging(Ljava/lang/String;I)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object v1

    check-cast v1, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    const/16 v2, 0x1770

    .line 615
    invoke-interface {v1, v2}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setTimeout(I)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object v1

    check-cast v1, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    .line 616
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget-object v2, v2, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {v2}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x5f

    const/16 v4, 0x2d

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    const-string v3, "Accept-Language"

    invoke-interface {v1, v3, v2}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->setHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/koushikdutta/ion/builder/RequestBuilder;

    move-result-object v1

    check-cast v1, Lcom/koushikdutta/ion/builder/Builders$Any$B;

    .line 617
    invoke-interface {v1}, Lcom/koushikdutta/ion/builder/Builders$Any$B;->asInputStream()Lcom/koushikdutta/ion/future/ResponseFuture;

    move-result-object v1

    .line 618
    invoke-interface {v1}, Lcom/koushikdutta/ion/future/ResponseFuture;->withResponse()Lcom/koushikdutta/async/future/Future;

    move-result-object v1

    new-instance v2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$9;

    invoke-direct {v2, p0, v0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$9;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/io/File;Lorg/readium/sdk/lcp/License;)V

    .line 619
    invoke-interface {v1, v2}, Lcom/koushikdutta/async/future/Future;->setCallback(Lcom/koushikdutta/async/future/FutureCallback;)Lcom/koushikdutta/async/future/Future;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lcplRequest:Lcom/koushikdutta/async/future/Future;

    return-void
.end method

.method private flatNavigationTable(Lorg/readium/sdk/android/components/navigation/NavigationElement;Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/readium/sdk/android/components/navigation/NavigationElement;",
            "Ljava/util/List<",
            "Lorg/readium/sdk/android/components/navigation/NavigationElement;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/readium/sdk/android/components/navigation/NavigationElement;",
            ">;"
        }
    .end annotation

    .line 1821
    invoke-virtual {p1}, Lorg/readium/sdk/android/components/navigation/NavigationElement;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/readium/sdk/android/components/navigation/NavigationElement;

    .line 1822
    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1823
    invoke-direct {p0, v0, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->flatNavigationTable(Lorg/readium/sdk/android/components/navigation/NavigationElement;Ljava/util/List;)Ljava/util/List;

    goto :goto_0

    :cond_0
    return-object p2
.end method

.method private getConversionFactorRMSDKToReadium()F
    .locals 2

    .line 1423
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v0

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v1

    if-ge v0, v1, :cond_0

    const v0, 0x3fb50614

    return v0

    :cond_0
    const/high16 v0, 0x3fb50000    # 1.4140625f

    return v0
.end method

.method private getDataPreProcessor()Lorg/readium/sdk/android/launcher/util/EpubServer$DataPreProcessor;
    .locals 1

    .line 1598
    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$27;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$27;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    return-object v0
.end method

.method private handleAutoOrientation(Landroid/view/View;)V
    .locals 3

    .line 3320
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    new-array v0, v2, [Ljava/lang/Object;

    const-string v1, "Dem rotation is: 0"

    .line 3335
    invoke-static {v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3336
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handlePortraitOrientation(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    new-array v0, v2, [Ljava/lang/Object;

    const-string v1, "Dem rotation is: 270"

    .line 3331
    invoke-static {v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3332
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleLandscapeOrientation(Landroid/view/View;)V

    goto :goto_0

    :cond_1
    new-array v0, v2, [Ljava/lang/Object;

    const-string v1, "Dem rotation is: 180"

    .line 3327
    invoke-static {v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3328
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleReversePortraitOrientation(Landroid/view/View;)V

    goto :goto_0

    :cond_2
    new-array v0, v2, [Ljava/lang/Object;

    const-string v1, "Dem rotation is: 90"

    .line 3323
    invoke-static {v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3324
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleReverseLandscapeOrientation(Landroid/view/View;)V

    :goto_0
    return-void
.end method

.method private handleDeliverable()V
    .locals 12

    return-void

    .line 434
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 435
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 436
    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    .line 438
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentTolinoEncrypted()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 439
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v1}, Lde/telekom/epub/utils/DecryptHelper;->handleTolinoEncryption(Lde/telekom/epub/business/beans/BeanDeliverable;)Lde/telekom/epub/reader/model/Crypto;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 441
    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Crypto;->getPw()[B

    move-result-object v2

    .line 442
    invoke-virtual {v1}, Lde/telekom/epub/reader/model/Crypto;->getIv()[B

    move-result-object v1

    move-object v11, v2

    move-object v2, v1

    move-object v1, v11

    goto :goto_0

    .line 444
    :cond_0
    invoke-static {}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->getInstance()Lde/telekom/epub/utils/QuicklyOpenedBookFaker;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->deactivate()V

    const/4 v0, 0x1

    .line 445
    invoke-static {p0, v0}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTelekomEncryptionDialog(Landroid/app/Activity;Z)Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    move-result-object v0

    .line 446
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void

    :cond_1
    move-object v2, v1

    .line 451
    :goto_0
    iget-object v3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanDeliverable;->isContentKoboEncrypted()Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    .line 452
    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Kobo encryption not implememted yet!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 456
    :cond_3
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 457
    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    move-object v2, v1

    .line 460
    :goto_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    const-string v4, "IsRenew"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_8

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    const-string v4, "IsReturn"

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_3

    .line 482
    :cond_4
    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "lcpl"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 483
    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getExpireDateAsLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 484
    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getStartDateAsLong(Ljava/lang/String;)J

    move-result-wide v3

    .line 485
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-wide/16 v7, -0x1

    cmp-long v9, v1, v5

    if-gez v9, :cond_5

    cmp-long v5, v1, v7

    if-eqz v5, :cond_5

    .line 486
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleLcpLicenseExpiredError()V

    return-void

    .line 488
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    cmp-long v5, v3, v1

    if-lez v5, :cond_6

    cmp-long v1, v3, v7

    if-eqz v1, :cond_6

    .line 489
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleLcpLicenseNotStartedError()V

    return-void

    .line 492
    :cond_6
    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->downloadLcpBook(Ljava/lang/String;)V

    goto :goto_2

    .line 494
    :cond_7
    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mBookPath:Ljava/lang/String;

    .line 495
    iget-object v3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lcpContentProtection:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    invoke-virtual {v3, v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->setBookPath(Ljava/lang/String;)V

    .line 496
    invoke-static {p0, v0, v1, v2}, Lde/telekom/epub/ui/activities/ReaderFastOpen;->openLocalAsync(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;[B[B)V

    :goto_2
    return-void

    :cond_8
    :goto_3
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 461
    new-instance v8, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$4;

    invoke-direct {v8, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$4;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    const/4 v9, 0x1

    const/4 v10, 0x1

    move-object v4, p0

    invoke-virtual/range {v4 .. v10}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tryConnectWifiAndCheckNetworkConnectionAsync(ZZZLde/telekom/epub/ui/activities/BaseActivity$OnNetworkConnectionCheckFinishListener;ZZ)V

    return-void
.end method

.method private handleDownloadedBook(Ljava/lang/String;)V
    .locals 5

    .line 673
    invoke-static {p1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->getExpireDateAsLong(Ljava/lang/String;)J

    move-result-wide v0

    .line 676
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deleteDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 679
    new-instance p1, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mBookPath:Ljava/lang/String;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {p1, v2, v3, v3, v4}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;-><init>(Ljava/lang/String;ZZLde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 682
    :try_start_0
    invoke-virtual {p1}, Lde/telekom/epub/business/commands/local/CommandAddEdataLocally;->executeCommand()Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 684
    sget-object v2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Adding of book from lcpl file failed"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 685
    invoke-virtual {p1}, Lde/telekom/epub/business/exceptions/BackendException;->printStackTrace()V

    .line 688
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setLoanExpirationDate(J)V

    .line 689
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {p1}, Lde/telekom/epub/business/service/HelperBeanToContentValues;->contentValuesFor(Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/content/ContentValues;

    move-result-object p1

    .line 690
    invoke-static {}, Lde/telekom/epub/persistence/db/DbHelper;->getInstance()Lde/telekom/epub/persistence/db/DbHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lde/telekom/epub/persistence/db/DbHelper;->writeDeliverable(Landroid/content/ContentValues;)J

    .line 692
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "path of new deliverable:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getLoanExpirationDate()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "wingAndyB"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private handleLandscapeOrientation(Landroid/view/View;)V
    .locals 11

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "readium2ss landscape"

    .line 3355
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3356
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->cachedLandscapeMergeBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->cachedLandscapeMergeBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 3358
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->cachedLandscapeMergeBitmap:Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 3366
    :cond_1
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->cachedLandscapeMergeBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 3367
    invoke-virtual {p1, v0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    const/16 v1, 0x552

    const-string v2, "o"

    const/16 v3, 0x34

    .line 3369
    invoke-static {v0, v2, v1, v3}, Lde/telekom/epub/persistence/BitmapManager;->drawWaterMark(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 3370
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->is2StepsSuspend()Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x52a

    .line 3371
    invoke-static {v0, v2, v1, v3}, Lde/telekom/epub/persistence/BitmapManager;->drawWaterMark(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 3374
    :cond_2
    new-instance v9, Landroid/graphics/Matrix;

    invoke-direct {v9}, Landroid/graphics/Matrix;-><init>()V

    const/high16 v0, 0x42b40000    # 90.0f

    .line 3375
    invoke-virtual {v9, v0}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 3376
    iget-object v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->cachedLandscapeMergeBitmap:Landroid/graphics/Bitmap;

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v7

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v8

    const/4 v10, 0x0

    invoke-static/range {v4 .. v10}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 3377
    invoke-static {p1}, Lde/telekom/epub/utils/ScreenHelper;->drawToFramebuffer(Landroid/graphics/Bitmap;)Z

    .line 3378
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    return-void

    :catch_0
    move-exception p1

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "outOfMemory on creating bitmap"

    .line 3361
    invoke-static {p1, v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private handleLcpLicenseExpiredError()V
    .locals 14

    const v0, 0x7f0e01e8

    .line 917
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f0e01e5

    .line 918
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v0, 0x7f0e01e7

    .line 920
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    const v0, 0x7f0e01e6

    .line 921
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$16;

    invoke-direct {v8, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$16;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    new-instance v9, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$17;

    invoke-direct {v9, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$17;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    const-string v4, ""

    const-string v5, ""

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v1, p0

    .line 915
    invoke-static/range {v1 .. v13}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 936
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private handleLcpLicenseNotStartedError()V
    .locals 11

    const v0, 0x7f0e01e1

    .line 901
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f0e01e0

    .line 902
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v0, 0x7f0e0180

    .line 904
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$15;

    invoke-direct {v7, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$15;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    const-string v4, ""

    const-string v5, ""

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v1, p0

    .line 899
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 911
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private handleLcpLoanTimeUpdate()V
    .locals 4

    .line 2845
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$28;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$28;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private handleLicenseStateUpdate(ZZ)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    return-void

    .line 515
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handledErrorDialogShown:Z

    if-eqz v0, :cond_1

    return-void

    :cond_1
    if-eqz p1, :cond_3

    .line 521
    invoke-static {}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->getInstance()Lde/telekom/epub/utils/QuicklyOpenedBookFaker;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->deactivate()V

    .line 522
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_2
    const-string p1, ""

    .line 523
    :goto_0
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lcpContentProtection:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$5;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$5;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-virtual {p2, p1, v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->onRenewLicense(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;)V

    goto :goto_1

    :cond_3
    if-eqz p2, :cond_4

    .line 540
    invoke-static {}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->getInstance()Lde/telekom/epub/utils/QuicklyOpenedBookFaker;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->deactivate()V

    .line 541
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lcpContentProtection:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getContentPath()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$6;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$6;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-virtual {p1, p2, v0}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->onReturnLicense(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;)V

    :cond_4
    :goto_1
    return-void
.end method

.method private handleLinkClicked(Ljava/lang/String;Ljava/lang/String;)Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;
    .locals 3

    .line 2306
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;->STAY:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    const/4 v1, 0x1

    if-eqz p2, :cond_1

    const-string v2, "undefined"

    .line 2307
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 2309
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->previousFirstVisibleCfi:Ljava/lang/String;

    invoke-static {p2, p1}, Lde/telekom/epub/dom/LocationFactory;->compareCFIs(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 2313
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->previousLastVisibleCfi:Ljava/lang/String;

    invoke-static {p2, v2}, Lde/telekom/epub/dom/LocationFactory;->compareCFIs(Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    const/4 v2, 0x2

    if-ne p2, v2, :cond_0

    .line 2318
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;->BACK:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    goto :goto_2

    :cond_0
    if-ne p1, v1, :cond_7

    .line 2320
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;->FORWARD:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    goto :goto_2

    :cond_1
    const-string p2, "/"

    .line 2323
    invoke-virtual {p1, p2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p2

    add-int/2addr p2, v1

    .line 2324
    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "#"

    .line 2326
    invoke-virtual {p1, p2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p2

    const/4 v0, 0x0

    const/4 v1, -0x1

    if-eq p2, v1, :cond_2

    .line 2329
    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 2334
    :cond_2
    :goto_0
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocList:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-ge v0, p2, :cond_4

    .line 2336
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocList:Ljava/util/List;

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/business/beans/BeanTocEntry;

    .line 2337
    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocUrl()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_3

    move v1, v0

    goto :goto_1

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2343
    :cond_4
    :goto_1
    iget p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->previousTocListIndex:I

    if-ne p1, v1, :cond_5

    .line 2344
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;->STAY:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    goto :goto_2

    :cond_5
    if-ge p1, v1, :cond_6

    .line 2346
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;->BACK:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    goto :goto_2

    .line 2348
    :cond_6
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;->FORWARD:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NavigationDirection;

    :cond_7
    :goto_2
    return-object v0
.end method

.method private handleOtherLcpErrors(Ljava/lang/String;)V
    .locals 1

    .line 877
    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$14;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$14;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleOtherLcpErrors(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method private handleOtherLcpErrors(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 11

    const v0, 0x7f0e01e3

    .line 889
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v0, 0x7f0e0180

    .line 892
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-string v4, ""

    const-string v5, ""

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v1, p0

    move-object v3, p1

    move-object v7, p2

    .line 887
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    const/4 p2, 0x0

    .line 894
    invoke-virtual {p1, p2}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 895
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private handlePortraitOrientation(Landroid/view/View;)V
    .locals 4

    .line 3342
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 3343
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 3344
    invoke-virtual {p1, v1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    const-string p1, "o"

    const/16 v2, 0x3d4

    const/16 v3, 0x34

    .line 3345
    invoke-static {v1, p1, v2, v3}, Lde/telekom/epub/persistence/BitmapManager;->drawWaterMark(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 3346
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->is2StepsSuspend()Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x3ac

    .line 3347
    invoke-static {v1, p1, v2, v3}, Lde/telekom/epub/persistence/BitmapManager;->drawWaterMark(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 3350
    :cond_0
    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->drawToFramebuffer(Landroid/graphics/Bitmap;)Z

    .line 3351
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    return-void
.end method

.method private handleReverseLandscapeOrientation(Landroid/view/View;)V
    .locals 11

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "readium2ss reversed-landscape"

    .line 3382
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3383
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->cachedLandscapeMergeBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->cachedLandscapeMergeBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 3385
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->cachedLandscapeMergeBitmap:Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    .line 3393
    :cond_1
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->cachedLandscapeMergeBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 3394
    invoke-virtual {p1, v0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    const/16 v1, 0x552

    const-string v2, "o"

    const/16 v3, 0x34

    .line 3396
    invoke-static {v0, v2, v1, v3}, Lde/telekom/epub/persistence/BitmapManager;->drawWaterMark(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 3397
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->is2StepsSuspend()Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x52a

    .line 3398
    invoke-static {v0, v2, v1, v3}, Lde/telekom/epub/persistence/BitmapManager;->drawWaterMark(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 3401
    :cond_2
    new-instance v9, Landroid/graphics/Matrix;

    invoke-direct {v9}, Landroid/graphics/Matrix;-><init>()V

    const/high16 v0, 0x43870000    # 270.0f

    .line 3402
    invoke-virtual {v9, v0}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 3403
    iget-object v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->cachedLandscapeMergeBitmap:Landroid/graphics/Bitmap;

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v7

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v8

    const/4 v10, 0x0

    invoke-static/range {v4 .. v10}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 3404
    invoke-static {p1}, Lde/telekom/epub/utils/ScreenHelper;->drawToFramebuffer(Landroid/graphics/Bitmap;)Z

    .line 3405
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    return-void

    :catch_0
    move-exception p1

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "outOfMemory on creating bitmap"

    .line 3388
    invoke-static {p1, v1, v0}, Ltimber/log/Timber;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private handleReversePortraitOrientation(Landroid/view/View;)V
    .locals 10

    .line 3409
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 3410
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 3411
    invoke-virtual {p1, v1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    const-string v2, "o"

    const/16 v3, 0x3d4

    const/16 v4, 0x34

    .line 3412
    invoke-static {v1, v2, v3, v4}, Lde/telekom/epub/persistence/BitmapManager;->drawWaterMark(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 3413
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->is2StepsSuspend()Z

    move-result v3

    if-eqz v3, :cond_0

    const/16 v3, 0x3ac

    .line 3414
    invoke-static {v1, v2, v3, v4}, Lde/telekom/epub/persistence/BitmapManager;->drawWaterMark(Landroid/graphics/Canvas;Ljava/lang/String;II)V

    .line 3417
    :cond_0
    new-instance v8, Landroid/graphics/Matrix;

    invoke-direct {v8}, Landroid/graphics/Matrix;-><init>()V

    const/high16 v1, 0x43340000    # 180.0f

    .line 3418
    invoke-virtual {v8, v1}, Landroid/graphics/Matrix;->postRotate(F)Z

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 3419
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v6

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v7

    const/4 v9, 0x0

    move-object v3, v0

    invoke-static/range {v3 .. v9}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 3420
    invoke-static {p1}, Lde/telekom/epub/utils/ScreenHelper;->drawToFramebuffer(Landroid/graphics/Bitmap;)Z

    .line 3421
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    return-void
.end method

.method private handleSuccessfulLicenseRenewing()V
    .locals 11

    const/4 v0, 0x1

    .line 564
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->needsLoanUpdate:Z

    const v0, 0x7f0e0353

    .line 565
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v0, 0x7f0e01af

    .line 566
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$7;

    invoke-direct {v7, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$7;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    const-string v2, ""

    const-string v4, ""

    const-string v5, ""

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v1, p0

    .line 565
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const/4 v1, 0x0

    .line 575
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setCancelable(Z)V

    .line 576
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->show()V

    return-void
.end method

.method private handleSuccessfulLicenseReturning()V
    .locals 11

    const v0, 0x7f0e0354

    .line 583
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v0, 0x7f0e01af

    .line 584
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$8;

    invoke-direct {v7, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$8;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    const-string v2, ""

    const-string v4, ""

    const-string v5, ""

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v1, p0

    .line 583
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;

    const/4 v1, 0x0

    .line 593
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->setCancelable(Z)V

    .line 594
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomAlertDialog;->show()V

    return-void
.end method

.method private hideContextMenu(Z)Z
    .locals 2

    .line 3060
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->hideContextMenu()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 3062
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    sget-object v1, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->DEFAULT_UI_MODE:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v1, v1, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-static {p1, v0, v1}, Lde/telekom/epub/utils/ScreenHelper;->refreshPartial(Landroid/view/View;ZI)V

    :cond_0
    return v0

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method private initContextMenuFunctionality()V
    .locals 8

    const v0, 0x7f08029f

    .line 2868
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/ContextMenu;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    .line 2869
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mPackage.getLanguage():"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;

    invoke-virtual {v2}, Lorg/readium/sdk/android/Package;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2870
    new-instance v0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contextMenu:Lde/telekom/epub/ui/views/ContextMenu;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;

    invoke-virtual {v1}, Lorg/readium/sdk/android/Package;->getLanguage()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iget-object v7, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->rootView:Landroid/view/View;

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/views/ContextMenu;Ljava/lang/String;Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/view/View;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    .line 2871
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    new-instance v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$29;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$29;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Lde/telekom/epub/ui/controller/EpubTouchSelectionController;Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;)V

    invoke-virtual {v0, p0, v1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->initContextMenu(Landroid/content/Context;Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;)V

    return-void
.end method

.method private initDogearView()V
    .locals 3

    .line 967
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->dogearView:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    const v0, 0x7f08028f

    .line 968
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->dogearView:Landroid/widget/ImageView;

    .line 969
    new-instance v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$18;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$18;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 976
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e0306

    const/4 v2, 0x0

    .line 977
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/utils/IconFontUtils;->createFontIconDrawableWithoutContext(Landroid/content/res/Resources;II)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->dogearHidden:Landroid/graphics/drawable/Drawable;

    const v1, 0x7f0e0307

    .line 978
    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/utils/IconFontUtils;->createFontIconDrawableWithoutContext(Landroid/content/res/Resources;II)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->dogearShown:Landroid/graphics/drawable/Drawable;

    .line 979
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->dogearHidden:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_0

    .line 980
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->dogearView:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 983
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-nez v0, :cond_1

    .line 984
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->dogearView:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method private initFontScaling()V
    .locals 3

    .line 424
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$FontScaleListener;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;)V

    invoke-direct {v0, p0, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mScaleDetector:Landroid/view/ScaleGestureDetector;

    const v0, 0x7f080514

    .line 425
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/FontScalingView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->fontScalingView:Lde/telekom/epub/ui/views/FontScalingView;

    const/16 v1, 0x8

    .line 426
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/FontScalingView;->setVisibility(I)V

    return-void
.end method

.method private initLcpService()V
    .locals 3

    return-void

    .line 384
    new-instance v0, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mBookPath:Ljava/lang/String;

    new-instance v2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$3;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$3;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-direct {v0, p0, p0, v1, v2}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;-><init>(Landroid/app/Activity;Landroid/content/Context;Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LcpDecryptionListener;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lcpContentProtection:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    return-void
.end method

.method private initLightGesture()V
    .locals 2

    const v0, 0x7f080513

    .line 338
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private initViewerSettings()V
    .locals 13

    .line 948
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontSizeCategory()Lde/telekom/epub/ui/types/FontSizeCategory;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/FontSizeCategory;->toPoints()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getConversionFactorRMSDKToReadium()F

    move-result v1

    mul-float v0, v0, v1

    float-to-int v0, v0

    .line 949
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontLineHeightMultiplier()Lde/telekom/epub/ui/types/LineHeightMultiplier;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/LineHeightMultiplier;->toValue()F

    move-result v1

    const/high16 v2, 0x41800000    # 16.0f

    const/4 v3, 0x0

    cmpl-float v3, v1, v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 953
    :cond_0
    sget-object v1, Lde/telekom/epub/ui/types/LineHeightMultiplier;->S:Lde/telekom/epub/ui/types/LineHeightMultiplier;

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/LineHeightMultiplier;->toValue()F

    move-result v1

    :goto_0
    mul-float v1, v1, v2

    move v7, v1

    .line 955
    sget-object v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "lineHeight="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 956
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFontType()Lde/telekom/epub/ui/types/FontType;

    move-result-object v1

    .line 957
    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v11

    .line 958
    new-instance v1, Lorg/readium/sdk/android/launcher/model/ViewerSettings;

    sget-object v3, Lorg/readium/sdk/android/launcher/model/ViewerSettings$SyntheticSpreadMode;->SINGLE:Lorg/readium/sdk/android/launcher/model/ViewerSettings$SyntheticSpreadMode;

    sget-object v4, Lorg/readium/sdk/android/launcher/model/ViewerSettings$ScrollMode;->AUTO:Lorg/readium/sdk/android/launcher/model/ViewerSettings$ScrollMode;

    int-to-float v5, v0

    const/16 v6, 0x14

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    .line 963
    invoke-virtual {v0}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getTextAlignType()Lde/telekom/epub/ui/types/TextAlignType;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/types/TextAlignType;->getType()Ljava/lang/String;

    move-result-object v12

    move-object v2, v1

    invoke-direct/range {v2 .. v12}, Lorg/readium/sdk/android/launcher/model/ViewerSettings;-><init>(Lorg/readium/sdk/android/launcher/model/ViewerSettings$SyntheticSpreadMode;Lorg/readium/sdk/android/launcher/model/ViewerSettings$ScrollMode;FIFIIILjava/lang/String;Ljava/lang/String;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mViewerSettings:Lorg/readium/sdk/android/launcher/model/ViewerSettings;

    return-void
.end method

.method private initWebView()V
    .locals 4

    return-void

    const v0, 0x7f080714

    .line 1454
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 1456
    new-instance v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebViewSelectionJSInterface;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebViewSelectionJSInterface;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->webViewSelectionJSInterface:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebViewSelectionJSInterface;

    .line 1459
    new-instance v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->webViewSelectionJSInterface:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebViewSelectionJSInterface;

    invoke-direct {v1, p0, p0, v3}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/content/Context;Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebViewSelectionJSInterface;)V

    iput-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    .line 1465
    sget-boolean v1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->setWebContentsDebuggingEnabled(Z)V

    .line 1467
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    const/4 v3, 0x1

    invoke-virtual {v1, v3, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 1471
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1472
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const/4 v1, -0x1

    .line 1473
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1474
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 1475
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->invalidate()V

    .line 1477
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 1478
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    new-instance v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubWebViewClient;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubWebViewClient;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 1479
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    new-instance v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubWebChromeClient;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubWebChromeClient;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 1480
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    new-instance v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    const-string v2, "LauncherUI"

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1481
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 1483
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    new-instance v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$25;
    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$25;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    # Preload the reader page while the native EPUB open runs in the background.
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;
    const-string v1, "http://127.0.0.1:8080/reader.html"
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->loadUrl(Ljava/lang/String;)V
    const/4 v0, 0x1
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebViewPreloaded:Z
    return-void
.end method

.method private makeViewScreenShot(Landroid/view/View;Ljava/lang/String;)V
    .locals 7

    .line 2949
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "storing screenshot started on view "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2950
    invoke-virtual {p1}, Landroid/view/View;->isDrawingCacheEnabled()Z

    move-result v0

    const/4 v1, 0x1

    .line 2951
    invoke-virtual {p1, v1}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    const/4 v1, -0x1

    .line 2952
    invoke-virtual {p1, v1}, Landroid/view/View;->setDrawingCacheBackgroundColor(I)V

    .line 2953
    invoke-virtual {p1}, Landroid/view/View;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 2956
    :try_start_0
    sget-object v3, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_0

    sget-object v3, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->canvas:Landroid/graphics/Canvas;

    if-nez v3, :cond_1

    .line 2957
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v3

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v4

    sget-object v5, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    sput-object v3, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    .line 2959
    new-instance v3, Landroid/graphics/Canvas;

    sget-object v4, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    invoke-direct {v3, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    sput-object v3, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->canvas:Landroid/graphics/Canvas;

    .line 2962
    :cond_1
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v4

    if-ne v3, v4, :cond_2

    const/4 v3, 0x0

    goto :goto_0

    :cond_2
    const/16 v3, -0x12

    .line 2963
    :goto_0
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    sget-object v5, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    if-ne v4, v5, :cond_3

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    sget-object v5, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    if-eq v4, v5, :cond_4

    .line 2965
    :cond_3
    sget-object v4, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "drawingCache.getWidth(): "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", drawingCache.getHeight(): "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2966
    sget-object v4, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "screenshot.getWidth(): "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v6, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", screenshot.getHeight(): "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v6, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2968
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    sget-object v6, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    sput-object v4, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    .line 2969
    new-instance v4, Landroid/graphics/Canvas;

    sget-object v5, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    invoke-direct {v4, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    sput-object v4, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->canvas:Landroid/graphics/Canvas;

    :cond_4
    if-eqz v3, :cond_5

    .line 2972
    sget-object v4, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->canvas:Landroid/graphics/Canvas;

    invoke-virtual {v4, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 2974
    :cond_5
    sget-object v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->canvas:Landroid/graphics/Canvas;

    const/4 v4, 0x0

    int-to-float v3, v3

    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v1, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 2975
    invoke-virtual {p1, v0}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    .line 2977
    sget-object p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->screenshot:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_6

    .line 2978
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$30;

    invoke-direct {v0, p0, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$30;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2984
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 2988
    sget-object p2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "failed storing screenshot: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    :goto_1
    return-void
.end method

.method private nextPageCore()V
    .locals 4

    .line 1680
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_PRELOADING_READIUM()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1681
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mState:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    sget-object v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->non:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    if-eq v0, v1, :cond_0

    .line 1682
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "readium2ss - have to wait because of preloading lock "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mState:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1685
    :cond_0
    invoke-static {}, Lde/telekom/epub/utils/reflection/ProxyPowerManagerFactory;->get()Lde/telekom/epub/utils/reflection/ProxyPowerManager;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/utils/reflection/ProxyPowerManager;->getQuickPostFBState()I

    move-result v0

    .line 1686
    sget-object v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "readium2ss quickPostFBState "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1689
    invoke-static {p0}, Lde/telekom/epub/utils/ScreenHelper;->enable2Stepssuspend(Landroid/content/Context;)V

    .line 1691
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->entryPreloading()Z

    if-gez v0, :cond_2

    .line 1693
    sget-object v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->GLR16_PARTIAL:Lde/telekom/epub/utils/ScreenHelper$RefreshMode;

    iget v0, v0, Lde/telekom/epub/utils/ScreenHelper$RefreshMode;->intValue:I

    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->postFB(I)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 1696
    :cond_1
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "readium2ss postFB failed - no available preloading buffer"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1697
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    goto :goto_1

    .line 1694
    :cond_2
    :goto_0
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "readium2ss postFB successfully "

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1699
    :goto_1
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->pre:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mState:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    .line 1700
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;->right:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mDirection:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    .line 1703
    :cond_3
    iget v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->refreshCounter:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->refreshCounter:I

    iget v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->refreshRate:I

    if-lt v0, v1, :cond_4

    const/4 v0, 0x0

    .line 1704
    iput v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->refreshCounter:I

    .line 1709
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mReadiumJSApi:Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    invoke-virtual {v0}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->openPageRight()V

    return-void
.end method

.method private openBook([B[B)Z
    .locals 6

    const/4 v0, 0x0
    return v0

    invoke-static {p0}, Lorg/readium/sdk/android/EPub3;->setSdkErrorHandler(Lorg/readium/sdk/android/SdkErrorHandler;)V

    .line 709
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ReadiumViewerActivity -> openBook(): "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mBookPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "wingwing"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 710
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderFastOpen;->takeContainer(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Lorg/readium/sdk/android/Container;

    move-result-object v0

    if-eqz v0, :fast_native_open

    move-object p1, v0

    goto :fast_container_ready

    :fast_native_open
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mBookPath:Ljava/lang/String;

    invoke-static {v0, p1, p2}, Lorg/readium/sdk/android/EPub3;->openBook(Ljava/lang/String;[B[B)Lorg/readium/sdk/android/Container;

    move-result-object p1

    :fast_container_ready
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mContainer:Lorg/readium/sdk/android/Container;

    const/4 p2, 0x0

    if-nez p1, :cond_0

    .line 712
    sget-object p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    const-string v0, "mContainer == null -> finish()"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return p2

    .line 717
    :cond_0
    invoke-virtual {p1}, Lorg/readium/sdk/android/Container;->getDefaultPackage()Lorg/readium/sdk/android/Package;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;

    const-string v0, "http://127.0.0.1:8080/"

    const/4 v1, 0x0

    .line 720
    invoke-virtual {p1, v0, v1}, Lorg/readium/sdk/android/Package;->setRootUrls(Ljava/lang/String;Ljava/lang/String;)V

    .line 722
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz p1, :cond_3

    .line 723
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getBookmarkPosition()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 725
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;

    invoke-static {v0, p1}, Lde/telekom/epub/dom/LocationFactory;->isRMSDKPosition(Lorg/readium/sdk/android/Package;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 726
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;

    invoke-static {v0, p1, v1}, Lde/telekom/epub/dom/LocationFactory;->convertRMSDKToCfi(Lorg/readium/sdk/android/Package;Ljava/lang/String;Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 728
    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->toBookmarkString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    move-object v1, p1

    :cond_2
    :goto_0
    if-eqz v1, :cond_3

    .line 735
    :try_start_0
    invoke-static {v1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->fromJSON(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mOpenPageRequestData:Lorg/readium/sdk/android/launcher/model/OpenPageRequest;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 737
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Constants.OPEN_PAGE_REQUEST_DATA should be a valid JSON object: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 743
    :cond_3
    :goto_1
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->initViewerSettings()V

    .line 744
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefHomeButtonSettingReader()I

    move-result p1

    iput p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->homeButtonSettingReader:I

    .line 746
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mServer:Lorg/readium/sdk/android/launcher/util/EpubServer;

    if-eqz p1, :cond_4

    .line 747
    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/util/EpubServer;->stop()V

    .line 750
    :cond_4
    new-instance p1, Lorg/readium/sdk/android/launcher/util/EpubServer;

    const/16 v2, 0x1f90

    iget-object v3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;

    iget-boolean v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->quiet:Z

    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getDataPreProcessor()Lorg/readium/sdk/android/launcher/util/EpubServer$DataPreProcessor;

    move-result-object v5

    const-string v1, "127.0.0.1"

    move-object v0, p1

    invoke-direct/range {v0 .. v5}, Lorg/readium/sdk/android/launcher/util/EpubServer;-><init>(Ljava/lang/String;ILorg/readium/sdk/android/Package;ZLorg/readium/sdk/android/launcher/util/EpubServer$DataPreProcessor;)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mServer:Lorg/readium/sdk/android/launcher/util/EpubServer;

    .line 751
    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/util/EpubServer;->startServer()V

    .line 753
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_8

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    if-nez p1, :cond_5

    goto :goto_2

    :cond_5
    const-string p2, "http://127.0.0.1:8080/reader.html"

    .line 756
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebViewPreloaded:Z
    if-nez v0, :preloaded
    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->loadUrl(Ljava/lang/String;)V
    :preloaded
    const/4 v0, 0x0
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebViewPreloaded:Z

    .line 758
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->setWebViewFrameSize()V

    .line 760
    sget-object p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    const-string p2, "onReaderInitialized"

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 761
    sget-object p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "openPageRequestData: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mOpenPageRequestData:Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 763
    new-instance p1, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    new-instance p2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$10;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$10;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-direct {p1, p2}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;-><init>(Lorg/readium/sdk/android/launcher/model/ReadiumJSApi$JSLoader;)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mReadiumJSApi:Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    .line 777
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mReaderReady:Z

    if-eqz p1, :open_book_done

    const/4 p1, 0x0

    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mReaderReady:Z

    new-instance p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$11;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$11;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :open_book_done

    .line 785
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->pageChangeListener:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    if-nez p1, :cond_6

    .line 786
    new-instance p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->pageChangeListener:Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    .line 788
    :cond_6
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->pageNumberView:Lde/telekom/epub/ui/views/TelekomTextView;

    if-nez p1, :cond_7

    const p1, 0x7f080472

    .line 789
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->pageNumberView:Lde/telekom/epub/ui/views/TelekomTextView;

    .line 791
    :cond_7
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->initDogearView()V

    .line 793
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->makeMenuInvisible()V

    const/4 p1, 0x1

    return p1

    :cond_8
    :goto_2
    return p2
.end method

.method private openPageRequest(Ljava/lang/Runnable;)V
    .locals 0

    .line 1257
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->navigateToLocationRunnable:Ljava/lang/Runnable;

    .line 1258
    new-instance p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$22;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$22;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private previousPageCore()V
    .locals 2

    .line 1650
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_PRELOADING_READIUM()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1651
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    .line 1652
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;->left:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mDirection:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    .line 1654
    invoke-static {p0}, Lde/telekom/epub/utils/ScreenHelper;->enable2Stepssuspend(Landroid/content/Context;)V

    .line 1655
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mState:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    sget-object v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->non:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    if-eq v0, v1, :cond_0

    .line 1656
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "readium2ss - release preloading lock"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1657
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->non:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mState:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    .line 1661
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->refreshCounter:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->refreshCounter:I

    iget v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->refreshRate:I

    if-lt v0, v1, :cond_1

    const/4 v0, 0x0

    .line 1662
    iput v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->refreshCounter:I

    .line 1667
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mReadiumJSApi:Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    invoke-virtual {v0}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->openPageLeft()V

    return-void
.end method

.method private removeHighlights()V
    .locals 3

    .line 1405
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_0

    .line 1406
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->getCommentsByDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/util/List;

    move-result-object v0

    .line 1407
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanComment;

    .line 1408
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanComment;->getPrimaryKey()J

    move-result-wide v1

    long-to-int v2, v1

    const/4 v1, 0x0

    invoke-virtual {p0, v2, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->removeHighlight(IZ)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private setWebViewFrameSize()V
    .locals 2

    .line 940
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 941
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    invoke-virtual {v1}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getFrameSizeType()Lde/telekom/epub/ui/types/FrameSizeType;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/types/FrameSizeType;->toPixel()I

    move-result v1

    .line 942
    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 943
    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 944
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private setWebViewOnTouchListener()V
    .locals 2

    .line 1495
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    new-instance v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$26;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private showReadiumErrorDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 11

    const-string v0, ""

    if-eqz p1, :cond_0

    move-object v2, p1

    goto :goto_0

    :cond_0
    move-object v2, v0

    :goto_0
    if-eqz p2, :cond_1

    move-object v3, p2

    goto :goto_1

    :cond_1
    move-object v3, v0

    :goto_1
    if-eqz p3, :cond_2

    move-object v4, p3

    goto :goto_2

    :cond_2
    move-object v4, v0

    :goto_2
    if-eqz p4, :cond_3

    goto :goto_3

    :cond_3
    const p1, 0x7f0e01af

    .line 827
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object p4

    :goto_3
    move-object v6, p4

    new-instance v7, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$12;

    invoke-direct {v7, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$12;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-string v5, ""

    move-object v1, p0

    .line 822
    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    const/4 p2, 0x0

    .line 837
    invoke-virtual {p1, p2}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 838
    invoke-static {}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->getInstance()Lde/telekom/epub/utils/QuicklyOpenedBookFaker;

    move-result-object p2

    invoke-virtual {p2}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->deactivate()V

    .line 839
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private updateHighlight(Lde/telekom/epub/business/beans/BeanComment;Z)V
    .locals 4

    const/4 v0, 0x1

    .line 1020
    invoke-virtual {p1, v0}, Lde/telekom/epub/business/beans/BeanComment;->setDirty(Z)V

    .line 1021
    invoke-virtual {p1, p2}, Lde/telekom/epub/business/beans/BeanComment;->setDeleted(Z)V

    .line 1022
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Lde/telekom/epub/business/http/LastModifiedTimestampManager;->getDeltaTime()J

    move-result-wide v2

    add-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/business/beans/BeanComment;->setLastEdited(J)V

    .line 1024
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanComment;->isDeleted()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanComment;->getRevision()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_0

    .line 1025
    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->deleteCommentFromDb(Lde/telekom/epub/business/beans/BeanComment;)V

    goto :goto_0

    .line 1027
    :cond_0
    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->updateComment(Lde/telekom/epub/business/beans/BeanComment;)I

    :goto_0
    return-void
.end method

.method private updateSettings(Lorg/readium/sdk/android/launcher/model/ViewerSettings;)V
    .locals 1

    .line 1718
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mViewerSettings:Lorg/readium/sdk/android/launcher/model/ViewerSettings;

    .line 1719
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mReadiumJSApi:Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    invoke-virtual {v0, p1}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->updateSettings(Lorg/readium/sdk/android/launcher/model/ViewerSettings;)V

    return-void
.end method


# virtual methods
.method public addSelection(Landroid/util/Pair;)I
    .locals 2

    .line 1152
    :try_start_0
    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1153
    invoke-static {p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->fromJSON(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    move-result-object p1

    .line 1154
    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$20;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$20;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Lorg/readium/sdk/android/launcher/model/OpenPageRequest;)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const/16 p1, 0x539

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1163
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Unable to add selection."

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, -0x1

    :goto_0
    return p1
.end method

.method protected checkForDogEarsOnPages(D)V
    .locals 0

    return-void
.end method

.method protected closeDocument()V
    .locals 0

    return-void
.end method

.method public disableMultiTouchMode()V
    .locals 4

    .line 1591
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->inMultiTouchMode:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 1592
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->disableNotStarted:Z

    .line 1593
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->leavePinchZoomModeHandler:Landroid/os/Handler;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->leavePinchZoomModeTask:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$LeavePinchZoomModeTask;

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public enableMultiTouchMode()V
    .locals 3

    .line 1577
    new-instance v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$LeavePinchZoomModeTask;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$LeavePinchZoomModeTask;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Lde/telekom/epub/ui/activities/ReadiumViewerActivity$1;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->leavePinchZoomModeTask:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$LeavePinchZoomModeTask;

    .line 1578
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->leavePinchZoomModeHandler:Landroid/os/Handler;

    .line 1579
    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->inMultiTouchMode:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 1580
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->leavePinchZoomModeTask:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$LeavePinchZoomModeTask;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1581
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->disableNotStarted:Z

    goto :goto_0

    .line 1583
    :cond_0
    invoke-static {p0}, Lde/telekom/epub/utils/ScreenHelper;->stopSuspendLeavePreloading(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    .line 1584
    invoke-static {v2}, Lde/telekom/epub/utils/ScreenHelper;->setEpubDialogOpened(Z)V

    .line 1585
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->inMultiTouchMode:Z

    :goto_0
    return-void
.end method

.method public finish()V
    .locals 2

    .line 1065
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "converting finish() into moveTaskToBack() to improve startup time"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1068
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mContainer:Lorg/readium/sdk/android/Container;

    if-eqz v0, :cond_0

    const-string v0, "wingAndy"

    const-string v1, "container is != null"

    .line 1069
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1070
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mContainer:Lorg/readium/sdk/android/Container;

    invoke-static {v0}, Lorg/readium/sdk/android/EPub3;->closeBook(Lorg/readium/sdk/android/Container;)V

    .line 1073
    :cond_0
    invoke-static {p0}, Lde/telekom/epub/utils/UtilsCorruptContent;->clearAsync(Landroid/content/Context;)V

    .line 1075
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finish()V

    return-void
.end method

.method protected finishReader(Z)V
    .locals 2

    .line 3023
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "finishReader"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3024
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contentListArea:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->isShown()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3025
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->hideContentList()V

    .line 3027
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_1

    .line 3028
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contentArea:Landroid/view/View;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v1}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->createBookIdentifier(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->makeViewScreenShot(Landroid/view/View;Ljava/lang/String;)V

    .line 3030
    :cond_1
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finishReader(Z)V

    return-void
.end method

.method public getControllerSearch()Lde/telekom/epub/search/ControllerSearch;
    .locals 1

    .line 3316
    new-instance v0, Lde/telekom/epub/search/ControllerSearch;

    invoke-direct {v0, p0}, Lde/telekom/epub/search/ControllerSearch;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    return-object v0
.end method

.method public getCurrentChapterCfi()V
    .locals 6

    .line 2191
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2193
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentSpineIdref:Ljava/lang/String;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 2195
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocIndexToCfi:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 2197
    :goto_0
    iget-object v3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 2198
    iget-object v3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocList:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/business/beans/BeanTocEntry;

    invoke-virtual {v3}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocUrl()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentSpineHref:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2200
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2205
    :cond_1
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 2210
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocList:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/business/beans/BeanTocEntry;

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocUrl()Ljava/lang/String;

    move-result-object v2

    const-string v3, "#"

    .line 2211
    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 2212
    array-length v3, v2

    const/4 v4, 0x1

    if-le v3, v4, :cond_2

    .line 2213
    aget-object v2, v2, v4

    .line 2216
    iget-object v3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mReadiumJSApi:Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentSpineIdref:Ljava/lang/String;

    invoke-virtual {v3, v4, v5, v2}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->getCfiForChapter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method public getCurrentChapterTitle()Ljava/lang/String;
    .locals 10

    .line 2233
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocIndexToCfi:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 2236
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const-string v4, ""

    if-eqz v1, :cond_4

    .line 2237
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 2238
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 2241
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lastVisibleCfi:Ljava/lang/String;

    invoke-static {v6, v7}, Lde/telekom/epub/dom/LocationFactory;->isSecondCfiBigger(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 2243
    iget-object v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;

    iget-object v6, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentSpineIdref:Ljava/lang/String;

    invoke-virtual {v4, v6}, Lorg/readium/sdk/android/Package;->getSpineItem(Ljava/lang/String;)Lorg/readium/sdk/android/SpineItem;

    move-result-object v4

    .line 2244
    invoke-virtual {v4}, Lorg/readium/sdk/android/SpineItem;->getTitle()Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v6, v5, -0x1

    .line 2245
    iput v6, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentChapterTocListIndex:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    goto :goto_0

    :cond_0
    const/4 v6, 0x1

    :cond_1
    const/4 v7, 0x1

    .line 2251
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2

    if-eqz v6, :cond_2

    .line 2252
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 2253
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 2255
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    iget-object v9, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lastVisibleCfi:Ljava/lang/String;

    invoke-static {v8, v9}, Lde/telekom/epub/dom/LocationFactory;->isSecondCfiBigger(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_1

    .line 2258
    iget-object v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocList:Ljava/util/List;

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/business/beans/BeanTocEntry;

    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocText()Ljava/lang/String;

    move-result-object v4

    .line 2259
    iput v5, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentChapterTocListIndex:I

    const/4 v6, 0x0

    goto :goto_0

    :cond_2
    if-eqz v6, :cond_3

    if-eqz v7, :cond_3

    .line 2267
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocList:Ljava/util/List;

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanTocEntry;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocText()Ljava/lang/String;

    move-result-object v4

    .line 2268
    iput v5, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentChapterTocListIndex:I

    const/4 v2, 0x0

    goto :goto_1

    :cond_3
    move v2, v6

    :cond_4
    :goto_1
    const/4 v0, -0x1

    if-eqz v2, :cond_6

    .line 2275
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentSpineIdref:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/readium/sdk/android/Package;->getSpineItem(Ljava/lang/String;)Lorg/readium/sdk/android/SpineItem;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 2277
    invoke-virtual {v1}, Lorg/readium/sdk/android/SpineItem;->getTitle()Ljava/lang/String;

    move-result-object v4

    .line 2278
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    .line 2279
    iput v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentChapterTocListIndex:I

    const/4 v2, 0x0

    .line 2280
    :goto_2
    iget-object v5, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocList:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v2, v5, :cond_6

    .line 2281
    iget-object v5, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocList:Ljava/util/List;

    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lde/telekom/epub/business/beans/BeanTocEntry;

    invoke-virtual {v5}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocUrl()Ljava/lang/String;

    move-result-object v5

    const-string v6, "%20"

    const-string v7, " "

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1}, Lorg/readium/sdk/android/SpineItem;->getHref()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 2282
    iput v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentChapterTocListIndex:I

    goto :goto_3

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 2290
    :cond_6
    :goto_3
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8

    iget v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentChapterTocListIndex:I

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_8

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    .line 2291
    iget v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentChapterTocListIndex:I

    if-ne v1, v0, :cond_7

    .line 2292
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocList:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanTocEntry;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocText()Ljava/lang/String;

    move-result-object v4

    goto :goto_4

    .line 2294
    :cond_7
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocList:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanTocEntry;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocText()Ljava/lang/String;

    move-result-object v4

    :cond_8
    :goto_4
    return-object v4
.end method

.method public getCurrentChapterTocListIndex()I
    .locals 1

    .line 1723
    iget v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentChapterTocListIndex:I

    return v0
.end method

.method public getCurrentPageNumber()I
    .locals 1

    .line 1205
    iget v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentReferenceablePage:I

    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public getCurrentSpineIdref()Ljava/lang/String;
    .locals 1

    .line 2183
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentSpineIdref:Ljava/lang/String;

    return-object v0
.end method

.method public getFirstVisibleCfi()Ljava/lang/String;
    .locals 1

    .line 2179
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->firstVisibleCfi:Ljava/lang/String;

    return-object v0
.end method

.method public getNextChapter()I
    .locals 2

    .line 1732
    iget v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentChapterTocListIndex:I

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-eq v0, v1, :cond_0

    .line 1733
    iget v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentChapterTocListIndex:I

    add-int/lit8 v0, v0, 0x1

    return v0

    .line 1735
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentChapterTocListIndex:I

    return v0
.end method

.method public getPackage()Lorg/readium/sdk/android/Package;
    .locals 1

    .line 3071
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;

    return-object v0
.end method

.method public getPageCount()D
    .locals 2

    .line 1210
    iget v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->pageCount:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;

    if-eqz v0, :cond_0

    .line 1211
    invoke-virtual {v0}, Lorg/readium/sdk/android/Package;->getPageCount()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->pageCount:I

    .line 1213
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->pageCount:I

    int-to-double v0, v0

    return-wide v0
.end method

.method public getPreviousChapter()I
    .locals 4

    .line 1744
    iget v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentChapterTocListIndex:I

    if-lez v0, :cond_1

    .line 1745
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanTocEntry;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocUrl()Ljava/lang/String;

    move-result-object v0

    .line 1746
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocList:Ljava/util/List;

    iget v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentChapterTocListIndex:I

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanTocEntry;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanTocEntry;->getTocUrl()Ljava/lang/String;

    move-result-object v1

    .line 1747
    iget v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentPageOfSpineItem:I

    if-ne v2, v3, :cond_0

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1751
    iget v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentChapterTocListIndex:I

    add-int/lit8 v0, v0, -0x2

    return v0

    .line 1753
    :cond_0
    iget v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentChapterTocListIndex:I

    sub-int/2addr v0, v3

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method protected getReaderType()I
    .locals 1

    .line 1218
    sget v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->READER_TYPE_EPUB:I

    return v0
.end method

.method public getReadiumJSApi()Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;
    .locals 1

    .line 2925
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mReadiumJSApi:Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    return-object v0
.end method

.method public getRemainingPages()I
    .locals 1

    .line 1760
    iget v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->remainingPages:I

    return v0
.end method

.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f080513

    return v0
.end method

.method public getSelectedText()V
    .locals 3

    .line 3280
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    const-string v1, "javascript:(function getSelectedText() {ReadiumWebViewSelectionJSInterface.getText(window.document.getElementById(\"epubContentIframe\").contentDocument.getSelection().toString());})()"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method public getSizeOfTocList()I
    .locals 1

    .line 1771
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 1772
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getTocList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanTocEntry;",
            ">;"
        }
    .end annotation

    .line 1764
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocList:Ljava/util/List;

    if-nez v0, :cond_0

    .line 1765
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->createTocEntries()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocList:Ljava/util/List;

    .line 1767
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->tocList:Ljava/util/List;

    return-object v0
.end method

.method public handleSdkError(Ljava/lang/String;Z)Z
    .locals 4

    const/4 v0, 0x1

    .line 845
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handledErrorDialogShown:Z

    .line 846
    sget-object v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Closing viewer caused by: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " isEpubServerError:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 848
    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lcplRequest:Lcom/koushikdutta/async/future/Future;

    if-eqz p2, :cond_0

    .line 849
    invoke-interface {p2, v0}, Lcom/koushikdutta/async/future/Future;->cancel(Z)Z

    .line 852
    :cond_0
    new-instance p2, Lde/telekom/epub/lcp/LcpErrorHandler;

    new-instance v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$13;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$13;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-direct {p2, p0, v1}, Lde/telekom/epub/lcp/LcpErrorHandler;-><init>(Landroid/content/Context;Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;)V

    const-string v1, "ErrorOpeningLicenseExpired"

    .line 864
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 865
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p2, p1}, Lde/telekom/epub/lcp/LcpErrorHandler;->handleExpiredError(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    goto :goto_0

    :cond_1
    const-string v1, "ErrorOpeningContentProviderCertificateRevoked"

    .line 866
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 867
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mBookPath:Ljava/lang/String;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleDownloadedBook(Ljava/lang/String;)V

    .line 868
    sget-object p1, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;->RevokedProvider:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p2, v1, p1, v2}, Lde/telekom/epub/lcp/LcpErrorHandler;->tryHandleError(Ljava/lang/String;Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStatus;Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    goto :goto_0

    .line 870
    :cond_2
    invoke-virtual {p2, p1}, Lde/telekom/epub/lcp/LcpErrorHandler;->tryHandleError(Ljava/lang/String;)Z

    :goto_0
    return v0
.end method

.method public isAHandledLcpErrorCode(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "ErrorOpeningNoRootCertificate"

    .line 801
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ErrorOpeningLicenseNotValid"

    .line 802
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ErrorOpeningLicenseSignatureNotValid"

    .line 803
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ErrorOpeningRootCertificateNotValid"

    .line 804
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ErrorOpeningContentProviderCertificateNotValid"

    .line 805
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ErrorOpeningContentProviderCertificateRevoked"

    .line 806
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ErrorOpeningContentProviderCertificateExpired"

    .line 807
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ZIP Path not recognised: \'META-INF/container.xml\'"

    .line 808
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method public isAfterLastPage()Z
    .locals 3

    .line 1437
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentSpineIdref:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1439
    iget v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentPageOfSpineItem:I

    iget v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentSpineItemPageCount:I

    if-ne v0, v1, :cond_0

    .line 1441
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;

    invoke-virtual {v0}, Lorg/readium/sdk/android/Package;->getSpineItems()Ljava/util/List;

    move-result-object v0

    .line 1442
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .line 1443
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/readium/sdk/android/SpineItem;

    if-eqz v0, :cond_0

    .line 1444
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentSpineIdref:Ljava/lang/String;

    invoke-virtual {v0}, Lorg/readium/sdk/android/SpineItem;->getIdRef()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v2

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected isOnDocumentEndPosition()Z
    .locals 6

    .line 1337
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getPageCount()D

    move-result-wide v0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    cmpg-double v5, v0, v3

    if-gez v5, :cond_0

    return v2

    .line 1339
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getCurrentPageNumber()I

    move-result v0

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getPageCount()D

    move-result-wide v3

    double-to-int v1, v3

    add-int/lit8 v1, v1, -0x4

    if-lt v0, v1, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    return v2
.end method

.method protected isTapEnabled()Z
    .locals 4

    .line 3036
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 3037
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->isInDictionaryMode()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->isContextMenuVisible()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    .line 3038
    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->isLanguageSelectionDialogShown()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 3040
    :goto_0
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isTapEnabled()Z

    move-result v3

    if-eqz v3, :cond_1

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    return v1
.end method

.method public navigateToLocation(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 1223
    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->navigateToLocation(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method public navigateToLocation(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 4

    .line 1236
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;

    invoke-static {v0, p1}, Lde/telekom/epub/dom/LocationFactory;->isRMSDKPosition(Lorg/readium/sdk/android/Package;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1237
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lde/telekom/epub/dom/LocationFactory;->convertRMSDKToCfi(Lorg/readium/sdk/android/Package;Ljava/lang/String;Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    move-result-object p1

    .line 1238
    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->toBookmarkString()Ljava/lang/String;

    move-result-object p1

    .line 1243
    :cond_0
    :try_start_0
    invoke-static {p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->fromJSON(Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mOpenPageRequestData:Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    .line 1244
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->openPageRequest(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1249
    sget-object v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unable to decode OpenPageRequest: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " Falling back to TOC implementation."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1251
    new-instance v0, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    invoke-direct {v0}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;-><init>()V

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;

    invoke-virtual {v1}, Lorg/readium/sdk/android/Package;->getTableOfContents()Lorg/readium/sdk/android/components/navigation/NavigationTable;

    move-result-object v1

    invoke-virtual {v1}, Lorg/readium/sdk/android/components/navigation/NavigationTable;->getSourceHref()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->fromContentUrl(Ljava/lang/String;Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->build()Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mOpenPageRequestData:Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    .line 1252
    invoke-direct {p0, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->openPageRequest(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method

.method public navigateToLocation(Ljava/lang/String;Z)V
    .locals 0

    const/4 p2, 0x0

    .line 1228
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->navigateToLocation(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method public navigateToPage(D)V
    .locals 4

    .line 1270
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;

    invoke-virtual {v0}, Lorg/readium/sdk/android/Package;->getSpineItems()Ljava/util/List;

    move-result-object v0

    .line 1271
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 1272
    invoke-static {p1, p2}, Ljava/lang/Math;->floor(D)D

    move-result-wide p1

    double-to-int p1, p1

    .line 1273
    invoke-virtual {p0, v0, v1, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->searchSpineItem(Ljava/util/List;II)I

    move-result p2

    const/4 v1, -0x1

    if-eq p2, v1, :cond_0

    .line 1276
    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/readium/sdk/android/SpineItem;

    .line 1278
    invoke-virtual {p2}, Lorg/readium/sdk/android/SpineItem;->getStartPage()I

    move-result v0

    sub-int/2addr p1, v0

    int-to-double v0, p1

    invoke-virtual {p2}, Lorg/readium/sdk/android/SpineItem;->getEndPage()I

    move-result p1

    invoke-virtual {p2}, Lorg/readium/sdk/android/SpineItem;->getStartPage()I

    move-result v2

    sub-int/2addr p1, v2

    add-int/lit8 p1, p1, 0x1

    int-to-double v2, p1

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v0, v2

    .line 1280
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mReadiumJSApi:Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    invoke-virtual {p2}, Lorg/readium/sdk/android/SpineItem;->getIdRef()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v0, v1}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->openSpineItemWithPageQuotient(Ljava/lang/String;D)V

    :cond_0
    return-void
.end method

.method public navigateToPage(DZ)V
    .locals 0

    return-void
.end method

.method protected nextPage()V
    .locals 1

    .line 1672
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->leftHandModeActivated:Z

    if-eqz v0, :cond_0

    .line 1673
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->previousPageCore()V

    return-void

    .line 1676
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->nextPageCore()V

    return-void
.end method

.method public onActionModeFinished(Landroid/view/ActionMode;)V
    .locals 1

    .line 329
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 330
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isInSelectionMode:Z

    .line 331
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->hideContextMenu()Z

    .line 333
    :cond_0
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onActionModeFinished(Landroid/view/ActionMode;)V

    return-void
.end method

.method public onActionModeStarted(Landroid/view/ActionMode;)V
    .locals 8

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "onActionModeStarted()"

    .line 310
    invoke-static {v2, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 311
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 314
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mActionMode:Landroid/view/ActionMode;

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 315
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mActionMode:Landroid/view/ActionMode;

    .line 316
    invoke-virtual {p1}, Landroid/view/ActionMode;->getMenu()Landroid/view/Menu;

    move-result-object v1

    .line 317
    invoke-interface {v1}, Landroid/view/Menu;->clear()V

    .line 319
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    .line 320
    iput-boolean v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isInSelectionMode:Z

    .line 321
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contextMenuHandler:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lastTouchEventCoordinates:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->x:I

    iget-object v4, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lastTouchEventCoordinates:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->y:I

    new-instance v5, Landroid/graphics/Rect;

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v6

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v7

    invoke-direct {v5, v0, v0, v6, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v2, v3, v4, v5, v1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->showContextMenu(IILandroid/graphics/Rect;Z)Z

    invoke-static {p0, v3, v4}, Lde/telekom/epub/ui/activities/ReaderChrome;->onSelectionStarted(Landroid/app/Activity;II)V

    .line 324
    :cond_1
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onActionModeStarted(Landroid/view/ActionMode;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 1081
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 1083
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 1084
    invoke-static {p1}, Lde/telekom/epub/utils/ScreenHelper;->setEpubDialogOpened(Z)V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    const v0, 0x7f0b010b

    .line 295
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->setContentView(I)V

    .line 296
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f080532

    .line 300
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->contentArea:Landroid/view/View;

    .line 301
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->initFontScaling()V

    .line 302
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->initLightGesture()V

    .line 303
    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->setup(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    .line 304
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    sget-object v0, Lde/telekom/epub/application/Globals$ReaderEngines;->READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget v0, v0, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    invoke-virtual {p1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setLastUsedRenderingEngine(I)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 1033
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mServer:Lorg/readium/sdk/android/launcher/util/EpubServer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lorg/readium/sdk/android/launcher/util/EpubServer;->stop()V

    :cond_0
    const/4 v0, 0x0

    .line 1034
    invoke-static {v0}, Lorg/readium/sdk/android/EPub3;->setSdkErrorHandler(Lorg/readium/sdk/android/SdkErrorHandler;)V

    .line 1035
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lcpContentProtection:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    if-eqz v1, :fast_after_lcp_destroy

    invoke-virtual {v1}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->onDestroy()V

    :fast_after_lcp_destroy
    .line 1036
    iput-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->lcpContentProtection:Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;

    .line 1037
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->destroyWebView()V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderChrome;->onDestroy(Landroid/app/Activity;)V

    .line 1038
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onDestroy()V

    return-void
.end method

.method public onFontChanged(Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;Z)V
    .locals 0

    .line 1385
    invoke-super {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onFontChanged(Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;Z)V

    .line 1387
    new-instance p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$24;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$24;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onFontSizeChanged(Lde/telekom/epub/ui/types/FontSizeCategory;)V
    .locals 2

    .line 1399
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onFontSizeChanged(Lde/telekom/epub/ui/types/FontSizeCategory;)V

    .line 1400
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentFontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->onFontChanged(Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;Z)V

    return-void
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 3050
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isHomeButtonDisabled()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->hideContextMenu(Z)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    .line 3053
    :cond_0
    invoke-super {p0, p1, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onPageSelectedFromSeekbar(D)V
    .locals 0

    .line 1380
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->navigateToPage(D)V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 1090
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 1091
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onPause()V

    .line 1092
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mContainer:Lorg/readium/sdk/android/Container;

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 1093
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->closingDueToLCPCareError:Z

    .line 1095
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_PRELOADING_READIUM()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1096
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    if-eqz v0, :cond_2

    .line 1097
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    .line 1098
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mState:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    sget-object v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->non:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    if-eq v0, v1, :cond_1

    .line 1099
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "readium2ss - release preloading lock"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1100
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->non:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mState:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    .line 1102
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->recycleCachedMergedBitmap()V

    .line 1105
    :cond_2
    invoke-static {p0}, Lde/telekom/epub/utils/ScreenHelper;->disable2Stepssuspend(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 1107
    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->setReadyToSuspendBy3Min(Z)V

    .line 1108
    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->setEpubDialogOpened(Z)V

    .line 1110
    :cond_3
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-lt v0, v1, :cond_4

    .line 1111
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->onPause()V

    :cond_4
    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 1117
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->onResume()V

    invoke-static {p0}, Lde/telekom/epub/ui/activities/ReaderFastOpen;->onResume(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    .line 1119
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0xb

    if-lt v0, v1, :cond_0

    .line 1120
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->onResume()V

    .line 1121
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mWebview:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$ReadiumWebView;->resumeTimers()V

    .line 1123
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mContainer:Lorg/readium/sdk/android/Container;

    if-nez v0, :cond_1

    return-void

    .line 1126
    :cond_1
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$19;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$19;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 1137
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->initPageSlider()V

    .line 1138
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->initContextMenuFunctionality()V

    .line 1139
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->initDogearController()V

    .line 1140
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefsRefreshrate()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->refreshRate:I

    return-void
.end method

.method public onSearchCanceled(Z)V
    .locals 2

    if-eqz p1, :cond_0

    .line 1301
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->searchStartPage:Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    if-eqz p1, :cond_0

    .line 1303
    :try_start_0
    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest;->toJSON()Lorg/json/JSONObject;

    move-result-object p1

    .line 1304
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 1305
    invoke-virtual {p0, p1, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->navigateToLocation(Ljava/lang/String;Z)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1307
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Failed to navigate to start."

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public onSearchStart(Ljava/lang/String;)Z
    .locals 2

    .line 1315
    new-instance p1, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    invoke-direct {p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;-><init>()V

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentSpineIdref:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->firstVisibleCfi:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->fromIdrefAndCfi(Ljava/lang/String;Ljava/lang/String;)Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lorg/readium/sdk/android/launcher/model/OpenPageRequest$Builder;->build()Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->searchStartPage:Lorg/readium/sdk/android/launcher/model/OpenPageRequest;

    const/4 p1, 0x1

    return p1
.end method

.method protected onTriggeredPageTurn(Z)V
    .locals 1

    .line 2939
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isNavigating:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->isTapEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    .line 2940
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->leftHandModeActivated:Z

    if-eqz p1, :cond_0

    .line 2941
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->previousPage()V

    goto :goto_0

    .line 2943
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->nextPage()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onViewerSettingsChange(Lorg/readium/sdk/android/launcher/model/ViewerSettings;)V
    .locals 0

    .line 1714
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->updateSettings(Lorg/readium/sdk/android/launcher/model/ViewerSettings;)V

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 0

    return-void
.end method

.method protected postFramebuffer()V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 3425
    sget-object v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mState:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mDirection:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "readium2ss onPageChanged %s | %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 3426
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mDirection:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    sget-object v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;->right:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$DIRECTION;

    if-ne v0, v1, :cond_7

    .line 3427
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mState:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    sget-object v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->pre:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    if-ne v0, v1, :cond_1

    .line 3428
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->isPreloading()Z

    move-result v0

    if-nez v0, :cond_0

    .line 3429
    invoke-static {p0}, Lde/telekom/epub/utils/ScreenHelper;->disable2Stepssuspend(Landroid/content/Context;)V

    const-wide/16 v0, 0x3e8

    .line 3431
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 3434
    :catch_0
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->entryPreloading()Z

    .line 3436
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getReadiumJSApi()Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    move-result-object v0

    invoke-virtual {v0}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->openPageRight()V

    .line 3437
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->prepare:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mState:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    goto :goto_1

    .line 3438
    :cond_1
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mState:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    sget-object v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->prepare:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    if-ne v0, v1, :cond_6

    .line 3439
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 3441
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getLastScreenOrientation()I

    move-result v1

    if-ne v1, v2, :cond_2

    .line 3442
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handlePortraitOrientation(Landroid/view/View;)V

    goto :goto_0

    .line 3443
    :cond_2
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getLastScreenOrientation()I

    move-result v1

    if-nez v1, :cond_3

    .line 3444
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleLandscapeOrientation(Landroid/view/View;)V

    goto :goto_0

    .line 3445
    :cond_3
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getLastScreenOrientation()I

    move-result v1

    const/16 v2, 0x8

    if-ne v1, v2, :cond_4

    .line 3446
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleReverseLandscapeOrientation(Landroid/view/View;)V

    goto :goto_0

    .line 3447
    :cond_4
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getLastScreenOrientation()I

    move-result v1

    const/16 v2, 0x9

    if-ne v1, v2, :cond_5

    .line 3448
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleReversePortraitOrientation(Landroid/view/View;)V

    goto :goto_0

    .line 3450
    :cond_5
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleAutoOrientation(Landroid/view/View;)V

    .line 3453
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getReadiumJSApi()Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;

    move-result-object v0

    invoke-virtual {v0}, Lorg/readium/sdk/android/launcher/model/ReadiumJSApi;->openPageLeft()V

    .line 3454
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->post:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mState:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    goto :goto_1

    .line 3455
    :cond_6
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mState:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    sget-object v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->post:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    if-ne v0, v1, :cond_7

    .line 3456
    sget-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;->non:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    sput-object v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mState:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$STATE;

    :cond_7
    :goto_1
    return-void
.end method

.method protected postHideMenu()V
    .locals 1

    .line 1353
    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_2_STEPS_SUSPEND_DEVICE()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lde/telekom/epub/application/Globals;->isCONFIG_PRELOADING_READIUM()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 1354
    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->setEpubDialogOpened(Z)V

    :cond_0
    return-void
.end method

.method protected preShowMenu()V
    .locals 1

    .line 1347
    invoke-static {p0}, Lde/telekom/epub/utils/ScreenHelper;->stopSuspendLeavePreloading(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    const/4 v0, 0x1

    .line 1348
    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->setEpubDialogOpened(Z)V

    return-void
.end method

.method public previousPage()V
    .locals 1

    .line 1642
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->leftHandModeActivated:Z

    if-eqz v0, :cond_0

    .line 1643
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->nextPageCore()V

    return-void

    .line 1646
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->previousPageCore()V

    return-void
.end method

.method public removeHighlight(IZ)V
    .locals 0

    .line 1173
    new-instance p2, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$21;

    invoke-direct {p2, p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$21;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;I)V

    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public removeHighlight(Lde/telekom/epub/business/beans/BeanComment;Z)V
    .locals 2

    if-eqz p1, :cond_0

    .line 1190
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanComment;->getPrimaryKey()J

    move-result-wide v0

    long-to-int v1, v0

    invoke-virtual {p0, v1, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->removeHighlight(IZ)V

    const/4 p2, 0x1

    .line 1191
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->updateHighlight(Lde/telekom/epub/business/beans/BeanComment;Z)V

    :cond_0
    return-void
.end method

.method public searchSpineItem(Ljava/util/List;II)I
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

    .line 1833
    div-int/lit8 v1, v1, 0x2

    .line 1834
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

    .line 1837
    :cond_1
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/readium/sdk/android/SpineItem;

    invoke-virtual {v2}, Lorg/readium/sdk/android/SpineItem;->getEndPage()I

    move-result v2

    if-ge v2, p3, :cond_2

    add-int/lit8 v0, v1, 0x1

    .line 1840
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

.method protected setBookmarkForDeliverable()V
    .locals 3

    .line 1321
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;

    if-eqz v0, :cond_1

    .line 1322
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->currentSpineIdref:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/readium/sdk/android/Package;->getSpineItem(Ljava/lang/String;)Lorg/readium/sdk/android/SpineItem;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1324
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->mPackage:Lorg/readium/sdk/android/Package;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->firstVisibleCfi:Ljava/lang/String;

    invoke-virtual {v0}, Lorg/readium/sdk/android/SpineItem;->getHref()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v2, v0}, Lde/telekom/epub/dom/LocationFactory;->convertCfiToRMSDK(Lorg/readium/sdk/android/Package;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 1325
    aget-object v2, v0, v1

    if-eqz v2, :cond_0

    .line 1326
    iget-object v2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    aget-object v0, v0, v1

    invoke-virtual {v2, v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->setBookmarkPosition(Ljava/lang/String;)V

    .line 1327
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getCurrentPageNumber()I

    move-result v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setCurrentDisplayedPageNumber(I)V

    .line 1330
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getPageCount()D

    move-result-wide v1

    double-to-int v1, v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->setPageCount(I)V

    :cond_1
    return-void
.end method

.method public setLastTimeSurfaceFlingerActive(J)V
    .locals 0

    return-void
.end method

.method public setSearchListener(Lde/telekom/epub/search/readium/SearchListener;)V
    .locals 0

    if-nez p1, :cond_0

    .line 3011
    new-instance p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NullSearchListener;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$NullSearchListener;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->searchListener:Lde/telekom/epub/search/readium/SearchListener;

    goto :goto_0

    .line 3013
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->searchListener:Lde/telekom/epub/search/readium/SearchListener;

    :goto_0
    return-void
.end method

.method protected updateDogearVisibility(Lde/telekom/epub/business/beans/BeanDogear;Z)V
    .locals 0

    .line 1360
    new-instance p1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$23;

    invoke-direct {p1, p0, p2}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$23;-><init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)V

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
